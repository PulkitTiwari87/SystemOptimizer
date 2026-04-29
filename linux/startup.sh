#!/usr/bin/env bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/utils.sh"

show_header "Startup Apps Manager (Linux)"

echo -e "${CYAN}Listing User Autostart Applications (~/.config/autostart):${NC}"
if [ -d "$HOME/.config/autostart" ]; then
    for f in "$HOME/.config/autostart/"*.desktop; do
        if [ -f "$f" ]; then
            name=$(grep "^Name=" "$f" | cut -d= -f2)
            exec_cmd=$(grep "^Exec=" "$f" | cut -d= -f2)
            echo -e " - ${YELLOW}$name${NC} -> $exec_cmd"
        fi
    done
else
    echo "No user autostart applications found."
fi

echo ""
echo -e "${CYAN}Listing Enabled System Services (top 10):${NC}"
if command -v systemctl >/dev/null; then
    systemctl list-unit-files --state=enabled --type=service | head -n 12
else
    echo "systemctl not found."
fi

echo ""
echo -e "${YELLOW}[NOTE] To safely disable startup apps, please use your Desktop Environment's startup manager${NC}"
echo -e "${YELLOW}or systemctl disable <service>.${NC}"
write_log "User viewed startup applications."
