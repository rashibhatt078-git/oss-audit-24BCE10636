#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Rashi Bhatt | Registration: 24BCE10636
# Course: Open Source Software | Chosen Software: Git
# Description: Displays a welcome screen with system info
# ============================================================

# --- Variables ---
STUDENT_NAME="Rashi Bhatt"
REG_NO="24BCE10636"
SOFTWARE_CHOICE="Git"

# --- System Information (using command substitution) ---
KERNEL=$(uname -r)                          # Kernel version
USER_NAME=$(whoami)                         # Logged-in user
HOME_DIR=$HOME                              # Home directory
UPTIME=$(uptime -p)                         # Human-readable uptime
CURRENT_DATE=$(date '+%d %B %Y, %H:%M:%S') # Formatted date and time

# --- Detect Linux Distribution name ---
if [ -f /etc/os-release ]; then
    # Source the file to get PRETTY_NAME variable
    DISTRO=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')
else
    DISTRO="Unknown Distribution"
fi

# --- OS License (Linux is licensed under GPL v2) ---
OS_LICENSE="GPL v2 (GNU General Public License, Version 2)"

# --- Display the Welcome Banner ---
echo "=============================================="
echo "     Open Source Audit — $STUDENT_NAME"
echo "     Registration Number: $REG_NO"
echo "=============================================="
echo ""
echo "  Chosen Software  : $SOFTWARE_CHOICE"
echo "----------------------------------------------"
echo "  Distribution     : $DISTRO"
echo "  Kernel Version   : $KERNEL"
echo "  Logged-in User   : $USER_NAME"
echo "  Home Directory   : $HOME_DIR"
echo "  System Uptime    : $UPTIME"
echo "  Date & Time      : $CURRENT_DATE"
echo "----------------------------------------------"
echo "  OS License       : $OS_LICENSE"
echo ""
echo "  Note: The Linux kernel is free software"
echo "  distributed under the GPL v2, meaning"
echo "  anyone can study, modify, and share it."
echo "=============================================="
