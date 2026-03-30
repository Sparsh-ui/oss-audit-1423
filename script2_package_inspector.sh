#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Course: Open Source Software
# Purpose: Checks if a FOSS package is installed, displays its
#          version and details, and uses a case statement to
#          print a philosophy note about the software.
# Concepts: if-then-else, case statement, dpkg/rpm, grep, pipe
# ============================================================

# --- Configuration ---
# The package to inspect (change this to check different software)
PACKAGE="git"

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║          FOSS PACKAGE INSPECTOR                         ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  Inspecting package: $PACKAGE"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# --- Check if the package is installed ---
# We try dpkg first (Debian/Ubuntu), then rpm (RHEL/Fedora)
# The 'command -v' checks if a command exists on the system

if command -v dpkg &>/dev/null; then
    # Debian/Ubuntu based system — use dpkg to query packages
    # dpkg -s queries the status of a package
    # &>/dev/null redirects both stdout and stderr to suppress output
    if dpkg -s "$PACKAGE" &>/dev/null; then
        echo "[✓] $PACKAGE is INSTALLED on this system."
        echo ""
        echo "--- Package Details ---"
        # dpkg -s gives package info; grep filters relevant fields
        # The -E flag enables extended regex to match multiple patterns
        dpkg -s "$PACKAGE" | grep -E '^(Package|Version|Description|Maintainer|Homepage):'
    else
        # Package is not installed
        echo "[✗] $PACKAGE is NOT installed on this system."
        echo "    Install it with: sudo apt install $PACKAGE"
    fi

elif command -v rpm &>/dev/null; then
    # RHEL/Fedora based system — use rpm to query packages
    # rpm -q checks if a package is installed
    if rpm -q "$PACKAGE" &>/dev/null; then
        echo "[✓] $PACKAGE is INSTALLED on this system."
        echo ""
        echo "--- Package Details ---"
        # rpm -qi gives detailed info; grep filters specific fields
        rpm -qi "$PACKAGE" | grep -E 'Version|License|Summary|URL'
    else
        echo "[✗] $PACKAGE is NOT installed on this system."
        echo "    Install it with: sudo dnf install $PACKAGE"
    fi

else
    # Neither dpkg nor rpm found — unknown package manager
    echo "[!] Could not detect package manager (dpkg/rpm)."
    echo "    Falling back to 'which' command..."

    # 'which' checks if the command exists in PATH
    if which "$PACKAGE" &>/dev/null; then
        echo "[✓] $PACKAGE is available at: $(which $PACKAGE)"
        # Try to get version using --version flag
        $PACKAGE --version 2>/dev/null
    else
        echo "[✗] $PACKAGE is NOT found on this system."
    fi
fi

echo ""
echo "--- Philosophy Note ---"

# --- Case statement: prints a one-line philosophy note ---
# The case statement matches the package name and runs the
# corresponding block. The ;; marks the end of each case.
case $PACKAGE in
    git)
        echo "Git: Built by Linus Torvalds in 2005 when proprietary"
        echo "version control failed the Linux community. A tool born"
        echo "out of necessity that now powers all of open source."
        ;;
    httpd|apache2)
        echo "Apache: The web server that built the open internet."
        echo "It proved that community-driven software could outperform"
        echo "corporate alternatives and power the world's websites."
        ;;
    mysql|mysql-server)
        echo "MySQL: Open source at the heart of millions of apps."
        echo "Its dual-licensing model shows the tension between"
        echo "community freedom and commercial sustainability."
        ;;
    firefox)
        echo "Firefox: A nonprofit's fight for an open web. Born from"
        echo "the ashes of Netscape, it stands as proof that software"
        echo "can serve users, not shareholders."
        ;;
    vlc)
        echo "VLC: Built by students in Paris who needed to stream"
        echo "video across a campus network. Now it plays everything,"
        echo "everywhere — a triumph of student-led open source."
        ;;
    python3|python)
        echo "Python: A language shaped entirely by its community."
        echo "Guido van Rossum's creation proved that readability and"
        echo "inclusivity are the ultimate features of a language."
        ;;
    libreoffice)
        echo "LibreOffice: Born from a community fork of OpenOffice"
        echo "when Oracle's acquisition threatened its future. A lesson"
        echo "in how open source communities protect their freedom."
        ;;
    *)
        # Default case — when the package doesn't match any above
        echo "$PACKAGE: Every open-source tool carries a philosophy —"
        echo "the belief that software should be free to use, study,"
        echo "modify, and share."
        ;;
esac

echo ""
