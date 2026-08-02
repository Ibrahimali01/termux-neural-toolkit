#!/bin/bash
# Neural Toolkit v3.0 - One Line Installer
# Usage: bash <(curl -sS https://raw.githubusercontent.com/neural-toolkit/termux-neural-toolkit/main/one_line_install.sh)

clear
echo ""
echo -e "\033[0;36m╔══════════════════════════════════════════════════════╗\033[0m"
echo -e "\033[0;36m║     Neural Toolkit v3.0 - Quick Install              ║\033[0m"
echo -e "\033[0;36m╚══════════════════════════════════════════════════════╝\033[0m"
echo ""
echo -e "\033[0;32m[+] Starting installation...\033[0m"

# Update
pkg update -y &>/dev/null

# Install
pkg install python curl wget nmap -y &>/dev/null
pip install requests beautifulsoup4 phonenumbers &>/dev/null

# Clone
cd ~
git clone https://github.com/neural-toolkit/termux-neural-toolkit.git 2>/dev/null || true
cd termux-neural-toolkit 2>/dev/null
chmod +x *.sh

# Alias
echo 'alias neuraltk="bash ~/termux-neural-toolkit/neural_toolkit.sh"' >> ~/.bashrc

echo ""
echo -e "\033[0;32m[✓] Installation complete!\033[0m"
echo -e "\033[0;33m[~] Run: neuraltk\033[0m"
echo ""
