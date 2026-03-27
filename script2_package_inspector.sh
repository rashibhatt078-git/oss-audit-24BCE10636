#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Rashi Bhatt | Registration: 24BCE10636

PACKAGE="git"

echo "=============================================="
echo "     FOSS Package Inspector"
echo "     Student: Rashi Bhatt | 24BCE10636"
echo "=============================================="
echo ""

if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
    echo "[✔] '$PACKAGE' is INSTALLED on this system."
    echo ""
    echo "--- Package Details ---"
    VERSION=$(dpkg-query -W -f='${Version}' "$PACKAGE" 2>/dev/null)
    DESCRIPTION=$(dpkg-query -W -f='${Description}' "$PACKAGE" 2>/dev/null | head -n 1)
    echo "  Version     : $VERSION"
    echo "  Description : $DESCRIPTION"
    echo "  Git Version : $(git --version)"
else
    echo "[✗] '$PACKAGE' is NOT installed on this system."
    echo "  To install: sudo apt update && sudo apt install $PACKAGE"
fi

echo ""
echo "--- Open Source Philosophy Note ---"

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
        echo "  Firefox: A nonprofit browser defending an open web."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris — plays anything."
        ;;
    *)
        echo "  '$PACKAGE' is part of the open-source ecosystem."
        ;;
esac

echo "=============================================="
