@echo off
echo 🚀 Starting Local Server untuk Website Video...
echo.
echo Membuka website di: http://localhost:8000
echo Tekan Ctrl+C untuk stop server
echo.

REM Cek apakah Python tersedia
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ Python ditemukan! Starting server...
    echo.
    start http://localhost:8000
    python -m http.server 8000
) else (
    echo ❌ Python tidak ditemukan!
    echo.
    echo 💡 Solusi alternatif:
    echo 1. Install Python dari python.org
    echo 2. Atau gunakan VS Code dengan Live Server extension
    echo 3. Atau gunakan Node.js: npm install -g http-server
    echo.
    pause
)