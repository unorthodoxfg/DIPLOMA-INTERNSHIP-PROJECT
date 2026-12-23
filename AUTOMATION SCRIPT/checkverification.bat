@echo off
setlocal EnableDelayedExpansion
title Administrative Template Policy Audit

set "PASS=0"
set "FAIL=0"
set "MISS=0"
set "LOG=%~dp0policy_audit_%date:~-4%%date:~3,2%%date:~0,2%.txt"

echo ======================================================== > "%LOG%"
echo Policy Configuration Audit - %DATE% %TIME%           >> "%LOG%"
echo ======================================================== >> "%LOG%"

echo Running policy compliance check...
echo.

REM --- Single-value DWORD checks (helper subroutine) ---
call :CheckDword "" "" "" ""
call :CheckDword "18.10.14.1      Disable Password Reveal Button" "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredUI" "DisablePasswordReveal" "0x1"
call :CheckDword "18.10.14.2      Disable Enumeration of Administrator Accounts" "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\CredUI" "EnumerateAdministrators" "0x0"
call :CheckDword "18.10.15.4      Do Not Show Feedback Notifications" "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" "DoNotShowFeedbackNotifications" "0x1"
call :CheckDword "18.10.15.8      Toggle User Control Over Insider Builds (Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" "AllowUserControl" "0x0"
call :CheckDword "18.10.25.1.1    Control Event Log Behavior (Application) - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application" "Event Log Behaviour" "0x0"
call :CheckDword "18.10.25.1.2    Application Log Max Size (32768 KB)" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application"  "MaxSize" "32768"
call :CheckDword "18.10.25.2.1    Control Event Log Behavior (Security) - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" "Event Log Behaviour" "0x0"
call :CheckDword "18.10.25.2.2    Security Log Max Size (196608 KB).." "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" "MaxSize" "196608"
call :CheckDword "18.10.25.3.1    Control Event Log Behavior (Setup) - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" "Event Log Behaviour" "0x0"
call :CheckDword "18.10.25.3.2    Setup Log Max Size (32768 KB" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" "MaxSize" "32768"
call :CheckDword "18.10.25.4.1    Control Event Log Behavior (System) - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" "Event Log Behaviour" "0x0"
call :CheckDword "18.10.25.4.2    System Log Max Size (32768 KB)" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" "MaxSize" "32768"
call :CheckDword "18.10.28.2      Turn off Data Execution Prevention for Explorer - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "Data Execution Prevention" "0x0"
call :CheckDword "18.10.28.3      Turn off heap termination on corruption - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "Heap Termination on Corruption" "0x0"
call :CheckDword "18.10.28.4      Turn off shell protocol protected mode - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "Shell Protocol Protected Mode" "0x0"
call :CheckDword "18.10.41.1      Block All Consumer Microsoft Account User Authentication" "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftAccount" "Block Consumer Microsoft Account User Authentication" "0x3"
call :CheckDword "18.10.42.10.1   Scan All Downloaded Files and Attachments - Enabled." "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" "Scan All Downloaded Files and Attachments" "0x0"
call :CheckDword "18.10.42.10.2   Turn off real-time protection - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" "Turn off real-time protection" "0x0"
call :CheckDword "18.10.42.10.3   Turn on behavior monitoring - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" "Turn on behavior monitoring" "0x0"
call :CheckDword "18.10.42.10.4   Turn on script scanning - Enabled..." "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" "Turn on script scanning" "0x0"
call :CheckDword "18.10.42.13.2   Scan Removable Drives - Enabled..." "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" "Scan Removable Drives" "0x0"
call :CheckDword "18.10.42.13.3   Turn on e-mail scanning - Enabled..." "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" "Turn on e-mail scanning" "0x0"
call :CheckDword "18.10.42.16     Configure detection for potentially unwanted applications - Enabled: Block" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" "Configure detection for potentially unwanted applications" "0x1"
call :CheckDword "18.10.42.17     Turn off Microsoft Defender AntiVirus - Disabled.." "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" "Turn off Microsoft Defender AntiVirus" "0x0"
call :CheckDword "18.10.42.5.1    Configure local setting override for reporting to Microsoft MAPS - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\MAPS" "Configure local setting override for reporting to Microsoft MAPS" "0x0"
call :CheckDword "18.10.42.6.3.1  Prevent users and apps from accessing dangerous websites - Enabled: Block" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Network Protection" "Prevent users and apps from accessing dangerous websites" "0x1"
call :CheckDword "18.10.5.1       Allow Microsoft accounts to be optional - Enabled" "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" "Allow Microsoft accounts to be optional" "0x1"
call :CheckDword "18.10.50.1      Prevent the usage of OneDrive for file storage - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive" "Prevent the usage of OneDrive for file storage" "0x1"
call :CheckDword "18.10.56.2.2    Do Not Allow Passwords to be Saved - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "Do Not Allow Passwords to be Saved" "0x1"
call :CheckDword "18.10.56.3.11.1 Do Not Delete Temp Folders Upon Exit - Disabled..." "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "Do Not Delete Temp Folders Upon Exit" "0x0"
call :CheckDword "18.10.56.3.11.2 Do Not Use Temporary Folders Per Session - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "Do Not Use Temporary Folders Per Session" "0x0"
call :CheckDword "18.10.56.3.3.2  Do Not Allow Drive Redirection - Enabled..." "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "Do Not Allow Drive Redirection" "0x1"
call :CheckDword "18.10.56.3.9.1  Always prompt for password upon connection - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "Always prompt for password upon connection" "0x1"
call :CheckDword "18.10.56.3.9.2  Require secure RPC communication - Enabled..." "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "Require secure RPC communication" "0x1"
call :CheckDword "18.10.56.3.9.3  Require use of specific security layer for remote (RDP) connections - Enabled: SSL" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "Require use of specific security layer for remote (RDP) connections" "0x2"
call :CheckDword "18.10.56.3.9.4  Require user authentication for remote connections by using Network Level Authentication - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "Require user authentication for remote connections by using Network Level Authentication" "0x1"
call :CheckDword "18.10.56.3.9.5  Set client connection encryption level - Enabled: High Level" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "Set client connection encryption level" "0x3"
call :CheckDword "18.10.57.1      Prevent Downloading of Enclosures - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds" "Prevent Downloading of Enclosures" "0x1"
call :CheckDword "18.10.58.3      Allow Indexing of Encrypted Files - Disabled..." "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" "Allow Indexing of Encrypted Files" "0x0"
call :CheckDword "18.10.7.1       Disallow Autoplay for non-volume devices - Enabled " "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "Disallow Autoplay for non-volume devices" "0x1"
call :CheckDword "18.10.7.2       Set the default behavior for AutoRun - Enabled: Do not execute any autorun commands" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "Set the default behavior for AutoRun" "0x255"
call :CheckDword "18.10.7.3       Turn off Autoplay - Enabled: All drives" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "Turn off Autoplay" "0x67108863"
call :CheckDword "18.10.75.2.1    " "" "" ""
call :CheckDword "18.10.79.2      Allow Windows Ink Workspace - Enabled: On, but disallow access above lock" "HKLM\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace" "WindowsInkWorkspace" "0x1"
call :CheckDword "18.10.8.1.1     Configure enhanced anti-spoofing - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Biometrics\Facial Features" "Anti-spoofing" "0x1"
call :CheckDword "18.10.80.1      Allow User Control Over Installs - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" "Control over installs" "0x0"
call :CheckDword "18.10.80.2      Always Install With Elevated Privileges - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" /v "AlwaysInstallElevated" "Install with elevated privileges" "0x0"
call :CheckDword "18.10.88.1.1    Ensure 'Allow Basic authentication' is set to 'Disabled'" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" "Allow Basic authentication" "0x0"
call :CheckDword "" "" "" ""
call :CheckDword "" "" "" ""

REM --- Multi-value check: 18.10.75.2.1 Defender SmartScreen ---
call :CheckSmartScreen

echo.
echo Summary: %PASS% PASS ^| %FAIL% FAIL ^| %MISS% MISSING
echo Report saved to: "%LOG%"
echo. >> "%LOG%"
echo Summary: %PASS% PASS ^| %FAIL% FAIL ^| %MISS% MISSING >> "%LOG%"
pause
exit /b 0

:CheckDword
set "LABEL=%~1"
set "KEY=%~2"
set "VAL=%~3"
set "EXPECTED=%~4"
set "ACTUAL="

for /f "tokens=3" %%A in ('reg query "%KEY%" /v "%VAL%" 2^>nul ^| findstr /i /c:"%VAL%"') do set "ACTUAL=%%A"

if not defined ACTUAL (
    set /a MISS+=1
    echo [MISSING] %LABEL% ^(expected %EXPECTED%^)
    echo [MISSING] %LABEL% - Key/Value not found >> "%LOG%"
    exit /b 0
)

if /i "!ACTUAL!"=="%EXPECTED%" (
    set /a PASS+=1
    echo [PASS]    %LABEL% = !ACTUAL!
    echo [PASS]    %LABEL% = !ACTUAL! >> "%LOG%"
) else (
    set /a FAIL+=1
    echo [FAIL]    %LABEL% = !ACTUAL! ^(expected %EXPECTED%^)
    echo [FAIL]    %LABEL% = !ACTUAL! ^(expected %EXPECTED%^) >> "%LOG%"
)
exit /b 0

:CheckSmartScreen
set "LABEL=18.10.75.2.1 SmartScreen Warn+Block"
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\System"
set "VAL1="
set "VAL2="

for /f "tokens=3" %%A in ('reg query "%KEY%" /v "EnableSmartScreen" 2^>nul ^| findstr /i /c:"EnableSmartScreen"') do set "VAL1=%%A"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v "ShellSmartScreenLevel" 2^>nul ^| findstr /i /c:"ShellSmartScreenLevel"') do set "VAL2=%%A"

if not defined VAL1 (
    set /a MISS+=1
    echo [MISSING] %LABEL% ^(EnableSmartScreen not set^)
    echo [MISSING] %LABEL% - EnableSmartScreen not set >> "%LOG%"
    exit /b 0
)
if not defined VAL2 (
    set /a MISS+=1
    echo [MISSING] %LABEL% ^(ShellSmartScreenLevel not set^)
    echo [MISSING] %LABEL% - ShellSmartScreenLevel not set >> "%LOG%"
    exit /b 0
)

if /i "!VAL1!"=="0x1" if /i "!VAL2!"=="Block" (
    set /a PASS+=1
    echo [PASS]    %LABEL% = 0x1 / Block
    echo [PASS]    %LABEL% = 0x1 / Block >> "%LOG%"
) else (
    set /a FAIL+=1
    echo [FAIL]    %LABEL% = !VAL1! / !VAL2! ^(expected 0x1 / Block^)
    echo [FAIL]    %LABEL% = !VAL1! / !VAL2! ^(expected 0x1 / Block^) >> "%LOG%"
)
exit /b 0