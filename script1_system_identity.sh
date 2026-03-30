#!/bin/bash
# Script 1: System Identity Report
# Author: Krishna Rajani | Registration: 24BME10005
# Course: Open Source Software | OSS NGMC Capstone Project
# Purpose: Display a welcome screen with system identity information

# ─── Variables ───────────────────────────────────────────────────────────────
STUDENT_NAME="Krishna Rajani"
REG_NUMBER="24BME10005"
SOFTWARE_CHOICE="Git"

# ─── System Information (using command substitution) ─────────────────────────
KERNEL=$(uname -r)                          # Kernel release version
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  # Distro name
USER_NAME=$(whoami)                         # Currently logged-in user
HOME_DIR=$HOME                              # Home directory of current user
UPTIME=$(uptime -p)                         # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')        # Current date in readable format
CURRENT_TIME=$(date '+%H:%M:%S %Z')         # Current time with timezone
HOSTNAME=$(hostname)                        # System hostname

# ─── License message based on OS ─────────────────────────────────────────────
# Most Linux distros ship with the Linux kernel under GPL v2
OS_LICENSE="GNU General Public License v2 (GPL v2)"

# ─── Display the system identity report ──────────────────────────────────────
echo "========================================================"
echo "        Open Source Audit — System Identity Report"
echo "========================================================"
echo " Student   : $STUDENT_NAME ($REG_NUMBER)"
echo " Project   : Auditing — $SOFTWARE_CHOICE"
echo "--------------------------------------------------------"
echo " Hostname  : $HOSTNAME"
echo " Distro    : $DISTRO"
echo " Kernel    : $KERNEL"
echo "--------------------------------------------------------"
echo " User      : $USER_NAME"
echo " Home Dir  : $HOME_DIR"
echo "--------------------------------------------------------"
echo " Date      : $CURRENT_DATE"
echo " Time      : $CURRENT_TIME"
echo " Uptime    : $UPTIME"
echo "--------------------------------------------------------"
echo " OS License: $OS_LICENSE"
echo " Note      : The Linux kernel powering this system is"
echo "             distributed as free software — you have"
echo "             the freedom to run, study, share & modify it."
echo "========================================================"
