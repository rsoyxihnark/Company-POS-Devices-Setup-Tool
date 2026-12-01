chcp 65001 >nul
# uninstall onedrive
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f
# uninstall onedrive
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# uninstall onedrive
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f
# uninstall onedrive
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# prevent sites to access language list
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# do not show feedback notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /f
# do not show feedback notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# do not show feedback notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable location sensor
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /f
# disable location sensor
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# turn off advertising id
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\windows\CurrentVersion" /v "AdvertisingInfo" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads Enabled from the AdvertisingInfo key under this one, not a value named AdvertisingInfo in this key
# turn off smartscreen filter
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost\EnableWebcontentEvaluation" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads EnableWebContentEvaluation as a value in the AppHost key, not as a key of its own holding Enabled
# turn off smartscreen filter
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost\EnableWebContentEvaluation" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads EnableWebContentEvaluation as a value in the AppHost key, not as a key of its own holding Enabled
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "BackupPolicy" /t REG_DWORD /d "60" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "DeviceMetadataUploaded" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "PriorLogons" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\AppSync" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\DesktopTheme" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\PackageState" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\StartLayout" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable sync of settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# turn off wi-fi sense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# turn off wi-fi sense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features" /v "WiFiSenseCredShared" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# turn off wi-fi sense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features" /v "WiFiSenseOpen" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# set telemetry level to security
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# do not report infection information
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MRT" /f
# do not report infection information
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable defender antimalware service; do not submit defender samples
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Spynet" /f
# disable defender antimalware service
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: SpyNetReporting 0 turns off Microsoft MAPS reporting, not the Defender antimalware service
# do not submit defender samples
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# turn off onedrive file sync; uninstall onedrive
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /f
# turn off onedrive file sync; uninstall onedrive
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HomeGroupListener" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HomeGroupProvider" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NetTcpPortSharing" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteAccess" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteRegistry" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SharedAccess" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TrkWks" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WMPNetworkSvc" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wscsvc" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /v "Start" /t REG_DWORD /d "4" /f
# disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /v "Start" /t REG_DWORD /d "4" /f
