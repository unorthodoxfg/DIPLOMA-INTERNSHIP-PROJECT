@echo off
setlocal EnableDelayedExpansion
title Administrative Template Policy Audit

set "PASS=0"
set "FAIL=0"
set "MISS=0"
for /f "delims=" %%I in ('powershell.exe -NoProfile -Command "(Get-Date).ToString('yyyyMMdd')"') do set "STAMP=%%I"
set "LOG=%~dp0policy_audit_%STAMP%.txt"

echo ======================================================== > "%LOG%"
echo Policy Configuration Audit - %DATE% %TIME%           >> "%LOG%"
echo ======================================================== >> "%LOG%"

echo Running policy compliance check...
echo.

REM --- Single-value DWORD checks (helper subroutine) ---
call :CheckDword "18.10.14.1 Disable Password Reveal Button" "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredUI" "DisablePasswordReveal" "0x1"
call :CheckDword "18.10.14.2 Disable Enumeration of Administrator Accounts" "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\CredUI" "EnumerateAdministrators" "0x0"
call :CheckDword "18.10.15.4 Do Not Show Feedback Notifications" "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" "DoNotShowFeedbackNotifications" "0x1"
call :CheckDword "18.10.15.8 Toggle User Control Over Insider Builds - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" "AllowBuildPreview" "0x0"
call :CheckDword "18.10.25.1.1 Control Event Log Behavior (Application) - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application" "Retention" "0x0"
call :CheckDword "18.10.25.1.2 Application Log Max Size (32768 KB)" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application" "MaxSize" "32768"
call :CheckDword "18.10.25.2.1 Control Event Log Behavior (Security) - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" "Retention" "0x0"
call :CheckDword "18.10.25.2.2 Security Log Max Size (196608 KB)" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security" "MaxSize" "196608"
call :CheckDword "18.10.25.3.1 Control Event Log Behavior (Setup) - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" "Retention" "0x0"
call :CheckDword "18.10.25.3.2 Setup Log Max Size (32768 KB)" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup" "MaxSize" "32768"
call :CheckDword "18.10.25.4.1 Control Event Log Behavior (System) - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" "Retention" "0x0"
call :CheckDword "18.10.25.4.2 System Log Max Size (32768 KB)" "HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System" "MaxSize" "32768"
call :CheckDword "18.10.28.2 Turn off Data Execution Prevention for Explorer - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "NoDataExecutionPrevention" "0x0"
call :CheckDword "18.10.28.3 Turn off heap termination on corruption - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "NoHeapTerminationOnCorruption" "0x0"
call :CheckDword "18.10.28.4 Turn off shell protocol protected mode - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "NoShellProtocolProtectedMode" "0x0"
call :CheckDword "18.10.41.1 Block All Consumer Microsoft Account User Authentication" "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftAccount" "BlockMicrosoftAccounts" "0x3"
call :CheckDword "18.10.42.10.1 Scan All Downloaded Files and Attachments - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" "DisableScanningDownloadedFiles" "0x0"
call :CheckDword "18.10.42.10.2 Turn off real-time protection - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" "DisableRealtimeMonitoring" "0x0"
call :CheckDword "18.10.42.10.3 Turn on behavior monitoring - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" "DisableBehaviorMonitoring" "0x0"
call :CheckDword "18.10.42.10.4 Turn on script scanning - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" "DisableScriptScanning" "0x0"
call :CheckDword "18.10.42.13.2 Scan Removable Drives - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" "DisableRemovableDriveScanning" "0x0"
call :CheckDword "18.10.42.13.3 Turn on e-mail scanning - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan" "DisableEmailScanning" "0x0"
call :CheckDword "18.10.42.16 Configure detection for potentially unwanted applications - Enabled: Block" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" "PUAProtection" "0x1"
call :CheckDword "18.10.42.17 Turn off Microsoft Defender AntiVirus - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" "DisableAntiSpyware" "0x0"
call :CheckDword "18.10.42.5.1 Configure local setting override for reporting to Microsoft MAPS - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\MAPS" "LocalSettingOverrideDefaults" "0x0"
call :CheckDword "18.10.42.6.3.1 Prevent users and apps from accessing dangerous websites - Enabled: Block" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Network Protection" "EnableNetworkProtection" "0x1"
call :CheckDword "18.10.5.1 Allow Microsoft accounts to be optional - Enabled" "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" "MSAOptional" "0x1"
call :CheckDword "18.10.50.1 Prevent the usage of OneDrive for file storage - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive" "DisableFileSyncNGSC" "0x1"
call :CheckDword "18.10.56.2.2 Do Not Allow Passwords to be Saved - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "DisablePasswordSaving" "0x1"
call :CheckDword "18.10.56.3.11.1 Do Not Delete Temp Folders Upon Exit - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "fDisableCam" "0x0"
call :CheckDword "18.10.56.3.11.2 Do Not Use Temporary Folders Per Session - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "PerSessionTempDir" "0x0"
call :CheckDword "18.10.56.3.3.2 Do Not Allow Drive Redirection - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "fDisableCdm" "0x1"
call :CheckDword "18.10.56.3.9.1 Always prompt for password upon connection - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "fPromptForPassword" "0x1"
call :CheckDword "18.10.56.3.9.2 Require secure RPC communication - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "fEncryptRPCTraffic" "0x1"
call :CheckDword "18.10.56.3.9.3 Require use of specific security layer for remote (RDP) connections - Enabled: SSL" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "SecurityLayer" "0x2"
call :CheckDword "18.10.56.3.9.4 Require user authentication for remote connections by using Network Level Authentication - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "UserAuthentication" "0x1"
call :CheckDword "18.10.56.3.9.5 Set client connection encryption level - Enabled: High Level" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "MinEncryptionLevel" "0x3"
call :CheckDword "18.10.57.1 Prevent Downloading of Enclosures - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds" "DisableEnclosureDownload" "0x1"
call :CheckDword "18.10.58.3 Allow Indexing of Encrypted Files - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" "AllowIndexingEncryptedStoresOrItems" "0x0"
call :CheckDword "18.10.7.1 Disallow Autoplay for non-volume devices - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "DisallowAutoplayfornonvolumedevices" "0x1"
call :CheckDword "18.10.7.2 Set the default behavior for AutoRun - Enabled: Do not execute any autorun commands" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "NoDriveTypeAutoRun" "255"
call :CheckDword "18.10.7.3 Turn off Autoplay - Enabled: All drives" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" "NoDriveAutoRun" "67108863"
call :CheckDword "18.10.79.2 Allow Windows Ink Workspace - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace" "AllowWindowsInkWorkspace" "0x1"
call :CheckDword "18.10.8.1.1 Configure enhanced anti-spoofing - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Biometrics\Facial Features" "EnhancedAntiSpoofing" "0x1"
call :CheckDword "18.10.80.1 Allow User Control Over Installs - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" "EnableUserControl" "0x0"
call :CheckDword "18.10.80.2 Always Install With Elevated Privileges - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" "AlwaysInstallElevated" "0x0"
call :CheckDword "18.10.88.1.1 Ensure Allow Basic authentication is Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" "AllowBasic" "0x0"
call :CheckDword "18.10.88.1.2 Ensure 'Allow unencrypted traffic' is set to 'Disabled'" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" "AllowUnencryptedTraffic" "0x0"
call :CheckDword "18.10.88.1.3 Ensure 'Disallow Digest authentication' is set to 'Enabled'" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" "DisallowDigest" "0x1"
call :CheckDword "18.10.88.2.1 Ensure 'Allow Basic authentication' (WinRM Service) is set to 'Disabled'" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" "AllowBasic" "0x0"
call :CheckDword "18.10.88.2.3 Ensure 'Allow unencrypted traffic' (WinRM Service) is set to 'Disabled'" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" "AllowUnencryptedTraffic" "0x0"
call :CheckDword "18.10.88.2.4 Ensure 'Disallow WinRM from storing RunAs credentials' is set to 'Enabled'" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service" "DisallowRunAs" "0x1"
call :CheckDword "18.10.91.2.1 Prevent users from modifying settings - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\App and Browser protection" "DisableEnhancedNotifications" "0x1"
call :CheckDword "18.10.92.1.1 No auto-restart with logged on users for scheduled automatic updates installations - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" "NoAutoRebootWithLoggedOnUsers" "0x0"
call :CheckDword "18.10.92.2.1 Configure Automatic Updates - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" "ConfigureAutomaticUpdates" "0x0"
call :CheckDword "18.10.92.2.2 Configure Automatic Updates: Scheduled install day - 0 - Every day" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" "ScheduledInstallDay" "0x0"
call :CheckDword "18.10.92.4.1 Manage preview builds - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" "ManagePreviewBuilds" "0x0"
call :CheckDword "18.6.11.2 Prohibit installation and configuration of Network Bridge on your DNS domain network - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" "NC_AllowNetBridge_NLA" "0x0"
call :CheckDword "18.6.11.3 Prohibit use of Internet Connection Sharing on your DNS domain network - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" "Prohibit use of Internet Connection" "0x0"
call :CheckDword "18.6.11.4 Require domain users to elevate when setting a network's location - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections" "Rquire domain user" "0x1"
call :CheckDword "18.6.21.1 Minimize the number of simultaneous connections - Enabled: 3" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Wcmsvc" "MaxConnections" "0x3" 
call :CheckDword 
call :CheckDword "18.6.4.2  Turn off multicast name resolution - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" "EnableMulticast" "0x0"
call :CheckDword "18.6.8.1  Ensure 'Enable insecure guest logons' is set to 'Disabled'" "HKLM\SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation" "InsecureGuestLogons" "0x0"
call :CheckDword "18.7.10   Point and Print Restrictions - Show warning" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint" "PointAndPrint_Restrictions" "0x0"
call :CheckDword "18.7.11   Point and Print Restrictions - Update prompt settings" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint" "UpdatePromptSettings" "0x0"
call :CheckDword "18.7.2    Applying Policy: Configure Redirection Guard - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers" "RedirectedPrinterGuard" "0x1"
call :CheckDword "18.9.13.1 Boot-Start Driver Initialization Policy - Enabled" "HKLM\SYSTEM\CurrentControlSet\Policies\EarlyLaunch" "DriverLoadPolicy" "0x3"
call :CheckDword "18.9.20.1.1 Turn off downloading of print drivers over HTTP - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers" "DisableWebPnPDownload" "0x1" 
call :CheckDword "18.9.20.1.5 Turn off Internet download for Web publishing and online ordering wizards" "HKLM\SOFTWARE\Policies\Microsoft\Windows\WebPublishing" "TurnOffInternetDownload" "0x1"
call :CheckDword "18.9.24.1  Enumeration policy for external devices incompatible with Kernel DMA Protection" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Kernel DMA Protection" "EnumerationPolicy" "0x0"
call :CheckDword "18.9.28.1 Block user from showing account details on sign-in" "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" "BlockUsersShowAccountDetails" "0x1"
call :CheckDword "18.9.28.2 Do not display network selection UI - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" "dontdisplaynetworkselectionui" "0x1"
call :CheckDword "18.9.28.3 Do not enumerate connected users on domain-joined computers"  "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" "DontEnumerateConnectedUsers" "0x1"
call :CheckDword "18.9.28.4 Enumerate local users on domain-joined computers" "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" "EnumerateLocalUsers" "0x0"
call :CheckDword "18.9.28.5 Turn off app notifications on the lock screen - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\System"  "DisableLockScreenAppNotifications" "0x1"
call :CheckDword "18.9.28.6 Turn off picture password sign-in - Enabled"  "HKLM\SOFTWARE\Policies\Microsoft\Windows\System"  "TurnOffPicturePassword" "0x1"
call :CheckDword "18.9.28.7 Turn on convenience PIN sign-in - Disabled" "KLM\SOFTWARE\Policies\Microsoft\Windows\System" "TurnOnPinSignIn" "0x0"
call :CheckDword "18.9.3.1   Include command line in process creation events - Enabled" "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit"  "ProcessCreationIncludeCmdLine_Enabled" "0x1"
call :CheckDword "18.9.33.6.3 Require a password when a computer wakes (on battery)" "HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" "RequirePasswordOnWake" "0x1"
call :CheckDword "18.9.33.6.4  Require a password when a computer wakes (plugged in)" "HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" "RequirePasswordOnWake" "0x1"
call :CheckDword "18.9.35.1 Ensure 'Configure Offer Remote Assistance' is set to 'Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\RemAssistance\Client" "ConfigureOfferRemoteAssistance" "0x0"
call :CheckDword "18.9.35.2 Ensure 'Configure Solicited Remote Assistance' is set to 'Disabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" "ConfigureSolicitedRemoteAssistance" "0x0"
call :CheckDword "18.9.36.1 Enable RPC Endpoint Mapper Client Authentication" "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Rpc" "EnableRPCEndpointMapperClientAuthentication" "0x1"
call :CheckDword "18.9.4.1 Encryption Oracle Remediation - Enabled: Force Updated Clients" "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredSSP\Parameters" "EncryptionOracleRemediation" "0x0"
call :CheckDword "18.9.4.2 Remote host allows delegation of non-exportable credentials" "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredentialsDelegation" "AllowFreshCredentials" "0x1"
call :CheckDword "18.9.51.1.1  Enable Windows NTP Client - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpClient" "EnableWindowsNtpClient" "0x1"
call :CheckDword "18.9.51.1.2  Enable Windows NTP Server - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpServer" "EnableWindowsNtpServer" "0x0"
call :CheckDword "18.9.7.2 Prevent device metadata retrieval from the Internet" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" "PreventDeviceMetadataFromNetwork" "0x1"
call :CheckDword "19.7.8.1 Configure Windows spotlight on lock screen" "HKCU\Software\Policies\Microsoft\Windows\CloudContent" "DisableWindowsSpotlightOnLockScreen" "0x1"
call :CheckDword "19.7.8.2 Do not suggest third-party content in Windows spotlight" "HKCU\Software\Policies\Microsoft\Windows\CloudContent" "DontSuggestThirdPartyContentInWindowsSpotlight" "0x1"
call :CheckDword "18.1.1.1 Prevent enabling lock screen camera" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" "NoLockScreenCamera" "0x1"
call :CheckDword "18.1.1.2 Prevent enabling lock screen slide show" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" "NoLockScreenSlideshow" "0x1"
call :CheckDword "18.1.2.2 Allow users to enable online speech recognition services - Disabled" "HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization" "AllowOnlineSpeechRecognition" "0x0"
call :CheckDword "18.10.12.2 Turn off Microsoft consumer experiences - Enabled" "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" "TurnOffConsumerFeatures" "0x1"
call :CheckDword "18.10.13.1 Require pin for pairing - Enabled: Always" "HKLM\SOFTWARE\Policies\Microsoft\Windows\Connect" "RequirePinForPairing" "0x2"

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
set "ACTUAL_DEC="
set "EXPECTED_DEC="

for /f "tokens=3" %%A in ('reg query "%KEY%" /v "%VAL%" 2^>nul ^| findstr /i /c:"%VAL%"') do set "ACTUAL=%%A"

if not defined ACTUAL goto :MISSING_DWORD

set /a "ACTUAL_DEC=!ACTUAL!"
set /a "EXPECTED_DEC=%EXPECTED%"

if !ACTUAL_DEC! EQU !EXPECTED_DEC! goto :PASS_DWORD
goto :FAIL_DWORD

:MISSING_DWORD
set /a MISS+=1
echo [MISSING] %LABEL% ^(expected %EXPECTED%^)
echo [MISSING] %LABEL% - Key/Value not found >> "%LOG%"
exit /b 0

:PASS_DWORD
set /a PASS+=1
echo [PASS]    %LABEL% = !ACTUAL!
echo [PASS]    %LABEL% = !ACTUAL! >> "%LOG%"
exit /b 0

:FAIL_DWORD
set /a FAIL+=1
echo [FAIL]    %LABEL% = !ACTUAL! ^(expected %EXPECTED%^)
echo [FAIL]    %LABEL% = !ACTUAL! ^(expected %EXPECTED%^) >> "%LOG%"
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