const audio = document.getElementById('audio-player');
const nowPlaying = document.getElementById('now-playing');
const volumeSlider = document.getElementById('volume-slider');
const searchInput = document.getElementById('search-input');
const queueList = document.getElementById('queue-list');
let allSongs = [];
let queue = [];
let currentSong = null;

// --- Volume ---
volumeSlider.addEventListener('input', function() {
    audio.volume = parseFloat(this.value);
});

// --- Search ---
searchInput.addEventListener('input', function() {
    const query = this.value.toLowerCase();
    const items = document.querySelectorAll('.song-item');
    items.forEach(item => {
        const title = item.dataset.title ? item.dataset.title.toLowerCase() : '';
        if (title.includes(query)) {
            item.style.display = 'flex';
        } else {
            item.style.display = 'none';
        }
    });
});

// --- Load Songs ---
async function loadSongs() {
    const res = await fetch('/api/songs');
    allSongs = await res.json();
    const list = document.getElementById('song-list');
    if (allSongs.length === 0) {
        list.innerHTML = '<p style="color:#777;">No MP3 files found.</p>';
        return;
    }
    renderSongs(allSongs);
}

// Fallback SVG for missing album art
const MUSIC_NOTE_SVG = `data:image/svg+xml,${encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" width="44" height="44" viewBox="0 0 24 24" fill="#FFD700" stroke="none"><path d="M9 18V5l12-2v13"/><circle cx="6" cy="18" r="3"/><circle cx="18" cy="16" r="3"/></svg>')}`;

function renderSongs(songs) {
    const list = document.getElementById('song-list');
    list.innerHTML = songs.map((song, index) => `
        <div class="song-item" data-index="${index}" data-path="${encodeURIComponent(song.path)}" data-title="${escapeHTML(song.title)}">
            <img class="song-art" src="${song.art ? 'data:image/jpeg;base64,' + song.art : MUSIC_NOTE_SVG}" alt="art" />
            <div class="song-info">
                <div class="song-title">${escapeHTML(song.title)}</div>
            </div>
            <span class="song-duration">${formatDuration(song.duration)}</span>
            <div class="song-actions">
                <button class="play-btn" data-index="${index}">▶ Play</button>
                <button class="queue-add-btn" data-index="${index}">+ Queue</button>
            </div>
        </div>
    `).join('');

    // Attach events
    document.querySelectorAll('.play-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.stopPropagation();
            const idx = parseInt(this.dataset.index);
            playSong(songs[idx], true);
        });
    });
    document.querySelectorAll('.queue-add-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.stopPropagation();
            const idx = parseInt(this.dataset.index);
            addToQueue(songs[idx]);
        });
    });
    // Click on item plays
    document.querySelectorAll('.song-item').forEach(item => {
        item.addEventListener('click', function() {
            const idx = parseInt(this.dataset.index);
            playSong(songs[idx], true);
        });
    });
    // Re-apply search filter
    const query = searchInput.value.toLowerCase();
    if (query) {
        document.querySelectorAll('.song-item').forEach(item => {
            const title = item.dataset.title ? item.dataset.title.toLowerCase() : '';
            item.style.display = title.includes(query) ? 'flex' : 'none';
        });
    }
}

// --- Playback ---
function playSong(song, clearQueue = true) {
    if (clearQueue) {
        queue = [];
        renderQueue();
    }
    currentSong = song;
    const encodedPath = encodeURIComponent(song.path);
    audio.src = `/api/play?path=${encodedPath}`;
    audio.play();
    nowPlaying.textContent = `▶ ${song.title}`;
    // Update UI highlight
    document.querySelectorAll('.song-item').forEach(item => {
        item.style.borderLeftColor = 'transparent';
        const path = decodeURIComponent(item.dataset.path);
        if (path === song.path) {
            item.style.borderLeftColor = '#FFD700';
        }
    });
}

// --- Queue ---
function addToQueue(song) {
    queue.push(song);
    renderQueue();
}

function removeFromQueue(index) {
    queue.splice(index, 1);
    renderQueue();
}

function renderQueue() {
    if (queue.length === 0) {
        queueList.innerHTML = '<p style="color:#777;">Queue is empty.</p>';
        return;
    }
    queueList.innerHTML = queue.map((song, i) => `
        <div class="queue-item">
            <span class="q-title">${escapeHTML(song.title)}</span>
            <button class="q-remove" data-index="${i}">✕</button>
        </div>
    `).join('');
    document.querySelectorAll('.q-remove').forEach(btn => {
        btn.addEventListener('click', function() {
            const idx = parseInt(this.dataset.index);
            removeFromQueue(idx);
        });
    });
}

// --- Auto-play next from queue ---
audio.addEventListener('ended', function() {
    if (queue.length > 0) {
        const next = queue.shift();
        renderQueue();
        playSong(next, false);
    } else {
        nowPlaying.textContent = 'No song selected';
    }
});

// --- Helpers ---
function formatDuration(seconds) {
    if (!seconds) return '0:00';
    const mins = Math.floor(seconds / 60);
    const secs = Math.floor(seconds % 60);
    return `${mins}:${secs.toString().padStart(2, '0')}`;
}

function escapeHTML(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

// --- Init ---
loadSongs();
