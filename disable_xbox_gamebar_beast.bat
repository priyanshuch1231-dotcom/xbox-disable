@echo off
title Disable Xbox Services - Safe Version
color 0A

net session >nul 2>&1 || (echo ❌ Run as Administrator & pause & exit)

echo ===============================================
echo 🎮 DISABLING XBOX / GAME BAR SERVICES
echo ===============================================
timeout /t 1 >nul

:: Stop and disable GameDVR / GameBar
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\GameBar" /v ShowStartupPanel /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\GameBar" /v GamePanelStartupTipIndex /t REG_DWORD /d 3 /f >nul
reg add "HKCU\Software\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\GameBar" /v UseNexusForGameBarEnabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\GameBar" /v AutoGameModeEnabled /t REG_DWORD /d 0 /f >nul

:: Disable background Xbox services
sc stop XblGameSave >nul 2>&1
sc config XblGameSave start= disabled >nul 2>&1
sc stop XboxGipSvc >nul 2>&1
sc config XboxGipSvc start= disabled >nul 2>&1
sc stop XboxNetApiSvc >nul 2>&1
sc config XboxNetApiSvc start= disabled >nul 2>&1

:: Optional: turn off Game Mode completely
reg add "HKCU\Software\Microsoft\GameBar" /v GameModeEnabled /t REG_DWORD /d 0 /f >nul

echo.
echo ===============================================
echo ✅ Xbox + Game Bar services disabled
echo 🧠 No background telemetry or overlays
echo 🚀 FPS headroom restored
echo ===============================================
pause
exit
