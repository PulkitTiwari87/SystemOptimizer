#!/usr/bin/env bash
# ===================================================
# Linux Utilities for System Optimizer Toolkit
# ===================================================

# ANSI colors
export RED='\033[0;31m'
export GREEN='\033[0;32m'
export YELLOW='\033[1;33m'
export CYAN='\033[0;36m'
export NC='\033[0m' # No Color

write_log() {
    local message="$1"
    local level="${2:-INFO}"
    local log_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../" && pwd)/logs"
    
    mkdir -p "$log_dir"
    local date_str=$(date +"%Y-%m-%d")
    local time_str=$(date +"%Y-%m-%d %H:%M:%S")
    local log_file="$log_dir/optimization_${date_str}.log"
    
    echo "[$time_str] [$level] $message" >> "$log_file"
}

show_header() {
    clear
    echo -e "${CYAN}===================================================${NC}"
    echo -e "${CYAN}   $1${NC}"
    echo -e "${CYAN}===================================================${NC}"
    echo ""
}
