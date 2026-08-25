from flask import Flask, render_template, jsonify, send_file, request
import os
import glob
import urllib.parse
import base64
import sqlite3
from mutagen.mp3 import MP3
from mutagen.id3 import APIC
from datetime import datetime
import yt_dlp

app = Flask(__name__)

# ---------- Database ----------
DB_PATH = os.path.join(os.path.dirname(__file__), 'king_hub.db')

def get_db():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    return conn

def init_db():
    with get_db() as conn:
        conn.execute('''
            CREATE TABLE IF NOT EXISTS favorites (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                path TEXT UNIQUE NOT NULL,
                title TEXT,
                added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        ''')
        conn.execute('''
            CREATE TABLE IF NOT EXISTS downloads (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                url TEXT NOT NULL,
                title TEXT,
                filepath TEXT,
                downloaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        ''')
        conn.commit()
init_db()

# ---------- Media Scanner ----------
SCAN_PATHS = [
    os.path.expanduser('~/storage/music'),
    os.path.expanduser('~/storage/downloads'),
    os.path.expanduser('~/storage/movies'),
]

def get_album_art(filepath):
    try:
        audio = MP3(filepath)
        for tag in audio.tags.values():
            if isinstance(tag, APIC):
                return base64.b64encode(tag.data).decode('utf-8')
    except Exception:
        pass
    return None

@app.route('/api/media')
def get_media():
    files = []
    extensions = ('.mp3', '.mp4', '.m4a', '.webm', '.mkv')
    for base in SCAN_PATHS:
        if not os.path.exists(base):
            continue
        for ext in extensions:
            pattern = os.path.join(base, '**', f'*{ext}')
            for filepath in glob.glob(pattern, recursive=True):
                try:
                    size = os.path.getsize(filepath) // (1024*1024)
                    is_audio = ext in ('.mp3', '.m4a')
                    duration = None
                    art = None
                    if is_audio:
                        try:
                            audio = MP3(filepath)
                            duration = audio.info.length
                            art = get_album_art(filepath)
                        except:
                            pass
                    files.append({
                        'path': filepath,
                        'name': os.path.basename(filepath),
                        'size_mb': size,
                        'type': 'audio' if is_audio else 'video',
                        'duration': duration,
                        'art': art,
                    })
                except:
                    continue
    return jsonify(files)

# ---------- Favorites ----------
@app.route('/api/favorites', methods=['GET', 'POST', 'DELETE'])
def manage_favorites():
    if request.method == 'GET':
        with get_db() as conn:
            cur = conn.execute('SELECT * FROM favorites ORDER BY added_at DESC')
            return jsonify([dict(row) for row in cur.fetchall()])
    elif request.method == 'POST':
        data = request.get_json()
        path = data.get('path')
        title = data.get('title', 'Untitled')
        if not path:
            return jsonify({'error': 'Path required'}), 400
        with get_db() as conn:
            try:
                conn.execute('INSERT INTO favorites (path, title) VALUES (?, ?)', (path, title))
                conn.commit()
                return jsonify({'status': 'added'}), 201
            except sqlite3.IntegrityError:
                return jsonify({'error': 'Already in favorites'}), 409
    elif request.method == 'DELETE':
        data = request.get_json()
        path = data.get('path')
        if not path:
            return jsonify({'error': 'Path required'}), 400
        with get_db() as conn:
            conn.execute('DELETE FROM favorites WHERE path = ?', (path,))
            conn.commit()
            return jsonify({'status': 'deleted'}), 200

# ---------- Downloader ----------
@app.route('/api/download', methods=['POST'])
def download():
    data = request.get_json()
    url = data.get('url')
    format_type = data.get('format', 'mp4')
    if not url:
        return jsonify({'error': 'URL required'}), 400

    output_dir = os.path.expanduser('~/storage/downloads/KING_HUB_Downloads')
    os.makedirs(output_dir, exist_ok=True)

    ydl_opts = {
        'outtmpl': os.path.join(output_dir, '%(title)s.%(ext)s'),
        'quiet': True,
        'no_warnings': True,
    }
    if format_type == 'mp3':
        ydl_opts.update({
            'format': 'bestaudio/best',
            'postprocessors': [{
                'key': 'FFmpegExtractAudio',
                'preferredcodec': 'mp3',
                'preferredquality': '192',
            }],
        })
    else:
        ydl_opts.update({
            'format': 'bestvideo[height<=1080]+bestaudio/best[height<=1080]',
            'merge_output_format': 'mp4',
        })

    try:
        with yt_dlp.YoutubeDL(ydl_opts) as ydl:
            info = ydl.extract_info(url, download=True)
            filepath = ydl.prepare_filename(info)
            if format_type == 'mp3':
                base = os.path.splitext(filepath)[0] + '.mp3'
                if os.path.exists(base):
                    filepath = base
            # Save to download history
            with get_db() as conn:
                conn.execute('INSERT INTO downloads (url, title, filepath) VALUES (?, ?, ?)',
                             (url, info.get('title'), filepath))
                conn.commit()
            return jsonify({'status': 'success', 'filepath': filepath, 'title': info.get('title')})
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/api/download/history')
def download_history():
    with get_db() as conn:
        cur = conn.execute('SELECT * FROM downloads ORDER BY downloaded_at DESC LIMIT 50')
        return jsonify([dict(row) for row in cur.fetchall()])

# ---------- Playback ----------
@app.route('/api/play')
def play_file():
    filepath = request.args.get('path')
    if not filepath:
        return 'Missing path', 400
    decoded_path = urllib.parse.unquote(filepath)
    if os.path.exists(decoded_path) and os.path.isfile(decoded_path):
        # Determine mimetype
        ext = os.path.splitext(decoded_path)[1].lower()
        if ext in ('.mp3', '.m4a'):
            mimetype = 'audio/mpeg'
        elif ext in ('.mp4', '.webm', '.mkv'):
            mimetype = 'video/mp4'
        else:
            mimetype = 'application/octet-stream'
        return send_file(decoded_path, mimetype=mimetype)
    return 'File not found', 404

# ---------- Settings ----------
@app.route('/api/stats')
def get_stats():
    total_videos = 0
    total_audio = 0
    total_size = 0
    for base in SCAN_PATHS:
        if not os.path.exists(base):
            continue
        for ext in ('.mp3', '.mp4', '.m4a', '.webm', '.mkv'):
            for f in glob.glob(os.path.join(base, '**', f'*{ext}'), recursive=True):
                size = os.path.getsize(f)
                total_size += size
                if ext in ('.mp3', '.m4a'):
                    total_audio += 1
                else:
                    total_videos += 1
    return jsonify({
        'total_videos': total_videos,
        'total_audio': total_audio,
        'total_files': total_videos + total_audio,
        'total_size_gb': round(total_size / (1024**3), 2),
    })

# ---------- Routes ----------
@app.route('/')
def index():
    return render_template('index.html')

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
