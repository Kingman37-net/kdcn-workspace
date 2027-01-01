Subfinder is an excellent addition to your OSINT toolkit – and since you already have Go installed, the installation will be fast. 🎯

---

🚀 Step 1: Install Subfinder

```bash
cd ~/KDCN37K/Tools/OSINT

# 1. Install Go (if not already installed)
pkg install golang -y

# 2. Install Subfinder
go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest

# 3. Add Go bin to PATH (if not already)
echo 'export PATH=$PATH:$HOME/go/bin' >> ~/.zshrc
source ~/.zshrc

# 4. Verify installation
subfinder -version
```

---

🧪 Step 2: Test Subfinder

```bash
# Basic scan on a test domain
subfinder -d example.com

# Save results to a file
subfinder -d example.com -o ~/KDCN37K/Reports/subfinder_$(date +%Y%m%d).txt

# List all available data sources
subfinder -ls
```

---

📂 Step 3: Add to kdcn Menu (CyberLab or OSINT Submenu)

Open your kdcn script:

```bash
nano ~/KDCN37K/Core/kdcn
```

Find the show_cyberlab() function and add a new option:

```bash
echo " 6) Subfinder (Subdomain Discovery)"
```

Add the case block:

```bash
6)
    echo "🔍 Subfinder Subdomain Discovery"
    read -p "Enter domain (e.g., example.com): " domain
    echo "Scanning $domain..."
    subfinder -d "$domain" -o ~/KDCN37K/Reports/subfinder_$(date +%Y%m%d_%H%M%S).txt
    echo "✅ Results saved to ~/KDCN37K/Reports/subfinder_*.txt"
    read -p "Press Enter to continue..."
    ;;
```

(Make sure to update the menu header to show the new option).

---

🧠 Step 4: Create a Convenient Alias (Optional)

Add this to your .zshrc:

```bash
echo 'alias subfinder-scan="subfinder -d $1 -o ~/KDCN37K/Reports/subfinder_\$(date +%Y%m%d).txt"' >> ~/.zshrc
source ~/.zshrc
```

Now you can run:

```bash
subfinder-scan example.com
```

---

📤 Step 5: Commit to GitHub

```bash
cd ~/KDCN37K
git add Tools/OSINT/Subfinder/
git add Core/kdcn
git commit -m "🔍 Added Subfinder – subdomain discovery tool with kdcn menu integration"
git push
```

---

✅ Step 6: Verify

```bash
# Check version
subfinder -version

# List sources
subfinder -ls

# Quick scan (passive)
subfinder -d example.com
```

---

📌 Summary

Tool Location Integration
Subfinder ~/KDCN37K/Tools/OSINT/Subfinder/ Added to CyberLab menu (option 6)
Outputs ~/KDCN37K/Reports/subfinder_*.txt Auto‑saved with timestamp

---

🔍 Example Output

```
domain.com
  - sub1.domain.com
  - sub2.domain.com
  - mail.domain.com
  - api.domain.com
```

---

You now have a fast, passive subdomain discovery tool in your KDCN37K OSINT toolkit. What's next – integrating it into your CyberLab workflow, or moving to another tool? 🔥👑