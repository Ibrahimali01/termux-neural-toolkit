# 🚀 Neural Toolkit v3.0 - دليل التشغيل السريع

## بعد ما يخلص التثبيت - إيه اللي تكتبه؟

---

## 📋 الخطوة 1: بعد ما يخلص التثبيت

```
أول حاجة هيتم عرض رسالة:
"Installation Complete!"

بعدها هيسألك: "Launch now? (y/n):"
اكتب: y
واضغط Enter
```

---

## 📋 الخطوة 2: لو الأداة اتقفلت وعايز تفتحها تاني

```bash
# الطريقة الأولى (لو عملت setup)
neuraltk

# الطريقة الثانية (لو الأlias مش شغال)
bash ~/termux-neural-toolkit/neural_toolkit.sh

# الطريقة الثالثة (مباشرة)
bash ~/neural-toolkit/neural_toolkit.sh
```

---

## 📋 الخطوة 3: التنقل في القوائم

```
- اكتب الرقم اللي قدام الأداة عشان تختارها
- مثلاً: اكتب 01 عشان تفتح OSINT
- اكتب 00 عشان تخرج
- بعد ما تخلص من أداة، اضغط Enter عشان ترجع للقائمة
```

---

## 🔍 أمثلة عملية لكل أداة

### مثال 1: البحث عن اسم مستخدم

```
اكتب: 01
اكتب: 1
اكتب: your_username_here
اضغط Enter و استنى النتائج
```

### مثال 2: تحليل رقم هاتف

```
اكتب: 04
اكتب: +201012345678 (مع كود الدولة)
اضغط Enter و هتلاقي كل المعلومات
```

### مثال 3: توليد كلمة سر

```
اكتب: 05
اكتب: 24 (الطول اللي عايزه)
اكتب: 1 (نوع Strong)
هتلاقي كلمة السر هتظهر قدامك
```

### مثال 4: تتبع IP

```
اكتب: 08
اتركه فاضي واضغط Enter (هيجيب IP بتاعك)
أو اكتب: 8.8.8.8 (أي IP عايز تتعرف عليه)
```

### مثال 5: فحص التسريبات

```
اكتب: 01
اكتب: 4
اكتب: your-email@gmail.com
هيعرفك لو إيميلك اتسرب أو لأ
```

### مثال 6: تشفير ملف

```
اكتب: 06
اكتب: 1
اكتب: مسار الملف (مثال: /sdcard/Download/secret.txt)
اكتب: كلمة السر (مش هتظهر على الشاشة - ده طبيعي)
```

---

## ⌨️ اختصارات مهمة في Termux

| الاختصار | الوظيفة |
|----------|---------|
| `Ctrl + C` | إيقاف أي أمر شغال |
| `Ctrl + L` | مسح الشاشة |
| `Ctrl + D` | خروج (Exit) |
| `Ctrl + A` | أول السطر |
| `Ctrl + E` | آخر السطر |
| `Tab` | إكمال تلقائي |
| `ESC` | إيقاف/إلغاء |

---

## 🔄 التحديث والحذف

```bash
# تحديث الأداة
bash ~/termux-neural-toolkit/update.sh

# حذف الأداة نهائياً
bash ~/termux-neural-toolkit/uninstall.sh
```

---

## 💡 نصائح مهمة

### 1. لو ظهرت مشكلة "pkg: command not found"
```
ده معناه إنك مش في Termux أصلاً
افتح تطبيق Termux من الهاتف
```

### 2. لو الأداة بطيئة
```
- تأكد من اتصال الإنترنت
- بعض الأدوات محتاجة إنترنت (OSINT, IP Tracker, etc.)
- الأدوات Offline: Password, Encrypt, Python Runner, System Monitor
```

### 3. لو عايز تحفظ الأداة في مكان سهل
```bash
# أضف اختصار في الشاشة الرئيسية
echo 'alias nt="bash ~/termux-neural-toolkit/neural_toolkit.sh"' >> ~/.bashrc
source ~/.bashrc

# دلوقتي تقدر تكتب: nt
```

### 4. لو عايز تضيف الأداة كاختصار على الشاشة الرئيسية
```bash
# انشئ ملف على سطح المكتب
cat > ~/../shared/NeuralToolkit.sh << 'EOF'
#!/bin/bash
cd /data/data/com.termux/files/home/termux-neural-toolkit
bash neural_toolkit.sh
EOF
chmod +x ~/../shared/NeuralToolkit.sh
```

---

## 🎯 أفضل ترتيب لاستخدام الأدوات

### للمبتدئين:
```
1️⃣ أبدأ بـ: System Monitor (15) - عشان تعرف جهازك
2️⃣ بعدين: Password Generator (05) - عشان تحمي حساباتك
3️⃣ بعدين: Email Verifier (09) - عشان تتعلم
4️⃣ بعدين: IP Tracker (08) - عشان تعرف مكانك
5️⃣ بعدين: Social Media Checker (12) - عشان تتعرف على وجودك
```

### للمتقدمين:
```
1️⃣ OSINT (01) - جمع معلومات
2️⃣ Network Scanner (03) - فحص الشبكات
3️⃣ Phone Intelligence (04) - تحليل الأرقام
4️⃣ Web Scraper (07) - استخراج بيانات
5️⃣ File Encryptor (06) - حماية الملفات
```

---

## 📱 إعداد Termux للحصول على أفضل تجربة

### 1. حمّل Termux من F-Droid (مهم جداً!)
```
⚠️ نسخة Google Play قديمة ومتوقفة منذ 2020!
✅ اذهب لـ: https://f-droid.org/packages/com.termux/
✅ حمّل APK وثبته
```

### 2. اسمح بالوصول للتخزين
```bash
# داخل Termux اكتب:
termux-setup-storage

# وافق على الصلاحيات من الـ popup
```

### 3. ثبّت Termux:API (اختياري لكن مفيد)
```bash
# حمّل من F-Droid:
# - Termux:API
# - Termux:Widget
# - Termux:Boot
```

### 4. إعدادات المظهر المقترحة
```
⚙️ Settings في Termux:
├── Colors: Black background, Green text
├── Font: Fira Code Nerd Font (حمّلها من internet)
├── Font Size: 14
├── Cursor Blink: On
└── Bell: Vibrate
```

---

## 🌐 روابط مفيدة

```
Termux Wiki:          https://wiki.termux.com
Termux Forum:         https://termux.com/forum.html
F-Droid Termux:       https://f-droid.org/packages/com.termux/
GitHub Termux:        https://github.com/termux
```

---

## ⚡ أمر واحد ينسخ كل حاجة

```bash
# الصق ده في Termux وهيعمل كل حاجة:
pkg update -y && pkg upgrade -y && pkg install git python python-pip curl wget nmap -y && pip install requests beautifulsoup4 phonenumbers colorama && git clone https://github.com/username/termux-neural-toolkit.git && cd termux-neural-toolkit && bash setup.sh && neuraltk
```

---

<div align="center">

## Happy Hacking! 🔮

**Neural Toolkit v3.0 - The Ultimate Termux Experience**

</div>
