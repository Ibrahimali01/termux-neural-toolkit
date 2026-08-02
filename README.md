# 🔮 Neural Toolkit v3.0

## The Ultimate Termux Multi-Tool for Everyone

<div align="center">

![Version](https://img.shields.io/badge/Version-3.0-brightgreen)
![License](https://img.shields.io/badge/License-MIT-blue)
![Platform](https://img.shields.io/badge/Platform-Android/Termux-orange)
![Language](https://img.shields.io/badge/Language-Bash/Python-yellow)

**One Tool. Sixteen Features. Infinite Possibilities.**

</div>

---

## 📋 Table of Contents

- [Features](#features)
- [Quick Installation](#quick-installation)
- [Manual Installation](#manual-installation)
- [Usage Guide](#usage-guide)
- [Tool Details](#tool-details)
- [Screenshots](#screenshots)
- [Contributing](#contributing)
- [License](#license)

---

## ✨ Features

Neural Toolkit is a powerful, all-in-one cybersecurity and automation toolkit designed specifically for **Termux on Android**. It brings professional-grade tools to your fingertips without requiring root access.

### 🎯 Key Highlights

| Feature | Description | Difficulty |
|---------|-------------|------------|
| 🕵️ OSINT Intelligence | Search usernames across 11+ platforms | Beginner |
| 🤖 AI Chat Assistant | Built-in AI chatbot (GPT-style) | Beginner |
| 🌐 Network Scanner | Port scanning & network discovery | Intermediate |
| 📱 Phone Intelligence | Phone number analysis & carrier info | Beginner |
| 🔑 Password Generator | Ultra-secure password generation | Beginner |
| 🔐 File Encryptor | AES-256 encryption/decryption | Intermediate |
| 🕸️ Web Scraper | Extract data from any website | Beginner |
| 📍 IP Tracker | Geo-locate any IP address | Beginner |
| 📧 Email Verifier | Validate emails & check MX records | Beginner |
| 🔍 Anonymous Search | Privacy-focused web search | Beginner |
| 📡 WiFi Analyzer | Network speed & DNS analysis | Intermediate |
| 🎭 Social Media Checker | Check profiles across 15 platforms | Beginner |
| 💾 Data Backup | Automatic backup & archiving | Beginner |
| 🐍 Python Runner | Execute Python scripts directly | Intermediate |
| 📊 System Monitor | Full device information panel | Beginner |
| 🛠️ Quick Commands | Essential one-liner utilities | Beginner |

---

## 🚀 Quick Installation

### One-Line Install (Recommended)

```bash
# Method 1: Direct clone & install
pkg install git -y && git clone https://github.com/neural-toolkit/termux-neural-toolkit.git && cd termux-neural-toolkit && bash setup.sh

# Method 2: One-liner
curl -sSL https://raw.githubusercontent.com/neural-toolkit/termux-neural-toolkit/main/setup.sh | bash
```

### Verify Installation

```bash
neuraltk --version
# Output: Neural Toolkit v3.0
```

---

## 📦 Manual Installation

### Step-by-Step

```bash
# 1. Open Termux
# 2. Update packages
pkg update && pkg upgrade -y

# 3. Install dependencies
pkg install python python-pip curl wget nmap dig openssl -y

# 4. Install Python libraries
pip install requests beautifulsoup4 phonenumbers colorama

# 5. Clone the repository
git clone https://github.com/neural-toolkit/termux-neural-toolkit.git

# 6. Navigate to directory
cd termux-neural-toolkit

# 7. Make executable
chmod +x neural_toolkit.sh setup.sh

# 8. Run the setup
bash setup.sh

# 9. Launch!
neuraltk
```

### Dependencies

| Package | Purpose | Required |
|---------|---------|----------|
| python | Core runtime | ✅ Yes |
| python-pip | Package manager | ✅ Yes |
| curl | HTTP requests | ✅ Yes |
| wget | File downloads | ✅ Yes |
| nmap | Network scanning | ✅ Recommended |
| dig | DNS queries | ✅ Recommended |
| openssl | Encryption | ✅ Recommended |
| requests | HTTP library | ✅ Yes |
| beautifulsoup4 | HTML parsing | ✅ Yes |
| phonenumbers | Phone analysis | ✅ Yes |
| colorama | Terminal colors | ✅ Yes |

---

## 🎮 Usage Guide

### Starting the Toolkit

```bash
# Using alias (after setup)
neuraltk

# Or directly
bash ~/neural-toolkit/neural_toolkit.sh
```

### Navigation

- Use numbers `01-16` to select tools
- Type `00` or `0` to exit
- Follow on-screen prompts for each tool
- Press `Enter` to return to main menu

---

## 🔧 Tool Details

### 1. OSINT Intelligence (Tool 01)

Search for usernames across multiple social media platforms simultaneously. Also includes email analysis, domain information lookup, and breach detection.

```
Example: Search username "john_doe"
→ Checks: Facebook, Twitter, Instagram, GitHub, YouTube, 
  Reddit, TikTok, Pinterest, Tumblr, Medium, Steam, Twitch
```

### 2. AI Chat Assistant (Tool 02)

A lightweight AI assistant that runs directly in your terminal. Helps with Linux commands, Python programming, Termux troubleshooting, and more.

### 3. Network Scanner (Tool 03)

Professional network scanning capabilities including quick port scanning, ARP discovery, and full Nmap scans.

```
Example: Scan target 192.168.1.1
→ Scans: Ports 21, 22, 23, 25, 53, 80, 110, 143, 
  443, 445, 993, 995, 3306, 3389, 5432, 8080, 8443
```

### 4. Phone Intelligence (Tool 04)

Extract detailed information from phone numbers including carrier, country, location, timezone, and number type using the Google libphonenumber library.

### 5. Password Generator (Tool 05)

Generate cryptographically secure passwords using `/dev/urandom` entropy source. Multiple modes: Strong, Ultra Strong, Memorable, and Batch generation.

```
Example Output:
┌─────────────────────────────────────────────┐
│  Your Generated Password:                   │
│                                             │
│  K7#mP9$xL2@nQ4!wR6&zT8                     │
│                                             │
└─────────────────────────────────────────────┘
```

### 6. File Encryptor (Tool 06)

Encrypt and decrypt files using AES-256-CBC with PBKDF2 key derivation. Military-grade encryption for your sensitive files.

```bash
# Encryption
openssl enc -aes-256-cbc -salt -pbkdf2 -in file.txt -out file.txt.enc -k "password"

# Decryption  
openssl enc -aes-256-cbc -d -pbkdf2 -in file.txt.enc -out file.txt -k "password"
```

### 7. Web Scraper (Tool 07)

Extract website data including titles, links, meta information, and structured content from any URL.

### 8. IP Tracker (Tool 08)

Geo-locate IP addresses with city, region, country, ISP, timezone, and coordinates. Includes Google Maps integration.

### 9. Email Verifier (Tool 09)

Comprehensive email validation including format checking, disposable email detection, and MX record verification.

### 10. Anonymous Search (Tool 10)

Privacy-focused search using DuckDuckGo HTML interface. No tracking, no cookies, no ads.

### 11. WiFi Analyzer (Tool 11)

Network speed testing, DNS analysis, and connection monitoring tools.

### 12. Social Media Checker (Tool 12)

Check username availability across 15 social media platforms simultaneously.

### 13. Data Backup (Tool 13)

Automated backup creation, archive management, and restore functionality.

### 14. Python Runner (Tool 14)

Quick Python script execution directly from the toolkit interface.

### 15. System Monitor (Tool 15)

Comprehensive device information including hardware specs, storage, memory, processes, and uptime.

### 16. Quick Commands (Tool 16)

Essential one-liner commands for common tasks like checking IP, disk usage, and process management.

---

## 📱 Screenshots

### Main Menu

```
    ╔══════════════════════════════════════════════════════════════════╗
    ║   ║  ███╗   ██╗███████╗██╗  ██╗██╗   ██╗███████╗              ║
    ║   ║  ████╗  ██║██╔════╝╚██╗██╔╝██║   ██║██╔════╝              ║
    ║   ║  ██╔██╗ ██║█████╗   ╚███╔╝ ██║   ██║███████╗              ║
    ║   ║  ██║╚██╗██║██╔══╝   ██╔██╗ ██║   ██║╚════██║              ║
    ║   ║  ██║ ╚████║███████╗██╔╝ ██╗╚██████╔╝███████║              ║
    ║   ║  ╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝              ║
    ║                                                                ║
    ║   ◆ The Ultimate Termux Multi-Tool for Everyone ◆             ║
    ╚══════════════════════════════════════════════════════════════════╝

   [01] 🕵️  OSINT Intelligence - Gather Public Info
   [02] 🤖 AI Chat Assistant - ChatGPT Style
   [03] 🌐 Network Scanner - Scan IP & Ports
   [04] 📱 Phone Intelligence - Phone Info Lookup
   [05] 🔑 Password Generator - Ultra Secure
   [06] 🔐 File Encryptor - Encrypt/Decrypt Files
   [07] 🕸️  Web Scraper - Extract Website Data
   [08] 📍 IP Tracker - Locate Any IP Address
   ...
```

---

## ⚡ Performance

| Metric | Value |
|--------|-------|
| Startup Time | < 1 second |
| Memory Usage | ~5 MB |
| Disk Space | ~2 MB |
| Python Dependencies | 4 packages |
| Root Required | ❌ No |
| Internet Required | Partially (for online tools) |

---

## 🔒 Security & Ethics

> **⚠️ IMPORTANT NOTICE:** This tool is designed for **educational and ethical purposes only**. Users must:
> - Only scan networks you own or have permission to test
> - Respect privacy and data protection laws
> - Use OSINT techniques legally and ethically
> - Never use this tool for illegal activities

---

## 🤝 Contributing

Contributions are welcome! Please:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License. See the LICENSE file for details.

---

## 🌟 Star History

If this tool helped you, please give it a star! ⭐

---

## 📞 Support & Community

- **GitHub Issues**: [Report bugs or request features](https://github.com/neural-toolkit/termux-neural-toolkit/issues)
- **Documentation**: [Full docs](https://github.com/neural-toolkit/termux-neural-toolkit/wiki)

---

## 🎯 Roadmap

- [ ] v3.1: Add Tor integration for anonymous browsing
- [ ] v3.2: Database of common vulnerabilities (CVE lookup)
- [ ] v3.3: Automated report generation (PDF export)
- [ ] v3.4: Plugin system for community tools
- [ ] v3.5: Dark mode and custom themes
- [ ] v4.0: Full GUI with Android WebView

---

<div align="center">

**Made with ❤️ for the Termux Community**

**v3.0 | 2026**

</div>
