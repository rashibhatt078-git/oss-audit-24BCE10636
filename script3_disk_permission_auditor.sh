#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Rashi Bhatt | Registration: 24BCE10636

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "=============================================="
echo "     Disk and Permission Auditor"
echo "     Student: Rashi Bhatt | 24BCE10636"
echo "=============================================="
echo ""
echo "--- System Directory Audit ---"
printf "%-20s %-25s %-10s\n" "Directory" "Permissions (type user group)" "Size"
echo "--------------------------------------------------------------"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        printf "%-20s %-35s\n" "$DIR" "[Does not exist]"
    fi
done

echo ""
echo "--- Git Configuration Directory Audit ---"

GIT_GLOBAL_CONFIG="$HOME/.gitconfig"
GIT_SYSTEM_CONFIG="/etc/gitconfig"

if [ -f "$GIT_GLOBAL_CONFIG" ]; then
    PERMS=$(ls -l "$GIT_GLOBAL_CONFIG" | awk '{print $1, $3, $4}')
    SIZE=$(du -sh "$GIT_GLOBAL_CONFIG" 2>/dev/null | cut -f1)
    echo "  [✔] Global Git config found: $GIT_GLOBAL_CONFIG"
    echo "      Permissions : $PERMS | Size: $SIZE"
else
    echo "  [!] No global Git config (~/.gitconfig) found yet."
fi

echo ""

if [ -f "$GIT_SYSTEM_CONFIG" ]; then
    PERMS=$(ls -l "$GIT_SYSTEM_CONFIG" | awk '{print $1, $3, $4}')
    echo "  [✔] System Git config: $GIT_SYSTEM_CONFIG | Perms: $PERMS"
else
    echo "  [!] No system-wide Git config (/etc/gitconfig) found."
fi

echo ""
echo "--- Git Binary Location ---"
GIT_BIN=$(which git 2>/dev/null)
if [ -n "$GIT_BIN" ]; then
    BIN_PERMS=$(ls -l "$GIT_BIN" | awk '{print $1, $3, $4}')
    echo "  [✔] Git binary : $GIT_BIN"
    echo "      Permissions : $BIN_PERMS"
else
    echo "  [!] Git binary not found in PATH."
fi

echo "=============================================="
