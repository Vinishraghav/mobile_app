# StudyHub Mobile - Device Launch Guide

## 🚀 Quick Start

### Option 1: PowerShell (Recommended)
```powershell
# One-time setup:
. C:\Users\vinis\Downloads\studyhub_mobile\run-on-device.ps1

# Or just run the script directly:
powershell -File run-on-device.ps1
```

### Option 2: Batch File
```cmd
# Double-click this file:
run-on-device.bat
```

### Option 3: Manual Command
```bash
cd C:\Users\vinis\Downloads\studyhub_mobile
flutter devices  # Verify device is connected
flutter run -d ZA222L65T2
```

## 📱 Device Setup Checklist

- [ ] Connect Motorola phone via USB
- [ ] Enable Developer Options (Settings → About → Tap Build number 7x)
- [ ] Enable USB Debugging (Settings → Developer options → USB debugging)
- [ ] Select "File transfer" when phone prompts
- [ ] Run `flutter devices` to confirm device is listed

## 🎯 VS Code Integration

1. Press F5 or click Run → Start Debugging
2. Select "Flutter (Device Only)" from the dropdown
3. App launches directly on your phone!

## ⚠️ Common Issues

**If device not found:**
- Check USB connection and try different USB port
- Restart phone and computer
- Run `adb kill-server && adb start-server`

**If permission denied:**
- Accept USB debugging authorization on phone
- Try different USB cable

## 🔧 Commands Reference

| Command | Purpose |
|---------|---------|
| `flutter devices` | List connected devices |
| `flutter run -d ZA222L65T2` | Launch on phone |
| `flutter clean && flutter run -d ZA222L65T2` | Clean and launch |
| `adb devices` | Check Android device connection |

**Golden Rule: ALWAYS use `-d ZA222L65T2` in your commands!**
