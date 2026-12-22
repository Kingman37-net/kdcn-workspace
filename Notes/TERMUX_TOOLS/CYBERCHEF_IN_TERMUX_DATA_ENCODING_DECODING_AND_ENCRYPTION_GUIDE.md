CyberChef is a simple web‑based tool that lets you work with different types of data. It provides many operations for encoding, decoding, encryption, hashing, compression, and data conversion. You can run CyberChef locally in Termux and access it through your browser. It is useful for exploring and understanding different data formats.

---

🔧 What You Can Do with CyberChef

· Encode and decode Base64 data
· Convert data between text, hexadecimal, and binary formats
· Generate different types of hashes
· Encrypt and decrypt supported data
· Decode and process URLs
· Compress and decompress data
· Use regular expressions to find and extract data
· Analyze and transform data using multiple operations

---

📦 Install CyberChef in Termux

Below are the simple commands to download and extract CyberChef in Termux. Copy and run each command one by one.

1. Update Termux packages

```bash
pkg update && pkg upgrade -y
```

2. Install the required packages

```bash
pkg install wget unzip python -y
```

3. Create a CyberChef directory

```bash
mkdir cyberchef
```

4. Go to the CyberChef directory

```bash
cd cyberchef
```

5. Download CyberChef

```bash
wget https://github.com/gchq/CyberChef/releases/download/v11.4.0/CyberChef_49d1a5634a67a3b806c6db0fdca7dcecb41a776c.zip
```

6. Extract the CyberChef ZIP file

```bash
unzip CyberChef_49d1a5634a67a3b806c6db0fdca7dcecb41a776c.zip
```

CyberChef is now downloaded and extracted.

---

🚀 Usage Commands

Start the local web server

```bash
cd cyberchef
python -m http.server 8080
```

The terminal will show a message similar to:

```
Serving HTTP on :: port 8080 (http://[::]:8080/) ...
```

Open CyberChef in your browser

Open your Android browser and visit:

```
http://127.0.0.1:8080
```

A directory listing page will appear showing the CyberChef files and folders. Look for CyberChef_v11.4.0.html and tap on it. CyberChef will now open in your browser.

---

📖 CyberChef Use Guide

1. Open CyberChef in your browser using http://127.0.0.1:8080
2. Select an operation from the Operations section
3. Use the Search box to quickly find an operation
4. Enter your text or data in the Input section
5. The processed result will appear in the Output section

Common Operations

| Operation   | Purpose                                    |
| ----------- | ------------------------------------------ |
| To Base64   | Encode text into Base64                    |
| From Base64 | Decode Base64 data                         |
| To Hex      | Convert data into hexadecimal              |
| From Hex    | Convert hexadecimal data back to text      |
| URL Decode  | Decode URL-encoded data                    |
| Hashing     | Generate hashes (MD5, SHA, etc.)           |
| Regular     | expression Search or extract matching data |


Recipes

· Add multiple operations to the Recipe section to process data step by step
· Use Clear recipe to remove all selected operations
· Click BAKE! to run the selected recipe
· Enable Auto Bake to process the data automatically

Example Recipe

```
To Base64 → To Hex
```

This will first convert the input to Base64 and then convert the result to hexadecimal.

Stop the Server

To stop the CyberChef local server, return to the terminal and press:

```
CTRL + C
```

---

📋 End Note

CyberChef is a simple and useful tool for working with different types of data. It offers many operations for encoding, decoding, hashing, converting, and analyzing data. It is easy to use and provides multiple useful options in one place.

----
[^1]

[^1]: Part of KDCN47K V1.0.0 – Foundation Phase
	Maintainer: KENNEDY KITANGA (KINGMAN KE)

----
