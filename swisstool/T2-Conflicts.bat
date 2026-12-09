chcp 65001 >nul
# Every command below would overrule a value the Tier 2 script sets or is marked INSANITY, so this file stops here until each one is settled by hand
exit /b 1

# Group files and folders by date modified in the Downloads folder (default value)
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}" /f
# INSANITY : puts a setting back to its Windows default value
# Combine taskbar buttons and always hide labels (default value); Combine taskbar buttons and hide labels when taskbar is full; Combine taskbar buttons and never hide labels
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoTaskGrouping" /f
# INSANITY : puts a setting back to its Windows default value
# Clear Visual Studio 2022 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\10D17DBA-761D-4CD8-A627-984E75A58700" /f
# INSANITY : clears licensing data or a license check, a trick to get around software licensing that has no place on a company POS
# Clear Visual Studio 2022 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\1299B4B9-DFCC-476D-98F0-F65A2B46C96D" /f
# INSANITY : clears licensing data or a license check, a trick to get around software licensing that has no place on a company POS
# Clear Visual Studio 2019 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\41717607-F34E-432C-A138-A3CFD7E25CDA" /f
# INSANITY : clears licensing data or a license check, a trick to get around software licensing that has no place on a company POS
# Clear Visual Studio 2015 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\4D8CFBCB-2F6A-4AD2-BABF-10E28F6F2C8F" /f
# INSANITY : clears licensing data or a license check, a trick to get around software licensing that has no place on a company POS
# Clear Visual Studio 2017 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\5C505A59-E312-4B89-9508-E162F8150517" /f
# INSANITY : clears licensing data or a license check, a trick to get around software licensing that has no place on a company POS
# Clear Visual Studio 2010 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\77550D6B-6352-4E77-9DA3-537419DF564B" /f
# INSANITY : clears licensing data or a license check, a trick to get around software licensing that has no place on a company POS
# Clear Visual Studio 2022 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\B16F0CF0-8AD1-4A5B-87BC-CB0DBE9C48FC" /f
# INSANITY : clears licensing data or a license check, a trick to get around software licensing that has no place on a company POS
# Clear Visual Studio 2013 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\E79B3F9C-6543-4897-BBA5-5BFB0A02BB5C" /f
# INSANITY : clears licensing data or a license check, a trick to get around software licensing that has no place on a company POS
# Disable outdated Internet Explorer SmartScreen Filter component
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{3BC4EE9F-1FC1-44DB-81FA-AD94DEC7AF30}" /f
# INSANITY : removes the 32-bit Internet Explorer SmartScreen Filter component
# Disable WGA check at logon
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon\Notify\wgalogon" /f
# INSANITY : clears licensing data or a license check, a trick to get around software licensing that has no place on a company POS
# Disable Security and Maintenance desktop features
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShellServiceObjects\{F56F6FDD-AA9D-4618-A949-C1B91AF43B1A}" /f
# INSANITY : removes a Security and Maintenance component, so Windows may stop warning about problems on the POS
# Combine taskbar buttons and always hide labels (default value); Combine taskbar buttons and hide labels when taskbar is full; Combine taskbar buttons and never hide labels
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoTaskGrouping" /f
# INSANITY : puts a setting back to its Windows default value
# Disabling automatic installation of Windows updates
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update" /v "ScheduledInstallDay" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling automatic installation of Windows updates
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update" /v "ScheduledInstallTime" /f
# INSANITY : the owner asked to decide this one by hand
# Hide the Task view button from the taskbar; Show the Task view button on the taskbar (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideTaskViewButton" /f
# INSANITY : puts a setting back to its Windows default value
# When I grab a window's title bar and shake it, minimize or don't minimize all other windows
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoWindowMinimizingShortcuts" /f
# INSANITY : puts a setting back to its Windows default value
# Disable Local Security Authority protection (default value); Enable Local Security Authority protection to prevent code injection
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "RunAsPPL" /f
# INSANITY : puts a setting back to its Windows default value
# Securing system services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HPTouchpointAnalyticsService" /f
# INSANITY : the owner asked to decide this one by hand
# Securing system services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VDWFP" /f
# INSANITY : the owner asked to decide this one by hand
# Securing system services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VisualDiscovery" /f
# INSANITY : the owner asked to decide this one by hand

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
# Num Lock on Startup
reg add "HKEY_CURRENT_USER\Control Panel\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d "2" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_CURRENT_USER\Software\Adobe\Adobe ARM\1.0\ARM" /v "iCheck" /t REG_SZ /d "0" /f
# INSANITY : stops Adobe programs updating, so Acrobat Reader keeps security holes that later updates close
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "Search Page" /t REG_SZ /d "http://www.google.com" /f
# INSANITY : changes the web search engine
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "Start Page Redirect Cache" /t REG_SZ /d "http://www.google.com" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes" /v "DefaultScope" /t REG_SZ /d "{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "DisplayName" /t REG_SZ /d "Google" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "FaviconURL" /t REG_SZ /d "http://www.google.com/favicon.ico" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "FaviconURLFallback" /t REG_SZ /d "http://www.google.com/favicon.ico" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "OSDFileURL" /t REG_SZ /d "http://www.iegallery.com/en-us/AddOns/DownloadAddOn?resourceId=813" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "ShowSearchSuggestions" /t REG_DWORD /d "1" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "SuggestionsURL" /t REG_SZ /d "http://clients5.google.com/complete/search?q={searchTerms}&client=ie8&mw={ie:maxWidth}&sh={ie:sectionHeight}&rh={ie:rowHeight}&inputencoding={inputEncoding}&outputencoding={outputEncoding}" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "SuggestionsURLFallback" /t REG_SZ /d "http://clients5.google.com/complete/search?hl={language}&q={searchTerms}&client=ie8&inputencoding={inputEncoding}&outputencoding={outputEncoding}" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "TopResultURLFallback" /t REG_SZ /d "" /f
# INSANITY : changes the web search engine
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "URL" /t REG_SZ /d "http://www.google.com/search?q={searchTerms}&sourceid=ie7&rls=com.microsoft:{language}:{referrer:source}&ie={inputEncoding?}&oe={outputEncoding?}" /f
# INSANITY : changes the web search engine
# OfficeXP: Don't send error reports
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own
# OfficeXP: Don't send error reports
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Outlook\Options\General" /v "HideNewOutlookToggle" /t REG_DWORD /d "0" /f
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Preferences" /v "UseNewOutlook" /t REG_DWORD /d "1" /f
# INSANITY : switches Outlook to the new Outlook, which the Tier 2 script keeps users from moving to
# Turn off Microsoft Office telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Disable OneDrive Network Traffic Pre User SignIn
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f
# Enable SmartScreen warning dismissal for Store apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "Disabled" /t REG_DWORD /d "1" /f
# INSANITY : stops apps running in the background, which the Tier 2 script keeps on so the lock screen works
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# INSANITY : stops apps running in the background, which the Tier 2 script keeps on so the lock screen works
# Stop Windows apps from running in the background
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
# Stop Windows apps from accessing the calendar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing contacts
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the Documents library
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing email
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f
# INSANITY : turns off email access for every app, while the Tier 2 script lets Mail and Calendar read email
# Disable app access to music libraries
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing account information
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the Videos library
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the camera
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Hide Drive Letters
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowDriveLettersFirst" /t REG_DWORD /d "2" /f
# Delay Taskbar pop-ups to 10 seconds
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ExtendedUIHoverTime" /t REG_DWORD /d "10000" /f
# Patching Web Proxy Auto Discovery
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings\Wpad" /v "WpadOverride" /t REG_DWORD /d "1" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /v "CreativeId" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /v "CreativeJson" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /v "HotspotImageFolderPath" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /v "ImpressionToken" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /v "LandscapeAssetPath" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /v "LockImageFlags" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /v "PlacementId" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /v "PortraitAssetPath" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Turn off Security and Maintenance notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "0" /f
# Reduce Diagnostic Data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" /v "1" /t REG_SZ /d "software_reporter_tool.exe" /f
# Make sure the current user's System policies key exists
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own
# Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoTileApplicationNotification" /t REG_DWORD /d "1" /f
# INSANITY : the owner asked to decide this one by hand
# Checking Search privacy settings
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "AnyAboveLockAppsActive" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Checking Search privacy settings
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaCapabilities" /t REG_SZ /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)GetIpmForTrial" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)QuickClean" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)QuickCleanIpm" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdater" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdaterIpm" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "HomeScreen" /t REG_SZ /d "2" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShareData1stParty" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShowOffers1stParty" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "UpdateBackground" /t REG_DWORD /d "0" /f
# Disabling EDGE/Chrome browser notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome" /v "DefaultNotificationsSetting" /t REG_DWORD /d "2" /f
# INSANITY : the owner asked to decide this one by hand
# Disable Widgets
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure Online Text To Speech =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureOnlineTextToSpeech" /t REG_DWORD /d "0" /f
# Make websites ask before using your location in Microsoft Edge for the current user
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f
# Turn off Microsoft Edge address bar suggestions from browsing history and favorites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f
# Set tracking prevention in Microsoft Edge to Strict
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable Translate =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable Translate =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Disable OneDrive Personal
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\common\internet" /v "onlinestorage" /t REG_DWORD /d "1" /f
# S0 Sleep Network Connectivity
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9" /v "ACSettingIndex" /t REG_DWORD /d "1" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# INSANITY : gives handwriting error reports 0, while the Tier 2 script turns them off with 1
# Disabling Cloud Consumer/Experience Features
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableCloudOptimizedContent" /t REG_DWORD /d "1" /f
# Hide Edge Tabs in Alt Tab
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "MultiTaskingAltTabFilter" /t REG_DWORD /d "4" /f
# INSANITY : makes Alt+Tab show open windows only, while the Tier 2 script also shows the 3 most recent Edge tabs
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Location and Sensors\Turn off location =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Turn off Windows Error Reporting and stop it sending extra data or driver reports
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# lower-ram-usage
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "Win32_AutoGameModeDefaultProfile" /t REG_BINARY /d "01000100000000000000000000000000000000000000000000000000000000000000000000000000" /f
# lower-ram-usage
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "Win32_GameModeRelatedProcesses" /t REG_BINARY /d "010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" /f
# Disabling Shared Experience
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\CloudManagedUpdate\exp\settings" /v "EXP.ENABLED" /t REG_EXPAND_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Wi-Fi Sense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\DataCollection\Default\WifiAutoConnectConfig" /v "AutoConnectEnabled" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disable automatic installation of the Internet Explorer 7
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Setup" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own
# Disable automatic installation of the Internet Explorer 7
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Setup\7.0" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own
# Disabling CEIP, SQMClient, UEV, AppCompat agents
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient" /v "MachineID" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling CEIP, SQMClient, UEV, AppCompat agents
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\UEV\Agent" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling CEIP, SQMClient, UEV, AppCompat agents
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\UEV\Agent\Configuration" /v "CustomerExperienceImprovementProgram" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling CEIP, SQMClient, UEV, AppCompat agents
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\UEV\Agent\Configuration" /v "SyncEnabled" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disable Defender Antivirus service automatic launch
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "ServiceStartStates" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\Accessibility" /v "Configuration" /t REG_SZ /d "2" /f
# Disabling Application Compatibility telemetry
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\AIT" /v "AITEnable" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disable Defender Antivirus command-line utility
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MpCmdRun.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable SmartScreen process
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\smartscreen.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f
# INSANITY : turns off location, which the Tier 2 script keeps on for Night Light and setting the time zone automatically
# Disabling Unattended Settings - Error Reporting/CEIP
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\UnattendSettings\SQMClient" /v "CEIPEnabled" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Unattended Settings - Error Reporting/CEIP
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\UnattendSettings\Windows Error Reporting" /v "DisableWER" /t REG_DWORD /d "1" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Unattended Settings - Error Reporting/CEIP
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\UnattendSettings\Windows Error Reporting\Consent" /v "DefaultConsent" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Require Ctrl+Alt+Del to sign in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v "DisableCAD" /t REG_DWORD /d "0" /f
# Enable SmartScreen warning dismissal for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Disabling Web Content Evaluation (SmartScreen)
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\AppHost\Download" /v "CheckExeSignatures" /t REG_SZ /d "no" /f
# INSANITY : the owner asked to decide this one by hand
# Stop Windows apps from accessing the music library
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Disabling Cloud Consumer/Experience Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CloudExperienceHost" /v "ETWLoggingEnabled" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Checking Search privacy settings
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ConnectedSearch" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling P2P Windows Update sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "ClientTelId" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling P2P Windows Update sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "UserOptedInOOBE" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Stop Windows Update from collecting hardware information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# Checking diagnostic SettingsRequest agents; Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "ConnectivityNoNetworkTime" /t REG_DWORD /d "1" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "UploadEtlFileConsent" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Checking diagnostic SettingsRequest agents; Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "UploadPermissionReceived" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Aria" /v "EventDroppedUploader" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Aria" /v "EventsUploaded" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Aria" /v "SettingsHttpAttempts" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Aria" /v "VortexHttpAttempts" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Default" /v "EventDroppedConsumer" /t REG_BINARY /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Default" /v "EventDroppedUploader" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Default" /v "EventsUploaded" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Default" /v "MaxActiveAgentConnections" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Default" /v "SettingsHttpAttempts" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Default" /v "VortexHttpAttempts" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Seville" /v "EventDroppedConsumer" /t REG_BINARY /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Seville" /v "EventDroppedUploader" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Seville" /v "EventsUploaded" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Seville" /v "SettingsHttpAttempts" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\HeartBeats\Seville" /v "VortexHttpAttempts" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\SettingsRequests" /v "LastTelSettingsRingId" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\SettingsRequests" /v "LastTelSettingsRingName" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\TraceManager" /v "aotSessionStartTime" /t REG_BINARY /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\TraceManager" /v "aotStartTime" /t REG_BINARY /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\TraceManager" /v "miniTraceSessionStartTime" /t REG_BINARY /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\TraceManager" /v "MiniTraceSlotEnabled" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling diagnostic tracking Tenants / Heartbeats
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\TraceManager" /v "miniTraceStartTime" /t REG_BINARY /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f
# Disable Windows Update driver installation wizard
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DriverUpdateWizardWuSearchEnabled" /t REG_DWORD /d "0" /f
# Increasing the Icon Cache Size.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "Max Cached Icons" /t REG_SZ /d "8192" /f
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
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Active Setup Temp Folders" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\RetailDemo Offline Content" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Defender" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Old Windows clock/calendar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "UseWin32TrayClockExperience" /t REG_DWORD /d "1" /f
# INSANITY : brings back the Windows 7 taskbar clock, which can break the taskbar clock and calendar on newer Windows
# Patching Web Proxy Auto Discovery
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings\Wpad" /v "WpadOverride" /t REG_DWORD /d "1" /f
# INSANITY : the owner asked to decide this one by hand
# Disable Windows Defender antivirus
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "0" /f
# Don't show last logged-on user name.
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DontDisplayLastUserName" /t REG_DWORD /d "1" /f
# Choose when to be notified about changes to your computer: never notify; Choose when to be notified about changes to your computer: notify me only when apps try to make changes to my computer (default value)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableUIADesktopToggle" /t REG_DWORD /d "1" /f
# INSANITY : lets apps that need UI access skip the secure desktop on User Account Control prompts
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{7AD84985-87B4-4a16-BE58-8B72A5B390F7}" /t REG_SZ /d "Play to Menu" /f
# Disabling auto-Recommended-Updates install
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\WindowsUpdate" /v "IncludeRecommendedUpdates" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Assistant" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows event log, so less is recorded when a POS fault has to be traced
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Assistant/Analytic" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows event log, so less is recorded when a POS fault has to be traced
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Assistant/Compatibility-Infrastructure-Debug" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows event log, so less is recorded when a POS fault has to be traced
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Assistant/Trace" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows event log, so less is recorded when a POS fault has to be traced
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Troubleshooter" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows event log, so less is recorded when a POS fault has to be traced
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Inventory" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows event log, so less is recorded when a POS fault has to be traced
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Telemetry" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows event log, so less is recorded when a POS fault has to be traced
# Disable Windows Update hardware information collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-DeviceSetupManager/Admin" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Windows Update driver installation wizard
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\DriverSearching" /v "DriverUpdateWizardWuSearchEnabled" /t REG_DWORD /d "0" /f
# Optimizing Taskbar Icons and Transparency.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Dwm" /v "ForceEffectMode" /t REG_DWORD /d "1" /f
# Disabling remote Scripted Diagnostics Provider query; Disabling Scheduled Diagnostics / remote Scripted Diagnostics Provider query
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\ScriptedDiagnosticsProvider\Policy" /v "EnableQueryRemoteServer" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Turn off Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Checking Error Reporting privacy settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "MachineID" /t REG_SZ /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Checking Error Reporting privacy settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Windows Error Reporting\WMR" /v "Disable" /t REG_DWORD /d "1" /f
# INSANITY : the owner asked to decide this one by hand
# Remove the Windows Insider Program page from Settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsSelfHost\UI\Visibility" /v "HideInsiderPage" /t REG_DWORD /d "1" /f
# Disabling Windows 11 Upgrade
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "SvDismissedState" /t REG_DWORD /d "1" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Windows 11 Upgrade
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "SvOfferDeclined" /t REG_DWORD /d "1" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)QuickClean" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)QuickCleanIpm" /t REG_DWORD /d "0" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bUpdater" /t REG_SZ /d "0" /f
# INSANITY : stops Adobe programs updating, so Acrobat Reader keeps security holes that later updates close
# Privacy (optional) - Disable the camera.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Camera" /v "AllowCamera" /t REG_DWORD /d "0" /f
# Make websites ask before using your location in Microsoft Edge for all users
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f
# Turn off address bar suggestions from local providers in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f
# Disable Scareware Blocker Protection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ScarewareBlockerProtectionEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Disable synchronization of data using Microsoft sync services =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "SyncDisabled" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable Translate =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "1" /t REG_SZ /d "favorites" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "2" /t REG_SZ /d "settings" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "3" /t REG_SZ /d "passwords" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "InstallDefault" /t REG_DWORD /d "0" /f
# INSANITY : stops Edge Update installing anything, the WebView2 Runtime included, which many POS programs need to show their screens
# Set Blank Start Page
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\Internet Settings" /v "ProvisionedHomePages" /t REG_SZ /d "<about:blank>" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# INSANITY : gives handwriting error reports 0, while the Tier 2 script turns them off with 1
# Patching Windows Defender data leaks
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SpyNetReportingLocation" /t REG_MULTI_SZ /d "0" /f
# Remove "Program Compatibility" tab from file properties (context menu)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppCompat" /v "DisablePropPage" /t REG_DWORD /d "1" /f
# INSANITY : removes the Program Compatibility tab, which older POS programs may need to run
# Disable Compatibility Scan for Backed Up Applications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableWin32AppBackup" /t REG_DWORD /d "1" /f
# INSANITY : turns off the compatibility scan for backed up apps, so older POS programs may stop working after a Windows upgrade
# Disabling Peernet
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\BITS" /v "EnablePeercaching" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Disable wireless display (Miracast/WiDi)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Connect" /v "AllowProjectionToPC" /t REG_DWORD /d "0" /f
# INSANITY : turns off wireless display (Miracast), which a wireless customer display may need
# Turn off AutoSuggest in address bars and the Run box
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f
# Disabling system telemetry
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DataCollection" /v "CommercialId" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Changing default telemetry proxy to localhost
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "TelemetryProxy" /t REG_SZ /d "localhost:0" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling system telemetry
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DataCollection" /v "TelemetryProxyServer" /t REG_DWORD /d "0" /f
# INSANITY : the owner asked to decide this one by hand
# Don't Search Windows Update for device drivers
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own
# Disable Windows Update driver download server
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DriverSearching" /v "DriverServerSelection" /t REG_DWORD /d "1" /f
# INSANITY : stops Windows finding drivers by itself, so a new receipt printer, scanner or card reader may not work
# Turn off passive connectivity tests, which breaks the internet connection status
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator" /v "DisablePassivePolling" /t REG_DWORD /d "1" /f
# turn off onedrive file sync; uninstall onedrive
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own
# Disabling MS Troubleshooter
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\ScriptedDiagnostics" /v "EnableDiagnostics" /t REG_DWORD /d "0" /f
# Turn off linking this PC to a phone
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableMmx" /t REG_DWORD /d "0" /f
# Turn off upgrades to a newer Windows version through Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableOSUpgrade" /t REG_DWORD /d "1" /f
# Extensions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\Extensions\Locked" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own
# Disable Miracast
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\MiracastReceiver" /v "ConsentToast" /t REG_DWORD /d "2" /f
# INSANITY : turns off wireless display (Miracast), which a wireless customer display may need
# General camera access
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows from installing drivers automatically
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# INSANITY : stops Windows finding drivers by itself, so a new receipt printer, scanner or card reader may not work
# Replace CMD with Powershell in Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DontUsePowerShellOnWinX" /t REG_DWORD /d "0" /f
# Fast access for SkyDrive
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{8E74D236-7F35-4720-B138-1FED0B85EA75}" /f
# INSANITY : adds a SkyDrive entry to This PC in File Explorer
# Old Windows clock/calendar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "UseWin32TrayClockExperience" /t REG_DWORD /d "1" /f
# INSANITY : brings back the Windows 7 taskbar clock, which can break the taskbar clock and calendar on newer Windows
# Disable Smart Glass
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f
# INSANITY : turns off Smart Glass, which a phone or tablet paired with the POS may need
# Disable Notification Center Completely in Windows 10.reg
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender\Policy Manager" /f
# INSANITY : creates a Microsoft Defender policy key, which can make Windows Security show its settings as managed by your organization
# Start Menu Previous Layout - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\FeatureManagement\Overrides\8\3036241548" /v "EnabledState" /t REG_DWORD /d "1" /f
# INSANITY : forces a hidden Windows feature switch for the old Start menu, which a Windows update can leave as a broken Start menu
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows diagnostic logger, so less is recorded when a POS fault has to be traced
# EnableVirtualizationBasedSecurity
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "ConfigureSystemGuardLaunch" /t REG_DWORD /d "1" /f
# INSANITY : turns on System Guard Secure Launch, which can stop older POS hardware or drivers from starting
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "Locked" /t REG_DWORD /d "0" /f
# INSANITY : turns off or unlocks virtualization-based security (VBS), leaving the POS less protected against malware
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "Mandatory" /t REG_DWORD /d "0" /f
# INSANITY : turns off or unlocks virtualization-based security (VBS), leaving the POS less protected against malware
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "NoLock" /t REG_DWORD /d "1" /f
# INSANITY : turns off or unlocks virtualization-based security (VBS), leaving the POS less protected against malware
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "Unlocked" /t REG_DWORD /d "1" /f
# INSANITY : turns off or unlocks virtualization-based security (VBS), leaving the POS less protected against malware
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "HVCIMATRequired" /t REG_DWORD /d "0" /f
# INSANITY : turns off or unlocks virtualization-based security (VBS), leaving the POS less protected against malware
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "Locked" /t REG_DWORD /d "0" /f
# INSANITY : turns off or unlocks virtualization-based security (VBS), leaving the POS less protected against malware
# Disable System Guard startup verification
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\SystemGuard" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off System Guard startup verification, so the POS no longer checks that it started untampered
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows diagnostic logger, so less is recorded when a POS fault has to be traced
# Fixing Bluetooth pairing; Fixing Device Settings / Bluetooth / notifications
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\Autologger\BluetoothSession" /v "Start" /t REG_DWORD /d "1" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Adobe Acrobat Update Task" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : stops Adobe programs updating, so Acrobat Reader keeps security holes that later updates close
# Turn off the Adobe Acrobat Update Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AdobeARMservice" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : stops Adobe programs updating, so Acrobat Reader keeps security holes that later updates close
# Turn off the Adobe Update Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\adobeupdateservice" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : stops Adobe programs updating, so Acrobat Reader keeps security holes that later updates close
# Disabling Display Policy Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DispBrokerDesktopSvc" /v "Start" /t REG_DWORD /d "4" /f
# Fixing LAN/network connectivity
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\EapHost" /v "Start" /t REG_DWORD /d "3" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling Distributed Transaction Coordinator
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MSDTC" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the active Internet connectivity tests (NCSI)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f
# Turn off the Radio Management service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RmSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SDRSVC" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off the Windows Backup service, so the POS cannot be backed up or restored with Windows Backup
# OpenSSH Server - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\sshd" /v "Start" /t REG_DWORD /d "2" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Themes" /v "Start" /t REG_DWORD /d "4" /f
# Securing system services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VDWFP" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : the owner asked to decide this one by hand
# Securing system services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VisualDiscovery" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : the owner asked to decide this one by hand
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WarpJITSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Update Medic Service Plugins
reg add "HKEY_LOCAL_MACHINE\SYSTEM\WaaS\Upfc" /v "NextHealthCheckTime" /t REG_SZ /d "0" /f
# INSANITY : tampers with the Windows Update health check, which keeps Windows Update working on the POS
# OfficeXP: Don't send error reports
reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\10.0" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own
# OfficeXP: Don't send error reports
reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\10.0\Common" /f
# INSANITY : only creates an empty registry key, which sets nothing on its own

# Disabling TCP heuristics
netsh int tcp set heuristics disabled
# INSANITY : the owner asked to decide this one by hand
# Fixing LAN/network connectivity; Patching Web Proxy Auto Discovery
netsh winhttp reset proxy
# INSANITY : removes the WinHTTP proxy, so a POS that reaches the internet through the company proxy may lose its connection
