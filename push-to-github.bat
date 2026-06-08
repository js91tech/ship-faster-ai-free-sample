@echo off
REM Run from free-sample folder after creating the GitHub repo online.
REM 1. Go to https://github.com/new
REM 2. Repo name: ship-faster-ai-free-sample
REM 3. Public, no README/license (we have files)
REM 4. Run this script

cd /d "%~dp0"

git init
git add .
git commit -m "Free sample: Next.js config + 3 prompts for Cursor and Claude Code"
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/js91tech/ship-faster-ai-free-sample.git
git push -u origin main

echo.
echo Done! Repo: https://github.com/js91tech/ship-faster-ai-free-sample
pause
