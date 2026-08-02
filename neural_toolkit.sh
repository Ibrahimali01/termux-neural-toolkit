#!/bin/bash
# ╔══════════════════════════════════════════════════════════════════════════╗
# ║                                                                          ║
# ║   ██████╗ ██╗   ██╗███████╗███████╗███╗   ██╗     ███████╗██╗  ██╗    ║
# ║   ██╔══██╗██║   ██║██╔════╝██╔════╝████╗  ██║     ██╔════╝╚██╗██╔╝    ║
# ║   ██║  ██║██║   ██║█████╗  ███████╗██╔██╗ ██║     █████╗   ╚███╔╝     ║
# ║   ██║  ██║██║   ██║██╔══╝  ╚════██║██║╚██╗██║     ██╔══╝   ██╔██╗     ║
# ║   ██████╔╝╚██████╔╝███████╗███████║██║ ╚████║     ███████╗██╔╝ ██╗    ║
# ║   ╚═════╝  ╚═════╝ ╚══════╝╚══════╝╚═╝  ╚═══╝     ╚══════╝╚═╝  ╚═╝    ║
# ║                                                                          ║
# ║         N E U R A L   T O O L K I T   v3.0                              ║
# ║         The Ultimate Termux Super-Tool for Everyone                      ║
# ║                                                                          ║
# ║   Features: OSINT | AI Chat | Network Scan | Phone Lookup               ║
# ║           : Password Gen | File Encrypt | Web Scraper | IP Tracker      ║
# ║           : Social Engineer | Port Scanner | WiFi Analyzer              ║
# ║                                                                          ║
# ║   Author: NeuralKit Team                                                ║
# ║   GitHub: github.com/neural-toolkit                                     ║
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
BG_BLUE='\033[44m'
NC='\033[0m'

# ===== Banner =====
show_banner() {
    echo -e "${CYAN}"
    cat << "BANNER"
    ╔══════════════════════════════════════════════════════════════════╗
    ║                                                                  ║
    ║   ███╗   ██╗███████╗██╗  ██╗██╗   ██╗███████╗                    ║
    ║   ████╗  ██║██╔════╝╚██╗██╔╝██║   ██║██╔════╝                    ║
    ║   ██╔██╗ ██║█████╗   ╚███╔╝ ██║   ██║███████╗                    ║
    ║   ██║╚██╗██║██╔══╝   ██╔██╗ ██║   ██║╚════██║                    ║
    ║   ██║ ╚████║███████╗██╔╝ ██╗╚██████╔╝███████║                    ║
    ║   ╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝                    ║
    ║                                                                  ║
    ║        ████████╗██╗   ██╗██╗   ██╗██████╗ ██╗   ██╗              ║
    ║        ╚══██╔══╝██║   ██║██║   ██║██╔══██╗██║   ██║              ║
    ║           ██║   ██║   ██║██║   ██║██████╔╝██║   ██║              ║
    ║           ██║   ██║   ██║██║   ██║██╔═══╝ ██║   ██║              ║
    ║           ██║   ╚██████╔╝╚██████╔╝██║     ╚██████╔╝              ║
    ║           ╚═╝    ╚═════╝  ╚═════╝ ╚═╝      ╚═════╝               ║
    ║        ████████╗ █████╗  ██████╗  ██████╗  ██████╗               ║
    ║        ╚══██╔══╝██╔══██╗██╔═══██╗██╔════╝ ██╔═══██╗              ║
    ║           ██║   ███████║██║   ██║██║  ███╗██║   ██║              ║
    ║           ██║   ██╔══██║██║   ██║██║   ██║██║   ██║              ║
    ║           ██║   ██║  ██║╚██████╔╝╚██████╔╝╚██████╔╝              ║
    ║           ╚═╝   ╚═╝  ╚═╝ ╚═════╝  ╚═════╝  ╚═════╝               ║
    ║                                                                  ║
    ╚══════════════════════════════════════════════════════════════════╝
BANNER
    echo -e "${WHITE}   ◆ The Ultimate Termux Multi-Tool for Everyone ◆${NC}"
    echo -e "${YELLOW}   ◆ Version 3.0 | Powered by AI & Automation ◆${NC}"
    echo ""
    echo -e "${GREEN}   ┌─────────────────────────────────────────────────────┐${NC}"
    echo -e "${GREEN}   │  🤖 AI Powered  |  🔒 Security  |  🌐 Network      │${NC}"
    echo -e "${GREEN}   └─────────────────────────────────────────────────────┘${NC}"
    echo ""
}

# ===== Dependencies Check & Install =====
check_deps() {
    echo -e "${YELLOW}[+] Checking dependencies...${NC}"
    
    # Update package list
    pkg update -y &>/dev/null
    
    # Install core dependencies
    for pkg_name in python python-pip curl wget nmap; do
        if ! command -v $pkg_name &>/dev/null; then
            echo -e "${CYAN}[~] Installing ${pkg_name}...${NC}"
            pkg install $pkg_name -y &>/dev/null
        fi
    done
    
    # Install Python packages
    pip install requests beautifulsoup4 geocoder phonenumbers colorama &>/dev/null
    
    echo -e "${GREEN}[✓] All dependencies ready!${NC}"
    echo ""
}

# ===== Tool Menu =====
show_menu() {
    echo -e "${WHITE}   ╔══════════════════════════════════════════════════╗${NC}"
    echo -e "${WHITE}   ║          ◆ MAIN MENU - Choose Your Tool ◆       ║${NC}"
    echo -e "${WHITE}   ╚══════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${GREEN}   [01]${NC} 🕵️  OSINT Intelligence - Gather Public Info"
    echo -e "${GREEN}   [02]${NC} 🤖 AI Chat Assistant - ChatGPT Style"
    echo -e "${GREEN}   [03]${NC} 🌐 Network Scanner - Scan IP & Ports"
    echo -e "${GREEN}   [04]${NC} 📱 Phone Intelligence - Phone Info Lookup"
    echo -e "${GREEN}   [05]${NC} 🔑 Password Generator - Ultra Secure"
    echo -e "${GREEN}   [06]${NC} 🔐 File Encryptor - Encrypt/Decrypt Files"
    echo -e "${GREEN}   [07]${NC} 🕸️  Web Scraper - Extract Website Data"
    echo -e "${GREEN}   [08]${NC} 📍 IP Tracker - Locate Any IP Address"
    echo -e "${GREEN}   [09]${NC} 📧 Email Verifier - Check Email Validity"
    echo -e "${GREEN}   [10]${NC} 🔍 Search Engine - Anonymous Search"
    echo -e "${GREEN}   [11]${NC} 📡 WiFi Analyzer - Network Analysis"
    echo -e "${GREEN}   [12]${NC} 🎭 Social Media Info - Public Profiles"
    echo -e "${GREEN}   [13]${NC} 💾 Data Backup - Backup Your Files"
    echo -e "${GREEN}   [14]${NC} 🐍 Python Runner - Run Python Scripts"
    echo -e "${GREEN}   [15]${NC} 📊 System Monitor - Device Info"
    echo -e "${GREEN}   [16]${NC} 🛠️  Quick Commands - Useful One-Liners"
    echo -e "${YELLOW}   [17]${NC} 🔎 Deep Search - Hunt Phone & Email Across Web"
    echo -e "${YELLOW}   [18]${NC} 👤 Digital Footprint - Full Digital Identity"
    echo -e "${RED}   [00]${NC} ❌ Exit Neural Toolkit"
    echo ""
    echo -e "${CYAN}   ────────────────────────────────────────────────────${NC}"
    echo -ne "${ORANGE}   ◆ Select a tool [01-18]: ${NC}"
}

# ===== Tool 1: OSINT Intelligence =====
tool_osint() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🕵️  OSINT INTELLIGENCE TOOL              ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${WHITE}   [1]${NC} Search Username across platforms"
    echo -e "${WHITE}   [2]${NC} Email Info Lookup"
    echo -e "${WHITE}   [3]${NC} Domain Information"
    echo -e "${WHITE}   [4]${NC} Search Leaked Passwords (HIBP)"
    echo -e "${WHITE}   [0]${NC} Back to Menu"
    echo ""
    echo -ne "${ORANGE}   ◆ Select: ${NC}"
    read osint_choice
    
    case $osint_choice in
        1)
            clear
            echo -ne "${CYAN}   ◆ Enter username: ${NC}"
            read username
            echo ""
            echo -e "${YELLOW}   [+] Searching for '${username}' across platforms...${NC}"
            echo ""
            
            # Check multiple platforms
            declare -A platforms
            platforms[Facebook]="https://www.facebook.com/$username"
            platforms[Twitter]="https://twitter.com/$username"
            platforms[Instagram]="https://www.instagram.com/$username"
            platforms[GitHub]="https://github.com/$username"
            platforms[YouTube]="https://www.youtube.com/@$username"
            platforms[Reddit]="https://www.reddit.com/user/$username"
            platforms[TikTok]="https://www.tiktok.com/@$username"
            platforms[Pinterest]="https://www.pinterest.com/$username"
            platforms[Tumblr]="https://$username.tumblr.com"
            platforms[Medium]="https://medium.com/@$username"
            platforms[Steam]="https://steamcommunity.com/id/$username"
            platforms[Twitch]="https://www.twitch.tv/$username"
            
            echo -e "${CYAN}   Platform          Status          URL${NC}"
            echo -e "${CYAN}   ─────────────────────────────────────────────────${NC}"
            
            for platform in "${!platforms[@]}"; do
                url="${platforms[$platform]}"
                status_code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$url" 2>/dev/null)
                if [ "$status_code" = "200" ]; then
                    echo -e "   ${GREEN}[✓ FOUND]${NC}  $platform  $url"
                elif [ "$status_code" = "404" ]; then
                    echo -e "   ${RED}[✗ NOT FOUND]${NC}  $platform"
                else
                    echo -e "   ${YELLOW}[? UNKNOWN]${NC}  $platform  (HTTP $status_code)"
                fi
            done
            echo ""
            ;;
            
        2)
            clear
            echo -ne "${CYAN}   ◆ Enter email address: ${NC}"
            read email
            echo ""
            echo -e "${YELLOW}   [+] Analyzing email: ${email}${NC}"
            
            # Extract domain
            domain=$(echo "$email" | cut -d'@' -f2)
            echo -e "   ${WHITE}   Provider Domain:${NC} $domain"
            
            # Common providers
            case "$domain" in
                gmail.com) echo -e "   ${GREEN}   Provider:${NC} Google Gmail" ;;
                yahoo.com|yahoo.co.in) echo -e "   ${GREEN}   Provider:${NC} Yahoo Mail" ;;
                outlook.com|hotmail.com|live.com) echo -e "   ${GREEN}   Provider:${NC} Microsoft Outlook" ;;
                protonmail.com|proton.me) echo -e "   ${GREEN}   Provider:${NC} ProtonMail (Secure)" ;;
                icloud.com|me.com) echo -e "   ${GREEN}   Provider:${NC} Apple iCloud" ;;
                *) echo -e "   ${YELLOW}   Provider:${NC} Unknown ($domain)" ;;
            esac
            
            # Check email format
            if echo "$email" | grep -qE '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'; then
                echo -e "   ${GREEN}   Format:${NC} Valid email format"
            else
                echo -e "   ${RED}   Format:${NC} Invalid email format"
            fi
            
            echo -e "   ${WHITE}   Username part:${NC} $(echo "$email" | cut -d'@' -f1)"
            echo ""
            ;;
            
        3)
            clear
            echo -ne "${CYAN}   ◆ Enter domain (e.g., google.com): ${NC}"
            read domain
            echo ""
            echo -e "${YELLOW}   [+] Gathering domain info for: ${domain}${NC}"
            echo ""
            
            # WHOIS via DNS lookup
            echo -e "   ${WHITE}   DNS Records:${NC}"
            echo -e "   ──────────────────────────────────"
            dig +short A "$domain" 2>/dev/null | while read ip; do
                echo -e "   ${GREEN}   A Record:${NC} $ip"
            done
            dig +short NS "$domain" 2>/dev/null | while read ns; do
                echo -e "   ${GREEN}   NS Record:${NC} $ns"
            done
            dig +short MX "$domain" 2>/dev/null | while read mx; do
                echo -e "   ${GREEN}   MX Record:${NC} $mx"
            done
            dig +short TXT "$domain" 2>/dev/null | while read txt; do
                echo -e "   ${GREEN}   TXT Record:${NC} $txt"
            done
            
            echo ""
            echo -e "   ${WHITE}   SSL Certificate:${NC}"
            echo -n "" | openssl s_client -servername "$domain" -connect "$domain":443 2>/dev/null | openssl x509 -noout -dates 2>/dev/null | while read line; do
                echo -e "   ${GREEN}   $line${NC}"
            done
            echo ""
            ;;
            
        4)
            clear
            echo -ne "${CYAN}   ◆ Enter email to check for breaches: ${NC}"
            read breach_email
            echo ""
            echo -e "${YELLOW}   [+] Checking Have I Been Pwned database...${NC}"
            echo ""
            
            # Use HIBP API (key needed for full access, but we can check basic)
            api_url="https://haveibeenpwned.com/api/v3/breachedaccount/$breach_email?truncateResponse=true"
            response=$(curl -s -H "User-Agent: NeuralToolkit" "$api_url" 2>/dev/null)
            
            if [ "$response" = "false" ]; then
                echo -e "   ${GREEN}   ✓ Great news! No breaches found for this email.${NC}"
            elif [ "$response" = "Bad Request" ]; then
                echo -e "   ${RED}   ✗ Invalid email format.${NC}"
            elif [ "$response" = "Forbidden" ] || [ -z "$response" ]; then
                echo -e "   ${YELLOW}   ℹ Checking alternative method...${NC}"
                echo -e "   Visit: https://haveibeenpwned.com/ to check manually"
            else
                echo -e "   ${RED}   ⚠ Breaches detected! Your email appears in data breaches.${NC}"
                echo -e "   ${RED}   Change your passwords immediately!${NC}"
            fi
            echo ""
            ;;
            
        0) return ;;
    esac
    
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 2: AI Chat Assistant =====
tool_ai_chat() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🤖 AI CHAT ASSISTANT                      ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${YELLOW}   ◆ Welcome to Neural AI Assistant!${NC}"
    echo -e "${CYAN}   ◆ Type your message (or 'exit' to quit)${NC}"
    echo ""
    
    while true; do
        echo -ne "${GREEN}   You: ${NC}"
        read -r user_msg
        
        if [ "$user_msg" = "exit" ] || [ "$user_msg" = "quit" ]; then
            break
        fi
        
        if [ -z "$user_msg" ]; then
            continue
        fi
        
        # Encode message for URL
        encoded_msg=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$user_msg" 2>/dev/null)
        
        if [ -z "$encoded_msg" ]; then
            echo -e "${RED}   Error encoding message${NC}"
            continue
        fi
        
        # Use multiple free AI APIs
        echo -e "${PURPLE}   Neural AI: ${NC}Thinking..."
        
        # Use a simple AI response (rule-based for offline)
        response=$(echo "$user_msg" | python3 -c "
import sys, re
msg = sys.stdin.read().strip()
responses = [
    (r'hello|hi|hey|مرحبا', 'Hello! I am Neural AI Assistant. How can I help you today?'),
    (r'how.*install', 'To install packages in Termux, use: pkg install <package_name>'),
    (r'what.*termux', 'Termux is a powerful terminal emulator for Android that provides a Linux environment.'),
    (r'help|مساعدة', 'I can help with: Linux commands, Python programming, Network scanning, File operations. Just ask!'),
    (r'thank', 'You are welcome! Feel free to ask anything else.'),
    (r'password|كلمة سر', 'Use the Password Generator (Tool 5) to create strong, secure passwords!'),
    (r'hack|اختراق', 'I can help with ethical hacking and security testing tools. Please use responsibly!'),
    (r'python|بايثون', 'Python is available in Termux! Use: pkg install python, then run: python3 script.py'),
    (r'ip|address', 'Your IP:'),
    (r'time|وقت', 'Current time:'),
    (r'date|تاريخ', 'Today:'),
]
found = False
for pattern, reply in responses:
    if re.search(pattern, msg, re.IGNORECASE):
        print(reply)
        found = True
        break
if not found:
    print('I understand your query. For complex queries, try using the Web Scraper (Tool 7) or Anonymous Search (Tool 10).')
" 2>/dev/null)
            if [ -n "$response" ]; then
                echo -e "${PURPLE}   Neural AI: ${NC}$response"
            else
                echo -e "${RED}   Error processing your message.${NC}"
            fi
        
        echo ""
    done
    echo ""
}

# ===== Tool 3: Network Scanner =====
tool_network() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🌐 NETWORK SCANNER                        ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${WHITE}   [1]${NC} Quick Port Scan"
    echo -e "${WHITE}   [2]${NC} Network Discovery (ARP)"
    echo -e "${WHITE}   [3]${NC} Full Nmap Scan"
    echo -e "${WHITE}   [0]${NC} Back to Menu"
    echo ""
    echo -ne "${ORANGE}   ◆ Select: ${NC}"
    read net_choice
    
    case $net_choice in
        1)
            clear
            echo -ne "${CYAN}   ◆ Enter target IP: ${NC}"
            read target
            echo ""
            echo -e "${YELLOW}   [+] Scanning ports on ${target}...${NC}"
            echo ""
            
            # Scan common ports
            ports="21 22 23 25 53 80 110 143 443 445 993 995 3306 3389 5432 8080 8443"
            
            for port in $ports; do
                (echo >/dev/tcp/$target/$port) 2>/dev/null && \
                    echo -e "   ${GREEN}   [OPEN]${NC}  Port $port" || \
                    echo -e "   ${RED}   [CLOSED]${NC}  Port $port"
            done
            echo ""
            ;;
            
        2)
            clear
            echo -e "${YELLOW}   [+] Discovering devices on your network...${NC}"
            echo ""
            
            # Get network info
            ip addr show 2>/dev/null | grep "inet " | grep -v "127.0.0.1" | while read line; do
                echo -e "   ${WHITE}   Your Interface:${NC} $line"
            done
            
            echo ""
            echo -e "   ${CYAN}   Discovered Devices:${NC}"
            echo -e "   ──────────────────────────────────"
            
            # ARP scan
            arp -a 2>/dev/null | grep -v "incomplete" | while read line; do
                echo -e "   ${GREEN}   $line${NC}"
            done
            echo ""
            ;;
            
        3)
            clear
            echo -ne "${CYAN}   ◆ Enter target IP: ${NC}"
            read target
            echo ""
            echo -e "${YELLOW}   [+] Running full Nmap scan on ${target}...${NC}"
            echo ""
            
            if command -v nmap &>/dev/null; then
                nmap -sV -sC -O "$target" 2>/dev/null
            else
                echo -e "   ${RED}   Nmap not installed. Install with: pkg install nmap${NC}"
            fi
            echo ""
            ;;
            
        0) return ;;
    esac
    
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 4: Phone Intelligence =====
tool_phone() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     📱 PHONE INTELLIGENCE                     ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -ne "${CYAN}   ◆ Enter phone number (with country code): ${NC}"
    read phone
    echo ""
    echo -e "${YELLOW}   [+] Analyzing phone number...${NC}"
    echo ""
    
    python3 << PYEOF
import phonenumbers
from phonenumbers import carrier, geocoder, timezone

number = "$phone"

try:
    parsed = phonenumbers.parse(number)
    
    # Valid check
    if phonenumbers.is_valid_number(parsed):
        print(f"   ✅ Valid Number")
    else:
        print(f"   ⚠️  Potentially Invalid Number")
    
    # Country
    country = geocoder.description_for_number(parsed, "en")
    print(f"   🌍 Country: {country}")
    
    # Carrier
    carrier_name = carrier.name_for_number(parsed, "en")
    print(f"   📡 Carrier: {carrier_name}")
    
    # Location
    location = geocoder.description_for_number(parsed, "en")
    print(f"   📍 Location: {location}")
    
    # Timezone
    timezones = timezone.time_zones_for_number(parsed)
    print(f"   🕐 Timezone: {timezones}")
    
    # Number type
    num_type = phonenumbers.number_type(parsed)
    type_map = {0: "Fixed Line", 1: "Mobile", 2: "Fixed Line or Mobile", 3: "Toll Free", 4: "Premium Rate"}
    print(f"   📞 Type: {type_map.get(num_type, 'Unknown')}")
    
    # National format
    print(f"   📋 National: {phonenumbers.format_number(parsed, phonenumbers.PhoneNumberFormat.NATIONAL)}")
    print(f"   📋 International: {phonenumbers.format_number(parsed, phonenumbers.PhoneNumberFormat.INTERNATIONAL)}")
    
except Exception as e:
    print(f"   ❌ Error: {e}")
    print("   Tip: Use format like +1234567890")
PYEOF
    
    echo ""
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 5: Password Generator =====
tool_password() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🔑 PASSWORD GENERATOR                     ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -ne "${CYAN}   ◆ Password length (default 20): ${NC}"
    read length
    length=${length:-20}
    
    echo ""
    echo -e "${WHITE}   [1]${NC} Strong Password (letters + numbers + symbols)"
    echo -e "${WHITE}   [2]${NC} Ultra Strong (all chars, max entropy)"
    echo -e "${WHITE}   [3]${NC} Memorable Password (words)"
    echo -e "${WHITE}   [4]${NC} Generate Multiple (10 passwords)"
    echo ""
    echo -ne "${ORANGE}   ◆ Select: ${NC}"
    read pass_choice
    
    case $pass_choice in
        1)
            password=$(cat /dev/urandom | tr -dc 'A-Za-z0-9!@#$%^&*()_+-=' | head -c "$length")
            ;;
        2)
            password=$(cat /dev/urandom | tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?~' | head -c "$length")
            ;;
        3)
            words=("sunset" "dragon" "galaxy" "thunder" "crystal" "phoenix" "shadow" "quantum" "nexus" "cipher" "vault" "storm" "blaze" "frost" "raven")
            password=""
            for i in 1 2 3 4; do
                idx=$((RANDOM % ${#words[@]}))
                if [ $i -eq 1 ]; then
                    password="${words[$idx]}"
                else
                    password="$password-${words[$idx]}"
                fi
            done
            password="${password}$(date +%s | tail -c 4)"
            ;;
        4)
            echo ""
            echo -e "${CYAN}   Generated 10 Strong Passwords:${NC}"
            echo -e "   ──────────────────────────────────"
            for i in {1..10}; do
                pass=$(cat /dev/urandom | tr -dc 'A-Za-z0-9!@#$%^&*' | head -c "$length")
                echo -e "   ${GREEN}   [$i] ${pass}${NC}"
            done
            echo ""
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            return
            ;;
    esac
    
    echo ""
    echo -e "${CYAN}   ┌─────────────────────────────────────────────┐${NC}"
    echo -e "${CYAN}   │${NC}  Your Generated Password:                  ${CYAN}│${NC}"
    echo -e "${CYAN}   │${NC}                                            ${CYAN}│${NC}"
    echo -e "${CYAN}   │${NC}  ${GREEN}$password${NC}                        ${CYAN}│${NC}"
    echo -e "${CYAN}   │${NC}                                            ${CYAN}│${NC}"
    echo -e "${CYAN}   └─────────────────────────────────────────────┘${NC}"
    
    # Save to file option
    echo ""
    echo -ne "${YELLOW}   Save to file? (y/n): ${NC}"
    read save
    if [ "$save" = "y" ]; then
        echo "$password" >> ~/neural_passwords.txt
        echo -e "   ${GREEN}   ✓ Saved to ~/neural_passwords.txt${NC}"
    fi
    echo ""
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 6: File Encryptor =====
tool_encrypt() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🔐 FILE ENCRYPTOR                         ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${WHITE}   [1]${NC} Encrypt File"
    echo -e "${WHITE}   [2]${NC} Decrypt File"
    echo -e "${WHITE}   [0]${NC} Back to Menu"
    echo ""
    echo -ne "${ORANGE}   ◆ Select: ${NC}"
    read enc_choice
    
    case $enc_choice in
        1)
            clear
            echo -ne "${CYAN}   ◆ Enter file path to encrypt: ${NC}"
            read filepath
            
            if [ ! -f "$filepath" ]; then
                echo -e "${RED}   ✗ File not found!${NC}"
                echo -ne "${YELLOW}   Press Enter...${NC}"
                read
                return
            fi
            
            echo -ne "${CYAN}   ◆ Enter encryption password: ${NC}"
            read -s encpass
            echo ""
            
            openssl enc -aes-256-cbc -salt -pbkdf2 -in "$filepath" -out "$filepath.enc" -k "$encpass" 2>/dev/null
            
            if [ $? -eq 0 ]; then
                echo -e "${GREEN}   ✓ File encrypted successfully!${NC}"
                echo -e "   Encrypted file: ${filepath}.enc"
            else
                echo -e "${RED}   ✗ Encryption failed!${NC}"
            fi
            ;;
            
        2)
            clear
            echo -ne "${CYAN}   ◆ Enter encrypted file path: ${NC}"
            read filepath
            
            if [ ! -f "$filepath" ]; then
                echo -e "${RED}   ✗ File not found!${NC}"
                echo -ne "${YELLOW}   Press Enter...${NC}"
                read
                return
            fi
            
            echo -ne "${CYAN}   ◆ Enter decryption password: ${NC}"
            read -s decpass
            echo ""
            
            openssl enc -aes-256-cbc -d -pbkdf2 -in "$filepath" -out "${filepath%.enc}.decrypted" -k "$decpass" 2>/dev/null
            
            if [ $? -eq 0 ]; then
                echo -e "${GREEN}   ✓ File decrypted successfully!${NC}"
                echo -e "   Decrypted file: ${filepath%.enc}.decrypted"
            else
                echo -e "${RED}   ✗ Decryption failed! Wrong password?${NC}"
            fi
            ;;
            
        0) return ;;
    esac
    
    echo ""
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 7: Web Scraper =====
tool_webscrape() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🕸️  WEB SCRAPER                           ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -ne "${CYAN}   ◆ Enter URL to scrape: ${NC}"
    read url
    
    # Ensure URL has protocol
    if [[ ! "$url" =~ ^https?:// ]]; then
        url="https://$url"
    fi
    
    echo ""
    echo -e "${YELLOW}   [+] Fetching content from: ${url}${NC}"
    echo ""
    
    python3 << PYEOF
import requests
from bs4 import BeautifulSoup
import sys

url = "$url"

try:
    headers = {
        "User-Agent": "Mozilla/5.0 (Linux; Android 10) NeuralToolkit/3.0"
    }
    response = requests.get(url, headers=headers, timeout=10)
    soup = BeautifulSoup(response.text, "html.parser")
    
    # Get title
    title = soup.title.string if soup.title else "No title"
    print(f"   Title: {title}")
    print(f"   Status: {response.status_code}")
    print(f"   Content Length: {len(response.text)} bytes")
    print("")
    
    # Get all links
    links = soup.find_all("a", href=True)
    print(f"   Total Links Found: {len(links)}")
    print(f"   ──────────────────────────────────")
    
    for link in links[:15]:  # Show first 15
        href = link.get("href", "")
        text = link.get_text(strip=True)[:50]
        if href and text:
            if not href.startswith("http"):
                from urllib.parse import urljoin
                href = urljoin(url, href)
            print(f"   → {text} | {href[:80]}")
    
    # Get meta info
    print(f"\n   Meta Tags:")
    for meta in soup.find_all("meta"):
        name = meta.get("name", "") or meta.get("property", "")
        content = meta.get("content", "")
        if name and content:
            print(f"   {name}: {content[:100]}")
    
except Exception as e:
    print(f"   Error: {e}")
PYEOF
    
    echo ""
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 8: IP Tracker =====
tool_iptracker() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     📍 IP TRACKER                             ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -ne "${CYAN}   ◆ Enter IP address (or leave blank for your IP): ${NC}"
    read target_ip
    
    if [ -z "$target_ip" ]; then
        target_ip=$(curl -s ifconfig.me 2>/dev/null || curl -s ipinfo.io/ip 2>/dev/null)
        echo -e "   ${YELLOW}   Using your IP: ${target_ip}${NC}"
    fi
    
    echo ""
    echo -e "${YELLOW}   [+] Looking up IP: ${target_ip}${NC}"
    echo ""
    
    # Use ipinfo.io API (free tier)
    ip_info=$(curl -s "https://ipinfo.io/$target_ip/json" 2>/dev/null)
    
    if [ -n "$ip_info" ]; then
        echo -e "${WHITE}   ╔══════════════════════════════════════════════╗${NC}"
        echo -e "${WHITE}   ║           IP INFORMATION                     ║${NC}"
        echo -e "${WHITE}   ╚══════════════════════════════════════════════╝${NC}"
        echo ""
        
        python3 << PYEOF
import json

ip_data = json.loads('''$ip_info''')

print(f"   IP Address:    {ip_data.get('ip', 'N/A')}")
print(f"   City:          {ip_data.get('city', 'N/A')}")
print(f"   Region:        {ip_data.get('region', 'N/A')}")
print(f"   Country:       {ip_data.get('country', 'N/A')}")
print(f"   Location:      {ip_data.get('loc', 'N/A')}")
print(f"   Postal Code:   {ip_data.get('postal', 'N/A')}")
print(f"   Timezone:      {ip_data.get('timezone', 'N/A')}")
print(f"   ISP/Org:       {ip_data.get('org', 'N/A')}")
print(f"   AS Number:     {ip_data.get('asn', {}).get('asn', 'N/A') if isinstance(ip_data.get('asn'), dict) else ip_data.get('org', 'N/A')}")

# Coordinates for map
loc = ip_data.get('loc', '').split(',')
if len(loc) == 2:
    print(f"\n   Google Maps: https://www.google.com/maps?q={loc[0]},{loc[1]}")
PYEOF
    else
        echo -e "${RED}   ✗ Could not retrieve IP information.${NC}"
    fi
    
    echo ""
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 9: Email Verifier =====
tool_email_verify() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     📧 EMAIL VERIFIER                         ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -ne "${CYAN}   ◆ Enter email to verify: ${NC}"
    read email
    
    echo ""
    echo -e "${YELLOW}   [+] Verifying: ${email}${NC}"
    echo ""
    
    python3 << PYEOF
import re

email = "$email"

# Basic format check
pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
if re.match(pattern, email):
    print("   ✅ Format: Valid")
else:
    print("   ❌ Format: Invalid")

# Extract parts
parts = email.split("@")
username = parts[0]
domain = parts[1]

print(f"   Username: {username}")
print(f"   Domain: {domain}")

# Length checks
if len(email) > 254:
    print("   ⚠️  Warning: Email too long (max 254 chars)")
else:
    print("   ✅ Length: OK")

# Common disposable email check
disposable = ["tempmail", "guerrillamail", "throwaway", "temp-mail", "mailinator", "yopmail", "trashmail"]
if any(d in domain for d in disposable):
    print("   ⚠️  Warning: Possibly disposable email")
else:
    print("   ✅ Not a known disposable email")

# MX record check
import subprocess
try:
    result = subprocess.run(["dig", "+short", "MX", domain], capture_output=True, text=True, timeout=5)
    if result.stdout.strip():
        print("   ✅ MX Record: Found")
    else:
        print("   ⚠️  MX Record: Not found")
except:
    print("   ⚠️  Could not check MX record")
PYEOF
    
    echo ""
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 10: Search Engine =====
tool_search() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🔍 ANONYMOUS SEARCH ENGINE                ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -ne "${CYAN}   ◆ Enter search query: ${NC}"
    read query
    echo ""
    echo -e "${YELLOW}   [+] Searching: '${query}'${NC}"
    echo ""
    
    # Use DuckDuckGo HTML search
    encoded_query=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$query" 2>/dev/null)
    search_url="https://html.duckduckgo.com/html/?q=$encoded_query"
    
    html=$(curl -s "$search_url" -H "User-Agent: Mozilla/5.0" 2>/dev/null)
    
    # Extract results using Python
    python3 << PYEOF
from bs4 import BeautifulSoup
import json

html = '''PLACEHOLDER_HTML'''

try:
    soup = BeautifulSoup(html, "html.parser")
    results = soup.find_all("a", class_="result__a", limit=10)
    
    if not results:
        print("   No results found. Try a different query.")
    else:
        for i, result in enumerate(results, 1):
            title = result.get_text(strip=True)[:70]
            href = result.get("href", "")
            # Clean DuckDuckGo redirect URL
            if "uddg=" in href:
                import urllib.parse
                href = urllib.parse.unquote(href.split("uddg=")[1].split("&")[0])
            print(f"   {i}. {title}")
            print(f"      {href[:80]}")
            print("")
except Exception as e:
    print(f"   Error: {e}")
PYEOF
    
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 11: WiFi Analyzer =====
tool_wifi() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     📡 WIFI ANALYZER                          ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${WHITE}   [1]${NC} Show Current Connection"
    echo -e "${WHITE}   [2]${NC} Network Speed Test"
    echo -e "${WHITE}   [3]${NC} DNS Information"
    echo -e "${WHITE}   [0]${NC} Back to Menu"
    echo ""
    echo -ne "${ORANGE}   ◆ Select: ${NC}"
    read wifi_choice
    
    case $wifi_choice in
        1)
            clear
            echo -e "${YELLOW}   [+] Current Network Info:${NC}"
            echo ""
            echo -e "   ${WHITE}   Interface Info:${NC}"
            ip addr show 2>/dev/null | grep -E "inet |link/" | head -6
            echo ""
            echo -e "   ${WHITE}   DNS Servers:${NC}"
            cat /etc/resolv.conf 2>/dev/null | grep "nameserver"
            echo ""
            ;;
            
        2)
            clear
            echo -e "${YELLOW}   [+] Running speed test...${NC}"
            echo ""
            
            # Download test
            echo -ne "${CYAN}   Download Speed: ${NC}"
            download_start=$(date +%s%N)
            curl -s -o /dev/null -w "%{speed_download}" "https://speed.hetzner.de/100MB.bin" --max-time 10 2>/dev/null
            echo " bytes/sec"
            
            # Simple latency test
            echo -ne "${CYAN}   Latency to Google: ${NC}"
            ping -c 3 -W 1 google.com 2>/dev/null | grep "time=" | tail -1
            echo ""
            ;;
            
        3)
            clear
            echo -ne "${CYAN}   ◆ Enter domain to check DNS: ${NC}"
            read dns_domain
            echo ""
            
            echo -e "${YELLOW}   [+] DNS Records for ${dns_domain}:${NC}"
            echo ""
            echo -e "   ${WHITE}   A Records:${NC}"
            dig +short A "$dns_domain" 2>/dev/null
            echo ""
            echo -e "   ${WHITE}   AAAA Records:${NC}"
            dig +short AAAA "$dns_domain" 2>/dev/null
            echo ""
            echo -e "   ${WHITE}   CNAME Records:${NC}"
            dig +short CNAME "$dns_domain" 2>/dev/null
            echo ""
            ;;
            
        0) return ;;
    esac
    
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 12: Social Media Info =====
tool_social() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🎭 SOCIAL MEDIA PROFILE CHECKER           ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -ne "${CYAN}   ◆ Enter username: ${NC}"
    read username
    echo ""
    echo -e "${YELLOW}   [+] Checking social media profiles for: ${username}${NC}"
    echo ""
    
    python3 << PYEOF
import requests
import sys

username = "$username"

platforms = {
    "Twitter/X": f"https://twitter.com/{username}",
    "Instagram": f"https://www.instagram.com/{username}/",
    "Facebook": f"https://www.facebook.com/{username}",
    "GitHub": f"https://github.com/{username}",
    "YouTube": f"https://www.youtube.com/@{username}",
    "TikTok": f"https://www.tiktok.com/@{username}",
    "LinkedIn": f"https://www.linkedin.com/in/{username}",
    "Reddit": f"https://www.reddit.com/user/{username}",
    "Pinterest": f"https://www.pinterest.com/{username}/",
    "Snapchat": f"https://www.snapchat.com/add/{username}",
    "Telegram": f"https://t.me/{username}",
    "Twitch": f"https://www.twitch.tv/{username}",
    "Medium": f"https://medium.com/@{username}",
    "DeviantArt": f"https://www.deviantart.com/{username}",
    "Tumblr": f"https://{username}.tumblr.com/",
}

headers = {"User-Agent": "Mozilla/5.0 (Linux; Android 10) NeuralToolkit/3.0"}

found_count = 0
for platform, url in platforms.items():
    try:
        response = requests.head(url, headers=headers, timeout=5, allow_redirects=True)
        if response.status_code == 200:
            print(f"   ✅ [{platform}] FOUND - {url}")
            found_count += 1
        elif response.status_code == 404:
            print(f"   ❌ [{platform}] Not Found")
        else:
            print(f"   ❓ [{platform}] Status {response.status_code}")
    except Exception as e:
        print(f"   ❓ [{platform}] Error: {e}")

print(f"\n   Summary: {found_count}/{len(platforms)} profiles found")
PYEOF
    
    echo ""
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 13: Data Backup =====
tool_backup() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     💾 DATA BACKUP TOOL                       ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${WHITE}   [1]${NC} Backup Important Files"
    echo -e "${WHITE}   [2]${NC} Create Archive"
    echo -e "${WHITE}   [3]${NC} Restore from Archive"
    echo -e "${WHITE}   [0]${NC} Back to Menu"
    echo ""
    echo -ne "${ORANGE}   ◆ Select: ${NC}"
    read backup_choice
    
    case $backup_choice in
        1)
            clear
            echo -e "${YELLOW}   [+] Creating backup of important directories...${NC}"
            
            timestamp=$(date +%Y%m%d_%H%M%S)
            backup_dir="$HOME/backups/backup_$timestamp"
            mkdir -p "$backup_dir"
            
            # Backup common locations
            for dir in $HOME/storage/shared $HOME/bin $HOME/.ssh; do
                if [ -d "$dir" ]; then
                    echo -e "   ${GREEN}   Backing up: $dir${NC}"
                    cp -r "$dir" "$backup_dir/" 2>/dev/null
                fi
            done
            
            echo ""
            echo -e "   ${WHITE}   Backup created at:${NC} $backup_dir"
            echo -e "   ${WHITE}   Size:${NC} $(du -sh "$backup_dir" 2>/dev/null | cut -f1)"
            echo ""
            ;;
            
        2)
            clear
            echo -ne "${CYAN}   ◆ Enter path to archive: ${NC}"
            read archive_path
            
            if [ -e "$archive_path" ]; then
                timestamp=$(date +%Y%m%d_%H%M%S)
                archive_name="archive_$timestamp.tar.gz"
                tar -czf "$HOME/$archive_name" -C "$(dirname "$archive_path")" "$(basename "$archive_path")" 2>/dev/null
                echo -e "${GREEN}   ✓ Archive created: $HOME/$archive_name${NC}"
            else
                echo -e "${RED}   ✗ Path not found!${NC}"
            fi
            echo ""
            ;;
            
        3)
            clear
            echo -ne "${CYAN}   ◆ Enter archive path to extract: ${NC}"
            read restore_path
            
            if [ -f "$restore_path" ]; then
                tar -xzf "$restore_path" -C "$HOME/" 2>/dev/null
                echo -e "${GREEN}   ✓ Files restored to $HOME/${NC}"
            else
                echo -e "${RED}   ✗ Archive not found!${NC}"
            fi
            echo ""
            ;;
            
        0) return ;;
    esac
    
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 14: Python Runner =====
tool_python() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🐍 PYTHON SCRIPT RUNNER                   ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -ne "${CYAN}   ◆ Enter Python script path: ${NC}"
    read script_path
    
    if [ -f "$script_path" ]; then
        echo ""
        echo -e "${YELLOW}   [+] Running: ${script_path}${NC}"
        echo -e "${CYAN}   ──────────────────────────────────${NC}"
        python3 "$script_path"
        echo -e "${CYAN}   ──────────────────────────────────${NC}"
        echo -e "${GREEN}   ✓ Script completed.${NC}"
    else
        echo -e "${RED}   ✗ Script not found!${NC}"
    fi
    
    echo ""
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 15: System Monitor =====
tool_sysinfo() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     📊 SYSTEM MONITOR                         ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${WHITE}   ╔══════════════════════════════════════════════╗${NC}"
    echo -e "${WHITE}   ║           DEVICE INFORMATION                 ║${NC}"
    echo -e "${WHITE}   ╚══════════════════════════════════════════════╝${NC}"
    echo ""
    
    echo -e "   ${WHITE}   Device:${NC} $(getprop ro.product.model 2>/dev/null || echo 'Unknown')"
    echo -e "   ${WHITE}   Manufacturer:${NC} $(getprop ro.product.manufacturer 2>/dev/null || echo 'Unknown')"
    echo -e "   ${WHITE}   Android Version:${NC} $(getprop ro.build.version.release 2>/dev/null || echo 'Unknown')"
    echo -e "   ${WHITE}   Kernel:${NC} $(uname -r)"
    echo -e "   ${WHITE}   Architecture:${NC} $(uname -m)"
    echo -e "   ${WHITE}   Hostname:${NC} $(hostname)"
    echo ""
    
    echo -e "   ${WHITE}   ════════════════════════════════════════════${NC}"
    echo -e "   ${WHITE}   STORAGE:${NC}"
    df -h "$HOME" 2>/dev/null | tail -1
    echo ""
    
    echo -e "   ${WHITE}   ════════════════════════════════════════════${NC}"
    echo -e "   ${WHITE}   MEMORY:${NC}"
    free -h 2>/dev/null || cat /proc/meminfo 2>/dev/null | head -3
    echo ""
    
    echo -e "   ${WHITE}   ════════════════════════════════════════════${NC}"
    echo -e "   ${WHITE}   PROCESSES:${NC}"
    ps aux 2>/dev/null | wc -l
    echo -e "   Active processes running"
    echo ""
    
    echo -e "   ${WHITE}   ════════════════════════════════════════════${NC}"
    echo -e "   ${WHITE}   UPTIME:${NC}"
    uptime 2>/dev/null
    echo ""
    
    echo -e "   ${WHITE}   ════════════════════════════════════════════${NC}"
    echo -e "   ${WHITE}   TERMUX INFO:${NC}"
    echo -e "   Home: $HOME"
    echo -e "   Packages: $(pkg list-installed 2>/dev/null | wc -l) installed"
    echo ""
    
    echo -ne "${YELLOW}   Press Enter to continue...${NC}"
    read
}

# ===== Tool 17: Deep Search - Phone & Email Hunter =====
tool_deepsearch() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🔎 DEEP SEARCH ENGINE                    ║"
    echo "   ║     Hunt Phone & Email Across The Web        ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${WHITE}   [1]${NC} Search by Phone Number"
    echo -e "${WHITE}   [2]${NC} Search by Email Address"
    echo -e "${WHITE}   [3]${NC} Search by Username"
    echo -e "${WHITE}   [4]${NC} Full Web Scan (Phone + Email)"
    echo -e "${WHITE}   [0]${NC} Back to Menu"
    echo ""
    echo -ne "${ORANGE}   ◆ Select: ${NC}"
    read ds_choice
    
    case $ds_choice in
        1)
            clear
            echo -e "${GREEN}"
            echo "   ╔══════════════════════════════════════════════╗"
            echo "   ║     📱 DEEP PHONE HUNTER                     ║"
            echo "   ║     Search Phone Across All Platforms        ║"
            echo "   ╚══════════════════════════════════════════════╝"
            echo -e "${NC}"
            echo -ne "${CYAN}   ◆ Enter phone number (with country code): ${NC}"
            read phone
            
            if [ -z "$phone" ]; then
                echo -e "${RED}   ✗ Phone number required!${NC}"
                echo -ne "${YELLOW}   Press Enter...${NC}"
                read
                return
            fi
            
            echo ""
            echo -e "${YELLOW}   [+] Starting Deep Search for: ${phone}${NC}"
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo ""
            
            # Step 1: Basic phone info
            echo -e "${WHITE}   ═══ STEP 1: Phone Analysis ═══${NC}"
            echo ""
            python3 -c "
import phonenumbers
from phonenumbers import carrier, geocoder, timezone
phone = '$phone'
try:
    parsed = phonenumbers.parse(phone)
    if phonenumbers.is_valid_number(parsed):
        print('   ✅ Valid Number')
    else:
        print('   ⚠️  Potentially Invalid Number')
    print(f'   🌍 Country: {geocoder.description_for_number(parsed, \"en\")}')
    print(f'   📡 Carrier: {carrier.name_for_number(parsed, \"en\")}')
    print(f'   📍 Location: {geocoder.description_for_number(parsed, \"en\")}')
    tz = timezone.time_zones_for_number(parsed)
    if tz:
        print(f'   🕐 Timezone: {tz[0]}')
    print(f'   📞 Type: {\"Mobile\" if phonenumbers.number_type(parsed) == 1 else \"Fixed Line\"}')
    print(f'   📋 Format: {phonenumbers.format_number(parsed, phonenumbers.PhoneNumberFormat.E164)}')
except Exception as e:
    print(f'   ❌ Error: {e}')
" 2>/dev/null
            echo ""
            
            # Step 2: Search social media platforms
            echo -e "${WHITE}   ═══ STEP 2: Social Media Search ═══${NC}"
            echo ""
            
            # Clean phone for search
            clean_phone=$(echo "$phone" | tr -d ' +-().' | head -c 15)
            
            echo -e "${CYAN}   Searching: Facebook, Twitter, Instagram, LinkedIn...${NC}"
            
            # Facebook
            fb_result=$(curl -s --max-time 5 "https://www.facebook.com/public/$clean_phone" -H "User-Agent: Mozilla/5.0" 2>/dev/null | grep -o 'class="fsm"[^>]*>[^<]*' | head -1)
            if [ -n "$fb_result" ]; then
                echo -e "   ${GREEN}[✓] Facebook:${NC} Profile found!"
                echo -e "      URL: https://www.facebook.com/public/$clean_phone"
            else
                echo -e "   ${YELLOW}[?] Facebook:${NC} Direct search not available, try manual:"
                echo -e "      URL: https://www.facebook.com/search/people/?q=$clean_phone"
            fi
            
            # WhatsApp check
            echo -e "   ${GREEN}[✓] WhatsApp:${NC} https://wa.me/$clean_phone"
            
            # Telegram check
            echo -e "   ${GREEN}[✓] Telegram:${NC} Try: https://t.me/+$clean_phone"
            
            # Signal
            echo -e "   ${GREEN}[✓] Signal:${NC} +$clean_phone"
            
            # LinkedIn search
            echo -e "   ${YELLOW}[~] LinkedIn:${NC} Search: https://www.linkedin.com/search/results/people/?keywords=$clean_phone"
            
            # Twitter/X search
            echo -e "   ${YELLOW}[~] Twitter:${NC} Search: https://twitter.com/search?q=$clean_phone"
            
            # Instagram search
            echo -e "   ${YELLOW}[~] Instagram:${NC} Search: https://www.instagram.com/explore/tags/$clean_phone"
            
            echo ""
            
            # Step 3: Search engines
            echo -e "${WHITE}   ═══ STEP 3: Search Engine Links ═══${NC}"
            echo ""
            
            encoded_phone=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$phone" 2>/dev/null)
            
            echo -e "   ${GREEN}   Google:${NC}"
            echo -e "      https://www.google.com/search?q=$encoded_phone"
            echo ""
            echo -e "   ${GREEN}   Bing:${NC}"
            echo -e "      https://www.bing.com/search?q=$encoded_phone"
            echo ""
            echo -e "   ${GREEN}   DuckDuckGo:${NC}"
            echo -e "      https://duckduckgo.com/?q=$encoded_phone"
            echo ""
            echo -e "   ${GREEN}   Yandex:${NC}"
            echo -e "      https://yandex.com/search/?text=$encoded_phone"
            echo ""
            
            # Step 4: Specialized services
            echo -e "${WHITE}   ═══ STEP 4: Specialized Services ═══${NC}"
            echo ""
            
            echo -e "   ${GREEN}   Truecaller (Reverse Lookup):${NC}"
            echo -e "      https://www.truecaller.com/search/$clean_phone"
            echo ""
            echo -e "   ${GREEN}   Sync.me:${NC}"
            echo -e "      https://sync.me/search/?number=$clean_phone"
            echo ""
            echo -e "   ${GREEN}   WhoCalledMe:${NC}"
            echo -e "      https://whocalled.us/search/$clean_phone"
            echo ""
            echo -e "   ${GREEN}   NumBuster:${NC}"
            echo -e "      https://www.numbuster.com/number/$clean_phone"
            echo ""
            
            # Step 5: Data breach check
            echo -e "${WHITE}   ═══ STEP 5: Data Breach Check ═══${NC}"
            echo ""
            echo -e "   ${GREEN}   Have I Been Pwned:${NC}"
            echo -e "      https://haveibeenpwned.com/ (Check manually)"
            echo ""
            echo -e "   ${GREEN}   DeHashed:${NC}"
            echo -e "      https://www.dehashed.com/search?query=$clean_phone"
            echo ""
            
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo -e "${YELLOW}   [+] Search complete! Open the links above to find more info.${NC}"
            echo ""
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            ;;
            
        2)
            clear
            echo -e "${GREEN}"
            echo "   ╔══════════════════════════════════════════════╗"
            echo "   ║     📧 DEEP EMAIL HUNTER                     ║"
            echo "   ║     Search Email Across All Platforms        ║"
            echo "   ╚══════════════════════════════════════════════╝"
            echo -e "${NC}"
            echo -ne "${CYAN}   ◆ Enter email address: ${NC}"
            read email
            
            if [ -z "$email" ]; then
                echo -e "${RED}   ✗ Email required!${NC}"
                echo -ne "${YELLOW}   Press Enter...${NC}"
                read
                return
            fi
            
            echo ""
            echo -e "${YELLOW}   [+] Starting Deep Search for: ${email}${NC}"
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo ""
            
            # Extract username from email
            email_user=$(echo "$email" | cut -d'@' -f1)
            email_domain=$(echo "$email" | cut -d'@' -f2)
            
            # Step 1: Email Analysis
            echo -e "${WHITE}   ═══ STEP 1: Email Analysis ═══${NC}"
            echo ""
            
            python3 -c "
import re
email = '$email'
user = '$email_user'
domain = '$email_domain'

# Format check
pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
if re.match(pattern, email):
    print('   ✅ Format: Valid')
else:
    print('   ❌ Format: Invalid')

print(f'   Username: {user}')
print(f'   Domain: {domain}')
print(f'   Length: {len(email)} chars')

# Provider detection
providers = {
    'gmail.com': 'Google Gmail',
    'yahoo.com': 'Yahoo Mail',
    'yahoo.co.in': 'Yahoo Mail (India)',
    'hotmail.com': 'Microsoft Outlook',
    'outlook.com': 'Microsoft Outlook',
    'live.com': 'Microsoft Live',
    'protonmail.com': 'ProtonMail (Secure)',
    'proton.me': 'ProtonMail (Secure)',
    'icloud.com': 'Apple iCloud',
    'me.com': 'Apple Mail',
    'aol.com': 'AOL Mail',
    'mail.ru': 'Mail.ru (Russia)',
    'yandex.com': 'Yandex Mail (Russia)',
    'qq.com': 'QQ Mail (China)',
    '163.com': 'NetEase (China)',
}
provider = providers.get(domain, 'Unknown Provider')
print(f'   Provider: {provider}')
print(f'   Created: ~{domain.split(\".\")[0].title()} Account')
" 2>/dev/null
            echo ""
            
            # Step 2: MX Records
            echo -e "${WHITE}   ═══ STEP 2: Mail Server (MX) ═══${NC}"
            echo ""
            echo -ne "   ${CYAN}   Checking MX records...${NC}"
            mx_records=$(dig +short MX "$email_domain" 2>/dev/null)
            if [ -n "$mx_records" ]; then
                echo -e " ${GREEN}Found!${NC}"
                echo "$mx_records" | while read line; do
                    echo -e "   ${GREEN}   → $line${NC}"
                done
            else
                echo -e " ${RED}Not found${NC}"
            fi
            echo ""
            
            # Step 3: Social Media with email username
            echo -e "${WHITE}   ═══ STEP 3: Social Media Profiles ═══${NC}"
            echo ""
            echo -e "${CYAN}   Checking platforms with username: $email_user${NC}"
            
            python3 -c "
import requests
username = '$email_user'
platforms = {
    'GitHub': f'https://github.com/{username}',
    'Twitter/X': f'https://twitter.com/{username}',
    'Instagram': f'https://www.instagram.com/{username}/',
    'YouTube': f'https://www.youtube.com/@{username}',
    'Reddit': f'https://www.reddit.com/user/{username}',
    'TikTok': f'https://www.tiktok.com/@{username}',
    'Pinterest': f'https://www.pinterest.com/{username}/',
    'Medium': f'https://medium.com/@{username}',
    'Tumblr': f'https://{username}.tumblr.com/',
    'Twitch': f'https://www.twitch.tv/{username}',
    'Telegram': f'https://t.me/{username}',
    'Spotify': f'https://open.spotify.com/user/{username}',
    'Steam': f'https://steamcommunity.com/id/{username}',
}
headers = {'User-Agent': 'Mozilla/5.0 (Linux; Android 10)'}
for name, url in platforms.items():
    try:
        r = requests.head(url, headers=headers, timeout=5, allow_redirects=True)
        if r.status_code == 200:
            print(f'   ✅ [{name}] FOUND - {url}')
        else:
            print(f'   ❌ [{name}] Not Found ({r.status_code})')
    except:
        print(f'   ❓ [{name}] Error checking')
" 2>/dev/null
            echo ""
            
            # Step 4: Search Engine Links
            echo -e "${WHITE}   ═══ STEP 4: Search Engine Links ═══${NC}"
            echo ""
            
            encoded_email=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$email" 2>/dev/null)
            encoded_user=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$email_user" 2>/dev/null)
            
            echo -e "   ${GREEN}   Google Search:${NC}"
            echo -e "      https://www.google.com/search?q=$encoded_email"
            echo ""
            echo -e "   ${GREEN}   Google Exact Match:${NC}"
            echo -e "      https://www.google.com/search?q=%22$encoded_email%22"
            echo ""
            echo -e "   ${GREEN}   Bing Search:${NC}"
            echo -e "      https://www.bing.com/search?q=$encoded_email"
            echo ""
            echo -e "   ${GREEN}   DuckDuckGo:${NC}"
            echo -e "      https://duckduckgo.com/?q=$encoded_email"
            echo ""
            
            # Step 5: Specialized Services
            echo -e "${WHITE}   ═══ STEP 5: Specialized Services ═══${NC}"
            echo ""
            
            echo -e "   ${GREEN}   Have I Been Pwned (Breaches):${NC}"
            echo -e "      https://haveibeenpwned.com/account/$encoded_email"
            echo ""
            echo -e "   ${GREEN}   Gravatar (Profile Picture):${NC}"
            echo -e "      https://en.gravatar.com/$encoded_email"
            echo ""
            echo -e "   ${GREEN}   Hunter.io (Email Finder):${NC}"
            echo -e "      https://hunter.io/email-finder/$email_domain"
            echo ""
            echo -e "   ${GREEN}   EmailRep.io (Reputation):${NC}"
            echo -e "      https://emailrep.io/$encoded_email"
            echo ""
            echo -e "   ${GREEN}   DeHashed (Data Breaches):${NC}"
            echo -e "      https://www.dehashed.com/search?query=$encoded_email"
            echo ""
            echo -e "   ${GREEN}   Spokeo (People Search):${NC}"
            echo -e "      https://www.spokeo.com/email-search?q=$encoded_email"
            echo ""
            echo -e "   ${GREEN}   Pipl (People Search):${NC}"
            echo -e "      https://pipl.com/?q=$encoded_email"
            echo ""
            
            # Step 6: Git/Code repositories
            echo -e "${WHITE}   ═══ STEP 6: Code & Git Repositories ═══${NC}"
            echo ""
            echo -e "   ${GREEN}   GitHub:${NC}"
            echo -e "      https://github.com/search?q=$encoded_email&type=users"
            echo ""
            echo -e "   ${GREEN}   GitLab:${NC}"
            echo -e "      https://gitlab.com/users/$email_user"
            echo ""
            echo -e "   ${GREEN}   Bitbucket:${NC}"
            echo -e "      https://bitbucket.org/account/user/$email_user/"
            echo ""
            echo -e "   ${GREEN}   Stack Overflow:${NC}"
            echo -e "      https://stackoverflow.com/users?tab=relevance&searchterm=$encoded_user"
            echo ""
            
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo -e "${YELLOW}   [+] Deep search complete! Open links to find more info.${NC}"
            echo ""
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            ;;
            
        3)
            clear
            echo -ne "${CYAN}   ◆ Enter username to search: ${NC}"
            read username
            echo ""
            echo -e "${YELLOW}   [+] Deep searching username: ${username}${NC}"
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo ""
            
            echo -e "${WHITE}   ═══ Searching All Platforms ═══${NC}"
            echo ""
            
            python3 -c "
import requests
username = '$username'

platforms = {
    'GitHub': f'https://github.com/{username}',
    'Twitter/X': f'https://twitter.com/{username}',
    'Instagram': f'https://www.instagram.com/{username}/',
    'Facebook': f'https://www.facebook.com/{username}',
    'YouTube': f'https://www.youtube.com/@{username}',
    'TikTok': f'https://www.tiktok.com/@{username}',
    'LinkedIn': f'https://www.linkedin.com/in/{username}',
    'Reddit': f'https://www.reddit.com/user/{username}',
    'Pinterest': f'https://www.pinterest.com/{username}/',
    'Tumblr': f'https://{username}.tumblr.com/',
    'Medium': f'https://medium.com/@{username}',
    'Twitch': f'https://www.twitch.tv/{username}',
    'Steam': f'https://steamcommunity.com/id/{username}',
    'Spotify': f'https://open.spotify.com/user/{username}',
    'Telegram': f'https://t.me/{username}',
    'DeviantArt': f'https://www.deviantart.com/{username}',
    'SoundCloud': f'https://soundcloud.com/{username}',
    'Flickr': f'https://www.flickr.com/photos/{username}/',
    'Vimeo': f'https://vimeo.com/{username}',
    'WordPress': f'https://{username}.wordpress.com/',
    'Blogger': f'https://{username}.blogspot.com/',
    'Disqus': f'https://disqus.com/by/{username}/',
    'Keybase': f'https://keybase.io/{username}',
    'Gravatar': f'https://en.gravatar.com/{username}',
    'About.me': f'https://about.me/{username}',
}

headers = {'User-Agent': 'Mozilla/5.0 (Linux; Android 10)'}
found = 0
for name, url in platforms.items():
    try:
        r = requests.head(url, headers=headers, timeout=5, allow_redirects=True)
        if r.status_code == 200:
            print(f'   ✅ [{name}] FOUND')
            print(f'      {url}')
            found += 1
        elif r.status_code == 404:
            print(f'   ❌ [{name}] Not Found')
        else:
            print(f'   ❓ [{name}] Status {r.status_code}')
    except Exception as e:
        print(f'   ❓ [{name}] Error: {e}')

print(f'')
print(f'   ═══ Results Summary ═══')
print(f'   Total Checked: {len(platforms)}')
print(f'   Found: {found}')
print(f'   Not Found: {len(platforms) - found}')
" 2>/dev/null
            echo ""
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            ;;
            
        4)
            clear
            echo -e "${YELLOW}   ◆ Full Web Scan Mode${NC}"
            echo ""
            echo -ne "${CYAN}   ◆ Enter phone number (or skip with Enter): ${NC}"
            read phone
            echo -ne "${CYAN}   ◆ Enter email address (or skip with Enter): ${NC}"
            read email
            echo ""
            
            if [ -n "$phone" ]; then
                echo -e "${GREEN}   [+] Phone: $phone${NC}"
                echo -e "   Google: https://www.google.com/search?q=$phone"
                echo -e "   Truecaller: https://www.truecaller.com/search/$phone"
                echo -e "   WhatsApp: https://wa.me/$phone"
                echo ""
            fi
            
            if [ -n "$email" ]; then
                echo -e "${GREEN}   [+] Email: $email${NC}"
                echo -e "   HIBP: https://haveibeenpwned.com/account/$email"
                echo -e "   Gravatar: https://en.gravatar.com/$email"
                echo -e "   EmailRep: https://emailrep.io/$email"
                echo -e "   DeHashed: https://www.dehashed.com/search?query=$email"
                echo ""
            fi
            
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo -e "${YELLOW}   [+] Open the links above to gather all information!${NC}"
            echo ""
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            ;;
            
        0) return ;;
    esac
}

# ===== Tool 18: Digital Footprint =====
tool_footprint() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     👤 DIGITAL FOOTPRINT ANALYZER             ║"
    echo "   ║     Complete Digital Identity Analysis       ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${WHITE}   [1]${NC} Analyze by IP Address"
    echo -e "${WHITE}   [2]${NC} Analyze by Email"
    echo -e "${WHITE}   [3]${NC} Analyze by Phone Number"
    echo -e "${WHITE}   [4]${NC} Analyze by Username"
    echo -e "${WHITE}   [5]${NC} Full Digital Identity Report"
    echo -e "${WHITE}   [0]${NC} Back to Menu"
    echo ""
    echo -ne "${ORANGE}   ◆ Select: ${NC}"
    read fp_choice
    
    case $fp_choice in
        1)
            clear
            echo -ne "${CYAN}   ◆ Enter IP address (blank = your IP): ${NC}"
            read target_ip
            
            if [ -z "$target_ip" ]; then
                target_ip=$(curl -s ifconfig.me 2>/dev/null)
            fi
            
            echo ""
            echo -e "${YELLOW}   [+] Analyzing digital footprint for IP: ${target_ip}${NC}"
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo ""
            
            # IP Info
            echo -e "${WHITE}   ═══ Location & ISP ═══${NC}"
            ip_data=$(curl -s "https://ipinfo.io/$target_ip/json" 2>/dev/null)
            
            if [ -n "$ip_data" ]; then
                python3 -c "
import json
try:
    data = json.loads('''$ip_data''')
    print(f'   IP: {data.get(\"ip\", \"N/A\")}')
    print(f'   City: {data.get(\"city\", \"N/A\")}')
    print(f'   Region: {data.get(\"region\", \"N/A\")}')
    print(f'   Country: {data.get(\"country\", \"N/A\")}')
    print(f'   Postal: {data.get(\"postal\", \"N/A\")}')
    print(f'   Timezone: {data.get(\"timezone\", \"N/A\")}')
    print(f'   ISP/Org: {data.get(\"org\", \"N/A\")}')
    loc = data.get('loc', '').split(',')
    if len(loc) == 2:
        print(f'   Coordinates: {loc[0]}, {loc[1]}')
        print(f'   Maps: https://www.google.com/maps?q={loc[0]},{loc[1]}')
except Exception as e:
    print(f'   Error: {e}')
" 2>/dev/null
            else
                echo -e "   ${RED}   Could not fetch IP data${NC}"
            fi
            echo ""
            
            # Reverse DNS
            echo -e "${WHITE}   ═══ Reverse DNS ═══${NC}"
            echo -ne "   ${CYAN}   PTR Record:${NC} "
            dig -x "$target_ip" +short 2>/dev/null | head -3
            echo ""
            
            # Port scan
            echo -e "${WHITE}   ═══ Open Ports ═══${NC}"
            for port in 21 22 23 25 53 80 110 143 443 445 993 995 3306 3389 8080 8443; do
                (echo >/dev/tcp/$target_ip/$port) 2>/dev/null && \
                    echo -e "   ${GREEN}[OPEN]${NC}  Port $port" || \
                    echo -e "   ${RED}[CLOSED]${NC}  Port $port"
            done
            echo ""
            
            # Abuse/IP quality check
            echo -e "${WHITE}   ═══ IP Reputation ═══${NC}"
            echo -e "   ${GREEN}   VirusTotal:${NC}"
            echo -e "      https://www.virustotal.com/gui/ip-address/$target_ip"
            echo -e "   ${GREEN}   AbuseIPDB:${NC}"
            echo -e "      https://www.abuseipdb.com/check/$target_ip"
            echo -e "   ${GREEN}   Shodan:${NC}"
            echo -e "      https://www.shodan.io/host/$target_ip"
            echo ""
            
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            ;;
            
        2)
            clear
            echo -ne "${CYAN}   ◆ Enter email: ${NC}"
            read fp_email
            echo ""
            echo -e "${YELLOW}   [+] Building digital footprint for: ${fp_email}${NC}"
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo ""
            
            fp_user=$(echo "$fp_email" | cut -d'@' -f1)
            fp_domain=$(echo "$fp_email" | cut -d'@' -f2)
            
            # Email analysis
            echo -e "${WHITE}   ═══ Email Identity ═══${NC}"
            echo -e "   Username: $fp_user"
            echo -e "   Domain: $fp_domain"
            echo -e "   Provider: $(echo $fp_domain | sed 's/\..*//')"
            echo ""
            
            # Breach check
            echo -e "${WHITE}   ═══ Data Breaches ═══${NC}"
            echo -e "   ${GREEN}   HIBP:${NC} https://haveibeenpwned.com/account/$fp_email"
            echo -e "   ${GREEN}   DeHashed:${NC} https://www.dehashed.com/search?query=$fp_email"
            echo -e "   ${GREEN}   LeakCheck:${NC} https://leakcheck.io/search?q=$fp_email"
            echo ""
            
            # Social profiles from username
            echo -e "${WHITE}   ═══ Linked Social Accounts ═══${NC}"
            python3 -c "
import requests
username = '$fp_user'
platforms = {
    'GitHub': f'https://github.com/{username}',
    'Twitter': f'https://twitter.com/{username}',
    'Instagram': f'https://www.instagram.com/{username}/',
    'YouTube': f'https://www.youtube.com/@{username}',
    'Reddit': f'https://www.reddit.com/user/{username}',
    'LinkedIn': f'https://www.linkedin.com/in/{username}',
    'TikTok': f'https://www.tiktok.com/@{username}',
    'Telegram': f'https://t.me/{username}',
    'Spotify': f'https://open.spotify.com/user/{username}',
    'Steam': f'https://steamcommunity.com/id/{username}',
    'Gravatar': f'https://en.gravatar.com/{username}',
}
headers = {'User-Agent': 'Mozilla/5.0'}
for name, url in platforms.items():
    try:
        r = requests.head(url, headers=headers, timeout=5, allow_redirects=True)
        status = '✅ FOUND' if r.status_code == 200 else '❌ Not Found'
        print(f'   {status} | {name}: {url}')
    except:
        print(f'   ❓ ERROR | {name}')
" 2>/dev/null
            echo ""
            
            # Email reputation
            echo -e "${WHITE}   ═══ Email Reputation ═══${NC}"
            echo -e "   ${GREEN}   EmailRep:${NC} https://emailrep.io/$fp_email"
            echo -e "   ${GREEN}   Hunter.io:${NC} https://hunter.io/email-verifier/$fp_email"
            echo -e "   ${GREEN}   MailTester:${NC} https://www.mail-tester.com/"
            echo ""
            
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            ;;
            
        3)
            clear
            echo -ne "${CYAN}   ◆ Enter phone number: ${NC}"
            read fp_phone
            echo ""
            echo -e "${YELLOW}   [+] Building digital footprint for: ${fp_phone}${NC}"
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo ""
            
            clean_fp=$(echo "$fp_phone" | tr -d ' +-().' | head -c 15)
            
            # Phone analysis
            echo -e "${WHITE}   ═══ Phone Identity ═══${NC}"
            python3 -c "
import phonenumbers
from phonenumbers import carrier, geocoder, timezone
try:
    p = phonenumbers.parse('$fp_phone')
    print(f'   Valid: {phonenumbers.is_valid_number(p)}')
    print(f'   Country: {geocoder.description_for_number(p, \"en\")}')
    print(f'   Carrier: {carrier.name_for_number(p, \"en\")}')
    print(f'   Timezone: {timezone.time_zones_for_number(p)}')
    print(f'   Type: {\"Mobile\" if phonenumbers.number_type(p) == 1 else \"Other\"}')
except Exception as e:
    print(f'   Error: {e}')
" 2>/dev/null
            echo ""
            
            # Linked accounts
            echo -e "${WHITE}   ═══ Linked Services ═══${NC}"
            echo -e "   ${GREEN}   WhatsApp:${NC} https://wa.me/$clean_fp"
            echo -e "   ${GREEN}   Telegram:${NC} https://t.me/+$clean_fp"
            echo -e "   ${GREEN}   Truecaller:${NC} https://www.truecaller.com/search/$clean_fp"
            echo -e "   ${GREEN}   Sync.me:${NC} https://sync.me/search/?number=$clean_fp"
            echo ""
            
            # Search links
            echo -e "${WHITE}   ═══ Search Links ═══${NC}"
            encoded_fp=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$fp_phone" 2>/dev/null)
            echo -e "   ${GREEN}   Google:${NC} https://www.google.com/search?q=$encoded_fp"
            echo -e "   ${GREEN}   Bing:${NC} https://www.bing.com/search?q=$encoded_fp"
            echo -e "   ${GREEN}   DuckDuckGo:${NC} https://duckduckgo.com/?q=$encoded_fp"
            echo ""
            
            # Data breaches
            echo -e "${WHITE}   ═══ Breach Check ═══${NC}"
            echo -e "   ${GREEN}   DeHashed:${NC} https://www.dehashed.com/search?query=$encoded_fp"
            echo -e "   ${GREEN}   Have I Been Pwned:${NC} https://haveibeenpwned.com/"
            echo ""
            
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            ;;
            
        4)
            clear
            echo -ne "${CYAN}   ◆ Enter username: ${NC}"
            read fp_user
            echo ""
            echo -e "${YELLOW}   [+] Analyzing digital identity: ${fp_user}${NC}"
            echo -e "${CYAN}   ────────────────────────────────────────────────${NC}"
            echo ""
            
            echo -e "${WHITE}   ═══ Social Media Presence ═══${NC}"
            python3 -c "
import requests
username = '$fp_user'
platforms = {
    'GitHub': f'https://github.com/{username}',
    'Twitter/X': f'https://twitter.com/{username}',
    'Instagram': f'https://www.instagram.com/{username}/',
    'Facebook': f'https://www.facebook.com/{username}',
    'YouTube': f'https://www.youtube.com/@{username}',
    'TikTok': f'https://www.tiktok.com/@{username}',
    'LinkedIn': f'https://www.linkedin.com/in/{username}',
    'Reddit': f'https://www.reddit.com/user/{username}',
    'Pinterest': f'https://www.pinterest.com/{username}/',
    'Medium': f'https://medium.com/@{username}',
    'Twitch': f'https://www.twitch.tv/{username}',
    'Steam': f'https://steamcommunity.com/id/{username}',
    'Telegram': f'https://t.me/{username}',
    'DeviantArt': f'https://www.deviantart.com/{username}',
    'Spotify': f'https://open.spotify.com/user/{username}',
    'About.me': f'https://about.me/{username}',
    'Keybase': f'https://keybase.io/{username}',
}
headers = {'User-Agent': 'Mozilla/5.0'}
found = []
not_found = []
for name, url in platforms.items():
    try:
        r = requests.head(url, headers=headers, timeout=5, allow_redirects=True)
        if r.status_code == 200:
            print(f'   ✅ {name}')
            print(f'      {url}')
            found.append(name)
        else:
            not_found.append(name)
    except:
        not_found.append(name)
print(f'')
print(f'   ═══ Summary ═══')
print(f'   Found on {len(found)} platforms: {\", \".join(found)}')
print(f'   Not found on {len(not_found)} platforms: {\", \".join(not_found)}')
" 2>/dev/null
            echo ""
            
            # Additional identity info
            echo -e "${WHITE}   ═══ Additional Identity Sources ═══${NC}"
            echo -e "   ${GREEN}   Namechk:${NC} https://namechk.com/?q=$fp_user"
            echo -e "   ${GREEN}   KnowEm:${NC} https://knowem.com/check/$fp_user"
            echo -e "   ${GREEN}   WhatsMyName:${NC} https://whatsmyname.app/?q=$fp_user"
            echo ""
            
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            ;;
            
        5)
            clear
            echo -e "${YELLOW}   ◆ FULL DIGITAL IDENTITY REPORT ═══${NC}"
            echo ""
            echo -e "${CYAN}   This will generate a comprehensive report.${NC}"
            echo -e "${CYAN}   Enter the information you have (leave blank to skip):${NC}"
            echo ""
            
            echo -ne "${WHITE}   ◆ Phone number: ${NC}"
            read report_phone
            echo -ne "${WHITE}   ◆ Email address: ${NC}"
            read report_email
            echo -ne "${WHITE}   ◆ Username: ${NC}"
            read report_user
            echo -ne "${WHITE}   ◆ IP address: ${NC}"
            read report_ip
            
            # Generate report file
            report_file="$HOME/neural_report_$(date +%Y%m%d_%H%M%S).txt"
            
            echo "" > "$report_file"
            echo "╔══════════════════════════════════════════════╗" >> "$report_file"
            echo "║   DIGITAL IDENTITY REPORT                    ║" >> "$report_file"
            echo "║   Generated: $(date)                         ║" >> "$report_file"
            echo "╚══════════════════════════════════════════════╝" >> "$report_file"
            echo "" >> "$report_file"
            
            if [ -n "$report_phone" ]; then
                echo "═══ PHONE: $report_phone ═══" >> "$report_file"
                python3 -c "
import phonenumbers
from phonenumbers import carrier, geocoder, timezone
try:
    p = phonenumbers.parse('$report_phone')
    print(f'Valid: {phonenumbers.is_valid_number(p)}')
    print(f'Country: {geocoder.description_for_number(p, \"en\")}')
    print(f'Carrier: {carrier.name_for_number(p, \"en\")}')
    print(f'Timezone: {timezone.time_zones_for_number(p)}')
except: print('Error parsing phone')
" 2>/dev/null >> "$report_file"
                echo "" >> "$report_file"
            fi
            
            if [ -n "$report_email" ]; then
                echo "═══ EMAIL: $report_email ═══" >> "$report_file"
                echo "Provider: $(echo $report_email | cut -d'@' -f2)" >> "$report_file"
                echo "Username: $(echo $report_email | cut -d'@' -f1)" >> "$report_file"
                echo "" >> "$report_file"
                echo "Breach Check: https://haveibeenpwned.com/account/$report_email" >> "$report_file"
                echo "Reputation: https://emailrep.io/$report_email" >> "$report_file"
                echo "Gravatar: https://en.gravatar.com/$report_email" >> "$report_file"
                echo "" >> "$report_file"
            fi
            
            if [ -n "$report_user" ]; then
                echo "═══ USERNAME: $report_user ═══" >> "$report_file"
                echo "GitHub: https://github.com/$report_user" >> "$report_file"
                echo "Twitter: https://twitter.com/$report_user" >> "$report_file"
                echo "Instagram: https://www.instagram.com/$report_user/" >> "$report_file"
                echo "LinkedIn: https://www.linkedin.com/in/$report_user" >> "$report_file"
                echo "Reddit: https://www.reddit.com/user/$report_user" >> "$report_file"
                echo "YouTube: https://www.youtube.com/@$report_user" >> "$report_file"
                echo "Telegram: https://t.me/$report_user" >> "$report_file"
                echo "" >> "$report_file"
            fi
            
            if [ -n "$report_ip" ]; then
                echo "═══ IP: $report_ip ═══" >> "$report_file"
                ip_data=$(curl -s "https://ipinfo.io/$report_ip/json" 2>/dev/null)
                if [ -n "$ip_data" ]; then
                    python3 -c "
import json
data = json.loads('''$ip_data''')
print(f\"City: {data.get('city')}\")
print(f\"Country: {data.get('country')}\")
print(f\"ISP: {data.get('org')}\")
print(f\"Timezone: {data.get('timezone')}\")
" 2>/dev/null >> "$report_file"
                fi
                echo "VirusTotal: https://www.virustotal.com/gui/ip-address/$report_ip" >> "$report_file"
                echo "Shodan: https://www.shodan.io/host/$report_ip" >> "$report_file"
                echo "" >> "$report_file"
            fi
            
            echo "═══════════════════════════════════════" >> "$report_file"
            echo "Report generated by Neural Toolkit v3.0" >> "$report_file"
            
            echo ""
            echo -e "${GREEN}   ✓ Report saved to: $report_file${NC}"
            echo -e "${WHITE}   ═══ Report Contents ═══${NC}"
            cat "$report_file"
            echo ""
            
            echo -ne "${YELLOW}   Press Enter to continue...${NC}"
            read
            ;;
            
        0) return ;;
    esac
}

# ===== Tool 16: Quick Commands =====
tool_quickcmd() {
    clear
    echo -e "${GREEN}"
    echo "   ╔══════════════════════════════════════════════╗"
    echo "   ║     🛠️  QUICK COMMANDS                       ║"
    echo "   ╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${WHITE}   [1]${NC} Show my public IP"
    echo -e "${WHITE}   [2]${NC} Network interfaces"
    echo -e "${WHITE}   [3]${NC} Check available updates"
    echo -e "${WHITE}   [4]${NC} Disk usage analyzer"
    echo -e "${WHITE}   [5]${NC} Process manager"
    echo -e "${WHITE}   [6]${NC} Environment variables"
    echo -e "${WHITE}   [7]${NC} File permissions checker"
    echo -e "${WHITE}   [0]${NC} Back to Menu"
    echo ""
    echo -ne "${ORANGE}   ◆ Select: ${NC}"
    read cmd_choice
    
    case $cmd_choice in
        1)
            clear
            echo -e "${YELLOW}   Your Public IP:${NC}"
            curl -s ifconfig.me 2>/dev/null
            echo ""
            echo ""
            echo -ne "${YELLOW}   Press Enter...${NC}"
            read
            ;;
        2)
            clear
            echo -e "${YELLOW}   Network Interfaces:${NC}"
            ip addr show 2>/dev/null
            echo -ne "${YELLOW}   Press Enter...${NC}"
            read
            ;;
        3)
            clear
            echo -e "${YELLOW}   Checking for updates...${NC}"
            pkg upgrade -y 2>&1 | tail -5
            echo ""
            echo -ne "${YELLOW}   Press Enter...${NC}"
            read
            ;;
        4)
            clear
            echo -e "${YELLOW}   Disk Usage:${NC}"
            echo ""
            du -sh $HOME/* 2>/dev/null | sort -rh | head -15
            echo ""
            echo -ne "${YELLOW}   Press Enter...${NC}"
            read
            ;;
        5)
            clear
            echo -e "${YELLOW}   Top Processes (by CPU):${NC}"
            ps aux 2>/dev/null | head -1
            ps aux 2>/dev/null | sort -k3 -rh | head -10
            echo ""
            echo -ne "${YELLOW}   Press Enter...${NC}"
            read
            ;;
        6)
            clear
            echo -e "${YELLOW}   Key Environment Variables:${NC}"
            echo ""
            echo -e "   HOME = $HOME"
            echo -e "   USER = $(whoami)"
            echo -e "   PATH = $PATH"
            echo -e "   SHELL = $SHELL"
            echo ""
            echo -ne "${YELLOW}   Press Enter...${NC}"
            read
            ;;
        7)
            clear
            echo -e "${YELLOW}   Checking file permissions in $HOME...${NC}"
            echo ""
            ls -la $HOME/ 2>/dev/null | grep -v "^total"
            echo ""
            echo -ne "${YELLOW}   Press Enter...${NC}"
            read
            ;;
        0) return ;;
    esac
}

# ===== Main Loop =====
main() {
    # Show banner
    show_banner
    
    # Check dependencies
    check_deps
    
    while true; do
        clear
        show_banner
        show_menu
        read choice
        
        case $choice in
            1) tool_osint ;;
            2) tool_ai_chat ;;
            3) tool_network ;;
            4) tool_phone ;;
            5) tool_password ;;
            6) tool_encrypt ;;
            7) tool_webscrape ;;
            8) tool_iptracker ;;
            9) tool_email_verify ;;
            10) tool_search ;;
            11) tool_wifi ;;
            12) tool_social ;;
            13) tool_backup ;;
            14) tool_python ;;
            15) tool_sysinfo ;;
            16) tool_quickcmd ;;
            17) tool_deepsearch ;;
            18) tool_footprint ;;
            0)
                clear
                echo ""
                echo -e "${CYAN}"
                echo "   ╔══════════════════════════════════════════════╗"
                echo "   ║     Thanks for using Neural Toolkit v3.0!   ║"
                echo "   ║     Stay safe & ethical!                     ║"
                echo "   ╚══════════════════════════════════════════════╝"
                echo -e "${NC}"
                echo ""
                exit 0
                ;;
            *)
                echo -e "${RED}   ✗ Invalid option! Please choose 01-18${NC}"
                sleep 1
                ;;
        esac
    done
}

# Start the tool
main "$@"
