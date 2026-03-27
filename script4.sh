#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Rashi Bhatt | Registration: 24BCE10636
# Course: Open Source Software | Chosen Software: Git
# Description: Reads a log file line by line, counts keyword
#              occurrences, and prints the last 5 matches.
# Usage:       ./script4_log_analyzer.sh <logfile> [keyword]
# Example:     ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# --- Accept log file path as first argument ---
LOGFILE=$1

# --- Accept keyword as second argument; default is 'error' ---
KEYWORD=${2:-"error"}

# --- Counter variable to track matches ---
COUNT=0

echo "=============================================="
echo "     Log File Analyzer"
echo "     Student: Rashi Bhatt | 24BCE10636"
echo "=============================================="
echo ""

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "[!] Usage: $0 <logfile> [keyword]"
    echo "    Example: $0 /var/log/syslog error"
    echo ""
    # --- On WSL, /var/log/syslog may not exist; suggest alternatives ---
    echo "[i] Common log files on Ubuntu/WSL:"
    echo "    /var/log/dpkg.log   — package install history"
    echo "    /var/log/apt/history.log — apt command history"
    echo "    /var/log/auth.log   — authentication events"
    exit 1
fi

# --- do-while style retry: check if the file exists, retry once ---
ATTEMPT=1
while [ $ATTEMPT -le 2 ]; do
    if [ -f "$LOGFILE" ]; then
        break  # File found, exit retry loop
    else
        echo "[!] Attempt $ATTEMPT: File '$LOGFILE' not found."
        if [ $ATTEMPT -eq 1 ]; then
            echo "    Retrying once more..."
            sleep 1
        else
            echo "    File does not exist after retry. Exiting."
            exit 1
        fi
    fi
    ATTEMPT=$((ATTEMPT + 1))
done

# --- Check if the file is empty ---
if [ ! -s "$LOGFILE" ]; then
    echo "[!] The file '$LOGFILE' is empty. No analysis possible."
    exit 1
fi

echo "  Log File  : $LOGFILE"
echo "  Keyword   : '$KEYWORD'"
echo ""
echo "--- Scanning log file line by line ---"

# --- while-read loop: reads the file one line at a time ---
while IFS= read -r LINE; do
    # --- if-then: check if the current line contains the keyword (case-insensitive) ---
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))  # Increment counter for each match
    fi
done < "$LOGFILE"

# --- Print the total count summary ---
echo ""
echo "  Keyword '$KEYWORD' found $COUNT time(s) in: $LOGFILE"
echo ""

# --- Print the last 5 lines that match the keyword ---
echo "--- Last 5 matching lines ---"
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -z "$MATCHES" ]; then
    echo "  (No matching lines found)"
else
    # Print each match with a line prefix
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
fi

echo ""
echo "=============================================="

