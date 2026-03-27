#!/bin/bash
# Script 4: Log File Analyzer
# Author: Rashi Bhatt | Registration: 24BCE10636
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]

LOGFILE=$1
KEYWORD=${2:-"error"}
COUNT=0

echo "=============================================="
echo "     Log File Analyzer"
echo "     Student: Rashi Bhatt | 24BCE10636"
echo "=============================================="
echo ""

if [ -z "$LOGFILE" ]; then
    echo "[!] Usage: $0 <logfile> [keyword]"
    echo "    Example: $0 /var/log/dpkg.log error"
    exit 1
fi

ATTEMPT=1
while [ $ATTEMPT -le 2 ]; do
    if [ -f "$LOGFILE" ]; then
        break
    else
        echo "[!] Attempt $ATTEMPT: File '$LOGFILE' not found."
        if [ $ATTEMPT -eq 1 ]; then
            echo "    Retrying..."
            sleep 1
        else
            echo "    File does not exist. Exiting."
            exit 1
        fi
    fi
    ATTEMPT=$((ATTEMPT + 1))
done

if [ ! -s "$LOGFILE" ]; then
    echo "[!] The file '$LOGFILE' is empty."
    exit 1
fi

echo "  Log File  : $LOGFILE"
echo "  Keyword   : '$KEYWORD'"
echo ""
echo "--- Scanning log file line by line ---"

while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo ""
echo "  Keyword '$KEYWORD' found $COUNT time(s) in: $LOGFILE"
echo ""
echo "--- Last 5 matching lines ---"
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -z "$MATCHES" ]; then
    echo "  (No matching lines found)"
else
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
fi

echo ""
echo "=============================================="
