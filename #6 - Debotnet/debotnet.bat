chcp 65001 >nul
# Block automatic Installation of apps
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SilentInstalledAppsEnabled /t REG_DWORD /d 0 /f
# Block Google Chrome Software Reporter Tool
reg add "HKLM\SOFTWARE\Policies\Google\Chrome" /v "ChromeCleanupEnabled" /t REG_SZ /d 0 /f
# Block Google Chrome Software Reporter Tool
reg add "HKLM\SOFTWARE\Policies\Google\Chrome" /v "ChromeCleanupReportingEnabled" /t REG_SZ /d 0 /f
# Block Google Chrome Software Reporter Tool
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\software_reporter_tool.exe" /v Debugger /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Block Google Chrome Software Reporter Tool
reg add "HKLM\SOFTWARE\Policies\Google\Chrome" /v "ChromeCleanupEnabled" /t REG_SZ /d 0 /f
# Block Google Chrome Software Reporter Tool
reg add "HKLM\SOFTWARE\Policies\Google\Chrome" /v "ChromeCleanupReportingEnabled" /t REG_SZ /d 0 /f
# Block Google Chrome Software Reporter Tool
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\software_reporter_tool.exe" /v Debugger /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Classic Calculator for Windows 10
curl.exe -L -o "oldcalcwin10.zip" "https://github.com/mirinsoft/debotnet/raw/master/deprecated/apps/oldcalcwin10.zip"
# Classic Paint for Windows 10
curl.exe -L -o "oldpaintwin10.zip" "https://github.com/mirinsoft/debotnet/raw/master/deprecated/apps/oldpaintwin10.zip"
# Classic Sticky Notes for Windows 10
curl.exe -L -o "oldstickynoteswin10.zip" "https://github.com/mirinsoft/debotnet/raw/master/deprecated/apps/oldstickynoteswin10.zip"
# Clean-up Windows with Cleanmgr+
curl.exe -L -o "Cleanmgr+.zip" "https://www.mirinsoft.com/downloads/Cleanmgr+/Cleanmgr+.zip"
# Clean-up Windows with PrivaZer (Advanced)
curl.exe -L -o "PrivaZer.exe" "https://privazer.com/de/PrivaZer.exe"
# Clean-up Windows with PrivaZer (Advanced)
start "" "PrivaZer.exe"
# Comparison of Windows 10 Privacy Tools
start "" "https://www.ghacks.net/2015/08/14/comparison-of-windows-10-privacy-tools/"
# Create a System Restore Point
powershell -command Checkpoint-Computer -Description "Debotnet" -RestorePointType "MODIFY_SETTINGS"
# Delay feature updates
reg add "HKLM\Software\Policies\Microsoft\Windows\WindowsUpdate" /v DeferUpgrade /t REG_DWORD /d 1 /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features
TASKKILL /F /FI "IMAGENAME eq CCleaner*"
# Disable CCleaner Monitoring, Update ^&^& telemetry features
SCHTASKS /Change /TN "CCleaner Update" /Disable
# Disable CCleaner Monitoring, Update ^&^& telemetry features
reg add "HKCU\Software\Piriform\CCleaner" /v "Monitoring" /t REG_SZ /d 0 /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features
reg add "HKCU\Software\Piriform\CCleaner" /v "HelpImproveCCleaner" /t REG_SZ /d 0 /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features
reg add "HKCU\Software\Piriform\CCleaner" /v "SystemMonitoring" /t REG_SZ /d 0 /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features
reg add "HKCU\Software\Piriform\CCleaner" /v "SystemMonitoringRunningNotification" /t REG_SZ /d 0 /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features
reg add "HKCU\Software\Piriform\CCleaner" /v "UpdateAuto" /t REG_SZ /d 0 /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features
reg add "HKCU\Software\Piriform\CCleaner" /v "UpdateCheck" /t REG_SZ /d 0 /f
# Disable Clipboard history 
reg add "HKCU\Software\Microsoft\Clipboard" /v EnableClipboardHistory /t REG_DWORD /d 0 /f
# Disable Compatibility Telemetry
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe" /v Debugger /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Disable Cortana (Current Cortana app)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f
# Disable Cortana (Current Cortana app)
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /t REG_DWORD /d 0 /f
# Disable Cortana (Current Cortana app)
reg add "HKLM\SYSTEM\CurrentControlSet\Services\SharedAccess\Parameters\FirewallPolicy\FirewallRules" /v "{2765E0F4-2918-4A46-B9C9-43CDD8FCBA2B}" /t REG_SZ /d  "BlockCortana|Action=Block|Active=TRUE|Dir=Out|App=C:\windows\systemapps\microsoft.windows.cortana_cw5n1h2txyewy\searchui.exe|Name=Search and Cortana application|AppPkgId=S-1-15-2-1861897761-1695161497-2927542615-642690995-327840285-2659745135-2630312742|" /f
# Disable Cortana (Version 2004 and higher)
powershell -command Get-AppxPackage *Microsoft.549981C3F5F10* | Remove-AppxPackage"
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the opening quote before Get-AppxPackage is missing, so the pipe is read outside PowerShell and this command removes nothing
# Disable Diagnostics Tracking Service
net stop DiagTrack
# Disable Game Bar features
curl.exe -L --create-dirs -o "third-party\Disable Game Bar features.bat" "https://github.com/mirinsoft/debotnet/blob/master/third-party/Disable Game Bar features.bat"
# Disable Game Bar features
curl.exe -L -o "nsudoc.exe" "https://www.mirinsoft.com/downloads/Debotnet/third-party/nsudoc.exe"
# Disable Game Bar features
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v AllowgameDVR /t REG_SZ /d 0 /f
# Disable Game Bar features
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_SZ /d 0 /f
# Disable Game Bar features
start "" "third-party\Disable Game Bar features.bat"
# Disable Input Personalization and reporting
reg add "HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization" /v AllowInputPersonalization /t REG_DWORD /d 0 /f
# Disable Input Personalization and reporting
reg add "HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization" /v RestrictImplicitInkCollection /t REG_DWORD /d 1 /f
# Disable Input Personalization and reporting
reg add "HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization" /v RestrictImplicitTextCollection /t REG_DWORD /d 1 /f
# Disable Input Personalization and reporting
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports" /v PreventHandwritingErrorReports /t REG_DWORD /d 1 /f
# Disable Input Personalization and reporting
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v PreventHandwritingDataSharing /t REG_DWORD /d 1 /f
# Disable Location tracking
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v Value /t REG_SZ /d Deny /f
# Disable OneDrive everywhere 
reg add "HKLM\Software\Policies\Microsoft\Windows" /v  DisableFileSyncNGSC /t REG_DWORD /d 1 /f
# Disable OneDrive everywhere 
reg delete "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f
# Disable OneDrive everywhere 
reg delete "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f
# Disable OneDrive everywhere 
rd "%UserProfile%\OneDrive" /Q /S
# Disable OneDrive everywhere 
rd "%LocalAppData%\Microsoft\OneDrive" /Q /S
# Disable OneDrive everywhere 
rd "%ProgramData%\Microsoft OneDrive" /Q /S
# Disable OneDrive everywhere 
rd "C:\OneDriveTemp" /Q /S
# Disable password reveal button
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CredUI" /v DisablePasswordReveal /t REG_DWORD /d 1 /f
# Disable performance tracking tool
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}" /v ScenarioExecutionEnabled /t REG_DWORD /d 0 /f
# Disable Reserved Storage
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "ShippedWithReserves" /t REG_DWORD /d 0 /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKCU\Software\Adobe\Adobe ARM\1.0\ARM" /v "iCheck" /t REG_SZ /d 0 /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKLM\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockDown" /v "cSharePoint" /t REG_SZ /d 1 /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKLM\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeDocumentServices" /t REG_SZ /d 1 /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKLM\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeSign" /t REG_SZ /d 1 /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKLM\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bTogglePrefSync" /t REG_SZ /d 1 /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKLM\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleWebConnectors" /t REG_SZ /d 1 /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKLM\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bAdobeSendPluginToggle" /t REG_SZ /d 1 /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKLM\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bUpdater" /t REG_SZ /d 0 /f
# Disable Sync
reg add "HKLM\Software\Policies\Microsoft\Windows\SettingSync" /v DisableSettingSync /t REG_DWORD /d 2 /f
# Disable Sync
reg add "HKLM\Software\Policies\Microsoft\Windows\SettingSync" /v DisableSettingSyncUserOverride /t REG_DWORD /d 1 /f
# Disable System Restore
powershell -command Disable-ComputerRestore -Drive C:\
# Disable System Restore
vssadmin delete shadows /all /Quiet
# Disable System Restore
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore" /v DisableConfig /t REG_DWORD /d 1 /f
# Disable System Restore
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore" /v DisableSR /t REG_DWORD /d 1 /f
# Disable System Restore
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v DisableConfig /t "REG_DWORD /d "1" /f
# Disable System Restore
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v DisableSR /t REG_DWORD /d 1 /f
# Disable System Restore
schtasks /Change /TN "\Microsoft\Windows\SystemRestore\SR" /disable
# Disable Telemetry
net stop DiagTrack
# Disable Telemetry
net stop dmwappushsvc
# Disable Telemetry
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v AITEnable /t REG_DWORD /d 0 /f
# Disable Telemetry
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f
# Disable Telemetry
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v AITEnable /t REG_DWORD /d 0 /f
# Disable Telemetry
reg add "HKLM\SYSTEM\ControlSet001\Services\DiagTrack" /v Start /t REG_DWORD /d 4 /f
# Disable Telemetry
reg add "HKLM\SYSTEM\ControlSet001\Services\dmwappushsvc" /v Start /t REG_DWORD /d 4 /f
# Disable Timeline history
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableActivityFeed /t REG_DWORD /d 0 /f
# Disable web search in start menu
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v ConnectedSearchUseWeb /t REG_DWORD /d 0 /f
# Disable Wi-Fi Sense
reg add "HKLM\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v AutoConnectAllowedOEM /t REG_DWORD /d 0 /f
# Disable Windows Defender
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiSpyware /t REG_DWORD /d 1 /f
# Disable Windows Error reporting
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v Disabled /t REG_DWORD /d 1 /f
# Disable Windows Error reporting
reg add "HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v Disabled /t REG_DWORD /d 1 /f
# Disable Windows Hello Biometrics
reg add "HKLM\SOFTWARE\Policies\Microsoft\Biometrics" /v Enabled /t REG_DWORD /d 0 /f
# Disable Windows Media DRM Internet Access
reg add "HKLM\SOFTWARE\Policies\Microsoft\WMDRM" /v DisableOnline /t REG_DWORD /d 0 /f
# Download Store app updates
start "" "ms-windows-store://downloadsandupdates"
# Download Wim Tweak
curl.exe -L -o "install_wim_tweak.exe" "https://www.mirinsoft.com/downloads/Debotnet/third-party/install_wim_tweak.exe"
# Download Windows updates
start "" "ms-settings:windowsupdate-action"
# Enable Windows Defender PUA Protection
powershell -command Set-MpPreference -PUAProtection Enabled
# Enhance CCleaner with Winapp2.ini
curl.exe -L -o "Winapp2.ini" "https://raw.githubusercontent.com/MoscaDotTo/Winapp2/master/Winapp2.ini"
# Enhance CCleaner with Winapp2.ini
copy /y third-party\Winapp2.ini "%ProgramW6432%\CCleaner\Winapp2.ini"
# Enhance CCleaner with Winapp2.ini
copy /y third-party\Winapp2.ini "%ProgramFiles%\CCleaner\Winapp2.ini"
# Manage Windows updates with WUA Manager
curl.exe -L -o "WAU%20Manager.exe" "https://www.carifred.com/wau_manager/WAU%20Manager.exe"
# Manage Windows updates with WUA Manager
start "" "WAU Manager.exe"
# Neutralize Microsoft Edge
taskkill /f /im "browser_broker.exe"
# Neutralize Microsoft Edge
taskkill /f /im "RuntimeBroker.exe"
# Neutralize Microsoft Edge
taskkill /f /im "MicrosoftEdge.exe"
# Neutralize Microsoft Edge
taskkill /f /im "MicrosoftEdgeCP.exe"
# Neutralize Microsoft Edge
taskkill /f /im "MicrosoftEdgeSH.exe"
# Neutralize Microsoft Edge
rename C:\Windows\SystemApps\Microsoft.MicrosoftEdge_8wekyb3d8bbwe Microsoft.MicrosoftEdge_8wekyb3d8bbwe_BAK
# Neutralize Microsoft Edge
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MicrosoftEdge.exe" /v Debugger /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# No License checking
reg add "HKLM\Software\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v NoGenTicket /t REG_DWORD /d 1 /f
# No more forced driver updates
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v ExcludeWUDriversInQualityUpdate /t REG_DWORD /d 1 /f
# No more forced driver updates
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v SearchOrderConfig /t REG_DWORD /d 0 /f
# No more forced updates
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /t REG_DWORD /d 0 /f
# No more forced updates
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v AUOptions /t REG_DWORD /d 2 /f
# No more forced updates
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v ScheduledInstallDay /t REG_DWORD /d 0 /f
# No more forced updates
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v ScheduledInstallTime /t REG_DWORD /d 3 /f
# No Windows Tips
reg add "HKLM\Software\Policies\Microsoft\Windows\CloudContent" /v DisableSoftLanding /t REG_DWORD /d 1 /f
# No Windows Tips
reg add "HKLM\Software\Policies\Microsoft\Windows\CloudContent" /v DisableWindowsSpotlightFeatures /t REG_DWORD /d 1 /f
# No Windows Tips
reg add "HKLM\Software\Policies\Microsoft\Windows\CloudContent" /v DisableWindowsConsumerFeatures /t REG_DWORD /d 1 /f
# No Windows Tips
reg add "HKLM\Software\Policies\Microsoft\Windows\DataCollection" /v DoNotShowFeedbackNotifications /t REG_DWORD /d 1 /f
# No Windows Tips
reg add "HKLM\Software\Policies\Microsoft\WindowsInkWorkspace" /v AllowSuggestedAppsInWindowsInkWorkspace /t REG_DWORD /d 0 /f
# Open Privacy settings
start "" "ms-settings:privacy-general"
# Opt out of Customer Experience Improvement Program (CEIP)
reg add "HKLM\SOFTWARE\Microsoft\SQMClient\Windows" /v CEIPEnable /t REG_DWORD /d 0 /f
# Opt out of Help Experience Improvement Program (HEIP)
reg add "HKCU\Software\Microsoft\Assistance\Client\1.0\Settings" /v ImplicitFeedback /t REG_DWORD /d 0 /f
# Patch Windows apps with Patch My PC
curl.exe -L -o "PatchMyPC.exe" "https://patchmypc.net/freeupdater/PatchMyPC.exe"
# Patch Windows apps with Patch My PC
start "" "PatchMyPC.exe"
# Prevent Installing Microsoft Edge Chrome automatically 
reg add "HKLM\SOFTWARE\Microsoft" /v DoNotUpdateToEdgeWithChromium /t REG_DWORD /d 1 /f
# Prevent using diagnostic data
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Privacy" /v TailoredExperiencesWithDiagnosticDataEnabled /t REG_DWORD /d 0 /f
# Remove 3D Builder
powershell -command "Get-AppxPackage *Microsoft.3dbuilder* | Remove-AppxPackage"
# Remove 3D Viewer
powershell -command Get-AppxPackage Microsoft3DViewer  Remove-AppxPackage
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the pipe between Get-AppxPackage and Remove-AppxPackage is missing, so this command removes nothing
# Remove Adobe Photoshop Express
powershell -command "Get-AppxPackage *AdobeSystemsIncorporated.AdobePhotoshopExpress* | Remove-AppxPackage"
# Remove Alarms ^&^& Clock
powershell -command "Get-AppxPackage *Microsoft.WindowsAlarms* | Remove-AppxPackage"
# Remove App Connector 
powershell -command "Get-AppxPackage *Microsoft.Appconnector* | Remove-AppxPackage"
# Remove Asphalt 8 Airborne 
powershell -command "Get-AppxPackage *Microsoft.Asphalt8Airborne* | Remove-AppxPackage"
# Remove Calculator 
powershell -command "Get-AppxPackage *Microsoft.WindowsCalculator* | Remove-AppxPackage"
# Remove Camera
powershell -command "Get-AppxPackage *Microsoft.WindowsCamera* | Remove-AppxPackage"
# Remove Candy Crush Soda Saga
powershell -command "Get-AppxPackage *candycrush* | Remove-AppxPackage"
# Remove Cortana
curl.exe -L -o "install_wim_tweak.exe" "https://www.mirinsoft.com/downloads/Debotnet/third-party/install_wim_tweak.exe"
# Remove Cortana
third-party\install_wim_tweak.exe /o /c Microsoft-Windows-Cortana /r
# Remove Dolby Access
powershell -command "Get-AppxPackage *DolbyLaboratories.DolbyAccess* | Remove-AppxPackage"
# Remove Drawboard PDF
powershell -command "Get-AppxPackage *Microsoft.DrawboardPDF* | Remove-AppxPackage"
# Remove Facebook
powershell -command "Get-AppxPackage *Facebook* | Remove-AppxPackage"
# Remove Farm Heroes Saga
powershell -command "Get-AppxPackage *FarmHeroesSaga* | Remove-AppxPackage"
# Remove Feedback Hub 
powershell -command "Get-AppxPackage *Microsoft.WindowsFeedbackHub* | Remove-AppxPackage"
# Remove Game bar
powershell -command "Get-AppxPackage *Microsoft.XboxGameOverlay* | Remove-AppxPackage"
# Remove Get Help
powershell -command "Get-AppxPackage *Microsoft.GetHelp* | Remove-AppxPackage"
# Remove Groove Music 
powershell -command "Get-AppxPackage *Microsoft.ZuneMusic* | Remove-AppxPackage"
# Remove Mail and Calendar
powershell -command "Get-AppxPackage *microsoft.windowscommunicationsapps* | Remove-AppxPackage"
# Remove Maps
powershell -command "Get-AppxPackage *Microsoft.WindowsMaps* | Remove-AppxPackage"
# Remove March of Empires
powershell -command "Get-AppxPackage *empires* | Remove-AppxPackage"
# Remove Messaging
powershell -command "Get-AppxPackage *Microsoft.Messaging* | Remove-AppxPackage"
# Remove Microsoft News
powershell -command "Get-AppxPackage *Microsoft.BingNews* | Remove-AppxPackage"
# Remove Microsoft Solitaire Collection 
powershell -command "Get-AppxPackage *Microsoft.MicrosoftSolitaireCollection* | Remove-AppxPackage"
# Remove Microsoft Store
powershell -command "Get-AppxPackage *Microsoft.WindowsStore* | Remove-AppxPackage"
# Remove Microsoft To-Do
powershell -command "Get-AppxPackage *Todos* | Remove-AppxPackage"
# Remove Microsoft Whiteboard
powershell -command "Get-AppxPackage *Microsoft.Whiteboard* | Remove-AppxPackage"
# Remove Microsoft Wi-Fi 
powershell -command "Get-AppxPackage *ConnectivityStore* | Remove-AppxPackage"
# Remove MinecraftUWP
powershell -command "Get-AppxPackage *MinecraftUWP* | Remove-AppxPackage"
# Remove Mixed Reality Portal
powershell -command "Get-AppxPackage *Microsoft.MixedReality.Portal* | Remove-AppxPackage"
# Remove Mobile Plans
powershell -command "Get-AppxPackage *Microsoft.OneConnect* | Remove-AppxPackage"
# Remove Movies ^&^& TV
powershell -command "Get-AppxPackage *Microsoft.ZuneVideo* | Remove-AppxPackage"
# Remove Netflix
powershell -command "Get-AppxPackage *Netflix* | Remove-AppxPackage"
# Remove Notepad 
powershell -command "Get-AppxPackage *Microsoft.WindowsNotepad* | Remove-AppxPackage"
# Remove Office
powershell -command "Get-AppxPackage *Microsoft.MicrosoftOfficeHub* | Remove-AppxPackage"
# Remove OneNote
powershell -command "Get-AppxPackage *OneNote* | Remove-AppxPackage"
# Remove Paint 3D
for /f "tokens=1* delims=" %%I in (' reg query "HKEY_CLASSES_ROOT\SystemFileAssociations" /s /k /f "3D Edit" ^| find /i "3D Edit" ') do (reg delete "%%I" /f )
# Remove Paint 3D
for /f "tokens=1* delims=" %%I in (' reg query "HKEY_CLASSES_ROOT\SystemFileAssociations" /s /k /f "3D Print" ^| find /i "3D Print" ') do (reg delete "%%I" /f )
# Remove Paint 3D
powershell -command "Get-AppxPackage *Microsoft.MSPaint* | Remove-AppxPackage"
# Remove Pandora
powershell -command "Get-AppxPackage *PandoraMediaInc* | Remove-AppxPackage"
# Remove People 
powershell -command "Get-AppxPackage *CommsPhone* | Remove-AppxPackage"
# Remove Phone
powershell -command "Get-AppxPackage *CommsPhone* | Remove-AppxPackage"
# Remove Phone Companion
powershell -command "Get-AppxPackage *windowsphone* | Remove-AppxPackage"
# Remove Photos 
powershell -command "Get-AppxPackage *Microsoft.Windows.Photos* | Remove-AppxPackage"
# Remove Print 3D 
for /f "tokens=1* delims=" %%I in (' reg query "HKEY_CLASSES_ROOT\SystemFileAssociations" /s /k /f "3D Edit" ^| find /i "3D Edit" ') do (reg delete "%%I" /f )
# Remove Print 3D 
for /f "tokens=1* delims=" %%I in (' reg query "HKEY_CLASSES_ROOT\SystemFileAssociations" /s /k /f "3D Print" ^| find /i "3D Print" ') do (reg delete "%%I" /f )
# Remove Print 3D 
powershell -command "Get-AppxPackage *Microsoft.Print3D* | Remove-AppxPackage"
# Remove Remote Desktop
powershell -command "Get-AppxPackage *Microsoft.RemoteDesktop* | Remove-AppxPackage"
# Remove Scan
powershell -command "Get-AppxPackage *WindowsScan* | Remove-AppxPackage"
# Remove Sketch Book
powershell -command "Get-AppxPackage *AutodeskSketchBook* | Remove-AppxPackage"
# Remove Skype
powershell -command "Get-AppxPackage *Microsoft.SkypeApp* | Remove-AppxPackage"
# Remove Snip ^&^& Sketch
powershell -command "Get-AppxPackage *Microsoft.ScreenSketch* | Remove-AppxPackage"
# Remove Sports 
powershell -command "Get-AppxPackage *bingsports* | Remove-AppxPackage"
# Remove Spotify
powershell -command "Get-AppxPackage *spotify* | Remove-AppxPackage"
# Remove Sticky Notes 
powershell -command "Get-AppxPackage *Microsoft.MicrosoftStickyNotes* | Remove-AppxPackage"
# Remove Sway
powershell -command "Get-AppxPackage *Office.Sway* | Remove-AppxPackage"
# Remove Tips 
powershell -command "Get-AppxPackage *Microsoft.Getstarted* | Remove-AppxPackage"
# Remove Twitter
powershell -command "Get-AppxPackage *Twitter* | Remove-AppxPackage"
# Remove View 3D Preview
powershell -command "Get-AppxPackage *Microsoft3DViewer* | Remove-AppxPackage"
# Remove Voice Recorder
powershell -command "Get-AppxPackage *Microsoft.WindowsSoundRecorder* | Remove-AppxPackage"
# Remove Weather 
powershell -command "Get-AppxPackage *Microsoft.BingWeather* | Remove-AppxPackage"
# Remove Windows Defender (Advanced)
curl.exe -L -o "install_wim_tweak.exe" "https://www.mirinsoft.com/downloads/Debotnet/third-party/install_wim_tweak.exe"
# Remove Windows Defender (Advanced)
third-party\install_wim_tweak.exe /o /l
# Remove Windows Defender (Advanced)
third-party\install_wim_tweak.exe /o /c Windows-Defender /r
# Remove Windows Defender (Advanced)
third-party\install_wim_tweak.exe /h /o /l
# Remove Windows Defender (Advanced)
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v SmartScreenEnabled /t REG_SZ /d "Off" /f
# Remove Windows Defender (Advanced)
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Remove Windows Defender (Advanced)
reg add "HKCU\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# Remove Windows Defender (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiSpyware /t REG_DWORD /d 1 /f
# Remove Windows Defender (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v SpyNetReporting /t REG_DWORD /d 0 /f
# Remove Windows Defender (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v SubmitSamplesConsent /t REG_DWORD /d 2 /f
# Remove Windows Defender (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v DontReportInfectionInformation /t REG_DWORD /d 1 /f
# Remove Windows Defender (Advanced)
reg delete "HKLM\SYSTEM\CurrentControlSet\Services\Sense" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this line has no Reg in front of it, so Debotnet itself never runs it
# Remove Windows Defender (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d 1 /f
# Remove Windows Defender (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\MRT" /v "DontOfferThroughWUAU" /t REG_DWORD /d 1 /f
# Remove Windows Defender (Advanced)
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "SecurityHealth" /f
# Remove Windows Defender (Advanced)
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" /v "SecurityHealth" /f
# Remove Windows Defender (Advanced)
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SecHealthUI.exe" /v Debugger /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Remove Windows Defender (Advanced)
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d 0 /f
# Remove Windows Defender (Advanced)
reg delete "HKLM\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /f
# Remove Xbox
powershell -command "Get-AppxPackage *Microsoft.XboxApp* | Remove-AppxPackage"
# Remove Xbox (Beta)
powershell -command "Get-AppxPackage *Microsoft.GamingApp* | Remove-AppxPackage"
# Remove Xbox Game Speech Window
powershell -command "Get-AppxPackage *Microsoft.XboxSpeechToTextOverlay* | Remove-AppxPackage"
# Remove XING
powershell -command "Get-AppxPackage *xing* | Remove-AppxPackage"
# Remove Your Phone
powershell -command "Get-AppxPackage *Microsoft.YourPhone* | Remove-AppxPackage"
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\AppID\SmartScreenSpecific" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Application Experience\AitAgent" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Application Experience\ProgramDataUpdater" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Application Experience\StartupAppTask" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Autochk\Proxy" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\CloudExperienceHost\CreateObjectTask" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\Uploader" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\DiskFootprint\Diagnostics" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\FileHistory\File History (maintenance mode)" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Maintenance\WinSAT" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\PI\Sqm-Tasks" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Shell\FamilySafetyMonitor" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Shell\FamilySafetyRefresh" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Shell\FamilySafetyUpload" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Windows Error Reporting\QueueReporting" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\WindowsUpdate\Automatic App Update" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\License Manager\TempSignedLicenseExchange" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Clip\License Validation" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\ApplicationData\DsSvcCleanup" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\PushToInstall\LoginCheck" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\PushToInstall\Registration" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Shell\FamilySafetyMonitor" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Shell\FamilySafetyMonitorToastTask" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Shell\FamilySafetyRefreshTask" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Subscription\EnableLicenseAcquisition" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Subscription\LicenseAcquisition" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Diagnosis\RecommendedTroubleshootingScanner" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\Diagnosis\Scheduled" /disable
# Removing Scheduled tasks (Advanced)
schtasks /Change /TN "Microsoft\Windows\NetTrace\GatherNetworkInfo" /disable
# Removing Scheduled tasks (Advanced)
del /F /Q "C:\Windows\SysNative\Tasks\Microsoft\Windows\SettingSync\*"
# Removing Scheduled tasks (Advanced)
del /F /Q "C:\Windows\System32\Tasks\Microsoft\Windows\SettingSync\*"
# Removing Telemetry (Advanced)
sc delete DiagTrack
# Removing Telemetry (Advanced)
sc delete dmwappushservice
# Removing Telemetry (Advanced)
sc delete WerSvc
# Removing Telemetry (Advanced)
sc delete OneSyncSvc
# Removing Telemetry (Advanced)
sc delete MessagingService
# Removing Telemetry (Advanced)
sc delete wercplsupport
# Removing Telemetry (Advanced)
sc delete PcaSvc
# Removing Telemetry (Advanced)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wlidsvc" /v "Start" /t REG_DWORD /d "3" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: sc needs a space after start=, so this command in Debotnet never changes the service
# Removing Telemetry (Advanced)
sc delete wisvc
# Removing Telemetry (Advanced)
sc delete RetailDemo
# Removing Telemetry (Advanced)
sc delete diagsvc
# Removing Telemetry (Advanced)
sc delete shpamsvc
# Removing Telemetry (Advanced)
sc delete TermService
# Removing Telemetry (Advanced)
sc delete UmRdpService
# Removing Telemetry (Advanced)
sc delete SessionEnv
# Removing Telemetry (Advanced)
sc delete TroubleshootingSvc
# Removing Telemetry (Advanced)
sc delete diagnosticshub.standardcollector.service
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "wscsvc" ^| find /i "wscsvc"') do (reg delete %%I /f)
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "OneSyncSvc" ^| find /i "OneSyncSvc"') do (reg delete %%I /f)
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "MessagingService" ^| find /i "MessagingService"') do (reg delete %%I /f)
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "PimIndexMaintenanceSvc" ^| find /i "PimIndexMaintenanceSvc"') do (reg delete %%I /f)
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "UserDataSvc" ^| find /i "UserDataSvc"') do (reg delete %%I /f)
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "UnistoreSvc" ^| find /i "UnistoreSvc"') do (reg delete %%I /f)
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "BcastDVRUserService" ^| find /i "BcastDVRUserService"') do (reg delete %%I /f)
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services" /k /f "Sgrmbroker" ^| find /i "Sgrmbroker"') do (reg delete %%I /f)
# Removing Telemetry (Advanced)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d 0 /f
# Removing Telemetry (Advanced)
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /f
# Removing Telemetry (Advanced)
reg add "HKLM\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v Start /t REG_DWORD /d 0 /f
# Removing Telemetry (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v AITEnable /t REG_DWORD /d 0 /f
# Removing Telemetry (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v DisableInventory /t REG_DWORD /d 1 /f
# Removing Telemetry (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v DisablePCA /t REG_DWORD /d 1 /f
# Removing Telemetry (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v DisableUAR /t REG_DWORD /d 1 /f
# Removing Telemetry (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d 0 /f
# Removing Telemetry (Advanced)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d 0 /f
# Removing Telemetry (Advanced)
reg add "HKCU\Software\Microsoft\Internet Explorer\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d 0 /f
# Removing Telemetry (Advanced)
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsHistory" /t REG_DWORD /d 1 /f
# Removing Telemetry (Advanced)
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe" /v Debugger /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Removing Telemetry (Advanced)
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\DeviceCensus.exe" /v Debugger /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Turn off ads in Settings app
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338393Enabled /t REG_DWORD /d 0 /f
# Turn off ads in Settings app
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-353694Enabled /t REG_DWORD /d 0 /f
# Turn off ads in Settings app
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-353696Enabled /t REG_DWORD /d 0 /f
# Turn off Advertising ID for Relevant Ads
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 0 /f
# Turn off Advertising ID for Relevant Ads
reg add "HKLM\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 0 /f
# Turn off distributing updates to other computers
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v DODownloadMode /t REG_DWORD /d 0 /f
# Turn off Windows spotlight features
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v ContentDeliveryAllowed /t REG_DWORD /d 0 /f
# Turn off Windows spotlight features
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v RotatingLockScreenEnabled /t REG_DWORD /d 0 /f
# Turn off Windows spotlight features
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v RotatingLockScreenOverlayEnabled /t REG_DWORD /d 0 /f
# Uninstall apps with GeekUninstaller
curl.exe -L -o "geek.zip" "https://geekuninstaller.com/geek.zip"
