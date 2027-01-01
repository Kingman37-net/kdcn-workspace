Since you've already created a full backup and copied it to your new phone, restoring your Termux environment is straightforward.

Step 1: Install Termux

On the new phone:

✅ Install Termux from F-Droid.

✅ Open it once so it creates the home directory.



---

Step 2: Install the storage plugin (if needed)

pkg update
pkg install termux-tools tar

Then grant storage access:

termux-setup-storage

Allow the Android permission when prompted.


---

Step 3: Copy your backup

Suppose you copied:

termux-home-backup.tar.gz

to:

Internal Storage/KDCN37K/Backups/

Check that it's there:

ls ~/storage/shared/KDCN37K/Backups

You should see:

termux-home-backup.tar.gz
termux-home-backup.sha256


---

Step 4: Verify the backup

sha256sum -c ~/storage/shared/KDCN37K/Backups/termux-home-backup.sha256

Expected output:

termux-home-backup.tar.gz: OK


---

Step 5: Restore the backup

From your home directory:

cd ~

Extract the archive:

tar -xzvf ~/storage/shared/KDCN37K/Backups/termux-home-backup.tar.gz --strip-components=5

The --strip-components=5 option removes the leading path (data/data/com.termux/files/home/) stored in the archive so that the files are restored directly into your new ~ directory.


---

Step 6: Restart Termux

Close the Termux app completely and reopen it.

Your restored files such as:

.termux

.zshrc

.ssh

KDCN37K


should now be present.


---

Step 7: Restore your packages

The backup restores your files, not the installed packages. Install the packages listed in your backup:

pkg update
pkg install $(cut -d/ -f1 ~/KDCN37K/termux-packages.txt)

If your package list is elsewhere, adjust the path accordingly.


---

Step 8: Verify

Check that your files are back:

ls ~

Check your configuration:

ls ~/.termux

Check Git:

git --version

Check Python:

python --version

Check Zsh:

zsh --version


---

Important note

Your backup contains your SSH private key (~/.ssh/id_ed25519). Keep the backup archive private. Anyone who obtains that private key could potentially authenticate as you on services where that key is authorized.

Recovery order for KDCN

If you ever move to another Android phone, I recommend this sequence:

1. Install Termux from F-Droid.


2. Run termux-setup-storage.


3. Copy termux-home-backup.tar.gz and termux-home-backup.sha256 to the new phone.


4. Verify the checksum.


5. Extract the backup into ~.


6. Reinstall packages using termux-packages.txt.


7. Restart Termux.


8. Test Git, SSH, Python, Node.js, and your KDCN projects.



That will get you very close to the same working environment you had on your previous phone.