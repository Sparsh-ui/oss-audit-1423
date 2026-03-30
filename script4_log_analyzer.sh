#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: [Your Name] | Course: Open Source Software
# Purpose: Reads a log file line by line, counts occurrences
#          of a keyword (e.g., ERROR, WARNING), and prints
#          a summary with the last matching lines.
# Usage:   ./script4_log_analyzer.sh /var/log/syslog error
# Concepts: while-read loop, if-then, counter variables,
#           command-line arguments ($1, $2), test operators
# ============================================================

# --- Command-line Arguments ---
# $1 is the first argument (log file path)
# $2 is the second argument (keyword to search for)
# ${2:-"error"} means: use $2 if provided, otherwise default to "error"
LOGFILE=$1
KEYWORD=${2:-"error"}

# Counter variable to track keyword occurrences
COUNT=0

# Total line counter
TOTAL_LINES=0

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║            LOG FILE ANALYZER                            ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  Scanning logs for keyword matches                      ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# --- Input Validation ---
# Check if a log file argument was provided
if [ -z "$LOGFILE" ]; then
    # -z tests if the string is empty (zero length)
    echo "Error: No log file specified."
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

# Check if the specified file actually exists
if [ ! -f "$LOGFILE" ]; then
    # ! negates the test; -f checks if file exists and is a regular file
    echo "Error: File '$LOGFILE' not found."
    echo ""

    # --- Retry mechanism (do-while style) ---
    # Keep asking the user until they provide a valid file or quit
    RETRY="yes"
    while [ "$RETRY" = "yes" ]; do
        read -p "Enter a valid log file path (or 'quit' to exit): " LOGFILE

        # Check if user wants to quit
        if [ "$LOGFILE" = "quit" ]; then
            echo "Exiting."
            exit 0
        fi

        # Check if the new path is valid
        if [ -f "$LOGFILE" ]; then
            echo "File found! Proceeding..."
            RETRY="no"   # Exit the while loop
        else
            echo "Error: '$LOGFILE' still not found. Try again."
            # RETRY remains "yes", so the loop continues (do-while behavior)
        fi
    done
fi

# Check if the file is empty
if [ ! -s "$LOGFILE" ]; then
    # -s tests if file exists and has size greater than zero
    echo "Warning: File '$LOGFILE' is empty. Nothing to analyze."
    exit 0
fi

echo "Analyzing: $LOGFILE"
echo "Keyword:   $KEYWORD"
echo "--------------------------------------------------------------"

# --- Main Analysis using while-read loop ---
# IFS= prevents leading/trailing whitespace trimming
# -r prevents backslash interpretation
# The file is redirected into the loop with < "$LOGFILE"
while IFS= read -r LINE; do
    # Increment the total line counter using arithmetic expansion
    TOTAL_LINES=$((TOTAL_LINES + 1))

    # Check if the current line contains the keyword
    # grep -iq: -i = case insensitive, -q = quiet (no output, just exit code)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        # Keyword found — increment the counter
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# --- Summary Report ---
echo ""
echo "=== Analysis Summary ==="
echo "--------------------------------------------------------------"
echo "  File analyzed   : $LOGFILE"
echo "  Total lines     : $TOTAL_LINES"
echo "  Keyword searched : '$KEYWORD'"
echo "  Matches found   : $COUNT"
echo "--------------------------------------------------------------"

# Calculate a simple percentage if there are lines
if [ "$TOTAL_LINES" -gt 0 ]; then
    # Use awk for floating-point arithmetic (bash only does integers)
    PERCENT=$(awk "BEGIN {printf \"%.2f\", ($COUNT/$TOTAL_LINES)*100}")
    echo "  Match rate      : $PERCENT% of all lines"
fi

echo ""

# --- Show last 5 matching lines ---
# grep -i: case insensitive search
# tail -5: show only the last 5 results
if [ "$COUNT" -gt 0 ]; then
    echo "=== Last 5 Matching Lines ==="
    echo "--------------------------------------------------------------"
    grep -in "$KEYWORD" "$LOGFILE" | tail -5
    echo "--------------------------------------------------------------"
else
    echo "No matches found for keyword '$KEYWORD'."
fi

echo ""
echo "Analysis complete."
echo ""
