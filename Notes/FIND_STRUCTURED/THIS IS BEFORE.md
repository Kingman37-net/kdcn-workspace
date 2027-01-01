THIS IS BEFORE 

KINGMAN@localhost ~ $ cd ~/KDCN37K/WebDev
KINGMAN@localhost WebDev $ tree
.
├── KDCN-Site
│   ├── about.html
│   ├── blog.html
│   ├── careers.html
│   ├── contact.html
│   ├── faq.html
│   ├── index.html
│   ├── livestream.html
│   ├── portfolio.html
│   └── services.html
├── KingmanSite
│   └── index.html
├── Portfolio
│   └── index.html
├── Source_Code
│   └── fingerprint-scan
│       ├── app.py
│       ├── index.html
│       ├── package-lock.json
│       ├── script.js
│       └── style.css
├── app.py
└── index.html

6 directories, 18 files

THIS IS AFTER HERE 

KINGMAN@localhost WebDev $ rm -rf KingmanSite Portfolio app.py index.html
KINGMAN@localhost WebDev $ cd ~/KDCN37K/WebDev
KINGMAN@localhost WebDev $ tree
.
├── KDCN-Site
│   ├── about.html
│   ├── blog.html
│   ├── careers.html
│   ├── contact.html
│   ├── faq.html
│   ├── index.html
│   ├── livestream.html
│   ├── portfolio.html
│   └── services.html
└── Source_Code
    └── fingerprint-scan
        ├── app.py
        ├── index.html
        ├── package-lock.json
        ├── script.js
        └── style.css

4 directories, 14 files
KINGMAN@localhost WebDev $ cd ~/KDCN37K
 commit -m "🧹 Cleaned up WebDev: removed old projects, kept KDCN-Site and fingerprint-scan"
git pushKINGMAN@localhost KDCN37K $ git add WebDev/
KINGMAN@localhost KDCN37K $ git commit -m "🧹 Cleaned up WebDev: removed old projects, kept KDCN-Site and fingerprint-scan"
[main b26a3d8] 🧹 Cleaned up WebDev: removed old projects, kept KDCN-Site and fingerprint-scan
 2 files changed, 18 deletions(-)
 delete mode 100644 WebDev/Portfolio/index.html
 delete mode 100644 WebDev/index.html
KINGMAN@localhost KDCN37K $ git push
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Delta compression using up to 8 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (3/3), 410 bytes | 205.00 KiB/s, done.
Total 3 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
To github.com:Kingman37-net/kdcn-workspace.git
   d580837..b26a3d8  main -> main
KINGMAN@localhost KDCN37K $ pm2 status
[PM2] Spawning PM2 daemon with pm2_home=/data/data/com.termux/f…
[PM2] PM2 Successfully daemonized
┌────┬───────────┬───────────┬────────┬──────────┐
│ id │ name      │ status    │ cpu    │ mem      │
└────┴───────────┴───────────┴────────┴──────────┘
KINGMAN@localhost KDCN37K $ pm2 start http-server --name "kdcn-official" -- ~/KDCN37K/WebDev/KDCN-Site -p 8080

[PM2] Starting /data/data/com.termux/files/usr/bin/http-server …
[PM2] Done.
┌────┬────────────────┬───────────┬────────┬──────────┐
│ id │ name           │ status    │ cpu    │ mem      │
├────┼────────────────┼───────────┼────────┼──────────┤
│ 0  │ kdcn-official  │ online    │ 0%     │ 28.5mb   │
└────┴────────────────┴───────────┴────────┴──────────┘
host metrics | cpu: 0% | ram usage: 64.7% |
KINGMAN@localhost KDCN37K $ pm2 save
[PM2] Saving current process list...
[PM2] Successfully saved in /data/data/com.termux/files/home/.p…
KINGMAN@localhost KDCN37K $