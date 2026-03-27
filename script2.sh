#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Rashi Bhatt | Registration: 24BCE10636
# Course: Open Source Software | Chosen Software: Git
# Description: Checks if a FOSS package is installed,
#              shows its version/license, and prints a
#              philosophy note using a case statement.
# ============================================================

# --- Package to inspect (our chosen software is Git) ---
PACKAGE="git"

echo "=============================================="
echo "     FOSS Package Inspector"
echo "     Student: Rashi Bhatt | 24BCE10636"
echo "=============================================="
echo ""

# --- Check if the package is installed using dpkg (Ubuntu/WSL) ---
if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
    echo "[✔] '$PACKAGE' is INSTALLED on this system."
    echo ""

    # --- Display version and description using dpkg-query ---
    echo "--- Package Details ---"
    VERSION=$(dpkg-query -W -f='${Version}' "$PACKAGE" 2>/dev/null)
    DESCRIPTION=$(dpkg-query -W -f='${Description}' "$PACKAGE" 2>/dev/null | head -n 1)
    echo "  Version     : $VERSION"
    echo "  Description : $DESCRIPTION"

    # --- Also show the actual git version for confirmation ---
    echo "  Git Version : $(git --version)"
else
    echo "[✗] '$PACKAGE' is NOT installed on this system."
    echo ""
    echo "  To install it, run:"
    echo "    sudo apt update && sudo apt install $PACKAGE"
fi

echo ""
echo "--- Open Source Philosophy Note ---"

# --- Case statement: prints a philosophy note based on the package name ---
case $PACKAGE in
    git)
        echo "  Git: Born out of necessity when Linus Torvalds"
        echo "  rejected proprietary tools — freedom to version"
        echo "  control, fork, and collaborate without restriction."
        ;;
    httpd | apache2)
        echo "  Apache: The open web server that proved community-"
        echo "  built software could outperform corporate products."
        ;;
    mysql | mariadb)
        echo "  MySQL/MariaDB: Open source at the heart of millions"
        echo "  of apps — a dual-license story of freedom vs commerce."
        ;;
    firefox)
        echo "  Firefox: A nonprofit browser defending an open web"
        echo "  against proprietary browser monopolies."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris to stream freely —"
        echo "  plays anything, owned by no one."
        ;;
    *)
        echo "  '$PACKAGE' is part of the open-source ecosystem"
        echo "  — built openly, shared freely, improved collectively."
        ;;
esac

echo "=============================================="
