#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <path_to_log_file>"
    exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File '$LOG_FILE' not found!"
    exit 1
fi

# Always save reports in a dedicated folder regardless of where the script is called from
REPORT_DIR="$HOME/linux-projects/log-analyzer/reports"
mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/report_$(date +%Y%m%d_%H%M%S).txt"

{
    echo "=========================================="
    echo "WEB SERVER LOG ANALYSIS REPORT"
    echo "File Analyzed : $LOG_FILE"
    echo "Generated At  : $(date '+%Y-%m-%d %H:%M:%S')"
    echo "=========================================="

    echo -e "\n[1] TRAFFIC SUMMARY"
    echo "Total Requests      : $(wc -l < "$LOG_FILE")"
    echo "Successful (200)    : $(grep -c " 200 " "$LOG_FILE")"
    echo "Failed Logins (401) : $(grep -c " 401 " "$LOG_FILE")"
    echo "Not Found (404)     : $(grep -c " 404 " "$LOG_FILE")"
    echo "Server Errors (500) : $(grep -c " 500 " "$LOG_FILE")"

    echo -e "\n[2] TOP REQUESTED URLS"
    awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr

    echo -e "\n[3] POTENTIAL BRUTE-FORCE ATTACKERS (401 Errors)"
    grep " 401 " "$LOG_FILE" | awk '{print $1}' | sort | uniq -c | sort -nr

    echo -e "\n[4] CRITICAL SERVER ERRORS (500 Details)"
    grep " 500 " "$LOG_FILE"

    echo -e "\n=========================================="
} > "$REPORT_FILE"
