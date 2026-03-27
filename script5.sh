#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Rashi Bhatt | Registration: 24BCE10636
# Course: Open Source Software | Chosen Software: Git
# Description: Interactively asks the user 3 questions and
#              generates a personalised open-source manifesto,
#              saving it to a .txt file.
# ============================================================

# --- Alias concept demonstrated (commented, as aliases work in .bashrc) ---
# alias today='date +"%d %B %Y"'
# In a script context, we use a function to achieve the same:
today() {
    date '+%d %B %Y'
}

echo "=============================================="
echo "     Open Source Manifesto Generator"
echo "     Student: Rashi Bhatt | 24BCE10636"
echo "     Chosen Software: Git"
echo "=============================================="
echo ""
echo "  Answer three questions to generate your"
echo "  personalised open-source philosophy manifesto."
echo ""

# --- Read user input interactively using the 'read' command ---
read -p "  1. Name one open-source tool you use every day: " TOOL
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "  3. Name one thing you would build and share freely: " BUILD

# --- Get current date using our today() function ---
DATE=$(today)

# --- Logged-in username for the output filename ---
USER_NAME=$(whoami)

# --- Output filename using string concatenation ---
OUTPUT="manifesto_${USER_NAME}.txt"

echo ""
echo "--- Generating your manifesto... ---"
echo ""

# --- Write the manifesto to the output file using > (overwrite) ---
# First line: clear/create the file
echo "=============================================="  > "$OUTPUT"
echo "     MY OPEN SOURCE MANIFESTO"                  >> "$OUTPUT"
echo "     Generated on: $DATE"                       >> "$OUTPUT"
echo "     By: $USER_NAME"                            >> "$OUTPUT"
echo "=============================================="  >> "$OUTPUT"
echo ""                                               >> "$OUTPUT"

# --- Compose the personalised paragraph using the user's three answers ---
# String concatenation is done by referencing variables inside echo strings
echo "Every day, I rely on $TOOL — a tool built not for profit," >> "$OUTPUT"
echo "but for people. To me, freedom in software means $FREEDOM:" >> "$OUTPUT"
echo "the right to read, change, share, and improve the code"    >> "$OUTPUT"
echo "that shapes the world around us."                          >> "$OUTPUT"
echo ""                                                           >> "$OUTPUT"
echo "I believe in the power of open collaboration. That is why" >> "$OUTPUT"
echo "one day I want to build $BUILD and share it freely with"   >> "$OUTPUT"
echo "the world — so that others may stand on my shoulders,"     >> "$OUTPUT"
echo "just as I have stood on the shoulders of the developers"   >> "$OUTPUT"
echo "who built $TOOL, Git, Linux, and all the open-source"      >> "$OUTPUT"
echo "tools that make modern computing possible."                 >> "$OUTPUT"
echo ""                                                           >> "$OUTPUT"
echo "Open source is not just a license. It is a philosophy:"    >> "$OUTPUT"
echo "that knowledge shared is knowledge multiplied."            >> "$OUTPUT"
echo ""                                                           >> "$OUTPUT"
echo "-- $USER_NAME | OSS Capstone Project | VIT"                >> "$OUTPUT"
echo "=============================================="             >> "$OUTPUT"

# --- Confirm save location ---
echo "  [✔] Manifesto saved to: $OUTPUT"
echo ""
echo "--- Your Manifesto ---"
echo ""

# --- Display the file contents using cat ---
cat "$OUTPUT"

echo ""
echo "=============================================="
