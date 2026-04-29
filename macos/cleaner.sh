#!/usr/bin/env bash
MODE="${1:-Interactive}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/utils.sh"

show_header "Temporary File Cleaner (macOS)"

PATHS_TO_CLEAN=("/tmp" "$HOME/Library/Caches")

if [ "$MODE" = "Deep" ]; then
    PATHS_TO_CLEAN+=("$HOME/Library/Logs")
fi

CONFIRM="Y"
if [ "$MODE" = "Interactive" ] || [ "$MODE" = "Deep" ]; then
    read -p "Do you want to preview files to delete (Dry Run) or proceed? (DryRun/Y/N): " CONFIRM
fi

if [ "$CONFIRM" = "N" ] || [ "$CONFIRM" = "n" ]; then
    write_log "Cleaner aborted by user."
    echo -e "${YELLOW}Aborted.${NC}"
    exit 0
fi

for path in "${PATHS_TO_CLEAN[@]}"; do
    if [ -d "$path" ]; then
        echo -e "${CYAN}Checking $path...${NC}"
        size=$(du -sh "$path" 2>/dev/null | cut -f1)
        echo "Found $size of temporary files."
        
        if [ "$CONFIRM" = "DryRun" ]; then
            write_log "Dry Run: Found $size in $path"
        else
            echo "Cleaning $path..."
            find "$path" -mindepth 1 -delete 2>/dev/null
            write_log "Cleaned $path."
        fi
    fi
done

if [ "$CONFIRM" != "DryRun" ]; then
    echo -e "${GREEN}Cleanup Complete!${NC}"
else
    echo -e "${CYAN}Dry Run Complete.${NC}"
fi
