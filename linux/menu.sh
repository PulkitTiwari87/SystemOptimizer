#!/usr/bin/env bash
# ===================================================
# Main Linux Menu for System Optimizer Toolkit
# ===================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/utils.sh"

write_log "System Optimizer Menu Launched (Linux)"

while true; do
    show_header "System Optimizer Toolkit (Linux)"
    echo -e "${YELLOW}1. Quick Optimize (Clean temp files, stop basic heavy apps)${NC}"
    echo -e "${YELLOW}2. Deep Clean (Clear all caches, apt cache, etc.)${NC}"
    echo -e "${YELLOW}3. Manage Background Processes (Gaming Mode)${NC}"
    echo -e "${YELLOW}4. Manage Startup Apps${NC}"
    echo -e "${YELLOW}5. View System Usage${NC}"
    echo -e "${RED}6. Exit${NC}"
    echo ""
    read -p "Select an option (1-6): " choice
    
    case $choice in
        1)
            write_log "User selected Quick Optimize"
            bash "$SCRIPT_DIR/cleaner.sh" "Quick"
            bash "$SCRIPT_DIR/process.sh" "Quick"
            read -p "Press enter to continue..."
            ;;
        2)
            write_log "User selected Deep Clean"
            bash "$SCRIPT_DIR/cleaner.sh" "Deep"
            read -p "Press enter to continue..."
            ;;
        3)
            write_log "User selected Manage Background Processes"
            bash "$SCRIPT_DIR/process.sh" "Interactive"
            read -p "Press enter to continue..."
            ;;
        4)
            write_log "User selected Manage Startup Apps"
            bash "$SCRIPT_DIR/startup.sh"
            read -p "Press enter to continue..."
            ;;
        5)
            write_log "User selected View System Usage"
            show_header "Current System Usage"
            echo -e "${CYAN}Top Memory Consumers:${NC}"
            ps -eo pid,cmd,%mem,%cpu --sort=-%mem | head -n 10
            echo ""
            echo -e "${CYAN}Overall RAM Usage:${NC}"
            free -m | awk 'NR==2{printf "Memory Usage: %s/%sMB (%.2f%%)\n", $3,$2,$3*100/$2 }'
            echo ""
            read -p "Press enter to continue..."
            ;;
        6)
            write_log "User exited the application"
            echo -e "${GREEN}Exiting...${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid option. Please try again.${NC}"
            sleep 2
            ;;
    esac
done
