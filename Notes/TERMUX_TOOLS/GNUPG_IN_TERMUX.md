
---

```markdown
tags: [gnupg, encryption, decryption, security, termux, cryptography]
date: 2026-09-02
tool: "GnuPG"
platform: "Termux"
category: "Security"
---

# GnuPG in Termux – Encrypt, Decrypt and Sign Files

GnuPG is a popular command-line tool for encryption, decryption, and digital signatures. It can protect files with a password, create public and private key pairs, sign files, and verify signatures. You can install GnuPG in Termux and use simple commands to learn how file encryption and key management work on Android.

---

## What you can do with GnuPG in Termux

- Encrypt and decrypt files.
- Protect files with a password.
- Create public and private key pairs.
- Create digital signatures.
- Verify digital signatures.
- List public and secret keys.
- View key fingerprints.
- Import and export keys.
- Create ASCII-armored files.
- Generate revocation certificates.
- Change key passphrases.

---

## Install GnuPG in Termux

You only need one command to install GnuPG in Termux. Run the command below in the Termux terminal to install it.

### 1. Update Termux packages

```bash
pkg update && pkg upgrade -y
```

2. Install GnuPG

```bash
pkg install gnupg -y
```

3. Check the installed GnuPG version

```bash
gpg --version
```

GnuPG is now installed and ready to use.

---

Usage Commands

After installing GnuPG, you can use the following commands to encrypt files, decrypt files, create keys, and work with digital signatures.

Help and Information

Show the GnuPG help menu.

```bash
gpg --help
```

Working with Files

Create a text file for testing.

```bash
echo "Hello from Termux" > message.txt
```

Encrypt a file with a password.

```bash
gpg -c message.txt
```

GnuPG will ask you to enter a passphrase. After encryption, a file named message.txt.gpg will be created.

Decrypt the encrypted file.

```bash
gpg -d message.txt.gpg
```

To save the decrypted content into a new file:

```bash
gpg -o decrypted.txt -d message.txt.gpg
```

Key Management

Create a new GnuPG key pair.

```bash
gpg --generate-key
```

Follow the instructions shown in the terminal to create your key.

List public keys.

```bash
gpg --list-keys
```

List secret keys.

```bash
gpg --list-secret-keys
```

Show key fingerprints.

```bash
gpg --fingerprint
```

Digital Signatures

Create a digital signature for a file.

```bash
gpg --sign message.txt
```

Create a clear-text signature.

```bash
gpg --clear-sign message.txt
```

Create a detached signature.

```bash
gpg --detach-sign message.txt
```

Verify a signature.

```bash
gpg --verify message.txt.asc
```

Import and Export Keys

Export a public key to an ASCII file.

```bash
gpg --armor --export YOUR_EMAIL > public-key.asc
```

Import a public or private key.

```bash
gpg --import public-key.asc
```

Short Commands

You can also use GnuPG's short commands for common operations.

List keys.

```bash
gpg -k
```

List secret keys.

```bash
gpg -K
```

Create an ASCII-armored output.

```bash
gpg -a
```

Specify an output file.

```bash
gpg -o output.txt
```

Advanced Operations

Encrypt a file for a specific recipient.

```bash
gpg -e -r USER-ID message.txt
```

Sign and encrypt a file for a specific recipient.

```bash
gpg -se -r USER-ID message.txt
```

Generate a revocation certificate for a key.

```bash
gpg --generate-revocation
```

Run an operation without making changes.

```bash
gpg --dry-run
```

View All Commands

Use the following command to see the complete available command list:

```bash
gpg --help
```

GnuPG provides many other commands and options for advanced key management, encryption, signatures, and OpenPGP operations.

---

End Note

GnuPG is a useful command-line tool for learning about file encryption, digital signatures, and public-key cryptography. It provides many options for protecting files and managing keys from the Termux terminal.

```

---

## How to use this in Obsidian

- Copy the entire block above.
- Create a new note in Obsidian (e.g., `GnuPG-Termux-Guide.md`).
- Paste it.
- The frontmatter (`---` ... `---`) will be recognised as **Properties** by Obsidian, allowing you to search, filter, and link using tags and other metadata.

All set – let me know if you need any other guide converted! 🚀