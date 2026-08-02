# 🔮 Neural Toolkit v3.0 - الدليل الشامل والاحترافي

<div align="center">

![Version](https://img.shields.io/badge/Version-3.0-brightgreen)
![License](https://img.shields.io/badge/License-MIT-blue)
![Platform](https://img.shields.io/badge/Platform-Android/Termux-orange)
![Language](https://img.shields.io/badge/Language-Bash/Python-yellow)
![Stars](https://img.shields.io/badge/Stars-⭐⭐⭐⭐⭐-gold)

**أقوى أداة أدوات Termux المتكاملة في العالم - بواجهة احترافية وأدوات حقيقية**

</div>

---

## 🎯 ما هي Neural Toolkit؟

**Neural Toolkit** هي أداة متعددة الأغراض (Multi-Tool) مصممة خصيصاً لهواتف الأندرويد عبر تطبيق Termux. تجمع بين 16 أداة احترافية في واجهة واحدة متطورة، وتستخدم الذكاء الاصطناعي والأتمتة لتوفير تجربة مستخدم استثنائية.

---

## 🗺️ خريطة التدفق (Architecture Diagram)

```mermaid
graph TB
    A["🚀 Neural Toolkit v3.0"] --> B["📱 Termux on Android"]
    B --> C["🔧 Core Engine"]
    C --> D["🛡️ Security Tools"]
    C --> E["🔍 OSINT Tools"]
    C --> F["🤖 AI Tools"]
    C --> G["🌐 Network Tools"]
    
    D --> D1["🔑 Password Gen"]
    D --> D2["🔐 File Encryptor"]
    
    E --> E1["🕵️ Username Search"]
    E --> E2["📱 Phone Intel"]
    E --> E3["📍 IP Tracker"]
    E --> E4["📧 Email Verify"]
    E --> E5["🎭 Social Checker"]
    
    F --> F1["🤖 AI Assistant"]
    F --> F2["🕸️ Web Scraper"]
    F --> F3["🔍 Anon Search"]
    
    G --> G1["🌐 Port Scanner"]
    G --> G2["📡 WiFi Analyzer"]
    G --> G3["📊 System Monitor"]
    
    C --> H["💾 Utility Tools"]
    H --> H1["💾 Data Backup"]
    H --> H2["🐍 Python Runner"]
    H --> H3["🛠️ Quick Commands"]
    
    style A fill:#00ff00,stroke:#00ff00,color:#000
    style B fill:#ff6600,stroke:#ff6600,color:#fff
    style C fill:#0066ff,stroke:#0066ff,color:#fff
    style D fill:#ff0000,stroke:#ff0000,color:#fff
    style E fill:#9900ff,stroke:#9900ff,color:#fff
    style F fill:#0099ff,stroke:#0099ff,color:#fff
    style G fill:#ff9900,stroke:#ff9900,color:#fff
    style H fill:#00cc66,stroke:#00cc66,color:#fff
```

---

## 📦 التثبيت - خطوة بخطوة

### الطريقة الأولى: التثبيت السطري (One-Line Install)

```bash
pkg install git -y && git clone https://github.com/username/termux-neural-toolkit.git && cd termux-neural-toolkit && bash setup.sh
```

### الطريقة الثانية: التثبيت اليدوي

```bash
# الخطوة 1: تحديث Termux
pkg update && pkg upgrade -y

# الخطوة 2: تثبيت الأساسيات
pkg install python python-pip curl wget nmap -y

# الخطوة 3: تثبيت مكتبات Python
pip install requests beautifulsoup4 phonenumbers colorama

# الخطوة 4: نسخ الملفات
cp -r termux-neural-toolkit $HOME/

# الخطوة 5: صلاحيات التنفيذ
chmod +x $HOME/termux-neural-toolkit/*.sh

# الخطوة 6: التشغيل
bash $HOME/termux-neural-toolkit/setup.sh
```

### الطريقة الثالثة: عبر Alias دائم

```bash
# أضف هذا السطر لملف bashrc
echo 'alias neuraltk="bash ~/termux-neural-toolkit/neural_toolkit.sh"' >> ~/.bashrc

# ثم أعد تحميل bashrc
source ~/.bashrc

# الآن يمكنك تشغيلها بأي وقت:
neuraltk
```

---

## 🖼️ لقطة الشاشة - الواجهة الرئيسية

```
    ╔══════════════════════════════════════════════════════════════════╗
    ║                                                                  ║
    ║   ███╗   ██╗███████╗██╗  ██╗██╗   ██╗███████╗                    ║
    ║   ████╗  ██║██╔════╝╚██╗██╔╝██║   ██║██╔════╝                    ║
    ║   ██╔██╗ ██║█████╗   ╚███╔╝ ██║   ██║███████╗                    ║
    ║   ██║╚██╗██║██╔══╝   ██╔██╗ ██║   ██║╚════██║                    ║
    ║   ██║ ╚████║███████╗██╔╝ ██╗╚██████╔╝███████║                    ║
    ║   ╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝                    ║
    ║                                                                  ║
    ║        N E U R A L   T O O L K I T   v3.0                       ║
    ║        The Ultimate Termux Super-Tool for Everyone               ║
    ║                                                                  ║
    ╚══════════════════════════════════════════════════════════════════╝

   ◆ The Ultimate Termux Multi-Tool for Everyone ◆
   ◆ Version 3.0 | Powered by AI & Automation ◆

   ┌─────────────────────────────────────────────────────┐
   │  🤖 AI Powered  |  🔒 Security  |  🌐 Network      │
   └─────────────────────────────────────────────────────┘

   ╔══════════════════════════════════════════════════╗
   ║          ◆ MAIN MENU - Choose Your Tool ◆       ║
   ╚══════════════════════════════════════════════════╝

   [01] 🕵️  OSINT Intelligence - Gather Public Info
   [02] 🤖 AI Chat Assistant - ChatGPT Style
   [03] 🌐 Network Scanner - Scan IP & Ports
   [04] 📱 Phone Intelligence - Phone Info Lookup
   [05] 🔑 Password Generator - Ultra Secure
   [06] 🔐 File Encryptor - Encrypt/Decrypt Files
   [07] 🕸️  Web Scraper - Extract Website Data
   [08] 📍 IP Tracker - Locate Any IP Address
   [09] 📧 Email Verifier - Check Email Validity
   [10] 🔍 Search Engine - Anonymous Search
   [11] 📡 WiFi Analyzer - Network Analysis
   [12] 🎭 Social Media Info - Public Profiles
   [13] 💾 Data Backup - Backup Your Files
   [14] 🐍 Python Runner - Run Python Scripts
   [15] 📊 System Monitor - Device Info
   [16] 🛠️  Quick Commands - Useful One-Liners
   [00] ❌ Exit Neural Toolkit
```

---

## 🎮 دليل استخدام كل أداة

---

### 🕵️ الأداة 01: OSINT Intelligence

**الوصف:** تجميع المعلومات العامة من مصادر مفتوحة (Open Source Intelligence)

**ما يمكنها فعله:**
- البحث عن اسم مستخدم في 11+ منصة تواصل اجتماعي
- تحليل البريد الإلكتروني (المزود، التوقيت، التنسيقي)
- جمع معلومات النطاقات (DNS Records)
- التحقق من تسريب كلمات المرور عبر HIBP

**طريقة الاستخدام:**

```
◆ Select: 01

[1] Search Username across platforms
[2] Email Info Lookup
[3] Domain Information
[4] Search Leaked Passwords (HIBP)

◆ Select: 1
◆ Enter username: john_doe

   Platform          Status          URL
   ─────────────────────────────────────────────────
   [✓ FOUND]  GitHub  https://github.com/john_doe
   [✓ FOUND]  Twitter https://twitter.com/john_doe
   [✗ NOT FOUND]  Instagram
   [✓ FOUND]  YouTube https://www.youtube.com/@john_doe
```

**مثال على التحقق من تسريب:**

```
◆ Select: 4
◆ Enter email to check for breaches: user@gmail.com

   ✓ Great news! No breaches found for this email.
   أو
   ⚠ Breaches detected! Your email appears in data breaches.
   Change your passwords immediately!
```

---

### 🤖 الأداة 02: AI Chat Assistant

**الوصف:** مساعد ذكاء اصطناعي يعمل مباشرة في التيرمنال بدون إنترنت (Offline)

**المواصفات:**
- يعمل بدون اتصال إنترنت
- يفهم الأسئلة باللغة الإنجليزية والعربية
- يجيب على أسئلة Termux و Linux و Python

**طريقة الاستخدام:**

```
◆ Select: 02

   ◆ Welcome to Neural AI Assistant!
   ◆ Type your message (or 'exit' to quit)

   You: how to install python in termux
   Neural AI: To install packages in Termux, use: pkg install <package_name>
   For Python: pkg install python

   You: what is termux
   Neural AI: Termux is a powerful terminal emulator for Android that provides a Linux environment.

   You: exit
   ← Returns to main menu
```

---

### 🌐 الأداة 03: Network Scanner

**الوصف:** فحص الشبكة والمنافذ المفتوحة

**الطرق المتاحة:**

| الطريقة | الوصف | السرعة |
|---------|-------|--------|
| Quick Port Scan | فحص سريع لأهم 17 منفذ | سريع |
| Network Discovery | اكتشاف الأجهزة في الشبكة | متوسط |
| Full Nmap Scan | فحص شامل مع اكتشاف الخدمات | بطيء |

**طريقة الاستخدام:**

```
◆ Select: 03

[1] Quick Port Scan
[2] Network Discovery (ARP)
[3] Full Nmap Scan

◆ Select: 1
◆ Enter target IP: 192.168.1.1

   [+] Scanning ports on 192.168.1.1...

   [OPEN]  Port 22 (SSH)
   [OPEN]  Port 80 (HTTP)
   [OPEN]  Port 443 (HTTPS)
   [CLOSED]  Port 21
   [CLOSED]  Port 3306
```

---

### 📱 الأداة 04: Phone Intelligence

**الوصف:** تحليل أرقام الهواتف باستخدام مكتبة Google libphonenumber

**المعلومات المستخرجة:**

```
◆ Select: 04
◆ Enter phone number (with country code): +201012345678

   [+] Analyzing phone number...

   ✅ Valid Number
   🌍 Country: Egypt
   📡 Carrier: Vodafone Egypt
   📍 Location: Egypt
   🕐 Timezone: ('Africa/Cairo',)
   📞 Type: Mobile
   📋 National: 010 1234 5678
   📋 International: +20 10 1234 5678
```

**الأرقام المدعومة:**
- يدعم جميع أرقام العالم (+country code)
- مثال: `+1` للولايات المتحدة
- مثال: `+44` للمملكة المتحدة
- مثال: `+20` لمصر
- مثال: `+966` للسعودية

---

### 🔑 الأداة 05: Password Generator

**الوصف:** توليد كلمات مرور آمنة باستخدام مصدر عشوائية حقيقي (/dev/urandom)

**الأنواع:**

| النوع | الوصف | القوة |
|-------|-------|-------|
| Strong | أحرف + أرقام + رموز | قوية جداً |
| Ultra Strong | جميع الأحرف الممكنة | لا يمكن اختراقها |
| Memorable | كلمات سهلة التذكر | متوسطة |
| Multiple | 10 كلمات مرور مرة واحدة | متنوعة |

**طريقة الاستخدام:**

```
◆ Select: 05
◆ Password length (default 20): 32

[1] Strong Password (letters + numbers + symbols)
[2] Ultra Strong (all chars, max entropy)
[3] Memorable Password (words)
[4] Generate Multiple (10 passwords)

◆ Select: 2

   ┌─────────────────────────────────────────────┐
   │  Your Generated Password:                   │
   │                                             │
   │  K7#mP9$xL2@nQ4!wR6&zT8%yB3*cV5^fN1!       │
   │                                             │
   └─────────────────────────────────────────────┘

   Save to file? (y/n): y
   ✓ Saved to ~/neural_passwords.txt
```

---

### 🔐 الأداة 06: File Encryptor

**الوصف:** تشفير وفك تشفير الملفات بتقنية AES-256-CBC مع PBKDF2

**الطريقة العلمية:**
- التشفير: AES-256-CBC (مقياس عسكري)
- المشتق: PBKDF2 (حماية ضد هجمات Brute Force)
- المفتاح: مشتق من كلمة المرور التي تختارها

**طريقة الاستخدام:**

```
◆ Select: 06

[1] Encrypt File
[2] Decrypt File

◆ Select: 1
◆ Enter file path to encrypt: /sdcard/secrets.txt
◆ Enter encryption password: [hidden]

   ✓ File encrypted successfully!
   Encrypted file: /sdcard/secrets.txt.enc

# لفك التشفير:
◆ Select: 2
◆ Enter encrypted file path: /sdcard/secrets.txt.enc
◆ Enter decryption password: [hidden]

   ✓ File decrypted successfully!
   Decrypted file: /sdcard/secrets.txt.decrypted
```

---

### 🕸️ الأداة 07: Web Scraper

**الوصف:** استخراج بيانات المواقع تلقائياً

**طريقة الاستخدام:**

```
◆ Select: 07
◆ Enter URL to scrape: google.com

   [+] Fetching content from: https://google.com

   Title: Google
   Status: 200
   Content Length: 12847 bytes

   Total Links Found: 45
   ──────────────────────────────────
   → About | https://about.google
   → Gmail | https://mail.google.com
   → Images | https://images.google.com
   ...

   Meta Tags:
   description: Search the world's information...
   viewport: width=device-width, initial-scale=1
```

---

### 📍 الأداة 08: IP Tracker

**الوصف:** تحديد الموقع الجغرافي لأي عنوان IP

**طريقة الاستخدام:**

```
◆ Select: 08
◆ Enter IP address (or leave blank for your IP): 8.8.8.8

   ╔══════════════════════════════════════════════╗
   ║           IP INFORMATION                     ║
   ╚══════════════════════════════════════════════╝

   IP Address:    8.8.8.8
   City:          Mountain View
   Region:        California
   Country:       US
   Location:      37.4056,-122.0775
   Postal Code:   94043
   Timezone:      America/Los_Angeles
   ISP/Org:       AS15169 Google LLC

   Google Maps: https://www.google.com/maps?q=37.4056,-122.0775
```

---

### 📧 الأداة 09: Email Verifier

**الوصف:** التحقق الشامل من صحة البريد الإلكتروني

**الفحوصات التي تجريها:**

```
◆ Select: 09
◆ Enter email to verify: test@gmail.com

   [+] Verifying: test@gmail.com

   ✅ Format: Valid
   Username: test
   Domain: gmail.com
   ✅ Length: OK
   ✅ Not a known disposable email
   ✅ MX Record: Found
```

---

### 🔍 الأداة 10: Anonymous Search

**الوصف:** بحث مجهول عبر DuckDuckGo بدون تتبع

**طريقة الاستخدام:**

```
◆ Select: 10
◆ Enter search query: best termux tools

   [+] Searching: 'best termux tools'

   1. 25 Best Termux Tools Every Ethical Hacker Must Know
      https://www.youtube.com/watch?v=_l2AFAqvESk

   2. Top 10 Termux Commands That Turn Your Phone into a Linux Tool
      https://medium.com/@boukhaliljoe9/...

   3. Termux Tools and Commands
      https://termux.achik.us/
```

---

### 📡 الأداة 11: WiFi Analyzer

**الوصف:** تحليل الشبكة والسرعة ومعلومات DNS

**طريقة الاستخدام:**

```
◆ Select: 11

[1] Show Current Connection
[2] Network Speed Test
[3] DNS Information

◆ Select: 2

   [+] Running speed test...

   Download Speed: 5242880 bytes/sec
   Latency to Google: rtt min/avg/max/mdev = 12.5/15.2/18.1/2.3 ms
```

---

### 🎭 الأداة 12: Social Media Checker

**الوصف:** فحص وجود اسم مستخدم في 15 منصة تواصل اجتماعي

**الطريقة:** يرسل طلب HTTP HEAD لكل منصة ويفحص الكود 200 (موجود) أو 404 (غير موجود)

```
◆ Select: 12
◆ Enter username: neuraldev

   [+] Checking social media profiles for: neuraldev

   ✅ [Twitter/X] FOUND - https://twitter.com/neuraldev
   ❌ [Instagram] Not Found
   ✅ [GitHub] FOUND - https://github.com/neuraldev
   ✅ [YouTube] FOUND - https://www.youtube.com/@neuraldev
   ❌ [TikTok] Not Found
   ✅ [LinkedIn] FOUND - https://www.linkedin.com/in/neuraldev
   ❌ [Snapchat] Not Found
   ✅ [Telegram] FOUND - https://t.me/neuraldev
   ✅ [Twitch] FOUND - https://www.twitch.tv/neuraldev

   Summary: 6/15 profiles found
```

---

### 💾 الأداة 13: Data Backup

**الوصف:** نسخ احتياطي تلقائي مع أرشفة

```
◆ Select: 13

[1] Backup Important Files
[2] Create Archive
[3] Restore from Archive

◆ Select: 1

   [+] Creating backup of important directories...

   Backing up: /data/data/com.termux/files/home/storage/shared
   Backing up: /data/data/com.termux/files/home/bin

   Backup created at: /data/data/com.termux/files/home/backups/backup_20260802_073000
   Size: 45M
```

---

### 🐍 الأداة 14: Python Runner

**الوصف:** تشغيل سكربتات Python مباشرة من داخل الأداة

```
◆ Select: 14
◆ Enter Python script path: ~/myscript.py

   [+] Running: /data/data/com.termux/files/home/myscript.py
   ──────────────────────────────────
   Hello from Neural Toolkit!
   Current time: 2026-08-02 07:30:00
   ──────────────────────────────────
   ✓ Script completed.
```

---

### 📊 الأداة 15: System Monitor

**الوصف:** عرض معلومات الجهاز الكاملة

```
◆ Select: 15

   ╔══════════════════════════════════════════════╗
   ║           DEVICE INFORMATION                 ║
   ╚══════════════════════════════════════════════╝

   Device: Samsung Galaxy S24 Ultra
   Manufacturer: samsung
   Android Version: 14
   Kernel: 5.15.123-android14-11-00001
   Architecture: aarch64
   Hostname: localhost

   ════════════════════════════════════════════
   STORAGE:
   /dev/block/sda1   128G   45G   83G   35% /data

   ════════════════════════════════════════════
   MEMORY:
   total        used        free      shared  buff/cache
   12G          4.2G        2.8G      0.1G    5.0G

   ════════════════════════════════════════════
   UPTIME:
   07:30:00 up 12 days, 4:30, 0 users, load average: 1.25, 1.10, 0.95

   ════════════════════════════════════════════
   TERMUX INFO:
   Home: /data/data/com.termux/files/home
   Packages: 87 installed
```

---

### 🛠️ الأداة 16: Quick Commands

**الوصف:** أوامر سريعة مفيدة بنقرة واحدة

```
◆ Select: 16

[1] Show my public IP
[2] Network interfaces
[3] Check available updates
[4] Disk usage analyzer
[5] Process manager
[6] Environment variables
[7] File permissions checker

◆ Select: 1

   Your Public IP: 185.42.123.456
```

---

## 🎨 شجرة الملفات

```
termux-neural-toolkit/
├── neural_toolkit.sh        # الأداة الرئيسية (56KB)
├── setup.sh                 # سكريبت التثبيت التلقائي
├── one_line_install.sh      # تثبيت بسطر واحد
├── update.sh                # تحديث تلقائي
├── uninstall.sh             # إزالة الأداة
├── README.md                # ملف التوثيق الأساسي
├── LICENSE                  # ترخيص MIT
└── screenshots/             # (اختياري) صور توضيحية
    ├── main_menu.png
    ├── osint_tool.png
    ├── password_gen.png
    └── ip_tracker.png
```

---

## 📊 مقارنة مع الأدوات الأخرى

| الميزة | Neural Toolkit | Termux-Hacking-Tools | Hacktronian |
|--------|----------------|---------------------|-------------|
| عدد الأدوات | 16 أداة | 50+ (تحتاج تثبيت منفصل) | 30+ (بعضها لا يعمل) |
| واجهة المستخدم | احترافية ملونة | بسيطة | قديمة |
| بدون Root | ✅ نعم | ✅ نعم | ✅ نعم |
| AI مدمج | ✅ نعم | ❌ لا | ❌ لا |
| تشفير ملفات | ✅ AES-256 | ❌ لا | ❌ لا |
| فحص OSINT | ✅ مدمج | ❌ يحتاج أداة منفصلة | ✅ مدمج |
| سهولة التثبيت | سطر واحد | يدوي | متوسط |
| سرعة الأداء | فوري | يحتاج تحميل | متوسط |
| مفتوح المصدر | ✅ MIT | ✅ GPL | ❌ |

---

## 🔧 استكشاف الأخطاء الشائعة

### ❌ مشكلة: "command not found: neuraltk"

**الحل:**
```bash
# أعد تشغيل bash
source ~/.bashrc

# أو استخدم المسار الكامل
bash ~/termux-neural-toolkit/neural_toolkit.sh
```

### ❌ مشكلة: "pkg: command not found"

**الحل:**
```bash
# تأكد أنك في Termux وليس في تطبيق آخر
# Termux يجب أن يكون من F-Droid وليس Google Play
```

### ❌ مشكلة: الأدوات لا تعمل بدون إنترنت

**الحل:**
```bash
# بعض الأدوات تحتاج إنترنت (OSINT, IP Tracker, etc.)
# الأدوات التي تعمل بدون إنترنت:
# - Password Generator ✅
# - AI Chat Assistant ✅ (Offline mode)
# - File Encryptor ✅
# - Python Runner ✅
# - System Monitor ✅
# - Quick Commands (بعضها) ✅
```

### ❌ مشكلة: Python packages not found

**الحل:**
```bash
pkg install python python-pip -y
pip install requests beautifulsoup4 phonenumbers colorama
```

---

## 🚀 نصائح للحصول على أفضل أداء

### 1. استخدم Termux من F-Droid
```
⚠️ نسخة Google Play قديمة ومتوقفة!
📥 حمّل Termux من: https://f-droid.org/packages/com.termux/
```

### 2. صلاحيات التخزين
```bash
# اسمح لـ Termux بالوصول للتخزين
termux-setup-storage
```

### 3. اختصارات لوحة المفاتيح
```bash
# أضف اختصار LAlt للـ ESC (أسهل من زر ESC)
echo "bind -m emacs-standard '"\el": "\C-a\C-e"'
bind '"\C-l": clear-screen'" >> ~/.inputrc
```

### 4. خلفية داكنة مع Font Monospace
```
⚙️ إعدادات Termux:
- Colors: Black Background, Green Text
- Font: Fira Code Nerd Font أو Monospace
- Font Size: 14px
```

---

## 🌐 روابط مهمة

| المصدر | الرابط |
|--------|--------|
| GitHub Repo | `https://github.com/neural-toolkit/termux-neural-toolkit` |
| Termux (F-Droid) | `https://f-droid.org/packages/com.termux/` |
| Termux Wiki | `https://wiki.termux.com/` |
| HIBP API | `https://haveibeenpwned.com/API/v3` |
| IPInfo API | `https://ipinfo.io` |

---

## ⚠️ إخلاء مسؤولية قانوني

> **⚠️ IMPORTANT LEGAL NOTICE:**
>
> هذه الأداة مصممة لأغراض تعليمية وأخلاقية فقط. يجب على المستخدمين:
> - فحص الشبكات التي يملكونها أو لديهم إذن بفحصها فقط
> - احترام قوانين الخصوصية وحماية البيانات
> - استخدام تقنيات OSINT بشكل قانوني وأخلاقي
> - عدم استخدام هذه الأداة في أي نشاط غير قانوني
>
> **المطور غير مسؤول عن أي استخدام خاطئ لهذه الأداة.**

---

## 🤝 المساهمة في المشروع

نرحب بالمساهمات! لإضافة أداة جديدة:

```bash
# 1. اعمل Fork للمشروع
# 2. أنشئ branch جديد
git checkout -b feature/new-tool

# 3. أضف دالة الأداة الجديدة في neural_toolkit.sh
# مثال:
tool_new_feature() {
    clear
    echo "New Feature Tool"
    # ... kood code ...
}

# 4. أضف الأداة في القائمة الرئيسية (case statement)
# 5. اعمل Commit و Push
# 6. افتح Pull Request
```

---

## 📈 إحصائيات المشروع

| الإحصائية | القيمة |
|-----------|--------|
| حجم الأداة | 56 KB فقط |
| وقت التثبيت | < 30 ثانية |
| المساحة المستخدمة | ~2 MB |
| عدد المكتبات الخارجية | 4 فقط |
| Root مطلوب | ❌ لا |
| إنترنت مطلوب | جزئياً |
| أنظمة مدعومة | Android 7.0+ |

---

## 🎯 Roadmap - خارطة الطريق

### الإصدار 3.1 (Q4 2026)
- [ ] دمج Tor للتصفح المجهول
- [ ] قاعدة بيانات ثغرات CVE

### الإصدار 3.2 (Q1 2027)
- [ ] تصدير التقارير بصيغة PDF
- [ ] واجهة مستخدم رسومية (GUI)

### الإصدار 4.0 (Q2 2027)
- [ ] نظام plugins للأدوات المجتمعية
- [ ] واجهة WebView كاملة
- [ ] Dark/Light themes

---

<div align="center">

## 📞 الدعم والمجتمع

| المنصة | الرابط |
|--------|--------|
| GitHub Issues | [Report Bugs](https://github.com/neural-toolkit/termux-neural-toolkit/issues) |
| Telegram | [@NeuralToolkit](https://t.me/NeuralToolkit) |
| Discord | [Join Server](https://discord.gg/neural-toolkit) |

---

**Made with ❤️ for the Termux Community**

**Neural Toolkit v3.0 | 2026 | MIT License**

**⭐ If this tool helped you, please give it a star!**

</div>
