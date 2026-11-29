chcp 65001 >nul
# Clear DiagTrack log; Services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /f
# Clear DiagTrack log
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /f
# Services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushsvc" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists

# Uninstall OneDrive
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 1 here, which keeps OneDrive in the File Explorer sidebar, though Uninstall OneDrive says it removes it from Explorer
# Uninstall OneDrive
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 1 here, which keeps OneDrive in the File Explorer sidebar, though Uninstall OneDrive says it removes it from Explorer
# Disable Xbox DVR
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "0" /f
# WifiSense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features" /v "WiFiSenseCredShared" /t REG_DWORD /d "0" /f
# WifiSense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features" /v "WiFiSenseOpen" /t REG_DWORD /d "0" /f
# Windows Defender collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking greys out Windows Defender collection and leaves it out of -silent, so the program never writes this line
# Windows Defender collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking greys out Windows Defender collection and leaves it out of -silent, so the program never writes this line
# Windows Defender collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking greys out Windows Defender collection and leaves it out of -silent, so the program never writes this line
# Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Disable Xbox DVR
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f
# Uninstall OneDrive
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 0 here, which leaves OneDrive file sync allowed, and 1 when it reverts, the wrong way round
# Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
# Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "3" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 3 (start by hand) here when it turns the service off and 4 (disabled) when it reverts, the wrong way round
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
# Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushsvc" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
# Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushsvc" /v "Start" /t REG_DWORD /d "3" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 3 (start by hand) here when it turns the service off and 4 (disabled) when it reverts, the wrong way round
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
