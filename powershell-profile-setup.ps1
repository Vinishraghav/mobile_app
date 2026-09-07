# Add this to your PowerShell profile ($PROFILE) for the Run-StudyHub function
function Run-StudyHub {
    param(
        [switch]$Clean
    )

    $projectPath = "C:\Users\vinis\Downloads\studyhub_mobile"

    if (-not (Test-Path $projectPath)) {
        Write-Error "StudyHub project not found at $projectPath"
        return
    }

    Set-Location $projectPath

    Write-Host "🔄 Checking connected devices..." -ForegroundColor Cyan
    flutter devices

    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to check devices. Make sure Flutter is installed and in PATH."
        return
    }

    Write-Host ""
    Write-Host "🚀 Starting StudyHub on device ZA222L65T2..." -ForegroundColor Green

    if ($Clean) {
        Write-Host "🧹 Running clean build..." -ForegroundColor Yellow
        flutter clean
        flutter pub get
    }

    flutter run -d ZA222L65T2
}

# Quick aliases
function StudyHub { Run-StudyHub }
function SH { Run-StudyHub -Clean }
