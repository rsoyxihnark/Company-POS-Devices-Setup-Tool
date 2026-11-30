chcp 65001 >nul
# Disable Defender Signature Updates
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Signature Updates" /v "DefinitionUpdateFileSharesSources" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Configure Solicited Remote Assistance
reg delete "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "fAllowFullControl" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Solicited Remote Assistance
reg delete "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "fUseMailto" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Solicited Remote Assistance
reg delete "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "MaxTicketExpiry" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Solicited Remote Assistance
reg delete "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "MaxTicketExpiryUnits" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent installation of devices using drivers that match these device setup classes
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses" /va /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Windows Defender SmartScreen
reg delete "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "ShellSmartScreenLevel" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file

# Allow websites to provide locally relevant content by accessing user's language list
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\BasicPrivacy\Version 21H2_Win10\Enterprise\GPO
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\BasicPrivacy\Version 21H2_Win10\Enterprise\GPO
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Messaging cloud sync
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Messaging" /v "CloudServiceSyncEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enable Web Content Evaluation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enable Track Programs In Start Menu
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disable Windows Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\WindowsUpdate" /v "DisableWindowsUpdateAccess" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Disable Windows Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\WindowsUpdate" /v "DisableWindowsUpdateAccessMode" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Do not use diagnostic data for tailored experiences
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Do not suggest third-party content in Windows spotlight
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off all Windows spotlight features
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off toast notifications on the lock screen
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotificationOnLockScreen" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent OneDrive from generating network traffic until the user signs in to OneDrive; Prevent OneDrive from generating network traffic until the user signs in to OneDrive.
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Interactive logon: Smart card removal behavior
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\Winlogon" /v "ScRemoveOption" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Enumerate administrator accounts on elevation
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\CredUI" /v "EnumerateAdministrators" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow Online Tips
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "AllowOnlineTips" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Set the default behavior for AutoRun
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoAutorun" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off Autoplay
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoDriveTypeAutoRun" /t REG_DWORD /d "255" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off Internet download for Web publishing and online ordering wizards
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoWebServices" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "ConsentPromptBehaviorAdmin" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# User Account Control: Behavior of the elevation prompt for standard users
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "ConsentPromptBehaviorUser" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Sign-in and lock last interactive user automatically after a restart
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DisableAutomaticRestartSignOn" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# User Account Control: Detect application installations and prompt for elevation
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableInstallerDetection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# User Account Control: Run all administrators in Admin Approval Mode
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableLUA" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Applying GPO: .\GPOs\Deltas\W11_22H2\BasicSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableMPR" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# User Account Control: Only elevate UIAccess applications that are installed in secure locations
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableSecureUIAPaths" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# User Account Control: Virtualize file and registry write failures to per-user locations
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableVirtualization" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# User Account Control: Admin Approval Mode for the Built-in Administrator account
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "FilterAdministratorToken" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Interactive logon: Machine inactivity limit
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "InactivityTimeoutSecs" /t REG_DWORD /d "900" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Allow Microsoft accounts to be optional
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "MSAOptional" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Encryption Oracle Remediation
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System\CredSSP\Parameters" /v "AllowEncryptionOracle" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure enhanced anti-spoofing
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Biometrics\FacialFeatures" /v "EnhancedAntiSpoofing" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn On/Off Find My Device
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\FindMyDevice" /v "AllowFindMyDevice" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disable new DMA devices when this computer is locked
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\FVE" /v "DisableExternalDMAUnderLock" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow enhanced PINs for startup
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\FVE" /v "UseEnhancedPin" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent downloading of enclosures
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Internet Explorer\Feeds" /v "DisableEnclosureDownload" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off Windows Defender Notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Require a password when a computer wakes (plugged in)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" /v "ACSettingIndex" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Require a password when a computer wakes (on battery)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51" /v "DCSettingIndex" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow standby states (S1-S3) when sleeping (plugged in)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Power\PowerSettings\abfc2519-3608-4c2a-94ea-171b0ed546ab" /v "ACSettingIndex" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow standby states (S1-S3) when sleeping (on battery)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Power\PowerSettings\abfc2519-3608-4c2a-94ea-171b0ed546ab" /v "DCSettingIndex" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow Automatic Update of Speech Data
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Speech" /v "AllowSpeechModelUpdate" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disable Automatic Root Certificates Updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SystemCertificates\AuthRoot" /v "DisableRootAutoUpdate" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Configure Windows NTP Client
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\Parameters" /v "NtpServer" /t REG_SZ /d "pool.ntp.org,0x8" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enable Windows NTP Client
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\TimeProviders\NtpClient" /v "Enabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure detection for potentially unwanted applications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "PUAProtection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_22H2\BasicSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableBehaviorMonitoring" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Applying GPO: .\GPOs\Deltas\W10_22H2\BasicSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19045 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableBehaviorMonitoring" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Scan all downloaded files and attachments
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableIOAVProtection" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off real-time protection
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_21H2\BasicSecurity.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22000 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableScriptScanning" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Scan removable drives
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableRemovableDriveScanning" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disable Defender Signature Updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Signature Updates" /v "FallbackOrder" /t REG_SZ /d "FileShares" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Configure App Install Control
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\SmartScreen" /v "ConfigureAppInstallControl" /t REG_SZ /d "Anywhere" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure App Install Control
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\SmartScreen" /v "ConfigureAppInstallControlEnabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Join Microsoft MAPS
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Spynet" /v "SpynetReporting" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Send file samples when further analysis is required
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR" /v "ExploitGuard_ASR_Rules" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "26190899-1602-49e8-8b27-eb1d0a1ce869" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "3b576869-a4ec-4529-8536-b80a7769e899" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_22H2\BasicSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "56a863a9-875e-4185-98a7-b882c64b5ce5" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Applying GPO: .\GPOs\Deltas\W10_22H2\BasicSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19045 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "56a863a9-875e-4185-98a7-b882c64b5ce5" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "5beb7efe-fd9a-4556-801d-275e5ffc04cc" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "75668c1f-73b5-4cf0-bb93-3ecf5cb7cc84" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "7674ba52-37eb-4a4f-a9a1-f0f9a1619a2c" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "92E97FA1-2EDF-4476-BDD6-9DD0B4DDDC7B" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "9e6c4e1f-7d60-472f-ba1a-a39ef669e4b2" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "b2b3f03d-6a65-4f7b-a9c7-1c7ef74a9ba4" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "be9ba2d9-53ea-4cdc-84e5-9b1eeee46550" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "c1db55ab-c21a-4637-bb3f-a12568109d35" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "d3e037e1-3eb8-44c8-a917-57927947596d" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "d4f940ab-401b-4efc-aadc-ad5f3c50688a" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Attack Surface Reduction rules
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules" /v "e6db77e5-3df2-4cf1-b95a-636979351e5b" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent users and apps from accessing dangerous websites
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Network Protection" /v "EnableNetworkProtection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\BasicPrivacy\Version 21H2_Win10\Enterprise\GPO
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Mail" /v "ManualLaunchAllowed" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off KMS Client Online AVS Validation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoGenTicket" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off multicast name resolution
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\DNSClient" /v "EnableMulticast" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_22H2\BasicSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\DNSClient" /v "EnableNetbios" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Manage processing of Queue-specific files
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers" /v "CopyFilesPolicy" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Manage processing of Queue-specific files
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19045 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers" /v "CopyFilesPolicy" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Turn off downloading of print drivers over HTTP
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers" /v "DisableWebPnPDownload" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_22H2\HighSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers" /v "RedirectionGuardPolicy" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Applying GPO: .\GPOs\Deltas\W10_22H2\HighSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19045 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers" /v "RedirectionGuardPolicy" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Limits print driver installation to Administrators
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v "RestrictDriverInstallationToAdministrators" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_22H2\HighSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers\RPC" /v "ForceKerberosForRpc" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Applying GPO: .\GPOs\Deltas\W11_22H2\HighSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers\RPC" /v "RpcAuthentication" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Applying GPO: .\GPOs\Deltas\W11_22H2\HighSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers\RPC" /v "RpcProtocols" /t REG_DWORD /d "5" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Applying GPO: .\GPOs\Deltas\W11_22H2\HighSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers\RPC" /v "RpcTcpPort" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Applying GPO: .\GPOs\Deltas\W11_22H2\HighSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers\RPC" /v "RpcUseNamedPipeProtocol" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Restrict Unauthenticated RPC clients
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Rpc" /v "RestrictRemoteClients" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Do not allow passwords to be saved
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "DisablePasswordSaving" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Solicited Remote Assistance
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "fAllowToGetHelp" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Do not allow drive redirection
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "fDisableCdm" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Require secure RPC communication
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "fEncryptRPCTraffic" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Always prompt for password upon connection
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "fPromptForPassword" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Set client connection encryption level
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "MinEncryptionLevel" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off the advertising ID
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access account information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessAccountInfo" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access the calendar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCalendar" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access call history
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCallHistory" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access the camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCamera" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Deny Camera access for all apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCamera" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Let Windows apps access contacts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessContacts" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access email
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessEmail" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessLocation" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access messaging
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMessaging" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access the microphone
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMicrophone" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Deny Microphone access for all apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMicrophone" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Let Windows apps access motion
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMotion" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessNotifications" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps make phone calls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessPhone" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps control radios
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessRadios" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access Tasks
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTasks" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access trusted devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTrustedDevices" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps activate with voice
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps activate with voice while the system is locked
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoiceAboveLock" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps access diagnostic information about other apps
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsGetDiagnosticInfo" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Let Windows apps run in the background
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsRunInBackground" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Do not let any apps to run in background
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsRunInBackground" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Let Windows apps communicate with unpaired devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_21H2\BasicPrivacy.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22000 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableCloudOptimizedContent" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Do not show Windows tips
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableSoftLanding" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off Microsoft consumer experiences
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Remote host allows delegation of non-exportable credentials
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CredentialsDelegation" /v "AllowProtectedCreds" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_21H2\BasicPrivacy.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22000 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Turn off notifications network usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoCloudApplicationNotification" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disable OneSettings Downloads
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DataCollection" /v "DisableOneSettingsDownloads" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Do not show feedback notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Download Mode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DODownloadMode" /t REG_DWORD /d "99" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent device metadata retrieval from the Internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_22H2\HighSecCredGuard.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "ConfigureKernelShadowStacksLaunch" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Turn On Virtualization Based Security
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "ConfigureSystemGuardLaunch" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn On Virtualization Based Security
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "EnableVirtualizationBasedSecurity" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn On Virtualization Based Security
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "HVCIMATRequired" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn On Virtualization Based Security
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "HypervisorEnforcedCodeIntegrity" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn On Virtualization Based Security
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "RequirePlatformSecurityFeatures" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent installation of devices using drivers that match these device setup classes
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions" /v "DenyDeviceClasses" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent installation of devices using drivers that match these device setup classes
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions" /v "DenyDeviceClassesRetroactive" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent installation of devices using drivers that match these device setup classes
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses" /v "1" /t REG_SZ /d "{d48179be-ec20-11d1-b6b8-00c04fa372a7}" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Specify the maximum log file size (KB)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\EventLog\Application" /v "MaxSize" /t REG_DWORD /d "32768" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Specify the maximum log file size (KB)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\EventLog\Security" /v "MaxSize" /t REG_DWORD /d "196608" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Specify the maximum log file size (KB)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\EventLog\System" /v "MaxSize" /t REG_DWORD /d "32768" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disallow Autoplay for non-volume devices
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "NoAutoplayfornonVolume" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enables or disables Windows Game Recording and Broadcasting
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure registry policy processing
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Group Policy\{35378EAC-683F-11D2-A89A-00C04FBBCFA2}" /v "NoBackgroundPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure registry policy processing
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Group Policy\{35378EAC-683F-11D2-A89A-00C04FBBCFA2}" /v "NoGPOListChanges" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Always install with elevated privileges
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Installer" /v "AlwaysInstallElevated" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow user control over installs
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Installer" /v "EnableUserControl" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enumeration policy for external devices incompatible with Kernel DMA Protection
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Kernel DMA Protection" /v "DeviceEnumerationPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enable insecure guest logons
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\LanmanWorkstation" /v "AllowInsecureGuestAuth" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off unsolicited network traffic on the Offline Maps settings page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AllowUntriggeredNetworkTrafficOnSettingsPage" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Turn off Automatic Download and Update of Map Data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AutoDownloadAndUpdateMapData" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow Message Service Cloud Sync
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Messaging" /v "AllowMessageSync" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prohibit use of Internet Connection Sharing on your DNS domain network
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Network Connections" /v "NC_ShowSharedAccessUI" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disable NCSI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator" /v "NoActiveProbe" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Hardened UNC Paths
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths" /v "\\*\NETLOGON" /t REG_SZ /d "RequireMutualAuthentication=1,RequireIntegrity=1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Hardened UNC Paths
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths" /v "\\*\SYSVOL" /t REG_SZ /d "RequireMutualAuthentication=1,RequireIntegrity=1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Force a specific default lock screen and logon image
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "LockScreenImage" /t REG_SZ /d "C:\windows\web\screen\img105.jpg" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Force a specific default lock screen and logon image
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "LockScreenOverlaysDisabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disable Lock Screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Prevent enabling lock screen camera
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prevent enabling lock screen slide show
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenSlideshow" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Toggle user control over Insider builds
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "AllowBuildPreview" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Do not sync
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Do not sync
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow downloading updates to the Disk Failure Prediction Model
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\StorageHealth" /v "AllowDiskHealthModelUpdates" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow Clipboard synchronization across devices
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "AllowCrossDeviceClipboard" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\Deltas\W11_22H2\BasicSecComputer.txt
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "AllowCustomSSPsAPs" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Turn on convenience PIN sign-in
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "AllowDomainPINLogon" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enables Activity Feed
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure web-to-app linking with app URI handlers
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "EnableAppUriHandlers" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Continue experiences on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableCdp" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enable Font Providers
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableFontProviders" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Configure Windows Defender SmartScreen
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enumerate local users on domain-joined computers
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "EnumerateLocalUsers" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow publishing of User Activities
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow upload of User Activities
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Set Teredo State
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TCPIP\v6Transition" /v "Teredo_State" /t REG_SZ /d "Disabled" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Troubleshooting: Allow users to access recommended troubleshooting for known problems
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Troubleshooting\AllowRecommendations" /v "TroubleshootingAllowRecommendations" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Prohibit connection to non-domain networks when connected to domain authenticated network
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WcmSvc\GroupPolicy" /v "fBlockNonDomain" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Enable news and interests on the taskbar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow indexing of encrypted files
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Search" /v "AllowIndexingEncryptedStoresOrItems" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow search and Cortana to use location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Set what information is shared in Search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchPrivacy" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Don't search the web or display web results in Search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Do not allow web search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disable Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableWindowsUpdateAccess" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Disable Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DoNotConnectToWindowsUpdateInternetLocations" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Disable Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "UpdateServiceUrlAlternate" /t REG_SZ /d "\" \"" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Disable Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "WUServer" /t REG_SZ /d "\" \"" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Disable Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "WUStatusServer" /t REG_SZ /d "\" \"" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Disable Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "UseWUServer" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Allow Basic authentication
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WinRM\Client" /v "AllowBasic" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disallow Digest authentication
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WinRM\Client" /v "AllowDigest" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow unencrypted traffic
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WinRM\Client" /v "AllowUnencryptedTraffic" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow Basic authentication
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WinRM\Service" /v "AllowBasic" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow unencrypted traffic
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WinRM\Service" /v "AllowUnencryptedTraffic" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disallow WinRM from storing RunAs credentials
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WinRM\Service" /v "DisableRunAs" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Allow Windows Ink Workspace
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WindowsInkWorkspace" /v "AllowWindowsInkWorkspace" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Disable Microsoft Store Apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" /v "AutoDownload" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Disable Microsoft Store Apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" /v "DisableStoreApps" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Accounts: Limit local account use of blank passwords to console logon only
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa" /v "LimitBlankPasswordUse" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network security: LAN Manager authentication level
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa" /v "LmCompatibilityLevel" /t REG_DWORD /d "5" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network security: Do not store LAN Manager hash value on next password change
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa" /v "NoLMHash" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network access: Do not allow anonymous enumeration of SAM accounts and shares
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa" /v "RestrictAnonymous" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network access: Do not allow anonymous enumeration of SAM accounts
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa" /v "RestrictAnonymousSAM" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network access: Restrict clients allowed to make remote calls to SAM
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa" /v "RestrictRemoteSAM" /t REG_SZ /d "O:BAG:BAD:(A;;RC;;;BA)" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# LSA Protection
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /v "RunAsPPL" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# LSA Protection
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19045 reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /v "RunAsPPL" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa" /v "SCENoApplyLegacyAuditPolicy" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network security: Allow LocalSystem NULL session fallback
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa\MSV1_0" /v "allownullsessionfallback" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network security: Minimum session security for NTLM SSP based (including secure RPC) clients
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa\MSV1_0" /v "NTLMMinClientSec" /t REG_DWORD /d "537395200" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network security: Minimum session security for NTLM SSP based (including secure RPC) servers
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Lsa\MSV1_0" /v "NTLMMinServerSec" /t REG_DWORD /d "537395200" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Configure RPC packet level privacy setting for incoming connections
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 22621 reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Print" /v "RpcAuthnLevelPrivacyEnabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# Configure RPC packet level privacy setting for incoming connections
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19045 reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Print" /v "RpcAuthnLevelPrivacyEnabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file
# WDigest Authentication (disabling may require KB2871997)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\WDigest" /v "UseLogonCredential" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Session Manager" /v "ProtectionMode" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Enable Structured Exception Handling Overwrite Protection (SEHOP)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "DisableExceptionChainValidation" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Boot-Start Driver Initialization Policy
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Policies\EarlyLaunch" /v "DriverLoadPolicy" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Microsoft network server: Digitally sign communications (always)
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\LanManServer\Parameters" /v "requiresecuritysignature" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network access: Restrict anonymous access to Named Pipes and Shares
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\LanManServer\Parameters" /v "RestrictNullSessAccess" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Configure SMB v1 server
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters" /v "SMB1" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Microsoft network client: Send unencrypted password to third-party SMB servers
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\LanmanWorkstation\Parameters" /v "EnablePlainTextPassword" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Microsoft network client: Digitally sign communications (always)
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\LanmanWorkstation\Parameters" /v "RequireSecuritySignature" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Network security: LDAP client signing requirements
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\LDAP" /v "LDAPClientIntegrity" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Windows License Manager Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LicenseManager" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Configure SMB v1 client driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MrxSmb10" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# NetBT NodeType configuration
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Netbt\Parameters" /v "NodeType" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Netbt\Parameters" /v "NoNameReleaseOnDemand" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Domain member: Digitally encrypt or sign secure channel data (always)
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\Netlogon\Parameters" /v "requiresignorseal" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Domain member: Require strong (Windows 2000 or later) session key
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\Netlogon\Parameters" /v "requirestrongkey" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Domain member: Digitally encrypt secure channel data (when possible)
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\Netlogon\Parameters" /v "sealsecurechannel" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Domain member: Digitally sign secure channel data (when possible)
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\Netlogon\Parameters" /v "signsecurechannel" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters" /v "DisableIPSourceRouting" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "DisableIPSourceRouting" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "EnableICMPRedirect" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying GPO: .\GPOs\BasicPrivacy\Version 21H2_Win10\Enterprise\GPO
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\W32Time\Parameters" /v "Type" /t REG_SZ /d "NTP" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file
# Applying extreme privacy GPO's
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wlidsvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Xbox Live Auth Manager
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Xbox Live Game Save
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Xbox Accessory Management Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxGipSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file
# Xbox Live Networking Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file

# Account Lockout
auditpol /set /subcategory:"{0cce9217-69ae-11d9-bed3-505054503030}" /success:disable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Account lockout duration
net accounts /lockoutduration:5
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the net accounts command was worked out from its GptTmpl.inf file
# Account lockout threshold
net accounts /lockoutthreshold:10
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the net accounts command was worked out from its GptTmpl.inf file
# Audit Policy Change
auditpol /set /subcategory:"{0cce922f-69ae-11d9-bed3-505054503030}" /success:enable /failure:disable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Authentication Policy Change
auditpol /set /subcategory:"{0cce9230-69ae-11d9-bed3-505054503030}" /success:enable /failure:disable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Credential Validation
auditpol /set /subcategory:"{0cce923f-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Detailed File Share
auditpol /set /subcategory:"{0cce9244-69ae-11d9-bed3-505054503030}" /success:disable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Enforce password history
net accounts /uniquepw:24
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the net accounts command was worked out from its GptTmpl.inf file
# File Share
auditpol /set /subcategory:"{0cce9224-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Group Membership
auditpol /set /subcategory:"{0cce9249-69ae-11d9-bed3-505054503030}" /success:enable /failure:disable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Logon
auditpol /set /subcategory:"{0cce9215-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Minimum password length
net accounts /minpwlen:12
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the net accounts command was worked out from its GptTmpl.inf file
# MPSSVC Rule-Level Policy Change
auditpol /set /subcategory:"{0cce9232-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Other Logon/Logoff Events
auditpol /set /subcategory:"{0cce921c-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Other Object Access Events
auditpol /set /subcategory:"{0cce9227-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Other Policy Change Events
auditpol /set /subcategory:"{0cce9234-69ae-11d9-bed3-505054503030}" /success:disable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Other System Events
auditpol /set /subcategory:"{0cce9214-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# PNP Activity
auditpol /set /subcategory:"{0cce9248-69ae-11d9-bed3-505054503030}" /success:enable /failure:disable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Process Creation
auditpol /set /subcategory:"{0cce922b-69ae-11d9-bed3-505054503030}" /success:enable /failure:disable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Removable Storage
auditpol /set /subcategory:"{0cce9245-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Reset account lockout counter after
net accounts /lockoutwindow:5
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through a security template with LGPO.exe, so the net accounts command was worked out from its GptTmpl.inf file
# Security Group Management
auditpol /set /subcategory:"{0cce9237-69ae-11d9-bed3-505054503030}" /success:enable /failure:disable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Security State Change
auditpol /set /subcategory:"{0cce9210-69ae-11d9-bed3-505054503030}" /success:enable /failure:disable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Security System Extension
auditpol /set /subcategory:"{0cce9211-69ae-11d9-bed3-505054503030}" /success:enable /failure:disable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Sensitive Privilege Use
auditpol /set /subcategory:"{0cce9228-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# Special Logon
auditpol /set /subcategory:"{0cce921b-69ae-11d9-bed3-505054503030}" /success:enable /failure:disable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# System Integrity
auditpol /set /subcategory:"{0cce9212-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
# User Account Management
auditpol /set /subcategory:"{0cce9235-69ae-11d9-bed3-505054503030}" /success:enable /failure:enable
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file
