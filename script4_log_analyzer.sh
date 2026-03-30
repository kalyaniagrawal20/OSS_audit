#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: KALYANI AGRAWAL | Roll: 24BCE10283
# Course: Open Source Software (OSS NGMC) | VIT
# Chosen Software: LibreOffice
# Description: Reads a log file line by line, counts lines that
#              match a keyword, and prints the last 5 matches.
#              Accepts log file path and keyword as arguments.
# Usage: ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# --- Command-line arguments ---
# $1 is the first argument (log file path)
# $2 is the second argument (keyword); defaults to "error" if not provided
LOGFILE=$1
KEYWORD=${2:-"error"}   # Default keyword is 'error' if none given

# --- Counter variable to track keyword matches ---
COUNT=0

# --- Display Header ---
echo "============================================================"
echo "         OPEN SOURCE AUDIT — LOG FILE ANALYZER             "
echo "============================================================"
echo ""

# --- Validate that a log file argument was actually provided ---
if [ -z "$LOGFILE" ]; then
    echo "  ERROR: No log file specified."
    echo "  Usage: ./script4_log_analyzer.sh <logfile> [keyword]"
    echo "  Example: ./script4_log_analyzer.sh /var/log/syslog error"
    echo ""
    exit 1
fi

# --- Check if the specified log file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "  ERROR: File '$LOGFILE' not found."
    echo "  Make sure the path is correct and you have read permission."
    echo "  Try: sudo ./script4_log_analyzer.sh $LOGFILE $KEYWORD"
    echo ""
    exit 1
fi

# --- Check if the log file is empty ---
# do-while style retry: warn and exit if file has no content
if [ ! -s "$LOGFILE" ]; then
    echo "  WARNING: The file '$LOGFILE' is empty."
    echo "  Please provide a non-empty log file."
    echo ""
    exit 1
fi

echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo ""
echo "------------------------------------------------------------"
echo "  Scanning file line by line..."
echo "------------------------------------------------------------"
echo ""

# --- while read loop: Read the log file one line at a time ---
# IFS= prevents trimming of leading/trailing whitespace
# -r prevents backslash interpretation
while IFS= read -r LINE; do

    # --- if-then: Check if the current line contains the keyword ---
    # grep -iq makes it case-insensitive (-i) and silent (-q)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment counter using arithmetic expansion
    fi

done < "$LOGFILE"   # Redirect file into the while loop

# --- Print the summary result ---
echo "  Result: Keyword '$KEYWORD' was found $COUNT time(s) in:"
echo "          $LOGFILE"
echo ""

# --- Print the last 5 matching lines using tail and grep ---
echo "------------------------------------------------------------"
echo "  LAST 5 LINES CONTAINING '$KEYWORD':"
echo "------------------------------------------------------------"
echo ""

# grep -i = case-insensitive | tail -5 = last 5 results
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

# Check if there were any matches at all before printing
if [ -z "$MATCHES" ]; then
    echo "  No matching lines found for keyword '$KEYWORD'."
else
    # Print each match with a leading indent for readability
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
fi

echo ""
echo "============================================================"
echo "  Log analysis complete."
echo "============================================================"
