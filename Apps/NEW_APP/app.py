from flask import Flask, render_template, jsonify, send_file, request
import os
import glob
import urllib.parse
import base64
from mutagen.mp3 import MP3
from mutagen.id3 import APIC

app = Flask(__name__)

SCAN_PATHS = [
    os.path.expanduser('~/storage/music'),
    os.path.expanduser('~/storage/downloads'),
]

def get_album_art(filepath):
    """Extract album art from MP3 as base64 string, or return None."""
    try:
        audio = MP3(filepath)
        for tag in audio.tags.values():
            if isinstance(tag, APIC):
                return base64.b64encode(tag.data).decode('utf-8')
    except Exception:
        pass
    return None

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/api/songs')
def get_songs():
    songs = []
    for base in SCAN_PATHS:
        if not os.path.exists(base):
            continue
        pattern = os.path.join(base, '**', '*.mp3')
        for filepath in glob.glob(pattern, recursive=True):
            try:
                audio = MP3(filepath)
                title = os.path.basename(filepath)
                art = get_album_art(filepath)
                songs.append({
                    'path': filepath,
                    'title': title,
                    'duration': audio.info.length,
                    'art': art,  # base64 string or None
                })
            except Exception:
                continue
    return jsonify(songs)

@app.route('/api/art')
def get_art():
    filepath = request.args.get('path')
    if not filepath:
        return '', 400
    decoded = urllib.parse.unquote(filepath)
    art = get_album_art(decoded)
    if art:
        return art, 200, {'Content-Type': 'text/plain'}
    return '', 404

@app.route('/api/play')
def play_file():
    filepath = request.args.get('path')
    if not filepath:
        return 'Missing path parameter', 400
    decoded_path = urllib.parse.unquote(filepath)
    if os.path.exists(decoded_path) and os.path.isfile(decoded_path):
        return send_file(decoded_path, mimetype='audio/mpeg')
    return 'File not found', 404

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
