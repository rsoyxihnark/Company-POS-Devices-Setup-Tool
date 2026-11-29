chcp 65001 >nul
# Every value below is one the programs disagree on, so this file stops here until each one is settled by hand
exit /b 1

# "Do Not Track" in Microsoft edge (set by Ashampoo AntiSpy)
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "0" /f /reg:64
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 0 turns Do Not Track off in Microsoft Edge, so websites are never asked to stop tracking
# Microsoft Edge Do-Not-Track (set by Rohan)
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f

# Turn off telemetry by removing the Windows feedback period (set by Chemo, Debotnet, DWS)
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /f
# Stop Windows feedback requests (SIUF) (set by Rohan, DWS)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# Stop Windows feedback requests (SIUF) (set by W10Privacy.de)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f /reg:32

# Stop sharing updates and apps with other computers (Delivery Optimization) (set by Ashampoo AntiSpy)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "0" /f /reg:64
# Stop sharing updates and apps with other computers (Delivery Optimization) (set by DoNotSpy11)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "0" /f
# Windows Update Bandwidth Sharing (set by Rohan)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "3" /f

# Location for this device (set by Ashampoo AntiSpy)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Allow" /f /reg:32
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Allow lets every app use the location, while this program writes Deny for the other app permissions
# Stop apps and services from detecting the location of the signed in user (set by W10Privacy.de)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop apps and services from detecting the location of the signed in user (set by DWS, Windows 10 Dominator)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f
# Stop apps and services from detecting the location of the signed in user (set by DoNotSpy11)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f

# Disable Xbox Game Bar/Game DVR (game recording) for the logged-in user (set by W10Privacy.de)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Game Bar features (set by Debotnet)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_SZ /d "0" /f

# Piriform CCleaner Telemetry (set by Rohan)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "HelpImproveCCleaner" /t REG_DWORD /d "0" /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features (set by Debotnet)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "HelpImproveCCleaner" /t REG_SZ /d "0" /f

# Piriform CCleaner Telemetry (set by Rohan)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "Monitoring" /t REG_DWORD /d "0" /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features (set by Debotnet)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "Monitoring" /t REG_SZ /d "0" /f

# Piriform CCleaner Telemetry (set by Rohan)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "SystemMonitoring" /t REG_DWORD /d "0" /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features (set by Debotnet)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "SystemMonitoring" /t REG_SZ /d "0" /f

# Disable Opt-in Wizard on First Run (set by DoNotSpy11)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Office\16.0\Common\General" /v "shownfirstrunoptin" /t REG_DWORD /d "0" /f
# shownfirstrunoptin (set by PrivateWin10)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Common\General" /v "shownfirstrunoptin" /t REG_DWORD /d "1" /f

# Remove OneDrive (set by Chemo)
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Uninstall OneDrive (set by DisableWinTracking)
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 1 here, which keeps OneDrive in the File Explorer sidebar, though Uninstall OneDrive says it removes it from Explorer
# Uninstall OneDrive (set by DisableWinTracking)
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 1 here, which keeps OneDrive in the File Explorer sidebar, though Uninstall OneDrive says it removes it from Explorer

# Windows Device Location (set by Rohan)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_DWORD /d "0" /f
# Turn off location tracking (set by Chemo)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f

# Stop sharing updates and apps with other computers (Delivery Optimization) (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f /reg:64
# Stop sharing updates and apps with other computers (Delivery Optimization) (set by Ashampoo AntiSpy)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f /reg:64
# Stop sharing updates and apps with other computers (Delivery Optimization) (set by Debotnet, DisableWinTracking, Windows 10 Dominator, DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking greys out Windows Defender collection and leaves it out of -silent, so the program never writes this line
# Share updates and apps only with computers on the local network (set by Rohan)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f
# Share updates and apps only with computers on the local network (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f /reg:64
# Bypass Delivery Optimization completely (disables the other two distribution options) (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "100" /f /reg:64

# Disable synchronization of data with Microsoft synchronization services (system-wide) (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Synchronization of Data (set by DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "1" /f

# Turn off the Windows Customer Experience Improvement Program (CEIP) (set by Rohan, WPD.app, DWS, PrivateWin10, DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Turn off the Windows Customer Experience Improvement Program (CEIP) (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f /reg:32
# Turn off the Windows Customer Experience Improvement Program (CEIP) (set by Ashampoo AntiSpy)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f /reg:64
# Windows Customer Experience Improvement Program (set by WPD.app)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_SZ /d "0" /f

# Turn off application telemetry (Application Impact Telemetry) (set by Rohan, Debotnet, DWS, PrivateWin10, DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f
# Turn off application telemetry (Application Impact Telemetry) (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f /reg:32
# Microsoft Application Telemetry (set by Ashampoo AntiSpy)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "1" /f /reg:64

# Microsoft Inventory Service (set by Ashampoo AntiSpy)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "0" /f /reg:64
# Turn off the Application Compatibility Inventory Collector (set by Rohan, WPD.app, Debotnet, DWS, PrivateWin10, DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f
# Turn off the Application Compatibility Inventory Collector (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f /reg:32

# Turn off Xbox Game Bar and Game DVR recording (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f /reg:32
# Turn off Xbox Game Bar and Game DVR recording (set by DisableWinTracking)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f
# Disable Game Bar features (set by Debotnet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowgameDVR" /t REG_SZ /d "0" /f

# OneDrive file sync, under Microsoft One Drive and Uninstall OneDrive (set by Ashampoo AntiSpy)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "0" /f /reg:64
# OneDrive file sync, under Microsoft One Drive and Uninstall OneDrive (set by DisableWinTracking)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 0 here, which leaves OneDrive file sync allowed, and 1 when it reverts, the wrong way round
# Prevent OneDrive from being used for file storage (set by Rohan, WPD.app, Chemo, PrivateWin10, DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Prevent OneDrive from being used for file storage (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f /reg:64

# Turn off Cortana and the data Microsoft collects through it for suggestions, reminders and alerts (set by Rohan, WPD.app, Debotnet, DWS, PrivateWin10, DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# Turn off Cortana and the data Microsoft collects through it for suggestions, reminders and alerts (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f /reg:32
# Cortana (set by Ashampoo AntiSpy)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "1" /f /reg:64

# No more forced updates (set by Debotnet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "0" /f
# Turn off automatic Windows updates (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f /reg:64
# Turn off automatic Windows updates (set by PrivateWin10, DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f

# Disable Windows Media DRM Internet Access (set by Debotnet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "0" /f
# Block Internet access for Windows Media DRM, stopping its online data collection (set by Rohan, DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "1" /f
# Block Internet access for Windows Media DRM, stopping its online data collection (set by W10Privacy.de)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "1" /f /reg:32

# Microsoft OneDrive (set by Ashampoo AntiSpy)
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Storage\EnabledDenyGP" /v "DenyAllGPState" /t REG_DWORD /d "0" /f /reg:64
# Disable OneDrive (set by DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Storage\EnabledDenyGP" /v "DenyAllGPState" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DenyAllGPState 1 is the policy state that denies access to all removable storage, which Disable OneDrive does not say it does

# Services (set by DisableWinTracking)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "3" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 3 (start by hand) here when it turns the service off and 4 (disabled) when it reverts, the wrong way round
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
# Turn off Connected User Experiences and Telemetry, the DiagTrack service (set by Rohan, W10Privacy.de, WPD.app, Chemo, Debotnet, DWS, DisableWinTracking, Windows 10 Dominator, PrivateWin10, DoNotSpy11)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
# Turn off Connected User Experiences and Telemetry, the DiagTrack service (set by Debotnet)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f

# Services (set by DisableWinTracking)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushsvc" /v "Start" /t REG_DWORD /d "3" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 3 (start by hand) here when it turns the service off and 4 (disabled) when it reverts, the wrong way round
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
# Turn off the dmwappushsvc telemetry service (set by Debotnet)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\dmwappushsvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the dmwappushsvc telemetry service (set by Debotnet, DisableWinTracking)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushsvc" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists to turn off
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line

# Trim background services (set by Chemo)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "3" /f
# Turn off the Downloaded Maps Manager (MapsBroker) (set by W10Privacy.de, DWS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f

# Removing Telemetry (Advanced) (set by Debotnet)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wlidsvc" /v "Start" /t REG_DWORD /d "3" /f
# Turn off the Microsoft Account Sign-in Assistant service (wlidsvc) (set by W10Privacy.de, PrivateWin10)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wlidsvc" /v "Start" /t REG_DWORD /d "4" /f
