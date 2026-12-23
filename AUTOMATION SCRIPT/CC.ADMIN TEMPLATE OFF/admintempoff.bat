@echo off
:: Force administrator privilege check and path locking
cd /d "%~dp0"
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [ERROR] This script must be run as Administrator!
    echo Right-click PolicyMenu.bat and select "Run as administrator".
    pause
    exit /b
)

:MENU
cls
color 0E

:: Display ASCII Art cleanly from text file
if exist "art.txt" (
    type "art.txt"
) else (
    echo ========================================================
    echo                 GROUP POLICY TOOLS                      
    echo ========================================================
)

echo.
echo  --- Credential User Interface ---
echo  [18.10.14.1]     Disable Password Reveal Button
echo  [18.10.14.2]     Disable Enumeration of Administrator Accounts
echo.
echo  --- Data Collection and Preview  ---
echo  [18.10.15.4]     Do Not Show Feedback Notifications
echo  [18.10.15.8]     Toggle User Control Over Insider Builds (Disabled)
echo.
echo  --- Event Log Service  ---
echo  [18.10.25.1.1]   Control Event Log Behavior (Application) - Disabled
echo  [18.10.25.1.2]   Application Log Max Size (32768 KB)
echo  [18.10.25.2.1]   Control Event Log Behavior (Setup) - Disabled
echo  [18.10.25.2.2]   Security Log Max Size (196608 KB)
echo  [18.10.25.3.1]   Control Event Log Behavior (Setup) - Disabled
echo  [18.10.25.3.2]   Setup Log Max Size (32768 KB)
echo  [18.10.25.4.1]   Control Event Log Behavior (System) - Disabled
echo  [18.10.25.4.2]   Setup Log Max Size (32768 KB)
echo.
echo  --- File Explorer  ---
echo  [18.10.28.2]     Turn off Data Execution Prevention for Explorer - Disabled
echo  [18.10.28.3]     Turn off heap termination on corruption - Disabled
echo  [18.10.28.4]     Turn off shell protocol protected mode - Disabled
echo.
echo  --- Microsoft Accounts  ---
echo  [18.10.41.1]      Block All Consumer Microsoft Account User Authentication
echo.
echo  --- Microsoft Defender Antivirus  ---
echo  [18.10.42.10.1]   Scan All Downloaded Files and Attachments - Enabled
echo  [18.10.42.10.2]   Turn off real-time protection - Disabled
echo  [18.10.42.10.3]   Turn on behavior monitoring
echo  [18.10.42.10.4]   Turn on script scanning - Enabled
echo  [18.10.42.13.1]   Scan Packed Executables - Enabled
echo  [18.10.42.13.2]   Scan Removable Drives - Enabled
echo  [18.10.42.13.3]   Turn on e-mail scanning - Enabled
echo  [18.10.42.16]     Configure detection for potentially unwanted applications - Enabled
echo  [18.10.42.17]     Turn off Microsoft Defender AntiVirus - Disabled
echo  [18.10.42.5.1]    Configure local setting override for reporting to Microsoft MAPS - Disabled
echo  [18.10.42.6.3.1]  Prevent users and apps from accessing dangerous websites - Enabled: Block
echo.
echo  --- App Runtime  ---
echo  [18.10.5.1]       Allow Microsoft accounts to be optional - Enabled...
echo.
echo  --- One Drive ---
echo  [18.10.50.1]      Prevent the usage of OneDrive for file storage - Enabled
echo.
echo  --- Remote Dekstop Connection Client ---
echo  [18.10.56.2.2]    Do Not Allow Passwords to be Saved - Enabled
echo.
echo  --- Remote Dekstop Session Host ---
echo  [18.10.56.3.11.1] Do Not Delete Temp Folders Upon Exit - Disabled
echo  [18.10.56.3.11.2] Do Not Use Temporary Folders Per Session - Disabled
echo  [18.10.56.3.3.2]  Do Not Allow Drive Redirection - Enabled
echo  [18.10.56.3.9.1]  Always prompt for password upon connection - Enabled
echo  [18.10.56.3.9.2]  Require secure RPC communication - Enabled
echo  [18.10.56.3.9.3]  Require use of specific security layer for remote (RDP) connections - Enabled
echo  [18.10.56.3.9.4]  Require user authentication for remote connections by using Network Level Authentication - Enabled
echo  [18.10.56.3.9.5]  Set client connection encryption level - Enabled: High Level
echo.
echo  --- RSS Feeds ---
echo  [18.10.57.1]      Prevent Downloading of Enclosures - Enabled
echo.
echo  --- Search ---
echo  [18.10.58.3]      Allow Indexing of Encrypted Files - Disabled
echo.
echo  --- AutoPlay Policy ---
echo  [18.10.7.1]       Disallow Autoplay for non-volume devices - Enabled
echo  [18.10.7.2]       Set the default behavior for AutoRun - Enabled
echo  [18.10.7.3]       Turn off Autoplay - Enabled: All drives
echo.
echo  --- Windows Defender Smart Screen ---
echo  [18.10.75.2.1]    Configure Windows Defender SmartScreen - Enabled
echo.
echo  --- Windows Ink workspace ---
echo  [18.10.79.2]      Allow Windows Ink Workspace - Enabled
echo.
echo  --- Biometrics ---
echo  [18.10.8.1.1]     Configure enhanced anti-spoofing - Enabled
echo.
echo  --- Windows Installer ---
echo  [18.10.80.1]      Allow User Control Over Installs - Disabled
echo  [18.10.80.2]      Always Install With Elevated Privileges - Disabled
echo.
echo  --- WinRM Client ---
echo  [18.10.88.1.1]    Ensure Allow Basic authentication - Disabled 
echo  [18.10.88.1.2]    Allow unencrypted traffic - Disabled
echo  [18.10.88.1.3]    Ensure Disallow Digest authentication - Enabled
echo.
echo  --- WinRM Service ---
echo  [18.10.88.2.1]    Ensure 'Allow Basic authentication' (WinRM Service) is set to 'Disabled'
echo  [18.10.88.2.3]    Ensure 'Allow unencrypted traffic' (WinRM Service) is set to 'Disabled'
echo  [18.10.88.2.4]    Ensure 'Disallow WinRM from storing RunAs credentials' is set to 'Enabled'
echo.
echo  --- App Browser Protection ---
echo  [18.10.91.2.1]    Ensure 'Prevent users from modifying settings' is set to 'Enabled'
echo.
echo  --- Windows Update Legacy Policy ---
echo  [18.10.92.1.1]    No auto-restart with logged on users for scheduled automatic updates installations' is set to 'Disabled' 
echo.
echo  --- Windows Update End User Management ---
echo  [18.10.92.2.1]    Ensure 'Configure Automatic Updates' is set to 'Enabled' 
echo  [18.10.92.2.1]    Ensure 'Configure Automatic Updates: Scheduled install day' is set to '0 - Every day'
echo.
echo  --- Windows Update Offer Management ---
echo  [18.10.92.4.1]    Ensure 'Manage preview builds' is set to 'Disabled
echo  [18.10.92.4.2]    Ensure 'Select when Preview Builds and Feature Updates are received' is set to 'Enabled: 180 or more days'
echo  [18.10.92.4.3]    Ensure 'Select when Quality Updates are received' is set to 'Enabled: 0 days'
echo.
echo  --- Network Connections ---
echo  [18.6.11.2]       Ensure 'Prohibit installation and configuration of Network Bridge on your DNS domain network' is set to 'Enabled' 
echo  [18.6.11.3]       Ensure 'Prohibit use of Internet Connection Sharing on your DNS domain network' is set to 'Enabled'
echo  [18.6.11.4]       Ensure 'Require domain users to elevate when setting a network's location' is set to 'Enabled
echo.
echo  --- Network Connections ---
echo  [18.6.14.1]       Hardened UNC Paths for NETLOGON and SYSVOL - Enabled...
echo.
echo  --- Windows Connectionn Manager ---
echo  [18.6.21.1]       Minimize the number of simultaneous connections - Enabled
echo. 
echo  --- DNS Cable ---  
echo  [18.6.4.2]        Turn off multicast name resolution - Enabled...
echo.
echo  --- Lanman Workstation ---  
echo  [18.6.8.1]        Ensure 'Enable insecure guest logons' is set to 'Disabled'
echo.
echo  --- Printer ---
echo  [18.7.10]         Point and Print Restrictions - Show warning and elevation prompt
echo  [18.7.11]         Point and Print Restrictions - Update prompt settings
echo  [18.7.2]          Configure Redirection Guard - Enabled
echo.
echo  --- Early Launch AntiMalware ---  
echo  [18.9.13.1]       Boot-Start Driver Initialization Policy - Enabled
echo.
echo  --- Internet Communication Setting --- 
echo  [18.9.20.1.1]     Turn off downloading of print drivers over HTTP - Enabled
echo  [18.9.20.1.5]     Turn off Internet download for Web publishing and online ordering wizards - Enabled
echo.
echo  --- Kernel DMA Protection --- 
echo  [18.9.24.1]       Enumeration policy for external devices incompatible with Kernel DMA Protection - Enabled: Block All
echo.
echo  --- Logon --- 
echo  [18.9.28.1]       Block user from showing account details on sign-in.
echo  [18.9.28.2]       Do not display network selection UI - Enabled
echo  [18.9.28.3]       Do not enumerate connected users on domain-joined computers - Enabled
echo  [18.9.28.4]       Enumerate local users on domain-joined computers - Disabled
echo  [18.9.28.5]       Turn off app notifications on the lock screen - Enabled
echo  [18.9.28.6]       Turn off picture password sign-in - Enabled
echo  [18.9.28.7]       Turn on convenience PIN sign-in - Disabled
echo.
echo  --- Audit Process Creation --- 
echo  [18.9.3.1]        Include command line in process creation events - Enabled
echo.
echo  --- Power Management ---
echo  [18.9.33.6.3]     Require a password when a computer wakes (on battery) - Enabled
echo  [18.9.33.6.4]     Require a password when a computer wakes (plugged in) - Enabled
echo.
echo  --- Remote Assistance ---
echo  [18.9.35.1]       Ensure 'Configure Offer Remote Assistance' is set to Disabled
echo  [18.9.35.2]       Ensure 'Configure Solicited Remote Assistance' is set to 'Disabled
echo.
echo  --- Remote Procedure Call ---
echo  [18.9.36.1]       Enable RPC Endpoint Mapper Client Authentication - Enabled
echo.
echo  --- Credential Delegation ---
echo  [18.9.4.1]        Ensure 'Encryption Oracle Remediation' is set to 'Enabled: Force Updated Clients'
echo  [18.9.4.2]        Ensure 'Remote host allows delegation of non-exportable credentials' is set to 'Enabled'
echo.
echo  --- Windows Time Service ---
echo  [18.9.51.1.1]     Ensure 'Enable Windows NTP Client' is set to 'Enabled
echo  [18.9.51.1.2]     Ensure 'Enable Windows NTP Server' is set to 'Disabled' (MS only)
echo.
echo  --- Device Installation ---
echo  [18.9.7.2]        Ensure 'Prevent device metadata retrieval from the Internet' is set to 'Enabled'
echo.
echo  --- User Configuration ---
echo  [19.7.8.1]        Ensure 'Configure Windows spotlight on lock screen' is set to 'Disabled' 
echo  [19.7.8.2]        Ensure 'Do not suggest third-party content in Windows spotlight' is set to 'Enabled' 
echo.
echo ========================================================
set CHOICE=
set /p CHOICE="Select an option (1-4, A, Q) and press Enter: "

if /i "%CHOICE%"=="18.10.14.1" goto POLICY_18.10.14.1
if /i "%CHOICE%"=="18.10.14.2" goto POLICY_18.10.14.2
if /i "%CHOICE%"=="18.10.15.4" goto POLICY_18.10.15.4
if /i "%CHOICE%"=="18.10.15.8" goto POLICY_18.10.15.8
if /i "%CHOICE%"=="18.10.25.1.1" goto POLICY_18.10.25.1.1
if /i "%CHOICE%"=="18.10.25.1.2" goto POLICY_18.10.25.1.2
if /i "%CHOICE%"=="18.10.25.2.1" goto POLICY_18.10.25.2.1
if /i "%CHOICE%"=="18.10.25.2.2" goto POLICY_18.10.25.2.2
if /i "%CHOICE%"=="18.10.25.3.1" goto POLICY_18.10.25.3.1
if /i "%CHOICE%"=="18.10.25.3.2" goto POLICY_18.10.25.3.2
if /i "%CHOICE%"=="18.10.25.4.1" goto POLICY_18.10.25.4.1
if /i "%CHOICE%"=="18.10.25.4.2" goto POLICY_18.10.25.4.2
if /i "%CHOICE%"=="18.10.28.2" goto POLICY_18.10.28.2
if /i "%CHOICE%"=="18.10.28.3" goto POLICY_18.10.28.3
if /i "%CHOICE%"=="18.10.28.4" goto POLICY_18.10.28.4
if /i "%CHOICE%"=="18.10.41.1" goto POLICY_18.10.41.1
if /i "%CHOICE%"=="18.10.42.10.1" goto POLICY_18.10.42.10.1
if /i "%CHOICE%"=="18.10.42.10.2" goto POLICY_18.10.42.10.2
if /i "%CHOICE%"=="18.10.42.10.3" goto POLICY_18.10.42.10.3
if /i "%CHOICE%"=="18.10.42.10.4" goto POLICY_18.10.42.10.4
if /i "%CHOICE%"=="18.10.42.13.1" goto POLICY_18.10.42.13.1
if /i "%CHOICE%"=="18.10.42.13.2" goto POLICY_18.10.42.13.2
if /i "%CHOICE%"=="18.10.42.13.3" goto POLICY_18.10.42.13.3
if /i "%CHOICE%"=="18.10.42.16" goto POLICY_18.10.42.16
if /i "%CHOICE%"=="18.10.42.17" goto POLICY_18.10.42.17
if /i "%CHOICE%"=="18.10.42.5.1" goto POLICY_18.10.42.5.1
if /i "%CHOICE%"=="18.10.42.6.3.1" goto POLICY_18.10.42.6.3.1
if /i "%CHOICE%"=="18.10.5.1" goto POLICY_18.10.5.1
if /i "%CHOICE%"=="18.10.50.1" goto POLICY_18.10.50.1
if /i "%CHOICE%"=="18.10.56.2.2" goto POLICY_18.10.56.2.2
if /i "%CHOICE%"=="18.10.56.3.11.1" goto POLICY_18.10.56.3.11.1
if /i "%CHOICE%"=="18.10.56.3.11.2" goto POLICY_18.10.56.3.11.2
if /i "%CHOICE%"=="18.10.56.3.3.2" goto POLICY_18.10.56.3.3.2
if /i "%CHOICE%"=="18.10.56.3.9.1" goto POLICY_18.10.56.3.9.1
if /i "%CHOICE%"=="18.10.56.3.9.2" goto POLICY_18.10.56.3.9.2
if /i "%CHOICE%"=="18.10.56.3.9.3" goto POLICY_18.10.56.3.9.3
if /i "%CHOICE%"=="18.10.56.3.9.4" goto POLICY_18.10.56.3.9.4
if /i "%CHOICE%"=="18.10.56.3.9.5" goto POLICY_18.10.56.3.9.5
if /i "%CHOICE%"=="18.10.57.1" goto POLICY_18.10.57.1
if /i "%CHOICE%"=="18.10.58.3" goto POLICY_18.10.58.3
if /i "%CHOICE%"=="18.10.7.1" goto POLICY_18.10.7.1
if /i "%CHOICE%"=="18.10.7.2" goto POLICY_18.10.7.2
if /i "%CHOICE%"=="18.10.7.3" goto POLICY_18.10.7.3
if /i "%CHOICE%"=="18.10.75.2.1" goto POLICY_18.10.75.2.1
if /i "%CHOICE%"=="18.10.79.2" goto POLICY_18.10.79.2
if /i "%CHOICE%"=="18.10.8.1.1" goto POLICY_18.10.8.1.1
if /i "%CHOICE%"=="18.10.80.1" goto POLICY_18.10.80.1
if /i "%CHOICE%"=="18.10.80.2" goto POLICY_18.10.80.2
if /i "%CHOICE%"=="18.10.88.1.1" goto POLICY_18.10.88.1.1
if /i "%CHOICE%"=="18.10.88.1.2" goto POLICY_18.10.88.1.2
if /i "%CHOICE%"=="18.10.88.1.3" goto POLICY_18.10.88.1.3
if /i "%CHOICE%"=="18.10.88.2.1" goto POLICY_18.10.88.2.1
if /i "%CHOICE%"=="18.10.88.2.3" goto POLICY_18.10.88.2.3
if /i "%CHOICE%"=="18.10.88.2.4" goto POLICY_18.10.88.2.4
if /i "%CHOICE%"=="18.10.91.2.1" goto POLICY_18.10.91.2.1
if /i "%CHOICE%"=="18.10.92.1.1" goto POLICY_18.10.92.1.1
if /i "%CHOICE%"=="18.10.92.2.1" goto POLICY_18.10.92.2.1
if /i "%CHOICE%"=="18.10.92.2.2" goto POLICY_18.10.92.2.2
if /i "%CHOICE%"=="18.10.92.4.1" goto POLICY_18.10.92.4.1
if /i "%CHOICE%"=="18.10.92.4.2" goto POLICY_18.10.92.4.2
if /i "%CHOICE%"=="18.10.92.4.3" goto POLICY_18.10.92.4.3
if /i "%CHOICE%"=="18.6.11.2" goto POLICY_18.6.11.2
if /i "%CHOICE%"=="18.6.11.3" goto POLICY_18.6.11.3
if /i "%CHOICE%"=="18.6.11.4" goto POLICY_18.6.11.4
if /i "%CHOICE%"=="18.6.14.1" goto POLICY_18.6.14.1
if /i "%CHOICE%"=="18.6.21.1" goto POLICY_18.6.21.1
if /i "%CHOICE%"=="18.6.4.2" goto POLICY_18.6.4.2
if /i "%CHOICE%"=="18.6.8.1" goto POLICY_18.6.8.1
if /i "%CHOICE%"=="18.7.10" goto POLICY_18.7.10
if /i "%CHOICE%"=="18.7.11" goto POLICY_18.7.11
if /i "%CHOICE%"=="18.7.2" goto POLICY_18.7.2
if /i "%CHOICE%"=="18.9.13.1" goto POLICY_18.9.13.1
if /i "%CHOICE%"=="18.9.20.1.1" goto POLICY_18.9.20.1.1
if /i "%CHOICE%"=="18.9.20.1.1" goto POLICY_18.9.20.1.5
if /i "%CHOICE%"=="18.9.24.1" goto POLICY_18.9.24.1
if /i "%CHOICE%"=="18.9.28.1" goto POLICY_18.9.28.1
if /i "%CHOICE%"=="18.9.28.2" goto POLICY_18.9.28.2
if /i "%CHOICE%"=="18.9.28.3" goto POLICY_18.9.28.3
if /i "%CHOICE%"=="18.9.28.4" goto POLICY_18.9.28.4
if /i "%CHOICE%"=="18.9.28.5" goto POLICY_18.9.28.5
if /i "%CHOICE%"=="18.9.28.6" goto POLICY_18.9.28.6
if /i "%CHOICE%"=="18.9.28.7" goto POLICY_18.9.28.7
if /i "%CHOICE%"=="18.9.3.1" goto POLICY_18.9.3.1
if /i "%CHOICE%"=="18.9.33.6.3" goto POLICY_18.9.33.6.3
if /i "%CHOICE%"=="18.9.33.6.4" goto POLICY_18.9.33.6.4
if /i "%CHOICE%"=="18.9.35.1" goto POLICY_18.9.35.1
if /i "%CHOICE%"=="18.9.35.2" goto POLICY_18.9.35.2
if /i "%CHOICE%"=="18.9.36.1" goto POLICY_18.9.36.1
if /i "%CHOICE%"=="18.9.4.1" goto POLICY_18.9.4.1
if /i "%CHOICE%"=="18.9.4.2" goto POLICY_18.9.4.2
if /i "%CHOICE%"=="18.9.51.1.1" goto POLICY_18.9.51.1.1
if /i "%CHOICE%"=="18.9.51.1.2" goto POLICY_18.9.51.1.2
if /i "%CHOICE%"=="18.9.7.2" goto POLICY_18.9.7.2
if /i "%CHOICE%"=="19.7.8.1" goto POLICY_19.7.8.1
if /i "%CHOICE%"=="19.7.8.2" goto POLICY_19.7.8.2

echo.
echo [!] Invalid selection, please try again.
timeout /t 2 >nul
goto MENU

@echo off
goto MENU

:POLICY_18.10.14.1
cls
echo [+] Reverting Policy: Disable Password Reveal Button...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.14.2
cls
echo [+] Reverting Policy: Disable Enumeration of Administrator Accounts...
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\CredUI" /v "EnumerateAdministrators" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.15.4
cls
echo [+] Reverting Policy: Do Not Show Feedback Notifications...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.15.8
cls
echo [+] Reverting Policy: Toggle User Control Over Insider Builds...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "AllowBuildPreview" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.1.1
cls
echo [+] Reverting Policy: Control Event Log Behavior (Application)...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application" /v "Retention" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.1.2
cls
echo [+] Reverting Policy: Application Log Max Size...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application" /v "MaxSize" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.2.1
cls
echo [+] Reverting Policy: Control Event Log Behavior (Security)...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" /v "Retention" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.2.2
cls
echo [+] Reverting Policy: Security Log Max Size...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" /v "MaxSize" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.3.1
cls
echo [+] Reverting Policy: Control Event Log Behavior (Setup)...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" /v "Retention" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.3.2
cls
echo [+] Reverting Policy: Setup Log Max Size...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" /v "MaxSize" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.4.1
cls
echo [+] Reverting Policy: Control Event Log Behavior (System)...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" /v "Retention" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.4.2
cls
echo [+] Reverting Policy: System Log Max Size...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" /v "MaxSize" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.28.2
cls
echo [+] Reverting Policy: Turn off Data Execution Prevention for Explorer...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDataExecutionPrevention" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.28.3
cls
echo [+] Reverting Policy: Turn off heap termination on corruption...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoHeapTerminationOnCorruption" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.28.4
cls
echo [+] Reverting Policy: Turn off shell protocol protected mode...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoShellProtocolProtectedMode" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.41.1
cls
echo [+] Reverting Policy: Block All Consumer Microsoft Account User Authentication...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftAccount" /v "BlockMicrosoftAccounts" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.10.1
cls
echo [+] Reverting Policy: Scan All Downloaded Files and Attachments...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisableScanningDownloadedFiles" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.10.2
cls
echo [+] Reverting Policy: Turn off real-time protection...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.10.3
cls
echo [+] Reverting Policy: Turn on behavior monitoring...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableBehaviorMonitoring" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.10.4
cls
echo [+] Reverting Policy: Turn on script scanning...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableScriptScanning" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.13.1
cls
echo [+] Reverting Policy: Scan Packed Executables...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisablePackedExeScanning" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.13.2
cls
echo [+] Reverting Policy: Scan Removable Drives...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisableRemovableDriveScanning" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.13.3
cls
echo [+] Reverting Policy: Turn on e-mail scanning...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisableEmailScanning" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.16
cls
echo [+] Reverting Policy: Configure detection for potentially unwanted applications...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "PUAProtection" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.17
cls
echo [+] Reverting Policy: Turn off Microsoft Defender AntiVirus...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.5.1
cls
echo [+] Reverting Policy: Configure local setting override for reporting to Microsoft MAPS...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\MAPS" /v "LocalSettingOverrideDefaults" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.6.3.1
cls
echo [+] Reverting Policy: Prevent users and apps from accessing dangerous websites...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Network Protection" /v "EnableNetworkProtection" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.5.1
cls
echo [+] Reverting Policy: Allow Microsoft accounts to be optional...
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "MSAOptional" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.50.1
cls
echo [+] Reverting Policy: Prevent the usage of OneDrive for file storage...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.2.2
cls
echo [+] Reverting Policy: Do Not Allow Passwords to be Saved...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "DisablePasswordSaving" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.11.1
cls
echo [+] Reverting Policy: Do Not Delete Temp Folders Upon Exit...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fDisableCam" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.11.2
cls
echo [+] Reverting Policy: Do Not Use Temporary Folders Per Session...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "PerSessionTempDir" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.3.2
cls
echo [+] Reverting Policy: Do Not Allow Drive Redirection...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fDisableCdm" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.1
cls
echo [+] Reverting Policy: Always prompt for password upon connection...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fPromptForPassword" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.2
cls
echo [+] Reverting Policy: Require secure RPC communication...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fEncryptRPCTraffic" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.3
cls
echo [+] Reverting Policy: Require use of specific security layer for remote (RDP) connections...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "SecurityLayer" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.4
cls
echo [+] Reverting Policy: Require user authentication for remote connections by using Network Level Authentication...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "UserAuthentication" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.5
cls
echo [+] Reverting Policy: Set client connection encryption level...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "MinEncryptionLevel" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.57.1
cls
echo [+] Reverting Policy: Prevent Downloading of Enclosures...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds" /v "DisableEnclosureDownload" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.58.3
cls
echo [+] Reverting Policy: Allow Indexing of Encrypted Files...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowIndexingEncryptedStoresOrItems" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.7.1
cls
echo [+] Reverting Policy: Disallow Autoplay for non-volume devices...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisallowAutoplayfornonvolumedevices" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.7.2
cls
echo [+] Reverting Policy: Set the default behavior for AutoRun...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDriveTypeAutoRun" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.7.3
cls
echo [+] Reverting Policy: Turn off Autoplay...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDriveAutoRun" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.75.2.1
cls
echo [+] Reverting Policy: Configure Windows Defender SmartScreen...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /f
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "ShellSmartScreenLevel" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.79.2
cls
echo [+] Reverting Policy: Allow Windows Ink Workspace...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace" /v "AllowWindowsInkWorkspace" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.8.1.1
cls
echo [+] Reverting Policy: Configure enhanced anti-spoofing...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Biometrics\Facial Features" /v "EnhancedAntiSpoofing" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.80.1
cls
echo [+] Reverting Policy: Allow User Control Over Installs...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" /v "EnableUserControl" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.80.2
cls
echo [+] Reverting Policy: Always Install With Elevated Privileges...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" /v "AlwaysInstallElevated" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.1.1
cls
echo [+] Reverting Policy: Ensure 'Allow Basic authentication' is set to 'Disabled'...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "AllowBasic" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.1.2
cls
echo [+] Reverting Policy: Ensure 'Allow unencrypted traffic' is set to 'Disabled'...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "AllowUnencryptedTraffic" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.1.3
cls
echo [+] Reverting Policy: Ensure 'Disallow Digest authentication' is set to 'Enabled'...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "DisallowDigest" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.2.1
cls
echo [+] Reverting Policy: Ensure 'Allow Basic authentication' (WinRM Service) is set to 'Disabled'...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" /v "AllowBasic" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.2.3
cls
echo [+] Reverting Policy: Ensure 'Allow unencrypted traffic' (WinRM Service) is set to 'Disabled'...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" /v "AllowUnencryptedTraffic" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.2.4
cls
echo [+] Reverting Policy: Ensure 'Disallow WinRM from storing RunAs credentials' is set to 'Enabled'...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" /v "DisallowRunAs" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.91.2.1
cls
echo [+] Reverting Policy: Prevent users from modifying settings...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\App and Browser protection" /v "DisallowExploitProtectionOverride" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.1.1
cls
echo [+] Reverting Policy: No auto-restart with logged on users for scheduled automatic updates installations...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "NoAutoRebootWithLoggedOnUsers" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.2.1
cls
echo [+] Reverting Policy: Configure Automatic Updates...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.2.2
cls
echo [+] Reverting Policy: Configure Automatic Updates: Scheduled install day...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.4.1
cls
echo [+] Reverting Policy: Manage preview builds...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ManagePreviewBuilds" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.4.2
cls
echo [+] Reverting Policy: Select when Preview Builds and Feature Updates are received...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "BranchReadinessLevel" /f
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdates" /f
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdatesPeriodInDays" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.4.3
cls
echo [+] Reverting Policy: Select when Quality Updates are received...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdates" /f
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdatesPeriodInDays" /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.11.2
cls
echo [+] Reverting Policy: Prohibit installation and configuration of Network Bridge...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" /v "NC_AllowNetBridge_NLA" /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.11.3
cls
echo [+] Reverting Policy: Prohibit use of Internet Connection Sharing...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" /v "NC_AllowSharing_NLA" /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.11.4
cls
echo [+] Reverting Policy: Require domain users to elevate when setting a network's location...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" /v "NC_StdDomainUserSetLocation" /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.14.1
cls
echo [+] Reverting Policy: Hardened UNC Paths for NETLOGON and SYSVOL...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths" /v "\\*\NETLOGON" /f
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths" /v "\\*\SYSVOL" /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.21.1
cls
echo [+] Reverting Policy: Minimize the number of simultaneous connections...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Wcmsvc" /v "fMinimizeConnections" /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.4.2
cls
echo [+] Reverting Policy: Turn off multicast name resolution...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "EnableMulticast" /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.8.1
cls
echo [+] Reverting Policy: Ensure 'Enable insecure guest logons' is set to 'Disabled'...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation" /v "AllowInsecureGuestAuth" /f
gpupdate /force
pause
goto MENU

:POLICY_18.7.10
cls
echo [+] Reverting Policy: Point and Print Restrictions - Show warning and elevation prompt...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v "NoWarningNoElevationOnInstall" /f
gpupdate /force
pause
goto MENU

:POLICY_18.7.11
cls
echo [+] Reverting Policy: Point and Print Restrictions - Update prompt settings...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v "UpdatePromptSettings" /f
gpupdate /force
pause
goto MENU

:POLICY_18.7.2
cls
echo [+] Reverting Policy: Configure Redirection Guard...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers" /v "ConfigureRedirectionGuardPolicy" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.13.1
cls
echo [+] Reverting Policy: Boot-Start Driver Initialization Policy...
reg delete "HKLM\SYSTEM\CurrentControlSet\Policies\EarlyLaunch" /v "DriverInitPolicy" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.20.1.1
cls
echo [+] Reverting Policy: Turn off downloading of print drivers over HTTP...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers" /v "DisableHTTPPrinting" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.20.1.5
cls
echo [+] Reverting Policy: Turn off Internet download for Web publishing and online ordering wizards...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WebPublishing" /v "DisablePublishingToWeb" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.24.1
cls
echo [+] Reverting Policy: Enumeration policy for external devices incompatible with Kernel DMA Protection...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Kernel DMA Protection" /v "DeviceEnumerationPolicy" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.1
cls
echo [+] Reverting Policy: Block user from showing account details on sign-in...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "BlockUserFromShowingAccountDetailsOnSignin" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.2
cls
echo [+] Reverting Policy: Do not display network selection UI...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DontDisplayNetworkSelectionUI" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.3
cls
echo [+] Reverting Policy: Do not enumerate connected users on domain-joined computers...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DontEnumerateConnectedUsers" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.4
cls
echo [+] Reverting Policy: Enumerate local users on domain-joined computers...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnumerateLocalUsers" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.5
cls
echo [+] Reverting Policy: Turn off app notifications on the lock screen...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLockScreenAppNotifications" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.6
cls
echo [+] Reverting Policy: Turn off picture password sign-in...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "BlockPicturePassword" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.7
cls
echo [+] Reverting Policy: Turn on convenience PIN sign-in...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowConvenienceLogon" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.3.1
cls
echo [+] Reverting Policy: Include command line in process creation events...
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit" /v "ProcessCreationIncludeCmdLine_Enabled" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.33.6.3
cls
echo [+] Reverting Policy: Require a password when a computer wakes (on battery)...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" /v "DCSettingIndex" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.33.6.4
cls
echo [+] Reverting Policy: Require a password when a computer wakes (plugged in)...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" /v "ACSettingIndex" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.35.1
cls
echo [+] Reverting Policy: Ensure 'Configure Offer Remote Assistance' is set to 'Disabled'...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\RemAssistance\Client" /v "fEnableOfferRemoteAssistance" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.35.2
cls
echo [+] Reverting Policy: Ensure 'Configure Solicited Remote Assistance' is set to 'Disabled'...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fAllowToGetHelp" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.36.1
cls
echo [+] Reverting Policy: Enable RPC Endpoint Mapper Client Authentication...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Rpc" /v "EnableAuthEpResolution" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.4.1
cls
echo [+] Reverting Policy: Encryption Oracle Remediation...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredSSP\Parameters" /v "AllowEncryptionOracle" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.4.2
cls
echo [+] Reverting Policy: Remote host allows delegation of non-exportable credentials...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredentialsDelegation" /v "AllowProtectedCreds" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.51.1.1
cls
echo [+] Reverting Policy: Enable Windows NTP Client...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpClient" /v "Enabled" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.51.1.2
cls
echo [+] Reverting Policy: Enable Windows NTP Server...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpServer" /v "Enabled" /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.7.2
cls
echo [+] Reverting Policy: Prevent device metadata retrieval from the Internet...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /f
gpupdate /force
pause
goto MENU

:POLICY_19.7.8.1
cls
echo [+] Reverting Policy: Configure Windows spotlight on lock screen...
reg delete "HKCU\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnLockScreen" /f
gpupdate /force
pause
goto MENU

:POLICY_19.7.8.2
cls
echo [+] Reverting Policy: Do not suggest third-party content in Windows spotlight...
reg delete "HKCU\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /f
gpupdate /force
pause
goto MENU

:END
exit /b