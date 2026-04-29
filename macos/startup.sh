#!/usr/bin/env bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/utils.sh"

show_header "Startup Apps Manager (macOS)"

echo -e "${CYAN}Listing User Login Items:${NC}"
# Use osascript to get login items
ITEMS=$(osascript -e 'tell application "System Events" to get name of login items' 2>/dev/null)
if [ -n "$ITEMS" ]; then
    echo "$ITEMS" | sed 's/, /\n - /g' | sed 's/^/ - /'
else
    echo " - No login items found or permissions denied."
fi

echo ""
echo -e "${CYAN}Listing User LaunchAgents (~/Library/LaunchAgents):${NC}"
if [ -d "$HOME/Library/LaunchAgents" ]; then
    for f in "$HOME/Library/LaunchAgents/"*.plist; do
        if [ -f "$f" ]; then
            echo " - $(basename "$f")"
        fi
    done
fi

echo ""
echo -e "${YELLOW}[NOTE] To safely disable startup apps, please use System Settings -> General -> Login Items.${NC}"
write_log "User viewed startup applications."
