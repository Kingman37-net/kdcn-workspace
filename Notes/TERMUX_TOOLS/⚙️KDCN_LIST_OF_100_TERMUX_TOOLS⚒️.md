# ⚙️⚒️KDCN list of 100 Termux commands and tools that turn your Termux into a full workstation.

> You are referring to the Termux:API package. 

– These are official add‑ons that bridge your terminal with Android’s hardware and system services. 

– To use any of the termux-* commands, you must have the API package installed:

```bash
pkg install termux-api -y
```

**Critical:** Go to Android Settings → Apps → Termux → Permissions, and grant Phone, SMS, Location, Camera, and Microphone permissions for the commands that need them.

— Here is your definitive  **list of 100 Termux commands and tools**  – split into API commands (hardware/system) and Core Linux/Utility tools that turn your Termux into a full workstation.

---

# 📱 SECTION 1 – TERMUX:API COMMANDS (HARDWARE & SYSTEM)

> These interface directly with your Android phone’s hardware.

## 🕹️ Sensors & Hardware (17)

| Command  | What it does |
| --------------- | ---------------------------|

termux-vibrate Vibrate the phone (e.g., termux-vibrate -d 1000).
termux-torch Toggle the flashlight (on/off).
termux-battery-status Show battery percentage, health, temperature, and charging status.
termux-sensor Read live data from all sensors (accelerometer, gyro, proximity).
termux-brightness Change screen brightness (0–255).
termux-fingerprint Authenticate using the device fingerprint sensor.
termux-infrared-frequencies List IR blaster frequencies.
termux-infrared-transmit Transmit IR signals (to control TVs, etc.).
termux-wake-lock Prevent CPU from sleeping (hold a wake lock).
termux-wake-unlock Release the wake lock.
termux-volume Adjust or get current media/call/ring volume.
termux-usb List or attach USB devices.
termux-camera-info Get information about the phone's cameras.
termux-camera-photo Take a photo and save it to a file.
termux-microphone-record Record audio from the microphone.
termux-speech-to-text Convert speech to text (requires Google Speech API).
termux-tts-speak Text‑to‑speech – make the phone speak out loud.

## 📡 Telephony & SMS (8)

| Command  | What it does |
| --------------- | ---------------------------|

termux-telephony-call Place a phone call to a number.
termux-telephony-cellinfo Show cellular tower info (operator, signal strength).
termux-telephony-deviceinfo Show device IMEI, SIM, phone number, etc.
termux-sms-inbox List all received SMS messages.
termux-sms-list List all SMS conversations.
termux-sms-send Send an SMS to a number.
termux-call-log View the call history.
termux-contact-list List all contacts on the phone.

## 📂 Storage & Files (SAF) (9)

| Command  | What it does |
| --------------- | ---------------------------|

termux-setup-storage Grant Termux access to internal storage (creates ~/storage).
termux-storage-get Request a file from external storage via Android's file picker.
termux-saf-dirs List root directories accessible via Storage Access Framework.
termux-saf-ls List files/directories in a SAF path.
termux-saf-read Read a file via SAF.
termux-saf-write Write to a file via SAF.
termux-saf-mkdir Create a new directory via SAF.
termux-saf-rm Remove a file/directory via SAF.
termux-saf-stat Get metadata of a file via SAF.

## 💬 UI, Notifications & Clipboard (10)

| Command  | What it does |
| --------------- | ---------------------------|

termux-notification Send a notification to the Android status bar.
termux-notification-list List all active notifications.
termux-notification-remove Remove a notification by ID.
termux-notification-channel Manage notification channels (Android 8+).
termux-toast Show a brief pop-up toast message on the screen.
termux-dialog Show a graphical dialog box (date, time, spinner, text input).
termux-clipboard-get Get the text currently on the clipboard.
termux-clipboard-set Set text to the clipboard.
termux-share Share a file or text using Android's share sheet.
termux-open-url Open a URL in the default browser.

## 🌐 Location & Wi‑Fi (6)

| Command  | What it does |
| --------------- | ---------------------------|
termux-location Get GPS/WiFi location (latitude, longitude, altitude).
termux-wifi-connectioninfo Show current Wi‑Fi connection details (SSID, IP).
termux-wifi-scaninfo Scan for nearby Wi‑Fi networks.
termux-wifi-enable Enable or disable Wi‑Fi.
termux-wallpaper Set the Android home screen wallpaper.
termux-open Open a file with its default Android app.

## 🎵 Media & Downloads (4)

| Command  | What it does |
| --------------- | ---------------------------|
termux-media-player Control the Android media player (play, pause, next, etc.).
termux-media-scan Update the Android media scanner for a specific file.
termux-download Download a file via Android's Download Manager.
termux-nfc Read or write NFC tags (requires NFC hardware).

## 🧩 Automation & Jobs (5)

| Command  | What it does |
| --------------- | ---------------------------|
termux-job-scheduler Schedule a command to run at a specific time (via Android JobScheduler).
termux-keystore Store/retrieve secrets in the Android Keystore.
termux-reload-settings Reload the Termux settings (after editing termux.properties).
termux-reset Reset Termux settings to default.
termux-restore Restore Termux data from a backup.

---

# 🧰 SECTION 2 – CORE LINUX & UTILITY TOOLS (THE POWERHOUSE)

> These are not termux-* commands, but they are essential for your KDCN37K workflow.

## 📦 Package & System (10)

| Command  | What it does |
| --------------- | ---------------------------|

pkg The Termux package manager (pkg install).
apt Advanced Package Tool (apt update).
dpkg Debian package manager (install .deb files).
clear / cls Clear the terminal screen.
echo Print text to the terminal.
cat View file contents.
ls List directory contents.
cd Change directory.
pwd Print working directory.
mkdir / rmdir Create / remove directories.

## 📂 File Management (9)

| Command  | What it does |
| --------------- | ---------------------------|

cp Copy files/directories.
mv Move/rename files/directories.
rm Remove files/directories.
touch Create an empty file or update timestamp.
find Search for files/directories.
grep Search text inside files.
sed Stream editor – find and replace text.
awk Text processing and pattern scanning.
chmod / chown Change file permissions / ownership.

## 🖥️ System Info & Performance (9)

| Command  | What it does |
| --------------- | ---------------------------|

neofetch Display system info (OS, CPU, RAM) in a cool format.
htop Interactive process viewer (better than top).
top Show running processes.
df Show disk space usage.
du Show directory size.
free Show memory usage.
uptime Show how long the system has been running.
uname Show system information (uname -a).
ps List running processes.

## 🌐 Networking (10)

| Command  | What it does |
| --------------- | ---------------------------|
curl Transfer data from/to a server (HTTP requests).
wget Download files from the internet.
ping Test connectivity to a host.
traceroute Trace the network path to a host.
dig DNS lookup tool.
nslookup Query DNS servers.
ifconfig / ip View network interfaces.
netstat View network connections and routing tables.
ssh Secure Shell – remote login.
scp Secure Copy – transfer files over SSH.

## 🎨 Terminal Customization & Fun (12)

| Command  | What it does |
| --------------- | ---------------------------|

toilet Display large ASCII art banners.
figlet Generate ASCII text banners.
lolcat Rainbow‑colorize text output.
cowsay Display a cow saying your text.
fortune Display a random quote.
sl A moving steam locomotive (funny typo correction).
neofetch Shows system info with a logo (already listed).
screenfetch Alternative to neofetch.
pixterm Display images in the terminal (your Day 3 tool).
boxes Draw boxes around text.
timg Display images and GIFs in the terminal.
bat A better cat with syntax highlighting.

## 📦 File Compression & Archives (6)

| Command  | What it does |
| --------------- | ---------------------------|

zip Compress files into .zip archive.
unzip Extract .zip archives.
tar Create/extract .tar archives.
gzip / gunzip Compress/decompress .gz files.
xz / unxz Compress/decompress .xz files.
zstd Compress/decompress using Zstandard.

## ⚡ Power Tools (10)

Command What it does
| --------------- | ---------------------------|

git Version control system.
nano / vim / neovim Terminal text editors.
tmux Terminal multiplexer (multiple sessions).
jq Process JSON data from the command line.
yq Process YAML data.
rsync Synchronize files between directories (local/remote).
rclone Sync files with cloud storage (Google Drive, etc.).
cron / crond Schedule tasks to run automatically.
pm2 Process manager for Node.js apps (keep scripts alive).
fzf Fuzzy finder – quick search for files/commands.

---

## 🏁 How to Use This List in Your KDCN37K

|Category  | Best Use |

| --------------- | ---------------------------|

| API Commands |  Build Android aware scripts (e.g., health-monitor.sh uses battery/cell info).|
| Core Tools |  Your daily workflow – editing, managing files, networking. |
| Customization  | Make your terminal look pro (banners, colors). |
| Compression  | Zip up reports and logs before backing up to Google Drive. |

---

You now have a complete reference. Which command do you want to explore first – or shall we continue with Day 1 of your 5‑day plan? 🔥👑