#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Krishna Rajani | Registration: 24BME10005
# Course: Open Source Software | OSS NGMC Capstone Project
# Purpose: Interactively generate a personal open-source philosophy manifesto
#          and save it to a text file

# ─── Alias concept (demonstrated via comment) ─────────────────────────────────
# In a live shell session, aliases can shorten commands:
#   alias today='date "+%d %B %Y"'
#   alias mymanifesto='cat manifesto_$(whoami).txt'
# We don't define them here (aliases don't persist in scripts), but this
# demonstrates the concept: aliases are personal shortcuts for shell commands.

echo "========================================================"
echo "     Open Source Manifesto Generator"
echo "     Student: Krishna Rajani | 24BME10005"
echo "========================================================"
echo ""
echo " Answer three questions to generate your personal"
echo " open source philosophy manifesto."
echo ""

# ─── Read user input interactively ───────────────────────────────────────────
read -p " 1. Name one open-source tool you use every day: " TOOL
read -p " 2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p " 3. Name one thing you would build and share freely: " BUILD

echo ""
echo "--------------------------------------------------------"

# ─── Date and output filename ─────────────────────────────────────────────────
DATE=$(date '+%d %B %Y')                    # Human-readable date
TIME=$(date '+%H:%M:%S')                    # Current time
OUTPUT="manifesto_$(whoami).txt"            # Output filename based on username

# ─── String concatenation: compose the manifesto paragraph ───────────────────
# Using >> would append; we use > to create/overwrite the file fresh each run

# Write header to file using > (overwrite/create)
echo "========================================" > "$OUTPUT"
echo "   MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "   Krishna Rajani | 24BME10005" >> "$OUTPUT"
echo "   Generated on: $DATE at $TIME" >> "$OUTPUT"
echo "========================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write the personalised manifesto paragraph using string concatenation
# Variables are interpolated inline within the double-quoted echo strings
echo "I believe in the power of open source because every day I rely on" >> "$OUTPUT"
echo "$TOOL — a tool built by people who chose to share their work freely" >> "$OUTPUT"
echo "rather than lock it away. To me, freedom means $FREEDOM, and that" >> "$OUTPUT"
echo "value is at the heart of why open-source software matters. When" >> "$OUTPUT"
echo "developers share their code, they are not just solving their own" >> "$OUTPUT"
echo "problem — they are handing a solution to every programmer who will" >> "$OUTPUT"
echo "ever face the same challenge. That is why, given the chance, I would" >> "$OUTPUT"
echo "build $BUILD and release it openly, so that anyone, anywhere, could" >> "$OUTPUT"
echo "use it, learn from it, and make it better than I ever could alone." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Standing on the shoulders of giants is not borrowing — it is the" >> "$OUTPUT"
echo "entire point. The open-source movement is a promise: that knowledge" >> "$OUTPUT"
echo "belongs to everyone, and that the best software is built when barriers" >> "$OUTPUT"
echo "are removed and minds are free to collaborate without restriction." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "-- Krishna Rajani, $DATE" >> "$OUTPUT"
echo "========================================" >> "$OUTPUT"

# ─── Confirm and display ──────────────────────────────────────────────────────
echo " ✔ Manifesto saved to: $OUTPUT"
echo ""
echo "--------------------------------------------------------"
echo " Your Manifesto:"
echo "--------------------------------------------------------"
cat "$OUTPUT"   # Display the saved file contents
echo "========================================================"
