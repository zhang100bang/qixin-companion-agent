@echo off
setlocal
cd /d "%~dp0"

set "REPO_NAME=qixin-companion-agent"

where gh >nul 2>nul
if errorlevel 1 (
  echo GitHub CLI was not found.
  echo Please upload this folder manually according to README.md.
  pause
  exit /b 1
)

gh auth status >nul 2>nul
if errorlevel 1 (
  echo GitHub CLI is not logged in. Running gh auth login...
  gh auth login
)

if not exist ".git" (
  git init
  git branch -M main
)

git add .
git commit -m "Deploy Qixin companion agent to GitHub Pages"

gh repo create %REPO_NAME% --public --source=. --remote=origin --push
gh api -X POST repos/:owner/%REPO_NAME%/pages -f source[branch]=main -f source[path]=/

echo.
echo GitHub Pages URL will be:
echo https://%USERNAME%.github.io/%REPO_NAME%/
echo.
echo If the URL does not open immediately, wait 1-3 minutes and refresh.
pause
