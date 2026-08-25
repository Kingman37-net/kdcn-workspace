const player = document.getElementById('media-player');
const nowPlaying = document.getElementById('now-playing');
const volumeSlider = document.getElementById('volume-slider');
const searchInput = document.getElementById('search-input');
const typeFilter = document.getElementById('type-filter');
const queueList = document.getElementById('queue-list');
const mediaGrid = document.getElementById('media-grid');

let allMedia = [];
let queue = [];
let currentItem = null;
let favorites = [];

// ---- Volume ----
volumeSlider.addEventListener('input', () => {
    player.volume = parseFloat(volumeSlider.value);
});

// ---- Tabs ----
document.querySelectorAll('.tab').forEach(btn => {
    btn.addEventListener('click', function() {
        document.querySelectorAll('.tab').forEach(b => b.classList.remove('active'));
        document.querySelectorAll('.tab-content').forEach(t => t.classList.remove('active'));
        this.classList.add('active');
        document.getElementById(this.dataset.tab).classList.add('active');
        if (this.dataset.tab === 'library') loadMedia();
        if (this.dataset.tab === 'favorites') loadFavorites();
        if (this.dataset.tab === 'downloader') loadHistory();
        if (this.dataset.tab === 'settings') loadStats();
    });
});

// ---- Search & Filter ----
searchInput.addEventListener('input', filterMedia);
typeFilter.addEventListener('change', filterMedia);

function filterMedia() {
    const query = searchInput.value.toLowerCase();
    const type = typeFilter.value;
    document.querySelectorAll('.media-card').forEach(card => {
        const title = card.dataset.title.toLowerCase();
        const mediaType = card.dataset.type;
        const matchTitle = title.includes(query);
        const matchType = type === 'all' || mediaType === type;
        card.style.display = (matchTitle && matchType) ? 'block' : 'none';
    });
}

// ---- Load Media ----
async function loadMedia() {
    if (mediaGrid.children.length > 0) return;
    const res = await fetch('/api/media');
    allMedia = await res.json();
    renderMedia(allMedia);
}

const MUSIC_NOTE = `data:image/svg+xml,${encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" width="60" height="60" viewBox="0 0 24 24" fill="#FFD700"><path d="M9 18V5l12-2v13"/><circle cx="6" cy="18" r="3"/><circle cx="18" cy="16" r="3"/></svg>')}`;

function renderMedia(items) {
    mediaGrid.innerHTML = items.map(item => `
        <div class="media-card" data-path="${encodeURIComponent(item.path)}" data-title="${item.name}" data-type="${item.type}">
            <img class="thumb" src="${item.art ? 'data:image/jpeg;base64,'+item.art : MUSIC_NOTE}" alt="thumb" />
            <div class="title">${escapeHTML(item.name)}</div>
            <div class="meta">${item.type} · ${item.size_mb}MB ${item.duration ? '· '+formatDuration(item.duration) : ''}</div>
            <div class="actions">
                <button class="play-btn" data-path="${encodeURIComponent(item.path)}">▶ Play</button>
                <button class="queue-btn" data-path="${encodeURIComponent(item.path)}">+ Queue</button>
                <button class="fav-btn" data-path="${encodeURIComponent(item.path)}">⭐</button>
            </div>
        </div>
    `).join('');

    // Play button
    document.querySelectorAll('.play-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.stopPropagation();
            const path = decodeURIComponent(this.dataset.path);
            const item = allMedia.find(i => i.path === path);
            if (item) playItem(item);
        });
    });

    // Queue button
    document.querySelectorAll('.queue-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.stopPropagation();
            const path = decodeURIComponent(this.dataset.path);
            const item = allMedia.find(i => i.path === path);
            if (item) addToQueue(item);
        });
    });

    // Favorite button
    document.querySelectorAll('.fav-btn').forEach(btn => {
        btn.addEventListener('click', async function(e) {
            e.stopPropagation();
            const path = decodeURIComponent(this.dataset.path);
            const item = allMedia.find(i => i.path === path);
            if (!item) return;
            const res = await fetch('/api/favorites', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ path: item.path, title: item.name })
            });
            if (res.ok) alert('Added to favorites!');
        });
    });

    // Click card to play
    document.querySelectorAll('.media-card').forEach(card => {
        card.addEventListener('click', function() {
            const path = decodeURIComponent(this.dataset.path);
            const item = allMedia.find(i => i.path === path);
            if (item) playItem(item);
        });
    });
}

// ---- Playback ----
function playItem(item) {
    if (!item) return;
    queue = [];
    renderQueue();
    currentItem = item;
    const encoded = encodeURIComponent(item.path);
    player.src = `/api/play?path=${encoded}`;
    player.play();
    nowPlaying.textContent = `▶ ${item.name}`;
}

// ---- Queue ----
function addToQueue(item) {
    queue.push(item);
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
    queueList.innerHTML = queue.map((item, i) => `
        <div class="queue-item">
            <span>${escapeHTML(item.name)}</span>
            <button class="q-remove" data-index="${i}">✕</button>
        </div>
    `).join('');
    document.querySelectorAll('.q-remove').forEach(btn => {
        btn.addEventListener('click', function() {
            removeFromQueue(parseInt(this.dataset.index));
        });
    });
}

player.addEventListener('ended', () => {
    if (queue.length > 0) {
        const next = queue.shift();
        renderQueue();
        playItem(next);
    } else {
        nowPlaying.textContent = 'Select a song/video from Library';
    }
});

// ---- Favorites ----
async function loadFavorites() {
    const res = await fetch('/api/favorites');
    const favs = await res.json();
    const list = document.getElementById('favorites-list');
    if (favs.length === 0) {
        list.innerHTML = '<p style="color:#777;">No favorites yet.</p>';
        return;
    }
    list.innerHTML = favs.map(f => `
        <div class="fav-item">
            <span>${escapeHTML(f.title)}</span>
            <button class="fav-remove" data-path="${encodeURIComponent(f.path)}">Remove</button>
        </div>
    `).join('');
    document.querySelectorAll('.fav-remove').forEach(btn => {
        btn.addEventListener('click', async function() {
            const path = decodeURIComponent(this.dataset.path);
            await fetch('/api/favorites', {
                method: 'DELETE',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ path })
            });
            loadFavorites();
        });
    });
}

// ---- Downloader ----
document.getElementById('download-btn').addEventListener('click', async function() {
    const url = document.getElementById('download-url').value.trim();
    const format = document.getElementById('download-format').value;
    if (!url) return alert('Enter a URL');
    const status = document.getElementById('download-status');
    const progressContainer = document.getElementById('download-progress');
    const progressFill = document.getElementById('progress-fill');
    const progressText = document.getElementById('progress-text');

    status.innerHTML = '⏳ Starting download...';
    progressContainer.style.display = 'block';
    progressFill.style.width = '0%';

    try {
        const res = await fetch('/api/download', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ url, format })
        });
        const data = await res.json();
        if (data.status === 'success') {
            status.innerHTML = `✅ Download complete! Saved to: ${data.filepath}`;
            progressFill.style.width = '100%';
            progressText.textContent = '100%';
            loadHistory();
        } else {
            status.innerHTML = `❌ Error: ${data.error}`;
        }
    } catch (err) {
        status.innerHTML = `❌ Network error: ${err.message}`;
    }
});

async function loadHistory() {
    const res = await fetch('/api/download/history');
    const history = await res.json();
    const container = document.getElementById('download-history');
    if (history.length === 0) {
        container.innerHTML = '<p style="color:#777;">No downloads yet.</p>';
        return;
    }
    container.innerHTML = history.map(h => `
        <div class="history-item">${escapeHTML(h.title)} · ${new Date(h.downloaded_at).toLocaleString()}</div>
    `).join('');
}

// ---- Settings / Stats ----
async function loadStats() {
    const res = await fetch('/api/stats');
    const stats = await res.json();
    document.getElementById('stat-files').textContent = stats.total_files;
    document.getElementById('stat-audio').textContent = stats.total_audio;
    document.getElementById('stat-video').textContent = stats.total_videos;
    document.getElementById('stat-size').textContent = stats.total_size_gb + ' GB';
}

// ---- Helpers ----
function formatDuration(seconds) {
    if (!seconds) return '0:00';
    const m = Math.floor(seconds / 60);
    const s = Math.floor(seconds % 60);
    return `${m}:${s.toString().padStart(2,'0')}`;
}
function escapeHTML(t) {
    if (!t) return '';
    const d = document.createElement('div');
    d.textContent = t;
    return d.innerHTML;
}

// ---- Init ----
loadMedia();
loadStats();
