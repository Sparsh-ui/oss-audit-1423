#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: [Your Name] | Course: Open Source Software
# Purpose: Displays a welcome screen with Linux system info
#          including distro, kernel, user, uptime, and license.
# Concepts: variables, echo, command substitution $()
# ============================================================

# --- Student and Project Variables ---
STUDENT_NAME="[YOUR NAME]"          # Replace with your name
SOFTWARE_CHOICE="Git"               # Chosen open-source software

# --- System Information via Command Substitution ---
# uname -r returns the kernel version (e.g., 5.15.0-91-generic)
KERNEL=$(uname -r)

# Extract the distribution name from /etc/os-release
# grep reads the file, cut extracts the value after '='
# tr removes the double quotes around the name
DISTRO=$(grep '^PRETTY_NAME' /etc/os-release | cut -d'=' -f2 | tr -d '"')

# whoami returns the currently logged-in username
USER_NAME=$(whoami)

# $HOME is an environment variable pointing to the user's home directory
HOME_DIR=$HOME

# uptime -p gives human-readable uptime (e.g., "up 2 hours, 30 minutes")
UPTIME=$(uptime -p)

# date command gives the current date and time
CURRENT_DATE=$(date '+%A, %d %B %Y | %I:%M %p')

# --- Display the System Identity Report ---
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║           OPEN SOURCE AUDIT — SYSTEM IDENTITY           ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  Student    : $STUDENT_NAME"
echo "║  Software   : $SOFTWARE_CHOICE"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  SYSTEM INFORMATION                                     ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  Distro     : $DISTRO"
echo "║  Kernel     : $KERNEL"
echo "║  User       : $USER_NAME"
echo "║  Home Dir   : $HOME_DIR"
echo "║  Uptime     : $UPTIME"
echo "║  Date/Time  : $CURRENT_DATE"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  LICENSE INFORMATION                                    ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  This Linux system runs on the Linux Kernel, which is   ║"
echo "║  licensed under the GNU General Public License v2       ║"
echo "║  (GPL-2.0). The GPL guarantees users the freedom to     ║"
echo "║  run, study, share, and modify the software.            ║"
echo "║                                                         ║"
echo "║  Git, the chosen software for this audit, is also       ║"
echo "║  licensed under GPL v2, created by Linus Torvalds in    ║"
echo "║  2005 to manage the Linux kernel source code.           ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
