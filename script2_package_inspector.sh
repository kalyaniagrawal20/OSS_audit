#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: KALYANI AGRAWAL | Roll: 24BCE10283
# Course: Open Source Software (OSS NGMC) | VIT
# Chosen Software: LibreOffice
# Description: Checks if LibreOffice and related FOSS packages
#              are installed, shows version info, and prints a
#              philosophy note about each using a case statement.
# ============================================================

# --- Function to check and inspect a package ---
# Functions help avoid repeating the same block of code
check_package() {
    local PKG=$1   # First argument passed to function = package name

    echo "------------------------------------------------------------"
    echo "  Package: $PKG"
    echo "------------------------------------------------------------"

    # --- if-then-else: Check if package is installed using dpkg ---
    # dpkg -l lists installed packages; grep -q searches silently
    if dpkg -l | grep -q "^ii  $PKG"; then
        echo "  Status  : INSTALLED"

        # Get version from dpkg output, extract 3rd column
        VERSION=$(dpkg -l "$PKG" 2>/dev/null | grep "^ii" | awk '{print $3}')
        echo "  Version : $VERSION"

        # Get one-line description from dpkg
        DESCRIPTION=$(dpkg -l "$PKG" 2>/dev/null | grep "^ii" | awk '{for(i=5;i<=NF;i++) printf $i" "; print ""}')
        echo "  Summary : $DESCRIPTION"
    else
        echo "  Status  : NOT INSTALLED"
        echo "  Tip     : Install with -> sudo apt install $PKG"
    fi

    # --- case statement: Print a philosophy note based on the package name ---
    # This shows understanding of what each FOSS tool represents
    case $PKG in
        libreoffice)
            echo "  Philosophy: LibreOffice proves that productivity software"
            echo "              can be free, community-driven, and world-class."
            ;;
        git)
            echo "  Philosophy: Git was built by Linus Torvalds when proprietary"
            echo "              version control failed the Linux kernel community."
            ;;
        python3)
            echo "  Philosophy: Python is shaped entirely by its community —"
            echo "              a language that belongs to everyone who uses it."
            ;;
        firefox)
            echo "  Philosophy: Firefox is a nonprofit's fight to keep the web"
            echo "              open, private, and free from monopoly control."
            ;;
        *)
            echo "  Philosophy: Every open-source tool carries the values of"
            echo "              the community that chose to share it freely."
            ;;
    esac

    echo ""
}

# --- Main Display Header ---
echo "============================================================"
echo "         OPEN SOURCE AUDIT — FOSS PACKAGE INSPECTOR        "
echo "============================================================"
echo ""

# --- Check LibreOffice (chosen software) and 3 other FOSS packages ---
# Calling the function for each package
check_package "libreoffice"
check_package "git"
check_package "python3"
check_package "firefox"

echo "============================================================"
echo "  Package inspection complete."
echo "============================================================"
