#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Krishna Rajani | Registration: 24BME10005
# Course: Open Source Software | OSS NGMC Capstone Project
# Purpose: Loop through key system directories and report size + permissions

# ─── List of directories to audit ────────────────────────────────────────────
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share" "/var")

echo "========================================================"
echo "       Disk and Permission Auditor"
echo "========================================================"
printf "%-20s %-25s %-10s\n" "Directory" "Permissions (type user group)" "Size"
echo "--------------------------------------------------------"

# ─── for loop: iterate over each directory in the array ──────────────────────
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # ls -ld gives long listing of the directory itself (not its contents)
        # awk extracts fields: $1=permissions, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        # du -sh gives human-readable disk usage; 2>/dev/null suppresses errors
        # cut -f1 extracts just the size column
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "${SIZE:-N/A}"
    else
        # Directory does not exist on this system
        printf "%-20s %-35s\n" "$DIR" "[ does not exist on this system ]"
    fi
done

echo "--------------------------------------------------------"

# ─── Check Git's config directory specifically ────────────────────────────────
echo ""
echo " Git-Specific Config Check:"
echo "--------------------------------------------------------"

# Git's global config is per-user; system-wide config lives in /etc/gitconfig
GIT_SYSTEM_CONFIG="/etc/gitconfig"
GIT_USER_CONFIG="$HOME/.gitconfig"

# Check system-wide git config
if [ -f "$GIT_SYSTEM_CONFIG" ]; then
    PERMS=$(ls -l "$GIT_SYSTEM_CONFIG" | awk '{print $1, $3, $4}')
    SIZE=$(du -sh "$GIT_SYSTEM_CONFIG" 2>/dev/null | cut -f1)
    echo " System config : $GIT_SYSTEM_CONFIG"
    echo "   Permissions : $PERMS | Size: $SIZE"
else
    echo " System config : $GIT_SYSTEM_CONFIG — NOT FOUND (git may not be installed system-wide)"
fi

# Check user-level git config
if [ -f "$GIT_USER_CONFIG" ]; then
    PERMS=$(ls -l "$GIT_USER_CONFIG" | awk '{print $1, $3, $4}')
    SIZE=$(du -sh "$GIT_USER_CONFIG" 2>/dev/null | cut -f1)
    echo " User config   : $GIT_USER_CONFIG"
    echo "   Permissions : $PERMS | Size: $SIZE"
else
    echo " User config   : $GIT_USER_CONFIG — NOT FOUND (run: git config --global user.name 'Your Name')"
fi

# Check git binary location
GIT_BIN=$(which git 2>/dev/null)
if [ -n "$GIT_BIN" ]; then
    PERMS=$(ls -l "$GIT_BIN" | awk '{print $1, $3, $4}')
    echo " Git binary    : $GIT_BIN"
    echo "   Permissions : $PERMS"
    echo "   Version     : $(git --version)"
else
    echo " Git binary    : NOT FOUND in PATH"
fi

echo "========================================================"
