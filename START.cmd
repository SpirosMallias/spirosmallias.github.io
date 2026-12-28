@echo off
setlocal
title Spiros Portfolio - Capture project screenshots
cd /d "%~dp0"
set "OUT=%~dp0UPLOAD"
set "BROWSER="
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%LocalAppData%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%LocalAppData%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%LocalAppData%\Google\Chrome\Application\chrome.exe" set "BROWSER=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER goto no_browser
if not exist "%OUT%\index.html" goto missing
echo Capturing 8 actual public project pages using a temporary browser profile.
echo This may take a few minutes. Nothing is uploaded or published.
echo.
call :shot "https://shishaoriental.cloudtechcyprus.com/" "shisha-clean.png"
call :shot "https://staging.arbanworld.com/en" "arban.png"
call :shot "https://www.amlhealthcheck.com/" "aml.png"
call :shot "https://staging.virtextrade.com/" "virtex-clean.png"
call :shot "https://mailchi.mp/8b77758bd243/one-crm-one-trading-platform-complete-control" "mail1-screen.png"
call :shot "https://us15.campaign-archive.com/?u=ebe9d0090c7962b929420c686&id=754e33b617" "mail2-screen.png"
call :shot "https://mailchi.mp/bc5b03ffb02e/is-your-business-missing-out-on-google-searches-21068018" "mail3-screen.png"
call :shot "https://mailchi.mp/8e13e18ec333/cloudtech-how-to-claim-the-1-spot-on-google-today" "mail4-screen.png"
echo.
copy /y "%~dp0portfolio-template.html" "%OUT%\index.html" >nul
powershell.exe -NoProfile -Command "$p=Join-Path $env:OUT 'index.html'; $h=[IO.File]::ReadAllText($p); Get-ChildItem -LiteralPath $env:OUT -Filter '*.png' | ForEach-Object { if($h.Contains($_.Name)){ $h=$h.Replace($_.Name,('data:image/png;base64,'+[Convert]::ToBase64String([IO.File]::ReadAllBytes($_.FullName)))) } }; [IO.File]::WriteAllText($p,$h,(New-Object System.Text.UTF8Encoding($false)))"
if errorlevel 1 echo NOTE: Embedding failed. Upload index.html and all PNG screenshots in UPLOAD instead.
echo Review the preview in your browser. Upload the updated index.html to GitHub.
echo If any screenshot shows a cookie banner or error, replace it or omit that PNG.
start "" "%OUT%\index.html"
explorer "%OUT%"
pause
exit /b

:shot
if exist "%OUT%\%~2" (
  echo Already present: %~2
  exit /b
)
echo Capturing %~2 ...
set "PROFILE=%TEMP%\SpirosPortfolio_%RANDOM%_%RANDOM%"
start "" /wait "%BROWSER%" --headless=new --disable-gpu --hide-scrollbars --no-first-run --no-default-browser-check --user-data-dir="%PROFILE%" --window-size=1365,920 --virtual-time-budget=15000 --timeout=30000 --screenshot="%OUT%\%~2" "%~1"
if exist "%OUT%\%~2" (echo Saved: %~2) else (echo WARNING: screenshot not created: %~2)
exit /b

:no_browser
echo Microsoft Edge or Google Chrome could not be located.
echo Use the files in UPLOAD; screenshots can be added manually.
pause
exit /b 1

:missing
echo Please extract the entire ZIP before running this file.
pause
exit /b 1
