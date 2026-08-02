#!/bin/bash
# ╔══════════════════════════════════════════════════════════════════════════╗
# ║                                                                          ║
# ║   NEURAL TOOLKIT - AUTO INSTALLER                                       ║
# ║   One-command installation for Termux                                   ║
# ║                                                                          ║
# ╚══════════════════════════════════════════════════════════════════════════╝

clear

# ===== Color Variables =====
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
ORANGE='\033[38;5;208m'
NC='\033[0m'

# ===== Check if running in Termux =====
if [ ! -d "$HOME/termux-files" ] && [ -d "/data/data/com.termux" ]; then
    # Running in Termux
    TERMUX=true
elif [ -d "/data/data/com.termux" ]; then
    TERMUX=true
else
    # Might be testing on other system
    TERMUX=false
fi

echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════════════════════════╗"
echo "║                                                                  ║"
echo "║   ███╗   ██╗███████╗██╗  ██╗██╗   ██╗███████╗                   ║"
echo "║   ████╗  ██║██╔════╝╚██╗██╔╝██║   ██║██╔════╝                   ║"
echo "║   ██╔██╗ ██║█████╗   ╚███╔╝ ██║   ██║███████╗                   ║"
echo "║   ██║╚██╗██║██╔══╝   ██╔██╗ ██║   ██║╚════██║                   ║"
echo "║   ██║ ╚████║███████╗██╔╝ ██╗╚██████╔╝███████║                   ║"
echo "║   ╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝                   ║"
echo "║                                                                  ║"
echo "║        INSTALER - One Click Installation                         ║"
echo "╚══════════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

echo -e "${GREEN}"
echo "   ◆ Step 1/5: Updating packages..."
echo -e "${NC}"

# Update package repository
if [ "$TERMUX" = true ]; then
    pkg update -y 2>&1 | tail -1
else
    sudo apt update -y 2>&1 | tail -1
fi

echo ""
echo -e "${GREEN}   ◆ Step 2/5: Installing core dependencies..."
echo -e "${NC}"

# Install system packages
if [ "$TERMUX" = true ]; then
    pkg install -y python python-pip curl wget nmap dig openssl
else
    sudo apt install -y python3 python3-pip curl wget nmap dnsutils openssl 2>&1 | tail -3
fi

echo ""
echo -e "${GREEN}   ◆ Step 3/5: Installing Python libraries..."
echo -e "${NC}"

pip install requests beautifulsoup4 phonenumbers colorama 2>/dev/null || \
pip3 install requests beautifulsoup4 phonenumbers colorama 2>/dev/null

echo ""
echo -e "${GREEN}   ◆ Step 4/5: Configuring Neural Toolkit..."
echo -e "${NC}"

# Create directories
mkdir -p "$HOME/neural-toolkit"
mkdir -p "$HOME/backups"

# Copy main script
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cp "$SCRIPT_DIR/neural_toolkit.sh" "$HOME/neural-toolkit/neural_toolkit.sh" 2>/dev/null

# Set permissions
chmod +x "$HOME/neural-toolkit/neural_toolkit.sh" 2>/dev/null
chmod +x "$SCRIPT_DIR/neural_toolkit.sh" 2>/dev/null

echo ""
echo -e "${GREEN}   ◆ Step 5/5: Creating launcher..."
echo -e "${NC}"

# Create shortcut alias
echo 'alias neuraltk="bash $HOME/neural-toolkit/neural_toolkit.sh"' >> "$HOME/.bashrc" 2>/dev/null

# Create launch script
cat > "$HOME/neural-toolkit/launch.sh" << 'EOF'
#!/bin/bash
clear
echo ""
echo -e "\033[0;36m   Launching Neural Toolkit v3.0...\033[0m"
echo ""
bash "$HOME/neural-toolkit/neural_toolkit.sh"
EOF

chmod +x "$HOME/neural-toolkit/launch.sh" 2>/dev/null

echo ""
echo -e "${GREEN}   ✓ Installation Complete!${NC}"
echo ""
echo -e "${CYAN}"
echo "   ╔══════════════════════════════════════════════════════════════╗"
echo "   ║                                                            ║"
echo "   ║   INSTALLATION SUCCESSFUL!                                 ║"
echo "   ║                                                            ║"
echo "   ║   To launch Neural Toolkit, use:                           ║"
echo "   ║                                                            ║"
echo "   ║   ◆ Option 1:  neuraltk                                    ║"
echo "   ║   ◆ Option 2:  bash ~/neural-toolkit/launch.sh             ║"
echo "   ║                                                            ║"
echo "   ╚══════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

echo ""
echo -e "${YELLOW}   ◆ Quick Start Commands:${NC}"
echo -e "   ${WHITE}   neuraltk${NC}          - Launch the toolkit"
echo -e "   ${WHITE}   neuraltk --update${NC}  - Check for updates"
echo -e "   ${WHITE}   neuraltk --help${NC}    - Show help"
echo ""

echo -e "${PURPLE}   ◆ Features:${NC}"
echo -e "   01. 🕵️  OSINT Intelligence"
echo -e "   02. 🤖 AI Chat Assistant"
echo -e "   03. 🌐 Network Scanner"
echo -e "   04. 📱 Phone Intelligence"
echo -e "   05. 🔑 Password Generator"
echo -e "   06. 🔐 File Encryptor"
echo -e "   07. 🕸️  Web Scraper"
echo -e "   08. 📍 IP Tracker"
echo -e "   09. 📧 Email Verifier"
echo -e "   10. 🔍 Anonymous Search"
echo -e "   11. 📡 WiFi Analyzer"
echo -e "   12. 🎭 Social Media Checker"
echo -e "   13. 💾 Data Backup"
echo -e "   14. 🐍 Python Runner"
echo -e "   15. 📊 System Monitor"
echo -e "   16. 🛠️  Quick Commands"
echo ""

echo -e "${GREEN}   ◆ Ready to launch?${NC}"
echo -ne "${ORANGE}   Type 'neuraltk' to start: ${NC}"
echo ""

# Auto-launch option
read -p "   Launch now? (y/n): " launch_now
if [ "$launch_now" = "y" ]; then
    bash "$HOME/neural-toolkit/neural_toolkit.sh"
fi
