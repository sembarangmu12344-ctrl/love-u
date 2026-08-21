# PowerShell script untuk start local server
Write-Host "🚀 Starting Local Server untuk Website Video..." -ForegroundColor Green
Write-Host ""
Write-Host "Membuka website di: http://localhost:8000" -ForegroundColor Yellow
Write-Host "Tekan Ctrl+C untuk stop server" -ForegroundColor Yellow
Write-Host ""

# Cek apakah Python tersedia
try {
    $pythonVersion = python --version 2>$null
    if ($pythonVersion) {
        Write-Host "✅ Python ditemukan: $pythonVersion" -ForegroundColor Green
        Write-Host ""
        Write-Host "Starting server..." -ForegroundColor Green
        
        # Buka browser
        Start-Process "http://localhost:8000"
        
        # Start server
        python -m http.server 8000
    }
} catch {
    Write-Host "❌ Python tidak ditemukan!" -ForegroundColor Red
    Write-Host ""
    Write-Host "💡 Solusi alternatif:" -ForegroundColor Yellow
    Write-Host "1. Install Python dari python.org"
    Write-Host "2. Atau gunakan VS Code dengan Live Server extension"
    Write-Host "3. Atau gunakan Node.js: npm install -g http-server"
    Write-Host ""
    Read-Host "Tekan Enter untuk keluar"
}