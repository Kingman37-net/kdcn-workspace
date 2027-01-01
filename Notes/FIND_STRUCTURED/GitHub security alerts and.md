Good question. The biggest causes of GitHub security alerts and accidental "violations" are committing secrets, copyright issues, and using GitHub for things it isn't meant to host.

Based on your KDCN37K project, here's a practical checklist.

1. Never commit secrets (Highest priority)

Do not upload:

❌ SSH private keys (id_ed25519)

❌ API keys

❌ Passwords

❌ Tokens

❌ Session IDs

❌ .env files containing secrets

❌ rclone.conf (contains your Google Drive credentials)


Your backup currently includes files like:

Backups/rclone/rclone.conf
Backups/Termux/.ssh/id_ed25519

These should never be pushed to a public GitHub repository.

Add them to .gitignore, for example:

# Secrets
.env
*.env
*.key
*.pem

# SSH
.ssh/
id_ed25519
id_rsa

# Rclone
rclone.conf

# Backups
*.tar.gz
*.zip

# Logs
*.log


---

2. Don't upload huge backup archives

Files like:

KDCN37K_2026-08-05_00-26-07.tar.gz

should stay in:

Local storage

Google Drive

Another backup location


Avoid committing them to GitHub. Large binaries quickly consume repository space and make cloning slower.


---

3. Keep malware or payloads out of GitHub

If you experiment with security tools, don't upload:

Malware

Payloads

Exploit binaries

Credential dumps

Stolen databases


If you need to demonstrate something, use harmless examples or documentation instead.


---

4. Respect licenses

If you use another project's code:

Keep its license file.

Give proper attribution.

Follow the license terms.



---

5. Scan before every push

Use:

git status

and review exactly what you're about to commit.

You can also inspect the staged changes:

git diff --cached

If something sensitive appears, remove it before committing.


---

6. Enable GitHub security features

On your GitHub repository:

Enable Secret Scanning (if available for your repository).

Enable Dependabot alerts.

Enable Code Scanning where supported.


These can help catch accidental issues early.


---

7. Keep your repository organized

A good structure is:

KDCN37K/
├── Docs/
├── Projects/
├── Scripts/
├── Tools/
├── Assets/
└── Backups/   ← ignored by Git

This makes it easier to separate source code from personal backups.


---

One thing I noticed

Earlier, your backup archive included:

.ssh/id_ed25519

rclone.conf


Those files are fine inside your private backup archive, but they should not be tracked by Git. If your repository is public, make sure those paths are ignored and verify they haven't been committed.

If you follow these practices, you'll greatly reduce the risk of GitHub security warnings and accidental exposure of sensitive information.