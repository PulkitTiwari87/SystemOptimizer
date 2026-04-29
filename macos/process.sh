#!/usr/bin/env bash
MODE="${1:-Interactive}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/utils.sh"

show_header "Background Process Optimizer (macOS)"

TARGET_APPS=("Google Chrome" "Firefox" "Slack" "Discord" "Spotify" "Microsoft Teams" "EpicGamesLauncher")

if [ "$MODE" = "Quick" ]; then
    echo -e "${CYAN}Running in Quick Mode - Will prompt for closure of heavy apps...${NC}"
fi

for app in "${TARGET_APPS[@]}"; do
    pids=$(pgrep -i "$app")
    if [ -n "$pids" ]; then
        echo -e "${YELLOW}Found '$app' running.${NC}"
        
        ACTION="Y"
        if [ "$MODE" != "Auto" ]; then
            read -p "Do you want to safely close $app? (Y/N): " ACTION
        fi
        
        if [ "$ACTION" = "Y" ] || [ "$ACTION" = "y" ]; then
            echo "Closing $app..."
            osascript -e "quit app \"$app\"" 2>/dev/null || pkill -i "$app"
            write_log "Terminated process: $app"
            echo -e "${GREEN}Closed $app.${NC}"
        else
            write_log "Skipped process: $app"
            echo -e "${NC}Skipped $app.${NC}"
        fi
    fi
done
echo -e "${GREEN}Process Optimization Complete.${NC}"
