#!/bin/bash
# Script 4: Log File Analyzer
# Author: Krishna Rajani | Registration: 24BME10005
# Course: Open Source Software | OSS NGMC Capstone Project
# Purpose: Read a log file line by line, count keyword matches, show summary

# ─── Command-line arguments ───────────────────────────────────────────────────
LOGFILE=$1                  # First argument: path to the log file
KEYWORD=${2:-"error"}       # Second argument: keyword to search (default: 'error')
MAX_RETRIES=3               # Maximum retry attempts if file is empty
COUNT=0                     # Initialize counter for keyword matches

echo "========================================================"
echo "           Log File Analyzer"
echo "========================================================"
echo " Log File : ${LOGFILE:-'(none provided)'}"
echo " Keyword  : $KEYWORD"
echo "--------------------------------------------------------"

# ─── Validate that a log file argument was supplied ───────────────────────────
if [ -z "$LOGFILE" ]; then
    echo " ERROR: No log file specified."
    echo " Usage: $0 <logfile> [keyword]"
    echo " Example: $0 /var/log/syslog error"
    exit 1
fi

# ─── Check if the file exists ─────────────────────────────────────────────────
if [ ! -f "$LOGFILE" ]; then
    echo " ERROR: File '$LOGFILE' not found."
    echo " Common log locations:"
    echo "   /var/log/syslog        (Debian/Ubuntu)"
    echo "   /var/log/messages      (RHEL/CentOS)"
    echo "   /var/log/auth.log      (authentication events)"
    exit 1
fi

# ─── Do-while style retry loop if file is empty ───────────────────────────────
# Bash has no native do-while, so we simulate it with a loop + break
ATTEMPT=0
while true; do
    ATTEMPT=$((ATTEMPT + 1))

    # Check if file has any content
    if [ -s "$LOGFILE" ]; then
        echo " File size check: OK — file has content."
        break   # File is non-empty, exit retry loop
    fi

    echo " WARNING: File '$LOGFILE' appears to be empty. (Attempt $ATTEMPT of $MAX_RETRIES)"

    if [ "$ATTEMPT" -ge "$MAX_RETRIES" ]; then
        echo " Giving up after $MAX_RETRIES attempts. Exiting."
        exit 1
    fi

    echo " Retrying in 2 seconds..."
    sleep 2
done

echo "--------------------------------------------------------"
echo " Scanning for keyword: '$KEYWORD' ..."
echo "--------------------------------------------------------"

# ─── while read loop: read file line by line ─────────────────────────────────
# IFS= prevents stripping of leading/trailing whitespace
# -r prevents backslash interpretation
while IFS= read -r LINE; do
    # if-then: check each line for the keyword (case-insensitive with -i flag)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment counter variable
    fi
done < "$LOGFILE"   # Feed the file into the while loop via redirection

echo ""
echo " ✔ Scan complete."
echo "   Keyword '$KEYWORD' found $COUNT time(s) in: $LOGFILE"
echo ""

# ─── Print the last 5 matching lines using grep + tail ───────────────────────
if [ "$COUNT" -gt 0 ]; then
    echo "--------------------------------------------------------"
    echo " Last 5 matching lines:"
    echo "--------------------------------------------------------"
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
else
    echo " No matches found. The log appears clean for '$KEYWORD'."
fi

echo "========================================================"
