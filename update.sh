#!/bin/bash
# Neural Toolkit - Auto Update Script

echo -e "\033[0;36m[*] Checking for updates...\033[0m"

cd ~/termux-neural-toolkit 2>/dev/null

if [ -d ".git" ]; then
    git pull origin main 2>/dev/null
    if [ $? -eq 0 ]; then
        echo -e "\033[0;32m[✓] Updated to latest version!\033[0m"
        chmod +x *.sh
    else
        echo -e "\033[0;33m[~] Already up to date.\033[0m"
    fi
else
    echo -e "\033[0;31m[!] Not installed via git. Please reinstall.\033[0m"
fi
