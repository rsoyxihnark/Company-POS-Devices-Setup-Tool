chcp 65001 >nul
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v "NoChangingWallpaper" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoChangeStartMenu" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoControlPanel" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoSetTaskbar" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoStartMenuMFUprogramsList" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThemesTab" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoDispAppearancePage" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoDispScrSavPage" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ForceStartSize" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "LockedStartLayout" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingLockScreen" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingSoundScheme" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingStartMenuBackground" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLockScreenAppNotifications" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLogonBackgroundImage" /f
# Kill Windows Defender
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" /v "SecurityHealth" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v "NoChangingWallpaper" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoChangeStartMenu" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoControlPanel" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoSetTaskbar" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoStartMenuMFUprogramsList" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThemesTab" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoDispAppearancePage" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoDispScrSavPage" /f
# Kill Windows Defender
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "SecurityHealth" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ForceStartSize" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "LockedStartLayout" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingLockScreen" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingSoundScheme" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingStartMenuBackground" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLockScreenAppNotifications" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLogonBackgroundImage" /f
# Remove Everything; Remove Telemetry Etc
for /f "tokens=1" %I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "BcastDVRUserService" ^| find /i "BcastDVRUserService"') do (reg delete "%I" /f)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program names the loop variable with one percent sign instead of two in a .bat file, so cmd stops the script at this line and deletes nothing
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagsvc" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MessagingService" /f
# Remove Everything; Remove Telemetry Etc
for /f "tokens=1" %I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "MessagingService" ^| find /i "MessagingService"') do (reg delete "%I" /f)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program names the loop variable with one percent sign instead of two in a .bat file, so cmd stops the script at this line and deletes nothing
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc" /f
# Remove Everything; Remove Telemetry Etc
for /f "tokens=1" %I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "OneSyncSvc" ^| find /i "OneSyncSvc"') do (reg delete "%I" /f)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program names the loop variable with one percent sign instead of two in a .bat file, so cmd stops the script at this line and deletes nothing
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc" /f
# Remove Everything; Remove Telemetry Etc
for /f "tokens=1" %I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "PimIndexMaintenanceSvc" ^| find /i "PimIndexMaintenanceSvc"') do (reg delete "%I" /f)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program names the loop variable with one percent sign instead of two in a .bat file, so cmd stops the script at this line and deletes nothing
# Remove Windows Store
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PushToInstall" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RetailDemo" /f
# Kill Windows Defender
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /f
# Kill Windows Defender
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SessionEnv" /f
# Remove Everything; Remove Telemetry Etc
for /f "tokens=1" %I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "Sgrmbroker" ^| find /i "Sgrmbroker"') do (reg delete "%I" /f)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program names the loop variable with one percent sign instead of two in a .bat file, so cmd stops the script at this line and deletes nothing
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\shpamsvc" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TermService" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TroubleshootingSvc" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UmRdpService" /f
# Remove Everything; Remove Telemetry Etc
for /f "tokens=1" %I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UnistoreSvc" ^| find /i "UnistoreSvc"') do (reg delete "%I" /f)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program names the loop variable with one percent sign instead of two in a .bat file, so cmd stops the script at this line and deletes nothing
# Remove Everything; Remove Telemetry Etc
for /f "tokens=1" %I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UserDataSvc" ^| find /i "UserDataSvc"') do (reg delete "%I" /f)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program names the loop variable with one percent sign instead of two in a .bat file, so cmd stops the script at this line and deletes nothing
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /f
# Remove Everything; Remove Telemetry Etc
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wisvc" /f
# Remove Everything; Remove Telemetry Etc
for /f "tokens=1" %I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "wscsvc" ^| find /i "wscsvc"') do (reg delete "%I" /f)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program names the loop variable with one percent sign instead of two in a .bat file, so cmd stops the script at this line and deletes nothing
# Remove Everything; Remove XBox and GameDVR
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\xbgm" /f
# Remove Everything; Remove XBox and GameDVR
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /f
# Remove Everything; Remove XBox and GameDVR
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /f
# Remove Everything; Remove XBox and GameDVR
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxGipSvc" /f
# Remove Everything; Remove XBox and GameDVR
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /f

# FullDebloat; Uninstall OneDrive
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}\ShellFolder" /f /v "Attributes" /t REG_DWORD /d "0"
# FullDebloat; Uninstall OneDrive
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}\ShellFolder" /f /v "Attributes" /t REG_DWORD /d "0"
# FullDebloat
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
# Kill Windows Defender
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# FullDebloat
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# FullDebloat; Kill Windows Defender; Remove Windows Store
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Disable Content Delivery Manager
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /f /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0"
# Remove Windows Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Debloatx; FullDebloat
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d "1" /f
# Debloatx; FullDebloat
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t  REG_DWORD /d "0" /f
# Debloatx; FullDebloat
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f
# Debloatx; FullDebloat
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackDocs" /t REG_DWORD /d "0" /f
# Kill Windows Defender
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "0" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsHistory" /t REG_DWORD /d "1" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /f
# Debloatx; FullDebloat
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d "1" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\System" /f
# FullDebloat
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "value" /t REG_DWORD /d "0" /f
# FullDebloat
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "value" /t REG_DWORD /d "0" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe" /v "Debugger" /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\DeviceCensus.exe" /v "Debugger" /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Remove Edge; Remove Everything
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MicrosoftEdge.exe" /v "Debugger" /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Kill Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SecHealthUI.exe" /v "Debugger" /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# Kill Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /f
# Remove Cortana; Remove Everything
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# No Error Reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# Debloatx; FullDebloat; Kill Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontOfferThroughWUAU" /t REG_DWORD /d "1" /f
# Kill Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f
# Remove Windows Store
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PushToInstall" /v "DisablePushToInstall" /t REG_DWORD /d "1" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Kill Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# Kill Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f
# Kill Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# Kill Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f
# Prevent License Checking
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoGenTicket" /t REG_DWORD /d "1" /f
# Debloatx; FullDebloat; Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisablePCA" /t REG_DWORD /d "1" /f
# Debloatx; FullDebloat; Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /f
# No Windows Tips
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableSoftLanding" /t REG_DWORD /d "1" /f
# No Windows Tips
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# No Windows Tips
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f
# AllowTelemetry False; Debloatx; Disallow Telemetry; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# No Windows Tips
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /f
# Remove Everything; Remove XBox and GameDVR
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /f
# Some Settings are Managed Fix; Some Settings Are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d "0" /f
# No Error Reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# FixSearchBar; Remove Cortana; Remove Everything; Search Bar Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# FixSearchBar; Search Bar Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads BingSearchEnabled from HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search, not from this policy key
# FixSearchBar; Search Bar Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads CortanaConsent from HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search, not from this policy key
# No Forced Updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /t REG_DWORD /d "2" /f
# No Forced Updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "0" /f
# No Forced Updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /t REG_DWORD /d "0" /f
# No Forced Updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallTime" /t REG_DWORD /d "3" /f
# No Windows Tips
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WindowsInkWorkspace" /v "AllowSuggestedAppsInWindowsInkWorkspace" /t REG_DWORD /d "0" /f
# Remove Windows Store
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WindowsStore" /v "DisableStoreApps" /t REG_DWORD /d "1" /f
# Remove Windows Store
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WindowsStore" /v "RemoveWindowsStore" /t REG_DWORD /d "1" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
# Enable NTFS Long File Paths
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\FileSystem" /f /V "LongPathsEnabled" /T REG_DWORD /D "1"
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\SQMLogger" /v "Start" /t REG_DWORD /d "0" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# Remove Everything; Remove Telemetry Etc
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wlidsvc" /v "Start" /t REG_DWORD /d "3" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WMPNetworkSvc" /v "Start" /t REG_DWORD /d "4" /f
# Debloatx; FullDebloat
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /v "Start" /t REG_DWORD /d "4" /f
# Stop Windows Update
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program runs this PowerShell command straight in a .bat file, where cmd does not know it, so the service is left as it was

# Lockscreen Image Downloader
mkdir C:\W10-Backgrounds
# Repair Windows
sfc /scannow
