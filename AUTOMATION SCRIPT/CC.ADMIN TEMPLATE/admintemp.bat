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
color 0B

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
echo  --- Extra Options ---
echo  [18.1.1.1]        Ensure 'Prevent enabling lock screen camera' is set to 'Enabled
echo  [18.1.1.2 ]       Ensure 'Prevent enabling lock screen slide show' is set to 'Enabled' 
echo  [18.1.2.2 ]       Ensure 'Allow users to enable online speech recognition services' is set to 'Disabled'
echo  [18.10.12.2]      Ensure 'Turn off Microsoft consumer experiences' is set to 'Enabled
echo  [18.10.13.1]      Ensure 'Require pin for pairing' is set to 'Enabled: First Time' OR 'Enabled: Always'
echo ========================================================
set CHOICE=
set /p CHOICE="Select a policy ID, [A] Apply All, or [Q] Quit: "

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
if /i "%CHOICE%"=="18.9.20.1.5" goto POLICY_18.9.20.1.5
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
if /i "%CHOICE%"=="18.1.1.1" goto POLICY_18.1.1.1
if /i "%CHOICE%"=="18.1.1.2" goto POLICY_18.1.1.2
if /i "%CHOICE%"=="18.1.2.2" goto POLICY_18.1.2.2
if /i "%CHOICE%"=="18.10.12.2" goto POLICY_18.10.12.2
if /i "%CHOICE%"=="18.10.13.1" goto POLICY_18.10.13.1
if /i "%CHOICE%"=="A" goto APPLY_ALL
if /i "%CHOICE%"=="Q" goto END


echo.
echo [!] Invalid selection, please try again.
timeout /t 2 >nul
goto MENU

:POLICY_18.10.14.1
cls
echo [+] Applying Policy: Disable Password Reveal Button...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.14.2
cls
echo [+] Applying Policy: Disable Enumeration of Administrator Accounts...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\CredUI" /v "EnumerateAdministrators" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.15.4
cls
echo [+] Applying Policy: Do Not Show Feedback Notifications...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.15.8
cls
echo [+] Applying Policy: Toggle User Control Over Insider Builds (Disabled)...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "AllowBuildPreview" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.1.1
cls
echo [+] Applying Policy: Control Event Log Behavior (Application) - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application" /v "Retention" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.1.2
cls
echo [+] Applying Policy: Application Log Max Size (32768 KB)...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application" /v "MaxSize" /t REG_DWORD /d 32768 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.2.1
cls
echo [+] Applying Policy: Control Event Log Behavior (Security) - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" /v "Retention" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.2.2
cls
echo [+] Applying Policy: Security Log Max Size (196608 KB)...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" /v "MaxSize" /t REG_DWORD /d 196608 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.3.1
cls
echo [+] Applying Policy: Control Event Log Behavior (Setup) - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" /v "Retention" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.3.2
cls
echo [+] Applying Policy: Setup Log Max Size (32768 KB)...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" /v "MaxSize" /t REG_DWORD /d 32768 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.4.1
cls
echo [+] Applying Policy: Control Event Log Behavior (System) - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" /v "Retention" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.25.4.2
cls
echo [+] Applying Policy: System Log Max Size (32768 KB)...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" /v "MaxSize" /t REG_DWORD /d 32768 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.28.2
cls
echo [+] Applying Policy: Turn off Data Execution Prevention for Explorer - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDataExecutionPrevention" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.28.3
cls
echo [+] Applying Policy: Turn off heap termination on corruption - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoHeapTerminationOnCorruption" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.28.4
cls
echo [+] Applying Policy: Turn off shell protocol protected mode - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoShellProtocolProtectedMode" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.41.1
cls
echo [+] Applying Policy: Block All Consumer Microsoft Account User Authentication...
reg add "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftAccount" /v "BlockMicrosoftAccounts" /t REG_DWORD /d 3 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.10.1
cls
echo [+] Applying Policy: Scan All Downloaded Files and Attachments - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisableScanningDownloadedFiles" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.10.2
cls
echo [+] Applying Policy: Turn off real-time protection - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.10.3
cls
echo [+] Applying Policy: Turn on behavior monitoring - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableBehaviorMonitoring" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.10.4
cls
echo [+] Applying Policy: Turn on script scanning - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableScriptScanning" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.13.1
cls
echo [+] Applying Policy: Scan Packed Executables - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisablePackedExeScanning" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.13.2
cls
echo [+] Applying Policy: Scan Removable Drives - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisableRemovableDriveScanning" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.13.3
cls
echo [+] Applying Policy: Turn on e-mail scanning - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisableEmailScanning" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.16
cls
echo [+] Applying Policy: Configure detection for potentially unwanted applications - Enabled: Block...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "PUAProtection" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.17
cls
echo [+] Applying Policy: Turn off Microsoft Defender AntiVirus - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.5.1
cls
echo [+] Applying Policy: Configure local setting override for reporting to Microsoft MAPS - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\MAPS" /v "LocalSettingOverrideDefaults" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.42.6.3.1
cls
echo [+] Applying Policy: Prevent users and apps from accessing dangerous websites - Enabled: Block...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Network Protection" /v "EnableNetworkProtection" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.5.1
cls
echo [+] Applying Policy: Allow Microsoft accounts to be optional - Enabled...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "MSAOptional" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.50.1
cls
echo [+] Applying Policy: Prevent the usage of OneDrive for file storage - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.2.2
cls
echo [+] Applying Policy: Do Not Allow Passwords to be Saved - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "DisablePasswordSaving" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.11.1
cls
echo [+] Applying Policy: Do Not Delete Temp Folders Upon Exit - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fDisableCam" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.11.2
cls
echo [+] Applying Policy: Do Not Use Temporary Folders Per Session - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "PerSessionTempDir" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.3.2
cls
echo [+] Applying Policy: Do Not Allow Drive Redirection - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fDisableCdm" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.1 
cls
echo [+] Applying Policy: Always prompt for password upon connection - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fPromptForPassword" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.2
cls
echo [+] Applying Policy: Require secure RPC communication - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fEncryptRPCTraffic" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.3
cls
echo [+] Applying Policy: Require use of specific security layer for remote (RDP) connections - Enabled: SSL...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "SecurityLayer" /t REG_DWORD /d 2 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.4
cls
echo [+] Applying Policy: Require user authentication for remote connections by using Network Level Authentication - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "UserAuthentication" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.56.3.9.5
cls
echo [+] Applying Policy: Set client connection encryption level - Enabled: High Level...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "MinEncryptionLevel" /t REG_DWORD /d 3 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.57.1
cls
echo [+] Applying Policy: Prevent Downloading of Enclosures - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds" /v "DisableEnclosureDownload" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.58.3
cls
echo [+] Applying Policy: Allow Indexing of Encrypted Files - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowIndexingEncryptedStoresOrItems" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.7.1
cls
echo [+] Applying Policy: Disallow Autoplay for non-volume devices - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisallowAutoplayfornonvolumedevices" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.7.2
cls
echo [+] Applying Policy: Set the default behavior for AutoRun - Enabled: Do not execute any autorun commands...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDriveTypeAutoRun" /t REG_DWORD /d 255 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.7.3
cls
echo [+] Applying Policy: Turn off Autoplay - Enabled: All drives...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDriveAutoRun" /t REG_DWORD /d 67108863 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.75.2.1
cls
echo [+] Applying Policy: Configure Windows Defender SmartScreen - Enabled: Warn and prevent bypass...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "ShellSmartScreenLevel" /t REG_SZ /d "Block" /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.79.2
cls
echo [+] Applying Policy: Allow Windows Ink Workspace - Enabled: On, but disallow access above lock...
reg add "HKLM\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace" /v "AllowWindowsInkWorkspace" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.8.1.1
cls
echo [+] Applying Policy: Configure enhanced anti-spoofing - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Biometrics\Facial Features" /v "EnhancedAntiSpoofing" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.80.1
cls
echo [+] Applying Policy: Allow User Control Over Installs - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" /v "EnableUserControl" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.80.2
cls
echo [+] Applying Policy: Always Install With Elevated Privileges - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" /v "AlwaysInstallElevated" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.1.1
cls
echo [+] Applying Policy: Ensure 'Allow Basic authentication' is set to 'Disabled'...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "AllowBasic" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.1.2
cls
echo [+] Applying Policy: Ensure 'Allow unencrypted traffic' is set to 'Disabled'...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "AllowUnencryptedTraffic" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.1.3
cls
echo [+] Applying Policy: Ensure 'Disallow Digest authentication' is set to 'Enabled'...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "DisallowDigest" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.2.1
cls
echo [+] Applying Policy: Ensure 'Allow Basic authentication' (WinRM Service) is set to 'Disabled'...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" /v "AllowBasic" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.2.3
cls
echo [+] Applying Policy: Ensure 'Allow unencrypted traffic' (WinRM Service) is set to 'Disabled'...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" /v "AllowUnencryptedTraffic" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.88.2.4
cls
echo [+] Applying Policy: Ensure 'Disallow WinRM from storing RunAs credentials' is set to 'Enabled'...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" /v "DisallowRunAs" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.91.2.1
cls
echo [+] Applying Policy: Prevent users from modifying settings - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\App and Browser protection" /v "DisallowExploitProtectionOverride" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.1.1
cls
echo [+] Applying Policy: No auto-restart with logged on users for scheduled automatic updates installations - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.2.1
cls
echo [+] Applying Policy: Configure Automatic Updates - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.2.2
cls
echo [+] Applying Policy: Configure Automatic Updates: Scheduled install day - 0 - Every day...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.4.1
cls
echo [+] Applying Policy: Manage preview builds - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ManagePreviewBuilds" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.4.2
cls
echo [+] Applying Policy: Select when Preview Builds and Feature Updates are received - 180 or more days...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "BranchReadinessLevel" /t REG_DWORD /d 16 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdates" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdatesPeriodInDays" /t REG_DWORD /d 180 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.92.4.3
cls
echo [+] Applying Policy: Select when Quality Updates are received - Enabled: 0 days...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdates" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdatesPeriodInDays" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.11.2
cls
echo [+] Applying Policy: Prohibit installation and configuration of Network Bridge on your DNS domain network - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" /v "NC_AllowNetBridge_NLA" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.11.3
cls
echo [+] Applying Policy: Prohibit use of Internet Connection Sharing on your DNS domain network - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" /v "NC_AllowSharing_NLA" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.11.4
cls
echo [+] Applying Policy: Require domain users to elevate when setting a network's location - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" /v "NC_StdDomainUserSetLocation" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.14.1
cls
echo [+] Applying Policy: Hardened UNC Paths for NETLOGON and SYSVOL - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths" /v "\\*\NETLOGON" /t REG_SZ /d "RequireMutualAuthentication=1, RequireIntegrity=1, RequirePrivacy=1" /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths" /v "\\*\SYSVOL" /t REG_SZ /d "RequireMutualAuthentication=1, RequireIntegrity=1, RequirePrivacy=1" /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.21.1
cls
echo [+] Applying Policy: Minimize the number of simultaneous connections - Enabled: 3 = Prevent Wi-Fi when on Ethernet...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Wcmsvc" /v "fMinimizeConnections" /t REG_DWORD /d 3 /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.4.2
cls
echo [+] Applying Policy: Turn off multicast name resolution - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "EnableMulticast" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.6.8.1
cls
echo [+] Applying Policy: Ensure 'Enable insecure guest logons' is set to 'Disabled'...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation" /v "AllowInsecureGuestAuth" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.7.10
cls
echo [+] Applying Policy: Point and Print Restrictions - Show warning and elevation prompt...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v "NoWarningNoElevationOnInstall" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.7.11
cls
echo [+] Applying Policy: Point and Print Restrictions - Update prompt settings...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v "UpdatePromptSettings" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.7.2
cls
echo [+] Applying Policy: Configure Redirection Guard - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers" /v "ConfigureRedirectionGuardPolicy" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.13.1
cls
echo [+] Applying Policy: Boot-Start Driver Initialization Policy - Enabled: Good, unknown and bad but critical...
reg add "HKLM\SYSTEM\CurrentControlSet\Policies\EarlyLaunch" /v "DriverInitPolicy" /t REG_DWORD /d 3 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.20.1.1
cls
echo [+] Applying Policy: Turn off downloading of print drivers over HTTP - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers" /v "DisableHTTPPrinting" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.20.1.5
cls
echo [+] Applying Policy: Turn off Internet download for Web publishing and online ordering wizards - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WebPublishing" /v "DisablePublishingToWeb" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.24.1
cls
echo [+] Applying Policy: Enumeration policy for external devices incompatible with Kernel DMA Protection - Enabled: Block All...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Kernel DMA Protection" /v "DeviceEnumerationPolicy" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.1
cls
echo [+] Applying Policy: Block user from showing account details on sign-in...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "BlockUserFromShowingAccountDetailsOnSignin" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.2
cls
echo [+] Applying Policy: Do not display network selection UI - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DontDisplayNetworkSelectionUI" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.3
cls
echo [+] Applying Policy: Do not enumerate connected users on domain-joined computers - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DontEnumerateConnectedUsers" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.4
cls
echo [+] Applying Policy: Enumerate local users on domain-joined computers - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnumerateLocalUsers" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.5
cls
echo [+] Applying Policy: Turn off app notifications on the lock screen - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLockScreenAppNotifications" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.6
cls
echo [+] Applying Policy: Turn off picture password sign-in - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "BlockPicturePassword" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.28.7
cls
echo [+] Applying Policy: Turn on convenience PIN sign-in - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowConvenienceLogon" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.3.1
cls
echo [+] Applying Policy: Include command line in process creation events - Enabled...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit" /v "ProcessCreationIncludeCmdLine_Enabled" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.33.6.3
cls
echo [+] Applying Policy: Require a password when a computer wakes (on battery) - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" /v "DCSettingIndex" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.33.6.4
cls
echo [+] Applying Policy: Require a password when a computer wakes (plugged in) - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" /v "ACSettingIndex" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.35.1
cls
echo [+] Applying Policy: Ensure 'Configure Offer Remote Assistance' is set to 'Disabled'...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\RemAssistance\Client" /v "fEnableOfferRemoteAssistance" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.35.2
cls
echo [+] Applying Policy: Ensure 'Configure Solicited Remote Assistance' is set to 'Disabled'...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fAllowToGetHelp" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.36.1
cls
echo [+] Applying Policy: Enable RPC Endpoint Mapper Client Authentication - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Rpc" /v "EnableAuthEpResolution" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.4.1
cls
echo [+] Applying Policy: Encryption Oracle Remediation - Enabled: Force Updated Clients...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredSSP\Parameters" /v "AllowEncryptionOracle" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.4.2
cls
echo [+] Applying Policy: Remote host allows delegation of non-exportable credentials - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredentialsDelegation" /v "AllowProtectedCreds" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.51.1.1
cls
echo [+] Applying Policy: Enable Windows NTP Client - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpClient" /v "Enabled" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.51.1.2
cls
echo [+] Applying Policy: Enable Windows NTP Server - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpServer" /v "Enabled" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.9.7.2
cls
echo [+] Applying Policy: Prevent device metadata retrieval from the Internet - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_19.7.8.1
cls
echo [+] Applying Policy: Configure Windows spotlight on lock screen - Disabled...
reg add "HKCU\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnLockScreen" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_19.7.8.2
cls
echo [+] Applying Policy: Do not suggest third-party content in Windows spotlight - Enabled...
reg add "HKCU\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.1.1.1
cls
echo [+] Applying Policy: Prevent enabling lock screen camera - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.1.1.2
cls
echo [+] Applying Policy: Prevent enabling lock screen slide show - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenSlideshow" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.1.2.2
cls
echo [+] Applying Policy: Allow users to enable online speech recognition services - Disabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d 0 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.12.2
cls
echo [+] Applying Policy: Turn off Microsoft consumer experiences - Enabled...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d 1 /f
gpupdate /force
pause
goto MENU

:POLICY_18.10.13.1
cls
echo [+] Applying Policy: Require pin for pairing - Enabled: Always...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Connect" /v "RequirePinForPairing" /t REG_DWORD /d 2 /f
gpupdate /force
pause
goto MENU

:APPLY_ALL
cls
echo [+] Applying ALL policies...
echo.

REM --- Paste / run every reg add command from your :POLICY_* labels here ---
call :RUN_ALL_REG

echo.
echo [+] Refreshing Group Policy once...
gpupdate /force
pause
goto MENU

:RUN_ALL_REG
:RUN_ALL_REG
echo [1/80] 18.10.14.1 Disable Password Reveal Button
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d 1 /f >nul

echo [2/80] 18.10.14.2 Disable Enumeration of Administrator Accounts
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\CredUI" /v "EnumerateAdministrators" /t REG_DWORD /d 0 /f >nul

echo [3/80] 18.10.15.4 Do Not Show Feedback Notifications
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d 1 /f >nul

echo [4/80] 18.10.15.8 Toggle User Control Over Insider Builds
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "AllowBuildPreview" /t REG_DWORD /d 0 /f >nul

echo [5/80] 18.10.25.1.1 Control Event Log Behavior (Application)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application" /v "Retention" /t REG_DWORD /d 0 /f >nul

echo [6/80] 18.10.25.1.2 Application Log Max Size
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application" /v "MaxSize" /t REG_DWORD /d 32768 /f >nul

echo [7/80] 18.10.25.2.1 Control Event Log Behavior (Security)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" /v "Retention" /t REG_DWORD /d 0 /f >nul

echo [8/80] 18.10.25.2.2 Security Log Max Size
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" /v "MaxSize" /t REG_DWORD /d 196608 /f >nul

echo [9/80] 18.10.25.3.1 Control Event Log Behavior (Setup)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" /v "Retention" /t REG_DWORD /d 0 /f >nul

echo [10/80] 18.10.25.3.2 Setup Log Max Size
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" /v "MaxSize" /t REG_DWORD /d 32768 /f >nul

echo [11/80] 18.10.25.4.1 Control Event Log Behavior (System)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" /v "Retention" /t REG_DWORD /d 0 /f >nul

echo [12/80] 18.10.25.4.2 System Log Max Size
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" /v "MaxSize" /t REG_DWORD /d 32768 /f >nul

echo [13/80] 18.10.28.2 Turn off Data Execution Prevention for Explorer
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDataExecutionPrevention" /t REG_DWORD /d 0 /f >nul

echo [14/80] 18.10.28.3 Turn off heap termination on corruption
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoHeapTerminationOnCorruption" /t REG_DWORD /d 0 /f >nul

echo [15/80] 18.10.28.4 Turn off shell protocol protected mode
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoShellProtocolProtectedMode" /t REG_DWORD /d 0 /f >nul

echo [16/80] 18.10.41.1 Block All Consumer Microsoft Account User Authentication
reg add "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftAccount" /v "BlockMicrosoftAccounts" /t REG_DWORD /d 3 /f >nul

echo [17/80] 18.10.42.10.1 Scan All Downloaded Files and Attachments
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisableScanningDownloadedFiles" /t REG_DWORD /d 0 /f >nul

echo [18/80] 18.10.42.10.2 Turn off real-time protection
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d 0 /f >nul

echo [19/80] 18.10.42.10.3 Turn on behavior monitoring
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableBehaviorMonitoring" /t REG_DWORD /d 0 /f >nul

echo [20/80] 18.10.42.10.4 Turn on script scanning
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableScriptScanning" /t REG_DWORD /d 0 /f >nul

echo [21/80] 18.10.42.13.1 Scan Packed Executables
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisablePackedExeScanning" /t REG_DWORD /d 0 /f >nul

echo [22/80] 18.10.42.13.2 Scan Removable Drives
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisableRemovableDriveScanning" /t REG_DWORD /d 0 /f >nul

echo [23/80] 18.10.42.13.3 Turn on e-mail scanning
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" /v "DisableEmailScanning" /t REG_DWORD /d 0 /f >nul

echo [24/80] 18.10.42.16 Configure detection for potentially unwanted applications
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "PUAProtection" /t REG_DWORD /d 1 /f >nul

echo [25/80] 18.10.42.17 Turn off Microsoft Defender AntiVirus
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d 0 /f >nul

echo [26/80] 18.10.42.5.1 Configure local setting override for reporting to Microsoft MAPS
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\MAPS" /v "LocalSettingOverrideDefaults" /t REG_DWORD /d 0 /f >nul

echo [27/80] 18.10.42.6.3.1 Prevent users and apps from accessing dangerous websites
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Network Protection" /v "EnableNetworkProtection" /t REG_DWORD /d 1 /f >nul

echo [28/80] 18.10.5.1 Allow Microsoft accounts to be optional
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "MSAOptional" /t REG_DWORD /d 1 /f >nul

echo [29/80] 18.10.50.1 Prevent the usage of OneDrive for file storage
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d 1 /f >nul

echo [30/80] 18.10.56.2.2 Do Not Allow Passwords to be Saved
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "DisablePasswordSaving" /t REG_DWORD /d 1 /f >nul

echo [31/80] 18.10.56.3.11.1 Do Not Delete Temp Folders Upon Exit
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fDisableCam" /t REG_DWORD /d 0 /f >nul

echo [32/80] 18.10.56.3.11.2 Do Not Use Temporary Folders Per Session
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "PerSessionTempDir" /t REG_DWORD /d 0 /f >nul

echo [33/80] 18.10.56.3.3.2 Do Not Allow Drive Redirection
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fDisableCdm" /t REG_DWORD /d 1 /f >nul

echo [34/80] 18.10.56.3.9.1 Always prompt for password upon connection
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fPromptForPassword" /t REG_DWORD /d 1 /f >nul

echo [35/80] 18.10.56.3.9.2 Require secure RPC communication
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fEncryptRPCTraffic" /t REG_DWORD /d 1 /f >nul

echo [36/80] 18.10.56.3.9.3 Require use of specific security layer for RDP connections
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "SecurityLayer" /t REG_DWORD /d 2 /f >nul

echo [37/80] 18.10.56.3.9.4 Require user authentication for RDP connections (NLA)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "UserAuthentication" /t REG_DWORD /d 1 /f >nul

echo [38/80] 18.10.56.3.9.5 Set client connection encryption level
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "MinEncryptionLevel" /t REG_DWORD /d 3 /f >nul

echo [39/80] 18.10.57.1 Prevent Downloading of Enclosures
reg add "HKLM\SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds" /v "DisableEnclosureDownload" /t REG_DWORD /d 1 /f >nul

echo [40/80] 18.10.58.3 Allow Indexing of Encrypted Files
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowIndexingEncryptedStoresOrItems" /t REG_DWORD /d 0 /f >nul

echo [41/80] 18.10.7.1 Disallow Autoplay for non-volume devices
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisallowAutoplayfornonvolumedevices" /t REG_DWORD /d 1 /f >nul

echo [42/80] 18.10.7.2 Set the default behavior for AutoRun
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDriveTypeAutoRun" /t REG_DWORD /d 255 /f >nul

echo [43/80] 18.10.7.3 Turn off Autoplay
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDriveAutoRun" /t REG_DWORD /d 67108863 /f >nul

echo [44/80] 18.10.75.2.1 Configure Windows Defender SmartScreen
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "ShellSmartScreenLevel" /t REG_SZ /d "Block" /f >nul

echo [45/80] 18.10.79.2 Allow Windows Ink Workspace
reg add "HKLM\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace" /v "AllowWindowsInkWorkspace" /t REG_DWORD /d 1 /f >nul

echo [46/80] 18.10.8.1.1 Configure enhanced anti-spoofing
reg add "HKLM\SOFTWARE\Policies\Microsoft\Biometrics\Facial Features" /v "EnhancedAntiSpoofing" /t REG_DWORD /d 1 /f >nul

echo [47/80] 18.10.80.1 Allow User Control Over Installs
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" /v "EnableUserControl" /t REG_DWORD /d 0 /f >nul

echo [48/80] 18.10.80.2 Always Install With Elevated Privileges
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" /v "AlwaysInstallElevated" /t REG_DWORD /d 0 /f >nul

echo [49/80] 18.10.88.1.1 WinRM Client: Allow Basic authentication (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "AllowBasic" /t REG_DWORD /d 0 /f >nul

echo [50/80] 18.10.88.1.2 WinRM Client: Allow unencrypted traffic (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "AllowUnencryptedTraffic" /t REG_DWORD /d 0 /f >nul

echo [51/80] 18.10.88.1.3 WinRM Client: Disallow Digest authentication (Enabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "DisallowDigest" /t REG_DWORD /d 1 /f >nul

echo [52/80] 18.10.88.2.1 WinRM Service: Allow Basic authentication (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" /v "AllowBasic" /t REG_DWORD /d 0 /f >nul

echo [53/80] 18.10.88.2.3 WinRM Service: Allow unencrypted traffic (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" /v "AllowUnencryptedTraffic" /t REG_DWORD /d 0 /f >nul

echo [54/80] 18.10.88.2.4 WinRM Service: Disallow storing RunAs credentials
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" /v "DisallowRunAs" /t REG_DWORD /d 1 /f >nul

echo [55/80] 18.10.91.2.1 App and Browser protection: Prevent modifying settings
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\App and Browser protection" /v "DisallowExploitProtectionOverride" /t REG_DWORD /d 1 /f >nul

echo [56/80] 18.10.92.1.1 No auto-restart with logged on users
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d 0 /f >nul

echo [57/80] 18.10.92.2.1 Configure Automatic Updates
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d 0 /f >nul

echo [58/80] 18.10.92.2.2 Configure Automatic Updates: Scheduled install day
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /t REG_DWORD /d 0 /f >nul

echo [59/80] 18.10.92.4.1 Manage preview builds
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ManagePreviewBuilds" /t REG_DWORD /d 0 /f >nul

echo [60/80] 18.10.92.4.2 Select when Preview Builds and Feature Updates are received
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "BranchReadinessLevel" /t REG_DWORD /d 16 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdates" /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdatesPeriodInDays" /t REG_DWORD /d 180 /f >nul

echo [61/80] 18.10.92.4.3 Select when Quality Updates are received
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdates" /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdatesPeriodInDays" /t REG_DWORD /d 0 /f >nul

echo [62/80] 18.6.11.2 Prohibit Network Bridge on DNS domain network
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" /v "NC_AllowNetBridge_NLA" /t REG_DWORD /d 0 /f >nul

echo [63/80] 18.6.11.3 Prohibit Internet Connection Sharing on DNS domain network
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" /v "NC_AllowSharing_NLA" /t REG_DWORD /d 0 /f >nul

echo [64/80] 18.6.11.4 Require domain users to elevate for network location
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" /v "NC_StdDomainUserSetLocation" /t REG_DWORD /d 1 /f >nul

echo [65/80] 18.6.14.1 Hardened UNC Paths for NETLOGON and SYSVOL
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths" /v "\\*\NETLOGON" /t REG_SZ /d "RequireMutualAuthentication=1, RequireIntegrity=1, RequirePrivacy=1" /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths" /v "\\*\SYSVOL" /t REG_SZ /d "RequireMutualAuthentication=1, RequireIntegrity=1, RequirePrivacy=1" /f >nul

echo [66/80] 18.6.21.1 Minimize the number of simultaneous connections
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Wcmsvc" /v "fMinimizeConnections" /t REG_DWORD /d 3 /f >nul

echo [67/80] 18.6.4.2 Turn off multicast name resolution
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "EnableMulticast" /t REG_DWORD /d 0 /f >nul

echo [68/80] 18.6.8.1 Enable insecure guest logons (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation" /v "AllowInsecureGuestAuth" /t REG_DWORD /d 0 /f >nul

echo [69/80] 18.7.10 Point and Print Restrictions - Show warning and elevation prompt
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v "NoWarningNoElevationOnInstall" /t REG_DWORD /d 0 /f >nul

echo [70/80] 18.7.11 Point and Print Restrictions - Update prompt settings
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v "UpdatePromptSettings" /t REG_DWORD /d 0 /f >nul

echo [71/80] 18.7.2 Configure Redirection Guard
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers" /v "ConfigureRedirectionGuardPolicy" /t REG_DWORD /d 1 /f >nul

echo [72/80] 18.9.13.1 Boot-Start Driver Initialization Policy
reg add "HKLM\SYSTEM\CurrentControlSet\Policies\EarlyLaunch" /v "DriverInitPolicy" /t REG_DWORD /d 3 /f >nul

echo [73/80] 18.9.20.1.1 Turn off downloading of print drivers over HTTP
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers" /v "DisableHTTPPrinting" /t REG_DWORD /d 1 /f >nul

echo [74/80] 18.9.20.1.5 Turn off Internet download for Web publishing wizards
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WebPublishing" /v "DisablePublishingToWeb" /t REG_DWORD /d 1 /f >nul

echo [75/80] 18.9.24.1 Kernel DMA Protection enumeration policy
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Kernel DMA Protection" /v "DeviceEnumerationPolicy" /t REG_DWORD /d 0 /f >nul

echo [76/80] 18.9.28.1 Block user from showing account details on sign-in
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "BlockUserFromShowingAccountDetailsOnSignin" /t REG_DWORD /d 1 /f >nul

echo [77/80] 18.9.28.2 Do not display network selection UI
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DontDisplayNetworkSelectionUI" /t REG_DWORD /d 1 /f >nul

echo [78/80] 18.9.28.3 Do not enumerate connected users on domain-joined computers
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DontEnumerateConnectedUsers" /t REG_DWORD /d 1 /f >nul

echo [79/80] 18.9.28.4 Enumerate local users on domain-joined computers (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnumerateLocalUsers" /t REG_DWORD /d 0 /f >nul

echo [80/80] 18.9.28.5 Turn off app notifications on the lock screen
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLockScreenAppNotifications" /t REG_DWORD /d 1 /f >nul

echo [81/88] 18.9.28.6 Turn off picture password sign-in
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "BlockPicturePassword" /t REG_DWORD /d 1 /f >nul

echo [82/88] 18.9.28.7 Turn on convenience PIN sign-in (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowConvenienceLogon" /t REG_DWORD /d 0 /f >nul

echo [83/88] 18.9.3.1 Include command line in process creation events
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit" /v "ProcessCreationIncludeCmdLine_Enabled" /t REG_DWORD /d 1 /f >nul

echo [84/88] 18.9.33.6.3 Require password on wake (on battery)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" /v "DCSettingIndex" /t REG_DWORD /d 1 /f >nul

echo [85/88] 18.9.33.6.4 Require password on wake (plugged in)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" /v "ACSettingIndex" /t REG_DWORD /d 1 /f >nul

echo [86/88] 18.9.35.1 Configure Offer Remote Assistance (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\RemAssistance\Client" /v "fEnableOfferRemoteAssistance" /t REG_DWORD /d 0 /f >nul

echo [87/88] 18.9.35.2 Configure Solicited Remote Assistance (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fAllowToGetHelp" /t REG_DWORD /d 0 /f >nul

echo [88/88] 18.9.36.1 Enable RPC Endpoint Mapper Client Authentication
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Rpc" /v "EnableAuthEpResolution" /t REG_DWORD /d 1 /f >nul

echo [89/97] 18.9.4.1 Encryption Oracle Remediation
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredSSP\Parameters" /v "AllowEncryptionOracle" /t REG_DWORD /d 0 /f >nul

echo [90/97] 18.9.4.2 Remote host allows delegation of non-exportable credentials
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredentialsDelegation" /v "AllowProtectedCreds" /t REG_DWORD /d 1 /f >nul

echo [91/97] 18.9.51.1.1 Enable Windows NTP Client
reg add "HKLM\SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpClient" /v "Enabled" /t REG_DWORD /d 1 /f >nul

echo [92/97] 18.9.51.1.2 Enable Windows NTP Server (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpServer" /v "Enabled" /t REG_DWORD /d 0 /f >nul

echo [93/97] 18.9.7.2 Prevent device metadata retrieval from the Internet
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d 1 /f >nul

echo [94/97] 19.7.8.1 Configure Windows spotlight on lock screen (Disabled)
reg add "HKCU\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnLockScreen" /t REG_DWORD /d 1 /f >nul

echo [95/97] 19.7.8.2 Do not suggest third-party content in Windows spotlight
reg add "HKCU\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d 1 /f >nul

echo [96/97] 18.1.1.1 Prevent enabling lock screen camera
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d 1 /f >nul

echo [97/97] 18.1.1.2 Prevent enabling lock screen slide show
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenSlideshow" /t REG_DWORD /d 1 /f >nul

echo [98/100] 18.1.2.2 Allow users to enable online speech recognition services (Disabled)
reg add "HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d 0 /f >nul

echo [99/100] 18.10.12.2 Turn off Microsoft consumer experiences
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d 1 /f >nul

echo [100/100] 18.10.13.1 Require pin for pairing (Always)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Connect" /v "RequirePinForPairing" /t REG_DWORD /d 2 /f >nul

exit /b 0

:END
exit 