#!/bin/bash
# Neural Toolkit - Uninstall Script

clear
echo -e "\033[0;31m"
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║         Neural Toolkit - Uninstall                          ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo -e "\033[0m"

echo -n "Are you sure? (y/n): "
read confirm

if [ "$confirm" = "y" ]; then
    rm -rf ~/termux-neural-toolkit
    rm -rf ~/neural-toolkit
    
    # Remove alias from bashrc
    sed -i '/alias neuraltk=/d' ~/.bashrc 2>/dev/null
    
    echo -e "\033[0;32m[✓] Neural Toolkit removed successfully.\033[0m"
else
    echo -e "\033[0;33m[~] Uninstall cancelled.\033[0m"
fi
