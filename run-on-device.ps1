function Run-StudyHub {
    cd C:\Users\vinis\Downloads\studyhub_mobile
    Write-Host "🔄 Checking connected devices..." -ForegroundColor Cyan
    flutter devices
    Write-Host ""
    Write-Host "🚀 Starting StudyHub on device ZA222L65T2..." -ForegroundColor Green
    flutter run -d ZA222L65T2
}
