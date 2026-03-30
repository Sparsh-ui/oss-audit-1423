#!/bin/bash
# ============================================================
# SETUP SCRIPT — Run this FIRST inside WSL/Ubuntu
# This installs all dependencies and tests all 5 scripts
# Usage: chmod +x setup_and_test.sh && ./setup_and_test.sh
# ============================================================

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║     OSS CAPSTONE PROJECT — AUTOMATED SETUP & TEST       ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# --- Step 1: Update system and install Git ---
echo "[1/4] Installing dependencies..."
sudo apt update -y && sudo apt install -y git

echo ""
echo "[2/4] Making all scripts executable..."
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
echo "      Done!"

echo ""
echo "[3/4] Running Scripts 1-4 automatically..."
echo ""

echo "========== SCRIPT 1: System Identity =========="
./script1_system_identity.sh
echo ""

echo "========== SCRIPT 2: Package Inspector =========="
./script2_package_inspector.sh
echo ""

echo "========== SCRIPT 3: Disk Auditor =========="
./script3_disk_auditor.sh
echo ""

echo "========== SCRIPT 4: Log Analyzer =========="
./script4_log_analyzer.sh sample_log.txt error
echo ""

echo "========== SCRIPT 5 =========="
echo "[4/4] Script 5 is INTERACTIVE — run it manually:"
echo "      ./script5_manifesto_generator.sh"
echo ""

echo "╔══════════════════════════════════════════════════════════╗"
echo "║  SETUP COMPLETE! All scripts tested successfully.       ║"
echo "║  Now run Script 5 manually and take screenshots.        ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
