#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Rashi Bhatt | Registration: 24BCE10636

today() {
    date '+%d %B %Y'
}

echo "=============================================="
echo "     Open Source Manifesto Generator"
echo "     Student: Rashi Bhatt | 24BCE10636"
echo "     Chosen Software: Git"
echo "=============================================="
echo ""
echo "  Answer three questions for your manifesto."
echo ""

read -p "  1. Name one open-source tool you use every day: " TOOL
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "  3. Name one thing you would build and share freely: " BUILD

DATE=$(today)
USER_NAME=$(whoami)
OUTPUT="manifesto_${USER_NAME}.txt"

echo ""
echo "--- Generating your manifesto... ---"
echo ""

echo "==============================================" > "$OUTPUT"
echo "     MY OPEN SOURCE MANIFESTO"               >> "$OUTPUT"
echo "     Generated on: $DATE"                    >> "$OUTPUT"
echo "     By: $USER_NAME"                         >> "$OUTPUT"
echo "==============================================" >> "$OUTPUT"
echo ""                                             >> "$OUTPUT"
echo "Every day, I rely on $TOOL — a tool built not for profit," >> "$OUTPUT"
echo "but for people. To me, freedom in software means $FREEDOM:" >> "$OUTPUT"
echo "the right to read, change, share, and improve the code"    >> "$OUTPUT"
echo "that shapes the world around us."                          >> "$OUTPUT"
echo ""                                                          >> "$OUTPUT"
echo "One day I want to build $BUILD and share it freely —"      >> "$OUTPUT"
echo "so others may stand on my shoulders, just as I have"       >> "$OUTPUT"
echo "stood on the shoulders of those who built Git, Linux,"     >> "$OUTPUT"
echo "and every open-source tool that makes computing possible." >> "$OUTPUT"
echo ""                                                          >> "$OUTPUT"
echo "Open source is not just a license. It is a philosophy:"   >> "$OUTPUT"
echo "knowledge shared is knowledge multiplied."                 >> "$OUTPUT"
echo ""                                                          >> "$OUTPUT"
echo "-- $USER_NAME | OSS Capstone | VIT"                       >> "$OUTPUT"
echo "==============================================" >> "$OUTPUT"

echo "  [✔] Manifesto saved to: $OUTPUT"
echo ""
cat "$OUTPUT"
echo ""
echo "=============================================="
