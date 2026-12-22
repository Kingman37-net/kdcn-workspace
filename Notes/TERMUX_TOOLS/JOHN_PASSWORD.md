Absolutely. Here's the complete guide translated into English:

---

Absolutely. John the Ripper (often abbreviated as JtR) is a powerful open-source password recovery tool. It can help you test password strength or recover passwords you've forgotten. Best of all, you can run it right on your Android phone using the Termux app.

Below is a complete guide I've put together for you.

---

🛠️ Preparation: Installing John the Ripper on Termux

1. Get Termux: Install it from F-Droid or the Google Play Store. I recommend using Hacker's Keyboard for easy input of special characters.
2. Update the environment: Open Termux and run pkg update && pkg upgrade -y.
3. Install dependencies: Run pkg install git clang make -y to install the build tools.
4. Get the source code:
   · Clone the repository: git clone https://github.com/openwall/john.git
   · Enter the directory: cd john/src
5. Compile and install: Run ./configure && make -s clean && make -sj4. This process will take a few minutes, so please be patient.
6. Verify the installation: After compilation, enter the run directory with cd ../run and type ./john --version. If you see a version number, the installation was successful.

---

💡 Core Usage: How to Crack Passwords with John the Ripper?

Assuming you are already in the ~/john/run/ directory, here is the cracking process:

· Prepare the Target (Hash): John cannot process regular files directly. You first need to extract the hash using specialized tools (like zip2john) and save it into a text file, for example, hash.txt.
· Choose an Attack Mode:
  · Dictionary Attack: The most common method, using the --wordlist= parameter to specify a password dictionary.
    ```bash
      ./john --wordlist=rockyou.txt hash.txt
    ```
  · Single Mode: Generates simple password variations based on information like usernames. It's relatively fast.
    ```bash
      ./john --single hash.txt
    ```
  · Rules Mode: Automatically mutates words from the dictionary (e.g., adding numbers, changing case) for a higher success rate.
    ```bash
      ./john --rules hash.txt
    ```
  · Incremental Mode (Brute-Force): Tries every possible character combination. This is extremely time-consuming, use with caution.
    ```bash
      ./john --incremental hash.txt
    ```
· View Results: Run ./john --show hash.txt. If successful, it will display the cracked password in the format username:password.

---

🚀 Advanced Usage: Integrating with the Tools in Your List

· zip2john - Crack Encrypted ZIP Files: Use it to extract the hash first, then crack it with John.
  ```bash
    zip2john your_file.zip > zip_hash.txt
    ./john --wordlist=rockyou.txt zip_hash.txt
  ```
· unshadow - Crack Linux System Passwords: After obtaining the /etc/passwd and /etc/shadow files, use unshadow to combine them, then crack with John.
  ```bash
    unshadow /etc/passwd /etc/shadow > linux_hashes.txt
    ./john --wordlist=rockyou.txt linux_hashes.txt
  ```
· Specify Hash Format: If John doesn't automatically recognize the hash, use --format= to specify it, for example, --format=NT to crack Windows passwords.
  ```bash
    ./john --format=NT --wordlist=rockyou.txt nt_hash.txt
  ```
· Session Management:
  · Check Progress: Open another Termux window and run ./john --status.
  · Restore Session: If a session is interrupted unexpectedly, run ./john --restore to continue.

---

⚠️ Important Warnings

· Legal and Ethical Use: Only use this tool to test systems that you own or have explicit written authorization to test. Cracking someone else's passwords without permission is illegal.
· Performance Considerations: Mobile phones have limited processing power. Complex cracking attempts (like brute-force) will likely be very slow on a phone.
· About rockyou.txt: This is a famous password dictionary. You'll need to download it separately from the internet and place it in your ~/john/run/ directory. If you can't find it, you can use other dictionaries as well.

---

John the Ripper is indeed a very powerful tool, but please ensure you only use it within legal and ethical boundaries. Now that you have this professional-grade tool on your phone, you can begin exploring and learning safely.

If you run into any issues during installation or usage, feel free to ask me anytime.