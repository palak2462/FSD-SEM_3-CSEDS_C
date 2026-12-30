@echo off
title TRACE
cd /d "%~dp0"
if not exist "package.json" (
  echo Please extract the zip file first. Right-click it and choose Extract All.
  pause
  exit /b 1
)
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Get the LTS version from https://nodejs.org
  echo Install it, then open this file again.
  pause
  exit /b 1
)
node -e "const [a,b]=process.versions.node.split('.').map(Number);process.exit(a>22||(a===22&&b>=13)?0:1)"
if errorlevel 1 (
  echo Your Node.js is too old. Get the LTS version from https://nodejs.org
  pause
  exit /b 1
)
if not exist "node_modules\sharp" (
  echo Preparing TRACE for the first time. This needs internet once...
  call npm install
  if errorlevel 1 (
    echo The packages did not install. Check your internet and try again.
    pause
    exit /b 1
  )
)
node --disable-warning=ExperimentalWarning server/index.js
echo.
echo TRACE has stopped. If you see an error above, take a screenshot of it.
pause
