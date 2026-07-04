// ─── DOM references ───
const scanLine = document.getElementById('scanLine');
const statusText = document.getElementById('statusText');
const dots = document.getElementById('dots');
const fingerprint = document.getElementById('fingerprint');
const scanBtn = document.getElementById('scanBtn');

// ─── State ───
let isScanning = false;
let animationId = null;
let progress = 0; // 0 to 1 (top to bottom)
const speed = 0.005; // per frame

// ─── Update scan line position ───
function updateScan(progress) {
    const percent = (1 - progress) * 100; // clip: inset(top% ...)
    scanLine.style.clipPath = `inset(${percent}% 0 0 0)`;
}

// ─── Animation loop ───
function animateScan() {
    if (!isScanning) return;

    progress += speed;
    if (progress >= 1) {
        progress = 1;
        updateScan(progress);
        isScanning = false;
        statusText.textContent = 'Complete';
        dots.style.display = 'none';
        scanBtn.textContent = '↻ Scan Again';
        return;
    }

    updateScan(progress);
    animationId = requestAnimationFrame(animateScan);
}

// ─── Start scan ───
function startScan() {
    // Cancel any ongoing animation
    if (animationId) {
        cancelAnimationFrame(animationId);
        animationId = null;
    }

    // Reset state
    progress = 0;
    isScanning = true;
    statusText.textContent = 'Scanning';
    dots.style.display = 'inline-flex';
    scanBtn.textContent = 'Scanning...';

    // Begin
    animateScan();
}

// ─── Click fingerprint to restart ───
fingerprint.addEventListener('click', startScan);

// ─── Button to restart ───
scanBtn.addEventListener('click', startScan);

// ─── Auto-start on page load ───
window.addEventListener('load', () => {
    // Small delay so everything renders
    setTimeout(startScan, 300);
});
