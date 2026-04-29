#!/usr/bin/env bash
MODE="${1:-Interactive}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/utils.sh"

show_header "Temporary File Cleaner (Linux)"

PATHS_TO_CLEAN=("/tmp" "/var/tmp" "$HOME/.cache")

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
        # Estimate size
        size=$(du -sh "$path" 2>/dev/null | cut -f1)
        echo "Found $size of temporary files."
        
        if [ "$CONFIRM" = "DryRun" ]; then
            write_log "Dry Run: Found $size in $path"
        else
            echo "Cleaning $path..."
            # Clean safely (don't delete the directory itself, just contents)
            find "$path" -mindepth 1 -delete 2>/dev/null
            write_log "Cleaned $path."
        fi
    fi
done

if [ "$MODE" = "Deep" ] && [ "$CONFIRM" != "DryRun" ]; then
    echo -e "${CYAN}Running package manager cleanup...${NC}"
    if command -v apt-get >/dev/null; then
        sudo apt-get clean 2>/dev/null
        write_log "Ran apt-get clean"
    elif command -v dnf >/dev/null; then
        sudo dnf clean all 2>/dev/null
        write_log "Ran dnf clean all"
    fi
fi

if [ "$CONFIRM" != "DryRun" ]; then
    echo -e "${GREEN}Cleanup Complete!${NC}"
else
    echo -e "${CYAN}Dry Run Complete.${NC}"
fi
