chcp 65001 >nul
# Every command below would overrule a value the Tier 2 script sets, so this file stops here until each one is settled by hand
exit /b 1

# Override for default input method: use language list (default value)
reg delete "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "InputMethodOverride" /f
# Enable help lookup via F1 (default value)
reg delete "HKEY_CURRENT_USER\Software\Classes\Typelib\{8cec5860-07a1-11d9-b15e-000d56bfe6ee}" /f
# EnableF1HelpKey
reg delete "HKEY_CURRENT_USER\Software\Classes\TypeLib\{8cec5860-07a1-11d9-b15e-000d56bfe6ee}\1.0\0" /f
# Settings ^> Privacy ^> General ^> Let apps use advertising ID... =^> Off; Settings ^> Privacy ^> General ^> Let apps use my advertising ID... =^> Off
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /f
# Don't let anyone to use AdvertisingID
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /f /reg:64
# Disable and Reset Advertising ID
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" >nul 2>&1 && reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" /f
# Disable Policies
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" /f
# Checking Advert Info....
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" /f /reg:32
# Run Windows10Debloater (Community)
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" /f
# Removing CloudStore from registry if it exists
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" >nul 2>&1 && reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" /f
# View the Control Panel icons by category (default value); View the Control Panel icons by large icons; View the Control Panel icons by small icons
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ForceClassicControlPanel" /f
# Turn off Storage Sense
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /f
# Hide Recommended section on Start; Show Recommended section on Start (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "HideRecommendedSection" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\TelemetryController" /f
# Settings ^> Privacy ^> General ^> Let apps use advertising ID... =^> Off; Settings ^> Privacy ^> General ^> Let apps use my advertising ID... =^> Off
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /f
# Remove CameraRollLibrary
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{2B20DF75-1EDA-4039-8097-38798227D5B7}" /f
# REMOVED / DEPRECATED
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TravelAssistanceEnabled" /f
# Post actions
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /f
# Use Category View for All Apps on Start (default value); Use Grid View for All Apps on Start; Use List View for All Apps on Start
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideCategoryView" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingLockScreen" /f
# Do not get updates for other apps and services together with Windows updates (default value); Get updates for other apps and services together with Windows updates
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AllowMUUpdateService" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DefenderApiLogger" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DefenderAuditLogger" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\Diagtrack-Listener" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\SQMLogger" /f
# Delete the Microsoft Diagnostics Hub Standard Collector Service
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /f
# Disable telemetry
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "diagnosticshub.standardcollector.service" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service"') do reg delete "%%K" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagsvc" /f
# Disable telemetry
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "diagsvc" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagsvc"') do reg delete "%%K" /f
# Delete the DiagTrack telemetry service
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /f
# Disable telemetry
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "DiagTrack" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack"') do reg delete "%%K" /f
# Delete "Tracking", "WAP Push" Services and Keylogger
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagtrack" /f /reg:32
# Remove a telemetry service as part of clearing the DiagTrack log
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /f
# Remove miscellaneous services
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "dmwappushservice" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice"') do reg delete "%%K" /f
# Delete "Tracking", "WAP Push" Services and Keylogger
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /f /reg:32
# Remove UWP apps
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "lfsvc" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc"') do reg delete "%%K" /f
# Maps
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc" /f
# Remove UWP apps
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "MapsBroker" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker"') do reg delete "%%K" /f
# Maps
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc" /f
# Disable telemetry
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "PcaSvc" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc"') do reg delete "%%K" /f
# Turn off the Microsoft Store and delete its Push To Install service
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PushToInstall" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteRegistry" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RetailDemo" /f
# Remove miscellaneous services
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "RetailDemo" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RetailDemo"') do reg delete "%%K" /f
# Remove Windows Defender and the Windows Security app
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /f
# Remove Windows Defender and the Windows Security app
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /f
# Disable Windows Defender antivirus
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "Sense" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense"') do reg delete "%%K" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SessionEnv" /f
# Disable Windows Defender antivirus
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "SgrmAgent" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SgrmAgent"') do reg delete "%%K" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SysMain" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TermService" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TrkWks" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UmRdpService" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport" /f
# Disable Windows Error Reporting
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "wercplsupport" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport"') do reg delete "%%K" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /f
# Disable Windows Error Reporting
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "WerSvc" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc"') do reg delete "%%K" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WMPNetworkSvc" /f
# Delete the Xbox services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\xbgm" /f
# Delete the Xbox services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /f
# Delete the Xbox services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /f
# Delete the Xbox services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxGipSvc" /f
# Delete the Xbox services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /f

# ShowShareMenu
reg add "HKEY_CLASSES_ROOT\*\shellex\ContextMenuHandlers\ModernSharing" /ve /t REG_SZ /d "{e2bf9676-5f8f-435c-97eb-11607a5bedf7}" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\*\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\Directory\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\Drive\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# ShowIncludeInLibraryMenu
reg add "HKEY_CLASSES_ROOT\Folder\ShellEx\ContextMenuHandlers\Library Location" /ve /t REG_SZ /d "{3dad6c5d-2167-4cae-9914-f99e41c12cfa}" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\DropTarget" /v "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /t REG_SZ /d "" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\DropTarget" /v "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /t REG_SZ /d "" /f /reg:64
# Num Lock on Startup
reg add "HKEY_CURRENT_USER\Control Panel\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d "2" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "Search Page" /t REG_SZ /d "http://www.google.com" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "Start Page" /t REG_SZ /d "https://start.duckduckgo.com" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "Start Page Redirect Cache" /t REG_SZ /d "http://www.google.com" /f
# Turn off Microsoft Office telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Disable Office diagnostic data transmission to Microsoft
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f /reg:32
# Disable OneDrive Network Traffic Pre User SignIn
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f
# Enable SmartScreen warning dismissal for Store apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Stop Store apps from running in the background
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
# Stop Windows apps from running in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f /reg:32
# Stop Windows apps from running in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f /reg:64
# Stop Windows apps from accessing the calendar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing contacts
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to music libraries
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing account information
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing account information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing account information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the Videos folder
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the Videos library
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# App video access
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the camera
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$microsoft.quiethoursprofile.priorityonly$windows.data.notifications.quiethoursprofile\Current" /v "Data" /t REG_BINARY /d "020000003adf4b32419cd3010000000043420100c20a01cd14060204000101010201030100" /f
# Hide Drive Letters
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowDriveLettersFirst" /t REG_DWORD /d "2" /f
# Delay Taskbar pop-ups to 10 seconds
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ExtendedUIHoverTime" /t REG_DWORD /d "10000" /f
# Turn off Security and Maintenance notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "0" /f
# Reduce Diagnostic Data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" /v "1" /t REG_SZ /d "software_reporter_tool.exe" /f
# Disable Start Menu Phone Companion
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start\Companions\Microsoft.YourPhone_8wekyb3d8bbwe" /v "IsEnabled" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_CURRENT_USER\Software\Piriform\CCleaner" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "HomeScreen" /t REG_SZ /d "2" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure Online Text To Speech =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureOnlineTextToSpeech" /t REG_DWORD /d "0" /f
# Websites must ask the user whether the physical location of the user may be used (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f
# Disable display of suggestions from history, favourites and other data
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable address bar suggestions from browsing history and favorites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f
# Disable the option to track the web browsing activities of users (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f /reg:32
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Block tracking of users' web-browsing activity =^> Strict; Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Tracking prevention =^> Strict
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable Translate =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "1" /t REG_SZ /d "favorites" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "2" /t REG_SZ /d "settings" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "3" /t REG_SZ /d "passwords" /f
# Disable OneDrive Personal
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\common\internet" /v "onlinestorage" /t REG_DWORD /d "1" /f
# lower-ram-usage
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "Win32_AutoGameModeDefaultProfile" /t REG_BINARY /d "01000100000000000000000000000000000000000000000000000000000000000000000000000000" /f
# lower-ram-usage
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "Win32_GameModeRelatedProcesses" /t REG_BINARY /d "010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" /f
# Disable chargeable Wi-Fi services (for Windows 10 v.10.0.10586 / November update 1511); Do not connect to proposed public hotspots; Do not connect to wireless networks shared by my contacts
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S" /v "FeatureStates" /t REG_DWORD /d "316" /f /reg:64
# Disable Defender Antivirus service automatic launch
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "ServiceStartStates" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus command-line utility
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MpCmdRun.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable SmartScreen process
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\smartscreen.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Require Ctrl+Alt+Del to sign in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v "DisableCAD" /t REG_DWORD /d "0" /f
# Stop Windows apps from accessing the music library
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# General camera access
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f /reg:64
# Stop Windows Update from collecting hardware information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# Increasing the Icon Cache Size.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "Max Cached Icons" /t REG_SZ /d "8192" /f
# Replace CMD with Powershell in Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DontUsePowerShellOnWinX" /t REG_DWORD /d "0" /f /reg:32
# Remove "Downloads" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{088e3905-0323-4b02-9826-5d99428e115f}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Downloads" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{088e3905-0323-4b02-9826-5d99428e115f}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove outdated "3D Objects" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove outdated "3D Objects" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Music" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{1CF1260C-4DD0-4ebb-811F-33C572699FDE}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Music" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{1CF1260C-4DD0-4ebb-811F-33C572699FDE}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Pictures" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{24ad3ad4-a569-4530-98e1-ab02f9417aa8}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Pictures" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{24ad3ad4-a569-4530-98e1-ab02f9417aa8}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Downloads" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{374DE290-123F-4565-9164-39C4925E467B}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Downloads" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{374DE290-123F-4565-9164-39C4925E467B}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Pictures" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3ADD1653-EB32-4cb0-BBD7-DFA0ABB5ACCA}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Pictures" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3ADD1653-EB32-4cb0-BBD7-DFA0ABB5ACCA}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Music" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3dfdf296-dbec-4fb4-81d1-6a3438bcf4de}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Music" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3dfdf296-dbec-4fb4-81d1-6a3438bcf4de}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Videos" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A0953C92-50DC-43bf-BE83-3742FED03C9C}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Videos" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A0953C92-50DC-43bf-BE83-3742FED03C9C}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Documents" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A8CDFF1C-4878-43be-B5FD-F8091C1C60D0}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Documents" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A8CDFF1C-4878-43be-B5FD-F8091C1C60D0}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Desktop" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{B4BFCC3A-DB2C-424C-B029-7FE99A87C641}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Desktop" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{B4BFCC3A-DB2C-424C-B029-7FE99A87C641}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Documents" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{d3162b92-9365-467a-956b-92703aca08af}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Documents" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{d3162b92-9365-467a-956b-92703aca08af}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Remove "Videos" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{f86fa3ab-70d2-4fc7-9c99-fcbf05467f3a}" /v "HiddenByDefault" /t REG_DWORD /d "1" /f
# Remove "Videos" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{f86fa3ab-70d2-4fc7-9c99-fcbf05467f3a}" /v "HideIfEnabled" /t REG_DWORD /d "0x22ab9b9" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Active Setup Temp Folders" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Active Setup Temp Folders" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\RetailDemo Offline Content" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\RetailDemo Offline Content" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Defender" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Defender" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Don't show last logged-on user name.
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DontDisplayLastUserName" /t REG_DWORD /d "1" /f /reg:64
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{7AD84985-87B4-4a16-BE58-8B72A5B390F7}" /t REG_SZ /d "Play to Menu" /f
# Disable Windows Update hardware information collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-DeviceSetupManager/Admin" /v "Enabled" /t REG_DWORD /d "0" /f
# Optimizing Taskbar Icons and Transparency.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Dwm" /v "ForceEffectMode" /t REG_DWORD /d "1" /f
# Disable error reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Remove "Windows Insider Program" from Settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsSelfHost\UI\Visibility" /v "HideInsiderPage" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsSelfHost\UI\Visibility" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsSelfHost\UI\Visibility" /v "HideInsiderPage" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)QuickClean" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)QuickCleanIpm" /t REG_DWORD /d "0" /f
# Privacy (optional) - Disable the camera.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Camera" /v "AllowCamera" /t REG_DWORD /d "0" /f
# Websites must ask the user whether the physical location of the user may be used (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f
# Disable display of suggestions from history, favourites and other data (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off address bar suggestions from local providers in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f
# Disable Scareware Blocker Protection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ScarewareBlockerProtectionEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "1" /t REG_SZ /d "favorites" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "2" /t REG_SZ /d "settings" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "3" /t REG_SZ /d "passwords" /f
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "UpdateDefault" /t REG_DWORD /d "0" /f
# Set Blank Start Page
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\Internet Settings" /v "ProvisionedHomePages" /t REG_SZ /d "<about:blank>" /f
# Turn off AutoSuggest in address bars and the Run box
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Gwx" /v "DisableGwx" /t REG_DWORD /d "1" /f /reg:32
# Turn off passive connectivity tests, which breaks the internet connection status
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator" /v "DisablePassivePolling" /t REG_DWORD /d "1" /f
# Turn off linking this PC to a phone
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableMmx" /t REG_DWORD /d "0" /f
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableOSUpgrade" /t REG_DWORD /d "1" /f /reg:32
# Disabling Display Policy Service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DispBrokerDesktopSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DispBrokerDesktopSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Distributed Transaction Coordinator
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MSDTC" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MSDTC" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Internet polling to check online status
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f /reg:32
# Turn off the active Internet connectivity tests (NCSI)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f
# Disable Network Connectivity Status Indicator
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f /reg:64
# Turn off the Radio Management service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RmSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RmSvc" /v "Start" /t REG_DWORD /d "4" /f
# OpenSSH Server - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\sshd" /v "Start" /t REG_DWORD /d "2" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Themes" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Themes" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WarpJITSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WarpJITSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wcncsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wcncsvc" /v "Start" /t REG_DWORD /d "4" /f
