chcp 65001 >nul
# Remove the following Metro apps:
reg delete "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f /reg:32
# Remove the following Metro apps:
reg delete "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f /reg:32
# Don't let anyone to use AdvertisingID
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /f /reg:64
# Delete "Tracking", "WAP Push" Services and Keylogger
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagtrack" /f /reg:32
# Delete "Tracking", "WAP Push" Services and Keylogger
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /f /reg:32

# Don't let websites to access my language list
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f /reg:64
# Disable speech, inking and typing knowing
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f /reg:64
# Disable speech, inking and typing knowing
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f /reg:64
# Disable speech, inking and typing knowing
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f /reg:64
# Disable speech, inking and typing knowing
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f /reg:64
# Don't let anyone to use AdvertisingID
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Disable web search in the search box
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f /reg:64
# Delete "Tracking", "WAP Push" Services and Keylogger
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:64
# Delete "Tracking", "WAP Push" Services and Keylogger
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:64
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program opens this key inside the key it opened just before it, not at the root of the hive, so Windows never reads the value written here
# Delete "Tracking", "WAP Push" Services and Keylogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f /reg:64
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program opens this key inside the key it opened just before it, not at the root of the hive, so Windows never reads the value written here
# Delete "Tracking", "WAP Push" Services and Keylogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagtrack" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Delete "Tracking", "WAP Push" Services and Keylogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f /reg:32
