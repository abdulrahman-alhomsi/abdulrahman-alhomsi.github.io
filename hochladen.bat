@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo === Website zu GitHub hochladen ===
if not exist .git (
  git init -b main
  git config user.name "Abdul Rahman Alhomsi"
  git config user.email "ahomsi716@gmail.com"
  git remote add origin https://github.com/abdulrahman-alhomsi/abdulrahman-alhomsi.github.io.git
)
git add -A
git commit -m "Website aktualisiert"
git push -u origin main
echo.
echo === Fertig ===
pause
