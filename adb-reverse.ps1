$adbPath = "C:\android-sdk\platform-tools\adb.exe"

Write-Host ""
Write-Host "Setting up ADB reverse tunnels for Speak Sync..." -ForegroundColor Cyan
Write-Host ""

$ports = @(
    @{ port = 3000;  name = "Gateway (REST)" },
    @{ port = 8000;  name = "AI Brain (REST)" },
    @{ port = 50051; name = "AI Brain (gRPC)" },
    @{ port = 8001;  name = "Lifestyle Service" }
)

foreach ($p in $ports) {
    $result = & $adbPath reverse "tcp:$($p.port)" "tcp:$($p.port)" 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Port $($p.port) ($($p.name))    -> localhost:$($p.port)" -ForegroundColor Green
    } else {
        Write-Host "❌ Port $($p.port) failed: $result" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "All tunnels active! Your phone can now reach the backend." -ForegroundColor Yellow
Write-Host "REST API  → http://localhost:3000" -ForegroundColor Gray
Write-Host "gRPC      → localhost:50051 (for voice streaming)" -ForegroundColor Gray
Write-Host ""
Read-Host "Press Enter to exit"
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
