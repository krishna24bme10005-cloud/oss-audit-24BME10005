#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Krishna Rajani | Registration: 24BME10005
# Course: Open Source Software | OSS NGMC Capstone Project
# Purpose: Check if a FOSS package is installed, show its version,
#          and print a philosophy note using a case statement

# ─── Package to inspect ───────────────────────────────────────────────────────
PACKAGE="${1:-git}"   # Accept package name as arg, default to 'git'

echo "========================================================"
echo "         FOSS Package Inspector"
echo "========================================================"
echo " Checking package: $PACKAGE"
echo "--------------------------------------------------------"

# ─── Check if package is installed (supports both apt/dpkg and rpm) ───────────
if command -v dpkg &>/dev/null; then
    # Debian/Ubuntu systems use dpkg
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        echo " STATUS  : INSTALLED (dpkg)"
        # Extract and display key info using grep pipe
        dpkg -l "$PACKAGE" 2>/dev/null | grep "^ii" | awk '{print " Version : "$3"\n License : See /usr/share/doc/"$2"/copyright\n Summary : "$5" "$6" "$7" "$8" "$9}'
    else
        echo " STATUS  : NOT INSTALLED"
        echo " TIP     : Install with: sudo apt install $PACKAGE"
    fi
elif command -v rpm &>/dev/null; then
    # Red Hat / Fedora / CentOS systems use rpm
    if rpm -q "$PACKAGE" &>/dev/null; then
        echo " STATUS  : INSTALLED (rpm)"
        # grep -E filters multiple fields with a single pipe
        rpm -qi "$PACKAGE" | grep -E 'Version|License|Summary'
    else
        echo " STATUS  : NOT INSTALLED"
        echo " TIP     : Install with: sudo dnf install $PACKAGE"
    fi
else
    # Fallback: try 'which' to check if binary exists in PATH
    if which "$PACKAGE" &>/dev/null; then
        echo " STATUS  : FOUND in PATH (package manager unknown)"
        echo " Version : $($PACKAGE --version 2>/dev/null | head -1)"
    else
        echo " STATUS  : NOT FOUND on this system"
    fi
fi

echo "--------------------------------------------------------"

# ─── Case statement: Philosophy note for each known FOSS package ──────────────
echo " Philosophy Note:"
case $PACKAGE in
    git)
        echo "  Git: Born when proprietary tools failed Linus Torvalds,"
        echo "  Git proves that freedom-driven software can outperform"
        echo "  every corporate alternative ever built."
        ;;
    httpd | apache2)
        echo "  Apache HTTP Server: the web server that built the open"
        echo "  internet — proof that a community of volunteers can power"
        echo "  30% of the entire World Wide Web."
        ;;
    mysql | mysqld)
        echo "  MySQL: open source at the heart of millions of apps —"
        echo "  its dual-license model shows how FOSS and commerce can"
        echo "  coexist, though not without tension."
        ;;
    vlc)
        echo "  VLC: started by students at a French university who just"
        echo "  wanted to stream video freely — now the world's most"
        echo "  versatile media player, LGPL licensed."
        ;;
    firefox)
        echo "  Firefox: a nonprofit's answer to browser monopoly —"
        echo "  Mozilla proves that open-source can compete at the highest"
        echo "  level when community values drive the mission."
        ;;
    python3 | python)
        echo "  Python: shaped entirely by its community through PEPs,"
        echo "  Python shows that language design by consensus can produce"
        echo "  the most beloved tool in modern computing."
        ;;
    libreoffice)
        echo "  LibreOffice: a community fork born when Oracle acquired"
        echo "  OpenOffice — a powerful example of forking as a democratic"
        echo "  act when a project's future is threatened."
        ;;
    *)
        echo "  $PACKAGE: Every open-source tool is a gift — code shared"
        echo "  freely so others can build, learn, and improve upon it."
        echo "  That is the essence of the open-source philosophy."
        ;;
esac

echo "========================================================"
