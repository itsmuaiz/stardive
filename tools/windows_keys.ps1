# Send the API keys to Stardive on the iPhone, from Windows.
# Needs: Python, `pip install pymobiledevice3`, the iPhone on USB, Stardive open on screen.
$forward = Start-Process python -ArgumentList "-m pymobiledevice3 usbmux forward 8201 8201" -PassThru -NoNewWindow
try {
    Start-Sleep -Seconds 4
    $openrouter = Read-Host "OpenRouter API key"
    $soniox = Read-Host "Soniox API key"
    $body = @{ openrouter = $openrouter.Trim(); soniox = $soniox.Trim() } | ConvertTo-Json
    $reply = Invoke-RestMethod -Uri "http://127.0.0.1:8201/secrets" -Method Post -Body $body -ContentType "application/json" -TimeoutSec 15
    Write-Host "Stored on the phone:"
    $reply.secrets | Format-List
} finally {
    Stop-Process -Id $forward.Id -ErrorAction SilentlyContinue
}
