#!/usr/bin/env bash
# Salarvand System Management Tools
set -uo pipefail
export LC_ALL=C

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m'

CURRENT_DOWNLOAD=""
cleanup() {
    [[ -n "$CURRENT_DOWNLOAD" && -f "$CURRENT_DOWNLOAD" ]] && rm -f "$CURRENT_DOWNLOAD"
}
trap cleanup EXIT

check_root() {
    if [[ ${EUID:-$(id -u)} -ne 0 ]]; then
        echo -e "${RED}This script must be run as root.${NC}"
        echo -e "Please run with: ${YELLOW}sudo bash Menu.sh${NC}"
        exit 1
    fi
}

show_banner() {
    echo -e "${BLUE}════════════════════════════════════════${NC}"
    echo -e "${WHITE}         System Management Tools        ${NC}"
    echo -e "${BLUE}════════════════════════════════════════${NC}"
    echo
}

clear_screen() {
    clear 2>/dev/null || true
    show_banner
}

show_description() {
    case "$1" in
        1) echo -e "   ${CYAN}└─ UFW Firewall Manager (SSH-safe)${NC}" ;;
        2) echo -e "   ${CYAN}└─ Hetzner Abuse Handler (safe/atomic)${NC}" ;;
        3) echo -e "   ${CYAN}└─ Config VPS for Direct${NC}" ;;
        4) echo -e "   ${CYAN}└─ Automated Reboot${NC}" ;;
        5) echo -e "   ${CYAN}└─ HAProxy Load Balancer${NC}" ;;
        6) echo -e "   ${CYAN}└─ Unbound DNS Resolver${NC}" ;;
        7) echo -e "   ${CYAN}└─ Server Defender (SSH lockout protection)${NC}" ;;
        8) echo -e "   ${CYAN}└─ AS-BBR Network Optimizer${NC}" ;;
        9) echo -e "   ${CYAN}└─ Enable Root SSH Access${NC}" ;;
        10) echo -e "   ${CYAN}└─ Fail2Ban Setup${NC}" ;;
        11) echo -e "   ${CYAN}└─ Port Forwarder (Xray)${NC}" ;;
        12) echo -e "   ${CYAN}└─ AS-Tunnel (Traefik)${NC}" ;;
        13) echo -e "   ${CYAN}└─ 6to4 Tunnel${NC}" ;;
    esac
}

show_menu() {
    echo -e "${YELLOW}Available Tools:${NC}"
    echo
    local i
    for i in 1 2 3 4 5 6 7 8 9 10 11 12 13; do
        echo -e "${GREEN}${i})${NC} $(case "$i" in
            1) echo 'UFW Manager' ;;
            2) echo 'Hetzner Abuse' ;;
            3) echo 'Config VPS for Direct' ;;
            4) echo 'Automated Reboot' ;;
            5) echo 'HAProxy Setup' ;;
            6) echo 'Unbound DNS' ;;
            7) echo 'Server Defender' ;;
            8) echo 'AS-BBR Network Optimizer' ;;
            9) echo 'Enable Root SSH' ;;
            10) echo 'Fail2Ban Setup' ;;
            11) echo 'Port Forwarder' ;;
            12) echo 'AS-Tunnel' ;;
            13) echo '6to4 Tunnel' ;;
        esac)"
        show_description "$i"
        echo
    done
    echo -e "${RED}0)${NC} Exit"
    echo
    echo -e "${BLUE}────────────────────────────────────────${NC}"
    echo -e "${YELLOW}Enter your choice [0-13]:${NC} \c"
}

run_remote_script() {
    local name="$1" url="$2" tmp rc=0
    tmp=$(mktemp /tmp/salarvand-tool.XXXXXX.sh)
    CURRENT_DOWNLOAD="$tmp"
    echo -e "${YELLOW}Downloading ${name}...${NC}"
    if ! curl -fsSL --retry 3 --retry-delay 2 "$url" -o "$tmp"; then
        echo -e "${RED}[ERROR]${NC} Failed to download ${name}. The error above is the real cause." >&2
        rm -f "$tmp"
        CURRENT_DOWNLOAD=""
        return 1
    fi
    if [[ ! -s "$tmp" ]]; then
        echo -e "${RED}[ERROR]${NC} Downloaded file for ${name} is empty." >&2
        rm -f "$tmp"
        CURRENT_DOWNLOAD=""
        return 1
    fi
    if ! bash -n "$tmp"; then
        echo -e "${RED}[ERROR]${NC} Downloaded ${name} script has a syntax error and was not run." >&2
        rm -f "$tmp"
        CURRENT_DOWNLOAD=""
        return 1
    fi

    echo -e "${YELLOW}Running ${name}...${NC}"
    if bash "$tmp"; then
        rc=0
    else
        rc=$?
        echo -e "${RED}[ERROR]${NC} ${name} failed with exit code ${rc}." >&2
    fi
    rm -f "$tmp"
    CURRENT_DOWNLOAD=""
    return "$rc"
}

run_script() {
    clear_screen
    local name="" url=""
    case "$1" in
        1)
            name="UFW Manager"
            url="https://raw.githubusercontent.com/Salarvand-Education/Auto-ufw/main/ufw.sh"
            ;;
        2)
            name="Hetzner Abuse Handler"
            url="https://raw.githubusercontent.com/Salarvand-Education/Hetzner-Abuse/main/Abuse.sh"
            ;;
        3)
            name="VPS Configuration for Direct"
            url="https://raw.githubusercontent.com/Salarvand-Education/Direct/main/Direct.sh"
            ;;
        4)
            name="Automated Reboot"
            url="https://raw.githubusercontent.com/Salarvand-Education/Areboot/main/Install.sh"
            ;;
        5)
            name="HAProxy Setup"
            url="https://raw.githubusercontent.com/Salarvand-Education/Haproxy/main/Haproxy.sh"
            ;;
        6)
            name="Unbound DNS Setup"
            url="https://raw.githubusercontent.com/Salarvand-Education/Unbound/main/install.sh"
            ;;
        7)
            name="Server Defender"
            url="https://raw.githubusercontent.com/Salarvand-Education/Server-Defender/main/install.sh"
            ;;
        8)
            name="AS-BBR Network Optimizer"
            url="https://raw.githubusercontent.com/Salarvand-Education/AS-BBR/main/AS-BBR.sh"
            ;;
        9)
            name="Enable Root SSH"
            url="https://raw.githubusercontent.com/Salarvand-Education/Enable-Root/main/Run.sh"
            ;;
        10)
            name="Fail2Ban Setup"
            url="https://raw.githubusercontent.com/Salarvand-Education/fail2ban/main/fail2ban.sh"
            ;;
        11)
            name="Port Forwarder"
            url="https://raw.githubusercontent.com/Salarvand-Education/Port-forwarder/main/install.sh"
            ;;
        12)
            name="AS-Tunnel"
            url="https://raw.githubusercontent.com/Salarvand-Education/AS-Tunnel/main/menu.sh"
            ;;
        13)
            name="6to4 Tunnel"
            url="https://raw.githubusercontent.com/Salarvand-Education/6to4/main/install.sh"
            ;;
        *) return 2 ;;
    esac
    run_remote_script "$name" "$url"
}

main() {
    check_root
    while true; do
        clear_screen
        show_menu
        local choice
        read -r choice
        case "$choice" in
            [1-9]|1[0-3])
                if ! run_script "$choice"; then
                    echo -e "${RED}The selected tool did not complete successfully.${NC}"
                fi
                echo
                read -r -p "Press Enter to return to main menu..."
                ;;
            0)
                clear 2>/dev/null || true
                echo -e "${GREEN}Thank you for using System Management Tools!${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}Invalid option. Please try again.${NC}"
                sleep 2
                ;;
        esac
    done
}

main "$@"