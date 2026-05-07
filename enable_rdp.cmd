@echo off
setlocal

set NEWUSER=supportuser
set NEWPASS=Ur$T3ch$2025

echo =====================================
echo Enabling Remote Desktop
echo =====================================

reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" ^
 /v fDenyTSConnections ^
 /t REG_DWORD ^
 /d 0 ^
 /f

netsh advfirewall firewall set rule group="remote desktop" new enable=Yes >nul 2>&1

sc config TermService start= auto >nul 2>&1
net start TermService >nul 2>&1

reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" ^
 /v UserAuthentication ^
 /t REG_DWORD ^
 /d 1 ^
 /f

echo =====================================
echo Creating Local User
echo =====================================

net user %NEWUSER% %NEWPASS% /add >nul 2>&1

echo =====================================
echo Adding User to Admin Group
echo =====================================

net localgroup Administrators %NEWUSER% /add >nul 2>&1

echo =====================================
echo Adding User to Remote Desktop Users
echo =====================================

net localgroup "Remote Desktop Users" %NEWUSER% /add >nul 2>&1

echo =====================================
echo Completed Successfully
echo =====================================

timeout /t 2 >nul
exit