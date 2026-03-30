#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: [Your Name] | Course: Open Source Software
# Purpose: Loops through important system directories and
#          reports disk usage, ownership, and permissions.
#          Also checks Git's config directory.
# Concepts: for loop, arrays, df, du, ls -ld, awk, cut
# ============================================================

# --- Define an array of important system directories ---
# Arrays in bash are defined with parentheses and space-separated values
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║          DISK AND PERMISSION AUDITOR                    ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  Auditing key system directories for size & permissions ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# --- Overall disk usage summary ---
# df -h shows disk space in human-readable format
# The grep filters for actual filesystems (starting with /dev)
echo "=== Overall Disk Usage ==="
df -h / 2>/dev/null | head -2
echo ""

# --- Directory Audit using a for loop ---
echo "=== Directory Audit Report ==="
echo "--------------------------------------------------------------"
# printf formats a header row with fixed-width columns
printf "%-15s %-25s %-10s\n" "DIRECTORY" "PERMISSIONS (Owner:Group)" "SIZE"
echo "--------------------------------------------------------------"

# For loop iterates over each element in the DIRS array
# ${DIRS[@]} expands to all elements of the array
for DIR in "${DIRS[@]}"; do
    # Check if the directory exists using the -d test
    if [ -d "$DIR" ]; then
        # ls -ld shows details of the directory itself (not its contents)
        # awk extracts specific fields:
        #   $1 = permissions (e.g., drwxr-xr-x)
        #   $3 = owner user
        #   $4 = owner group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3 ":" $4}')

        # du -sh calculates total size in human-readable format
        # 2>/dev/null suppresses permission denied errors
        # cut -f1 extracts only the size value (removes the path)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # If du failed (permission denied), show N/A
        if [ -z "$SIZE" ]; then
            SIZE="N/A"
        fi

        # Print the formatted output
        printf "%-15s %-12s %-12s %-10s\n" "$DIR" "$PERMS" "$OWNER" "$SIZE"
    else
        # Directory does not exist on this system
        printf "%-15s %-25s %-10s\n" "$DIR" "[DOES NOT EXIST]" "-"
    fi
done

echo "--------------------------------------------------------------"
echo ""

# --- Special check for Git's configuration directory ---
# Git stores global configuration in ~/.gitconfig and per-repo in .git/
echo "=== Git Configuration Audit ==="
echo "--------------------------------------------------------------"

# Check if Git's global config file exists
GIT_CONFIG="$HOME/.gitconfig"
if [ -f "$GIT_CONFIG" ]; then
    # -f tests if a file exists and is a regular file
    PERMS=$(ls -l "$GIT_CONFIG" | awk '{print $1, $3, $4}')
    SIZE=$(du -sh "$GIT_CONFIG" 2>/dev/null | cut -f1)
    echo "Git global config : $GIT_CONFIG"
    echo "  Permissions     : $PERMS"
    echo "  Size            : $SIZE"
else
    echo "Git global config : NOT FOUND (no ~/.gitconfig)"
    echo "  This means Git has not been configured with user info yet."
fi

echo ""

# Check the Git executable location
GIT_BIN=$(which git 2>/dev/null)
if [ -n "$GIT_BIN" ]; then
    # -n tests if a string is non-empty
    PERMS=$(ls -l "$GIT_BIN" | awk '{print $1, $3, $4}')
    echo "Git binary        : $GIT_BIN"
    echo "  Permissions     : $PERMS"
else
    echo "Git binary        : NOT FOUND"
fi

echo "--------------------------------------------------------------"
echo ""
echo "Audit complete."
echo ""
