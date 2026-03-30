@echo off
REM ============================================================
REM GITHUB PUSH HELPER — Run this in Windows to push to GitHub
REM 
REM BEFORE RUNNING:
REM 1. Create a repo on GitHub called: oss-audit-[YOUR-ROLLNUMBER]
REM 2. Make sure the repo is PUBLIC
REM 3. Edit the two variables below with your info
REM ============================================================

REM === EDIT THESE TWO LINES ===
set GITHUB_USERNAME=YOUR_GITHUB_USERNAME
set ROLL_NUMBER=YOUR_ROLL_NUMBER
REM ============================

echo.
echo ========================================
echo   Pushing to GitHub...
echo   Repo: oss-audit-%ROLL_NUMBER%
echo ========================================
echo.

cd /d D:\sem5\linux\oss-audit-project

git add .
git commit -m "Final submission - OSS Capstone Project"
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/%GITHUB_USERNAME%/oss-audit-%ROLL_NUMBER%.git
git push -u origin main

echo.
echo ========================================
echo   Done! Check your repo at:
echo   https://github.com/%GITHUB_USERNAME%/oss-audit-%ROLL_NUMBER%
echo ========================================
pause
