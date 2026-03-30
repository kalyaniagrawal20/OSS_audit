#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: KALYANI AGRAWAL | Roll: 24BCE10283
# Course: Open Source Software (OSS NGMC) | VIT
# Chosen Software: LibreOffice
# Description: Loops through important Linux system directories,
#              reports permissions, owner, group, and disk usage.
#              Also checks LibreOffice's config directory.
# ============================================================

# --- Array of important system directories to audit ---
# Arrays in bash are declared with () and accessed with ${arr[@]}
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share/libreoffice")

# --- Display Header ---
echo "============================================================"
echo "       OPEN SOURCE AUDIT — DISK & PERMISSION AUDITOR       "
echo "============================================================"
echo ""
echo "  Auditing key system directories..."
echo ""
printf "  %-30s %-12s %-10s %-8s\n" "Directory" "Permissions" "Owner" "Size"
echo "  --------------------------------------------------------------------"

# --- for loop: Iterate over each directory in the DIRS array ---
for DIR in "${DIRS[@]}"; do

    # --- Check if the directory exists before auditing ---
    if [ -d "$DIR" ]; then

        # Extract permissions, owner, and group using ls -ld and awk
        # awk prints specific columns: $1=perms, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')

        # Get disk usage with du -sh; suppress permission errors with 2>/dev/null
        # cut -f1 extracts just the size (first tab-separated field)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted row
        printf "  %-30s %-12s %-10s %-8s\n" "$DIR" "$PERMS" "$OWNER" "${SIZE:-N/A}"
    else
        # Directory does not exist on this system
        printf "  %-30s %-12s\n" "$DIR" "[NOT FOUND]"
    fi

done

echo ""
echo "------------------------------------------------------------"
echo "  LIBREOFFICE CONFIGURATION DIRECTORY CHECK"
echo "------------------------------------------------------------"
echo ""

# --- Check for LibreOffice user config directory ---
# LibreOffice stores user settings in ~/.config/libreoffice
LO_CONFIG="$HOME/.config/libreoffice"

if [ -d "$LO_CONFIG" ]; then
    echo "  Config Dir  : $LO_CONFIG"
    PERMS=$(ls -ld "$LO_CONFIG" | awk '{print $1}')
    OWNER=$(ls -ld "$LO_CONFIG" | awk '{print $3}')
    SIZE=$(du -sh "$LO_CONFIG" 2>/dev/null | cut -f1)
    echo "  Permissions : $PERMS"
    echo "  Owner       : $OWNER"
    echo "  Size        : ${SIZE:-N/A}"
    echo ""
    echo "  Insight: LibreOffice stores user profiles here — this"
    echo "           is where macros, templates, and settings live."
else
    echo "  Config Dir  : $LO_CONFIG"
    echo "  Status      : NOT FOUND"
    echo "  Reason      : LibreOffice may not have been launched yet,"
    echo "                or it is not installed. Run: sudo apt install libreoffice"
fi

echo ""
echo "============================================================"
echo "  Directory audit complete."
echo "============================================================"
