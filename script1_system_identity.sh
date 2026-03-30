#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: KALYANI AGRAWAL | Roll: 24BCE10283
# Course: Open Source Software (OSS NGMC) | VIT
# Chosen Software: LibreOffice
# Description: Displays a welcome-style system summary
#              including OS, kernel, user, uptime, and license.
# ============================================================

# --- Student Info Variables ---
STUDENT_NAME="KALYANI AGRAWAL"           # Replace with your name
ROLL_NUMBER="24BCE10283"     # Replace with your roll number
SOFTWARE_CHOICE="LibreOffice"        # Chosen open-source software

# --- Gather System Information using command substitution ---
KERNEL=$(uname -r)                          # Kernel version
USER_NAME=$(whoami)                         # Current logged-in user
HOME_DIR=$HOME                              # Home directory of current user
UPTIME=$(uptime -p)                         # Human-readable uptime
DATETIME=$(date '+%A, %d %B %Y | %H:%M:%S') # Current date and time

# --- Get Linux distro name from /etc/os-release ---
# /etc/os-release contains distribution metadata on Debian/Ubuntu systems
if [ -f /etc/os-release ]; then
    DISTRO=$(grep -w "PRETTY_NAME" /etc/os-release | cut -d= -f2 | tr -d '"')
else
    DISTRO="Unknown Linux Distribution"
fi

# --- Determine the OS license ---
# The Linux kernel (which Ubuntu/Debian is built on) uses GPL v2
OS_LICENSE="GNU General Public License v2 (GPL v2) — Linux Kernel"

# --- Display the System Identity Report ---
echo "============================================================"
echo "         OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT        "
echo "============================================================"
echo ""
echo "  Student    : $STUDENT_NAME ($ROLL_NUMBER)"
echo "  Software   : $SOFTWARE_CHOICE"
echo ""
echo "------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "------------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  User         : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date & Time  : $DATETIME"
echo ""
echo "------------------------------------------------------------"
echo "  LICENSE"
echo "------------------------------------------------------------"
echo "  OS License   : $OS_LICENSE"
echo "  Note: LibreOffice is licensed under MPL 2.0"
echo "        (Mozilla Public License 2.0)"
echo ""
echo "============================================================"
echo "  Report generated successfully."
echo "============================================================"
