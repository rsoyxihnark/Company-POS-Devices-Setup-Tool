chcp 65001 >nul
# Every value below is one the programs disagree on, so this file stops here until each one is settled by hand
exit /b 1

# optimize-user-interface (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Accessibility\Keyboard Response" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Accessibility\Keyboard Response" /v "Flags" /t REG_SZ /d "122" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# Sticky Keys (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Accessibility\StickyKeys" /v "Flags" /t REG_DWORD /d "506" /f
# Turn off the Sticky Keys shortcut (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Accessibility\StickyKeys" /v "Flags" /t REG_SZ /d "506" /f
# Turn off the Sticky Keys shortcut (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Accessibility\StickyKeys" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Accessibility\StickyKeys" /v "Flags" /t REG_SZ /d "506" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# optimize-user-interface (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Accessibility\ToggleKeys" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Accessibility\ToggleKeys" /v "Flags" /t REG_SZ /d "58" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# Automatically close not responding applications during the shutdown (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "AutoEndTasks" /t REG_DWORD /d "1" /f /reg:32
# lower-ram-usage (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "AutoEndTasks" /t REG_SZ /d "1" /f

# lower-ram-usage (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "LowLevelHooksTimeout" /t REG_DWORD /d "4096" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: dword:00001000 is hexadecimal, so this sets 4096 milliseconds rather than the 1000 this tweak usually sets

# lower-ram-usage (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "MenuShowDelay" /t REG_SZ /d "0" /f
# Reduce Menu Show Delay (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "MenuShowDelay" /t REG_SZ /d "10" /f
# Visual Effects - Set to Best Performance (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "MenuShowDelay" /t REG_SZ /d "200" /f

# Lock after 15 minutes away (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "ScreenSaveActive" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it

# Lock after 15 minutes away (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "ScreenSaverIsSecure" /t REG_SZ /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it

# Lock after 15 minutes away (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "ScreenSaveTimeOut" /t REG_SZ /d "900" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it

# Lock after 15 minutes away (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "SCRNSAVE.EXE" /t REG_SZ /d "%SystemRoot%\system32\scrnsave.scr" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo works this path out from the Windows system folder as it runs, so the SystemRoot variable stands in for it here

# Visual Effects - Set to Best Performance (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "UserPreferencesMask" /t REG_BINARY /d "9012038010000000" /f
# optimize-user-interface (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Desktop" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "UserPreferencesMask" /t REG_BINARY /d "9e1e068012000000" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_BINARY when the value does not exist yet

# lower-ram-usage (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "WaitToKillServiceTimeout" /t REG_DWORD /d "8192" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads WaitToKillServiceTimeout as a string from HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control, not from this key, and dword:00002000 is 8192

# Turn off window and taskbar animations (set by 3 clients)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "MinAnimate" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it

# Use year-month-day dates (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "sShortDate" /t REG_SZ /d "yyyy-MM-dd" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it

# Use a 24-hour clock (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "sShortTime" /t REG_SZ /d "HH:mm" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it

# Use a 24-hour clock (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "sTimeFormat" /t REG_SZ /d "HH:mm:ss" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it

# Stop websites from reading your language list (set by 2 clients)
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f /reg:32
# Stop websites from reading your language list (set by 6 clients)
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
# Stop websites from reading your language list (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f /reg:64
# Stop websites from reading your language list (set by 2 clients)
reg query "HKEY_CURRENT_USER\Control Panel\International\User Profile" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# optimize-user-interface (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Mouse" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseSensitivity" /t REG_SZ /d "10" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# Turn off mouse acceleration (Enhance pointer precision) (set by 2 clients)
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it
# Turn off mouse acceleration (Enhance pointer precision) (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Mouse" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Mouse Acceleration (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "1" /f

# Turn off mouse acceleration (Enhance pointer precision) (set by 2 clients)
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it
# Turn off mouse acceleration (Enhance pointer precision) (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Mouse" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Mouse Acceleration (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "6" /f

# Turn off mouse acceleration (Enhance pointer precision) (set by 2 clients)
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Chemo sets this through a Windows call, not the registry, so this key, value name and REG_SZ are where Windows keeps it
# Turn off mouse acceleration (Enhance pointer precision) (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Mouse" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Mouse Acceleration (set by 1 client)
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "10" /f

# optimize-user-interface (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Mouse" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "SmoothMouseXCurve" /t REG_BINARY /d "0000000000000000c0cc0c0000000000809919000000000040662600000000000033330000000000" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_BINARY when the value does not exist yet

# optimize-user-interface (set by 1 client)
reg query "HKEY_CURRENT_USER\Control Panel\Mouse" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "SmoothMouseYCurve" /t REG_BINARY /d "0000000000000000000038000000000000007000000000000000a800000000000000e00000000000" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_BINARY when the value does not exist yet

# fix-privacy-settings (set by 1 client)
reg query "HKEY_CURRENT_USER\Printers\Defaults" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Printers\Defaults" /v "NetID" /t REG_SZ /d "{00000000-0000-0000-0000-000000000000}" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings (set by 1 client)
reg add "HKEY_CURRENT_USER\Printers\Defaults" /v "NetID" /t REG_SZ /d "{00000000-0000-0000-0000-000000000000}" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# Turn off page prediction in Microsoft Edge (Legacy) (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\FlipAhead" /v "FPEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off page prediction in Microsoft Edge (Legacy) (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\FlipAhead" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\FlipAhead" /v "FPEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# "Do Not Track" in Microsoft edge (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "0" /f /reg:64
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 0 turns Do Not Track off in Microsoft Edge, so websites are never asked to stop tracking
# Send Do Not Track requests from Microsoft Edge (Legacy) (set by 3 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Send Do Not Track requests from Microsoft Edge (Legacy) (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off SmartScreen in Microsoft Edge (Legacy) (set by 4 clients)
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off SmartScreen in Microsoft Edge (Legacy) (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# fix-privacy-settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\User\Default\SearchScopes" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\User\Default\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\User\Default\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Stop sending Microsoft info about how you write (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Stop sending Microsoft info about how you write (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Stop sending Microsoft info about how you write (set by 7 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Stop sending Microsoft info about how you write (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Stop sending Microsoft info about how you write (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# CORTANA; Enable Cortana (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Restrict what Cortana and telemetry collect from your input (set by 9 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Restrict what Cortana and telemetry collect from your input (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f /reg:64
# Restrict what Cortana and telemetry collect from your input (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# CORTANA; Enable Cortana (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Restrict what Cortana and telemetry collect from your input (set by 8 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Restrict what Cortana and telemetry collect from your input (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f /reg:32
# Restrict what Cortana and telemetry collect from your input (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f /reg:64
# Restrict what Cortana and telemetry collect from your input (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off text and handwriting data collection (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f /reg:32
# Turn off text and handwriting data collection (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f /reg:64
# Turn off text and handwriting data collection (set by 8 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off text and handwriting data collection (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# CORTANA; Enable Cortana (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Opt out of the Windows privacy policy consent (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f /reg:32
# Opt out of the Windows privacy policy consent (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f /reg:64
# Opt out of the Windows privacy policy consent (set by 7 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Opt out of the Windows privacy policy consent (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Opt out of the Windows privacy policy consent (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# CORTANA; Enable Cortana (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off the Windows feedback period (set by 5 clients)
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /f
# Stop Windows feedback requests (SIUF) (set by 5 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Stop Windows feedback requests (SIUF) (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f /reg:32
# Revert Changes; REVERT REGISTRY CHANGES (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# fix-privacy-settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Disable app access to your location (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_SZ /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: O&O ShutUp10 writes 0 here as text (REG_SZ), though Windows reads SensorPermissionState as a number (REG_DWORD)

# Turn off the advertising ID (set by 10 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off the advertising ID (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off the advertising ID (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Turn off the advertising ID (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off the advertising ID (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off the SmartScreen filter for web content that Store apps use (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:32
# Turn off the SmartScreen filter for web content that Store apps use (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:64
# Turn off the SmartScreen filter for web content that Store apps use (set by 6 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Turn off the SmartScreen filter for web content that Store apps use (set by 2 clients)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# fix-privacy-settings (set by 2 clients)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Disabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Stop Windows from delivering suggested content and apps (set by 6 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Stop Windows from delivering suggested content and apps (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f /reg:32
# Stop Windows from delivering suggested content and apps (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# remove-default-apps (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "FeatureManagementEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "FeatureManagementEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off apps that the PC maker preinstalls (set by 6 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off apps that the PC maker preinstalls (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off preinstalled app suggestions (set by 6 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off preinstalled app suggestions (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Keep preinstalled app suggestions turned off for good (set by 4 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Keep preinstalled app suggestions turned off for good (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Stop recommended apps from installing automatically (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop recommended apps from installing automatically (set by 8 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Stop recommended apps from installing automatically (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Stop recommended apps from installing automatically (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# remove-default-apps (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314559Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314559Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off tips and suggestions on the lock screen (set by 6 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off tips and suggestions on the lock screen (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off tips and suggestions on the lock screen (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off app suggestions in the Start menu (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off app suggestions in the Start menu (set by 5 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off app suggestions in the Start menu (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off tips and hints when using Windows (set by 5 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off tips and hints when using Windows (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off tips and hints when using Windows (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# Turn off tips and hints when using Windows (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off ads and suggested content in the Settings app (set by 8 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off ads and suggested content in the Settings app (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off ads and suggested content in the Settings app (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# remove-default-apps (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContentEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContentEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off app suggestions in the Start menu (set by 6 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off app suggestions in the Start menu (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off app suggestions in the Start menu (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Turn off app suggestions in the Start menu (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# Revert Changes; REVERT REGISTRY CHANGES (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Stop sharing updates and apps with other computers (Delivery Optimization) (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "0" /f /reg:64
# Stop sharing updates and apps with other computers (Delivery Optimization) (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "0" /f
# Stop sharing updates and apps with other computers (Delivery Optimization) (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "0" /f
# Windows Update Bandwidth Sharing (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "3" /f

# fix-privacy-settings (set by 2 clients)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_" ^| findstr /v /i /l /e /c:"\LooselyCoupled"') do reg add "%%K" /v "InitialAppValue" /t REG_SZ /d "Unspecified" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# fix-privacy-settings (set by 2 clients)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_" ^| findstr /v /i /l /e /c:"\LooselyCoupled"') do reg add "%%K" /v "Type" /t REG_SZ /d "InterfaceClass" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# fix-privacy-settings (set by 2 clients)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_" ^| findstr /v /i /l /e /c:"\LooselyCoupled"') do reg add "%%K" /v "Value" /t REG_SZ /d "Deny" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# fix-privacy-settings (set by 2 clients)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "InitialAppValue" /t REG_SZ /d "Unspecified" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# fix-privacy-settings (set by 2 clients)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Type" /t REG_SZ /d "LooselyCoupled" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# Turn off sharing and syncing with wireless devices (set by 4 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "value" /t REG_SZ /d "Deny" /f
# Turn off sharing and syncing with wireless devices (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Turn off sharing and syncing with wireless devices (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" /t REG_SZ /d "Deny" /f
# Turn off sharing and syncing with wireless devices (set by 2 clients)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" /t REG_SZ /d "Deny" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# Location for this device (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Allow" /f /reg:32
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Allow lets every app use the location, while this program writes Deny for the other app permissions
# Stop Windows apps from accessing location (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing location (set by 4 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing location (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f

# optimize-user-interface (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DisallowShaking" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Show hidden files and folders (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d "1" /f /reg:32
# Show hidden files and folders (set by 3 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d "1" /f
# Show hidden files and folders (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Show empty drives in File Explorer (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideDrivesWithNoMedia" /t REG_DWORD /d "0" /f
# Show empty drives in File Explorer (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideDrivesWithNoMedia" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Show file extensions (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f /reg:32
# Show file extensions (set by 3 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f
# Show file extensions (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Open File Explorer in This PC (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f /reg:32
# Open File Explorer in This PC (set by 3 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f
# Open File Explorer in This PC (set by 2 clients)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off sync provider notifications (ads) in File Explorer (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f /reg:32
# Turn off sync provider notifications (ads) in File Explorer (set by 5 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f
# Turn off sync provider notifications (ads) in File Explorer (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Hide the Task View button on the taskbar (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowTaskViewButton" /t REG_DWORD /d "0" /f /reg:32
# Hide the Task View button on the taskbar (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowTaskViewButton" /t REG_DWORD /d "0" /f
# Taskbar Task View Icon (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowTaskViewButton" /t REG_DWORD /d "1" /f

# Align taskbar icons to the left (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarAl" /t REG_DWORD /d "0" /f
# Taskbar Centered Icons (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarAl" /t REG_DWORD /d "1" /f

# Hide the People icon on the taskbar (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f /reg:32
# Hide the People icon on the taskbar (set by 3 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Hide the People icon on the taskbar (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off Xbox Game Bar and Game DVR recording (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Xbox Game Bar and Game DVR recording (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "0" /f
# Disable Game Bar features (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_SZ /d "0" /f

# Let the Mixed Reality Portal be removed in Settings (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" /v "FirstRunSucceeded" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Let the Mixed Reality Portal be removed in Settings (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" /v "FirstRunSucceeded" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES (set by 1 client)
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" /v "FirstRunSucceeded" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off web results in search (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f
# Disable search's access to location (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 1 lets Windows search use the location, though Disable search's access to location means to block it

# Turn off Bing web results in Windows search (set by 9 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Bing web results in Windows search (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Bing web results in Windows search (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Start Menu Bing Search (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "1" /f

# Hide the search box on the taskbar (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d "0" /f /reg:32
# Hide the search box on the taskbar (set by 4 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d "0" /f
# Show only the search icon on the taskbar (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d "1" /f

# Turn off search history on this device (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDeviceSearchHistoryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off search history on this device (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDeviceSearchHistoryEnabled" /t REG_DWORD /d "0" /f
# Disable local search history (breaks recent suggestions) (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDeviceSearchHistoryEnabled" /t REG_DWORD /d "1" /f

# Turn off search highlights in the taskbar search box (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDynamicSearchBoxEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off search highlights in the taskbar search box (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDynamicSearchBoxEnabled" /t REG_DWORD /d "0" /f
# Disable Windows search highlights (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDynamicSearchBoxEnabled" /t REG_DWORD /d "1" /f

# fix-privacy-settings (set by 2 clients)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "BackupPolicy" /t REG_DWORD /d "60" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# fix-privacy-settings (set by 2 clients)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "DeviceMetadataUploaded" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# fix-privacy-settings (set by 2 clients)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "PriorLogons" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off syncing of accessibility settings (set by 3 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off syncing of accessibility settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# fix-privacy-settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\AppSync" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\AppSync" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\AppSync" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off syncing of browser settings (set by 3 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off syncing of browser settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off syncing of credentials (set by 4 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off syncing of credentials (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# fix-privacy-settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\DesktopTheme" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\DesktopTheme" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\DesktopTheme" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off syncing of language preferences (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Turn off syncing of language preferences (set by 4 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off syncing of language preferences (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# fix-privacy-settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\PackageState" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\PackageState" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\PackageState" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off syncing of personalization settings (set by 3 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off syncing of personalization settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# fix-privacy-settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\StartLayout" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\StartLayout" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\StartLayout" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off syncing of other Windows settings (set by 3 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off syncing of other Windows settings (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Use the dark theme for apps (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f /reg:32
# Use the dark theme for apps (set by 4 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f
# Use the dark theme for apps (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DARK THEME (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off CCleaner data collection (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "CheckTrialOffer" /t REG_DWORD /d "0" /f
# Telemetry of third-party apps (Template) (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "CheckTrialOffer" /t REG_SZ /d "0" /f

# Turn off CCleaner data collection (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "HelpImproveCCleaner" /t REG_DWORD /d "0" /f
# Stop CCleaner from sending anonymous usage data (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "HelpImproveCCleaner" /t REG_SZ /d "0" /f

# Turn off CCleaner data collection (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "Monitoring" /t REG_DWORD /d "0" /f
# Stop CCleaner from sending anonymous usage data (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "Monitoring" /t REG_SZ /d "0" /f

# Turn off CCleaner data collection (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "SystemMonitoring" /t REG_DWORD /d "0" /f
# Stop CCleaner from sending anonymous usage data (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "SystemMonitoring" /t REG_SZ /d "0" /f

# Disable CCleaner data collection (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "UpdateAuto" /t REG_DWORD /d "0" /f
# Stop CCleaner from sending anonymous usage data (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "UpdateAuto" /t REG_SZ /d "0" /f

# Disable CCleaner data collection (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "UpdateCheck" /t REG_DWORD /d "0" /f
# Stop CCleaner from sending anonymous usage data (set by 2 clients)
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "UpdateCheck" /t REG_SZ /d "0" /f

# Disable Opt-in Wizard on First Run (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Office\16.0\Common\General" /v "shownfirstrunoptin" /t REG_DWORD /d "0" /f
# shownfirstrunoptin (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Common\General" /v "shownfirstrunoptin" /t REG_DWORD /d "1" /f

# Revert Changes; REVERT REGISTRY CHANGES (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoTileApplicationNotification" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off live tile push notifications (set by 3 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoTileApplicationNotification" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off Windows telemetry by user policy (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Turn off Windows telemetry by user policy (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Reduce Diagnostic Data (set by 1 client)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f

# Disable Windows Update Sharing (set by 1 client)
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization\Config" /v "DODownloadMode" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads the Delivery Optimization policy from HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization, so this key has no effect

# Telemetry of third-party apps (Template) (set by 1 client)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\WindowsMediaPlayer" /v "PreventRadioPresetsRetrieval" /t REG_DWORD /d "0" /f
# Stop Windows Media Player from retrieving media information online (set by 2 clients)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventRadioPresetsRetrieval" /t REG_DWORD /d "1" /f

# lower-ram-usage (set by 1 client)
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_DXGIHonorFSEWindowsCompatible" /t REG_DWORD /d "0" /f
# Honour Fullscreen Exclusive Mode (set by 1 client)
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_DXGIHonorFSEWindowsCompatible" /t REG_DWORD /d "1" /f

# lower-ram-usage (set by 1 client)
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_HonorUserFSEBehaviorMode" /t REG_DWORD /d "0" /f
# Honour Fullscreen Exclusive Mode (set by 1 client)
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_HonorUserFSEBehaviorMode" /t REG_DWORD /d "1" /f

# Let Microsoft Edge open PDF files again (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 1 client)
reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" /t REG_SZ /d "" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 2 clients)
reg query "HKEY_CLASSES_ROOT\.pdf" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Let Microsoft Edge open PDF files again (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 1 client)
reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 2 clients)
reg query "HKEY_CLASSES_ROOT\.pdf" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Let Microsoft Edge open PDF files again (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 1 client)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" /t REG_SZ /d "" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 2 clients)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Let Microsoft Edge open PDF files again (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 1 client)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 2 clients)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Let Microsoft Edge open PDF files again (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 1 client)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" /t REG_SZ /d "" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 2 clients)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Let Microsoft Edge open PDF files again (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 1 client)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 2 clients)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Let Microsoft Edge open PDF files again (set by 2 clients)
reg query "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /ve /t REG_SZ /d "AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 1 client)
reg add "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /ve /t REG_SZ /d "AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /f
# Stop Microsoft Edge from taking over as the default PDF viewer (set by 2 clients)
reg query "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /ve /t REG_SZ /d "AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove OneDrive from the File Explorer navigation pane (set by 5 clients)
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Remove OneDrive from the File Explorer navigation pane (set by 4 clients)
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Uninstall OneDrive (set by 1 client)
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 1 here, which keeps OneDrive in the File Explorer sidebar, though Uninstall OneDrive says it removes it from Explorer
# Uninstall OneDrive (set by 1 client)
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 1 here, which keeps OneDrive in the File Explorer sidebar, though Uninstall OneDrive says it removes it from Explorer

# Turn off Windows Defender (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{09A47860-11B0-4DA5-AFA5-26D86198A780}\InprocServer32" /ve /t REG_SZ /d "" /f
# Turn off Windows Defender (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{09A47860-11B0-4DA5-AFA5-26D86198A780}\InprocServer32" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{09A47860-11B0-4DA5-AFA5-26D86198A780}\InprocServer32" /ve /t REG_SZ /d "" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\46928bounde.EclipseManager_2.2.4.51_neutral__a5h4egax66k6y" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.MicrosoftOfficeHub_17.7909.7600.0_x64__8wekyb3d8bbwe" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.PPIProjection_10.0.15063.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.XboxGameCallableUI_1000.15063.0.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.XboxGameCallableUI_1000.16299.15.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.File\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\46928bounde.EclipseManager_2.2.4.51_neutral__a5h4egax66k6y" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\Microsoft.PPIProjection_10.0.15063.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\Microsoft.XboxGameCallableUI_1000.15063.0.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\Microsoft.XboxGameCallableUI_1000.16299.15.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.PreInstalledConfigTask\PackageId\Microsoft.MicrosoftOfficeHub_17.7909.7600.0_x64__8wekyb3d8bbwe" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\Microsoft.PPIProjection_10.0.15063.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\Microsoft.XboxGameCallableUI_1000.15063.0.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\Microsoft.XboxGameCallableUI_1000.16299.15.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Remove leftover registry keys of preinstalled apps (set by 2 clients)
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.ShareTarget\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here

# Stop Windows from connecting to Wi-Fi Sense hotspots on its own (set by 3 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "value" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off Wi-Fi Sense hotspot sharing (set by 4 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "value" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off Wi-Fi Sense, so Windows does not connect to suggested, shared or paid hotspots on its own (set by 8 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Wi-Fi Sense, so Windows does not connect to suggested, shared or paid hotspots on its own (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f /reg:64
# Turn off Wi-Fi Sense, so Windows does not connect to suggested, shared or paid hotspots on its own (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off Windows Defender reporting to Microsoft Active Protection Service (SpyNet) (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking greys out Windows Defender collection and leaves it out of -silent, so the program never writes this line
# Turn off Windows Defender reporting to Microsoft Active Protection Service (SpyNet) (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the script never takes ownership of this key before writing to it

# Stop Windows Defender from sending file samples to Microsoft (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking greys out Windows Defender collection and leaves it out of -silent, so the program never writes this line
# Stop Windows Defender from sending file samples to Microsoft (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the script never takes ownership of this key before writing to it
# Disable Defender Antivirus automatic file submission to Microsoft (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f

# Disable Compatibility Telemetry (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe" /v "Debugger" /t REG_SZ /d "%%windir%%\System32\taskkill.exe" /f
# Disable telemetry collector and sender process (`CompatTelRunner.exe`) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable telemetry (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe" /v "Debugger" /t REG_SZ /d "%SystemRoot%\System32\rundll32.exe" /f /reg:32
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Win10BloatRemover works this path out from the Windows folder as it runs, so the SystemRoot variable stands in for it here
# Disable Compatibility Telemetry; Removing Telemetry (Advanced) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe" /v "Debugger" /t REG_SZ /d "%windir%\System32\taskkill.exe" /f

# Disable device and configuration data collection tool (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\DeviceCensus.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable telemetry (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\DeviceCensus.exe" /v "Debugger" /t REG_SZ /d "%SystemRoot%\System32\rundll32.exe" /f /reg:32
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: Win10BloatRemover works this path out from the Windows folder as it runs, so the SystemRoot variable stands in for it here
# Removing Telemetry (Advanced) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\DeviceCensus.exe" /v "Debugger" /t REG_SZ /d "%windir%\System32\taskkill.exe" /f

# Telemetry of third-party apps (Template) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\software_reporter_tool.exe" /v "Debugger" /t REG_SZ /d "%%windir%%\System32\taskkill.exe" /f
# Disable outdated Chrome Software Reporter Tool (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\software_reporter_tool.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Block Google Chrome Software Reporter Tool (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\software_reporter_tool.exe" /v "Debugger" /t REG_SZ /d "%windir%\System32\taskkill.exe" /f

# optimize-user-interface (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\MTCUVC" /v "EnableMtcUvc" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off network throttling for multimedia (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "NetworkThrottlingIndex" /t REG_DWORD /d "4294967295" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: regedit reads at most eight hex digits after dword:, and this line gives nine or more (dword:0ffffffff)

# lower-ram-usage (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d "0" /f
# Optimize Multimedia CPU Priority (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d "10" /f

# Turn off location tracking (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f /reg:32
# Turn off location tracking (set by 7 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off the advertising ID (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off the advertising ID (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off the advertising ID (set by 4 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off the advertising ID (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Windows Device Location (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_DWORD /d "0" /f
# Stop Windows apps from accessing location (set by 5 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing location (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f /reg:64

# Apply Recommended; Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /f
# Stop sharing updates and apps with other computers (Delivery Optimization) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f /reg:64
# Stop sharing updates and apps with other computers (Delivery Optimization) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f /reg:64
# Stop sharing updates and apps with other computers (Delivery Optimization) (set by 7 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking greys out Windows Defender collection and leaves it out of -silent, so the program never writes this line
# Share updates and apps only with computers on the local network (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f
# Share updates and apps only with computers on the local network (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f /reg:64
# Bypass Delivery Optimization completely (disables the other two distribution options) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "100" /f /reg:64

# Remove the 3D Objects folder from This PC in File Explorer (set by 3 clients)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f
# Remove the 3D Objects folder from This PC in File Explorer (set by 2 clients)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f
# REVERT REGISTRY CHANGES (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" >nul 2>&1 || reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f
# REVERT REGISTRY CHANGES (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" >nul 2>&1 || reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f

# Turn off Windows telemetry (set by 9 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows telemetry (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Turn off Windows telemetry (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows telemetry (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows telemetry (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Policies\DataCollection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Set Windows telemetry to the Basic level (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Restore Defaults (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "SettingsPageVisibility" 2>nul | findstr /i /e /c:"REG_SZ    hide:windowsupdate" >nul && reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "SettingsPageVisibility" /f
# Windows AI - Disable And Remove (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "SettingsPageVisibility" /t REG_SZ /d "hide:aicomponents" /f
# Hide Settings Home Page (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "SettingsPageVisibility" /t REG_SZ /d "hide:home" /f

# Disable updates for other Microsoft products on Windows Update (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Services\7971f918-a847-4430-9279-4a52d1efe18d" /v "RegisteredWithAU" /f /reg:64
# Disable Windows Updates for other products (e.g. Microsoft Office) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Services\7971f918-a847-4430-9279-4a52d1efe18d" /v "RegisteredWithAU" /t REG_DWORD /d "0" /f

# Telemetry of third-party apps (Template) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)GetIpmForTrial" /t REG_SZ /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: PowerShell reads (Cfg) here as a command, so the program's script fails on this line instead of writing the value

# Telemetry of third-party apps (Template) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdater" /t REG_SZ /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: PowerShell reads (Cfg) here as a command, so the program's script fails on this line instead of writing the value

# Telemetry of third-party apps (Template) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdaterIpm" /t REG_SZ /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: PowerShell reads (Cfg) here as a command, so the program's script fails on this line instead of writing the value

# Mozilla Firefox: Telemetry (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Firefox\LockPref" /v "toolkit.telemetry.enabled" /t REG_SZ /d "false" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Firefox reads its policies from SOFTWARE\Policies\Mozilla\Firefox, never from SOFTWARE\Policies\Firefox\LockPref, so this value does nothing

# Disable Chrome system cleanup scans (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "ChromeCleanupEnabled" /t REG_DWORD /d "0" /f
# Turn off the Google Chrome Cleanup tool (Software Reporter Tool) (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "ChromeCleanupEnabled" /t REG_SZ /d "0" /f

# Disable sharing scanned software data with Google (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "ChromeCleanupReportingEnabled" /t REG_DWORD /d "0" /f
# Turn off the Google Chrome Cleanup tool (Software Reporter Tool) (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "ChromeCleanupReportingEnabled" /t REG_SZ /d "0" /f

# Google Chrome: Default Browser Check (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Rohan rule set gives a yes or no here without a registry type, so REG_DWORD 1 or 0 is not the rule set's own choice

# Turn off Google Chrome metrics reporting (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Telemetry of third-party apps (Template) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_SZ /d "0" /f

# LibreOffice Telemetry (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\LibreOffice\org.openoffice.Office.Common\Misc\CollectUsageInformation" /v "Value" /t REG_SZ /d "false" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Rohan rule set gives no registry type for this LibreOffice value, so REG_SZ is not the rule set's own choice

# Disable Edge remote background images on new tab page (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageAllowedBackgroundTypes" /t REG_DWORD /d "1" /f
# Disable All Background Types for the New Tab Page Layout (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageAllowedBackgroundTypes" /t REG_DWORD /d "3" /f

# Disable Edge top sites and sponsored links on new tab page (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageHideDefaultTopSites" /t REG_DWORD /d "0" /f
# Hide default top sites on the Microsoft Edge new tab page (set by 3 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageHideDefaultTopSites" /t REG_DWORD /d "1" /f

# Disable synchronization of data with Microsoft synchronization services (system-wide) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off data sync in Microsoft Edge (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "1" /f

# Turn off the Windows Customer Experience Improvement Program (CEIP) (set by 6 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Turn off the Windows Customer Experience Improvement Program (CEIP) (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f /reg:32
# Turn off the Windows Customer Experience Improvement Program (CEIP) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f /reg:64
# Windows Customer Experience Improvement Program (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_SZ /d "0" /f

# Turn off Windows Defender Antivirus (set by 7 clients)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# Turn off Windows Defender Antivirus (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows Defender Antivirus (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f /reg:32
# Turn off Windows Defender Antivirus (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Stop Windows Defender from taking action on threats by itself (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "DisableRoutinelyTakingAction" /t REG_DWORD /d "1" /f
# Stop Windows Defender from taking action on threats by itself (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" /v "DisableRoutinelyTakingAction" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Stop Windows Defender from taking action on threats by itself (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" /v "DisableRoutinelyTakingAction" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off Windows Defender real-time monitoring (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d "1" /f
# Turn off Windows Defender real-time monitoring (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows Defender real-time monitoring (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender\Real-Time Protection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn on Windows Defender Network Protection against dangerous websites (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Network Protection" /v "EnableNetworkProtection" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 1 turns Network Protection on, so users and apps are still kept from dangerous websites, while 0 would turn it off

# Turn off application telemetry (Application Impact Telemetry) (set by 8 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f
# Turn off application telemetry (Application Impact Telemetry) (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f /reg:32
# Microsoft Application Telemetry (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "1" /f /reg:64

# Microsoft Inventory Service (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "0" /f /reg:64
# Turn off the Application Compatibility Inventory Collector (set by 9 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f
# Turn off the Application Compatibility Inventory Collector (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f /reg:32

# Revert Changes; REVERT REGISTRY CHANGES (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Microsoft consumer experiences, such as tips and app suggestions (set by 12 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Microsoft consumer experiences, such as tips and app suggestions (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f /reg:32
# Turn off Microsoft consumer experiences, such as tips and app suggestions (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Windows update sharing (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f /reg:64
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads the Delivery Optimization policy from HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization, so this key has no effect

# Turn off Windows telemetry by policy (set by 11 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows telemetry by policy (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Turn off Windows telemetry by policy (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Reduce Diagnostic Data (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f

# Stop sharing updates and apps with other computers (Delivery Optimization) (set by 6 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Stop sharing updates and apps with other computers (Delivery Optimization) (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# Disable Delivery Optimizations (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DODownloadMode" /t REG_SZ /d "100" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: PrivateWin10 writes 100 here as text (REG_SZ), though Delivery Optimization reads DODownloadMode as a number (REG_DWORD)

# Disable Windows Update Sharing (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads the Delivery Optimization policy from HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization, so this key has no effect

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /f
# Stop Windows from downloading device information and apps from the internet (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f /reg:64
# Stop Windows from downloading device information and apps from the internet (set by 5 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "DontPromptForWindowsUpdate" /f
# Apply Recommended (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "DontPromptForWindowsUpdate" /t REG_DWORD /d "1" /f

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "DontSearchWindowsUpdate" /f
# Stop Windows from searching Windows Update for drivers (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f /reg:64
# Stop Windows from searching Windows Update for drivers (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "DriverUpdateWizardWuSearchEnabled" /f
# Turn off the Windows Update search in the driver installation wizard (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DriverSearching" /v "DriverUpdateWizardWuSearchEnabled" /t REG_DWORD /d "0" /f

# Stop Windows from searching the Internet for drivers (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:64
# Stop Windows from searching the Internet for drivers (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Disable Windows Update driver search (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "2" /f

# Turn off Bing search suggestions in the Windows search box (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f /reg:32
# Turn off Bing search suggestions in the Windows search box (set by 3 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Start Menu Recommendations (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideRecommendedSection" /t REG_DWORD /d "0" /f
# Disable Recommended Section (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "HideRecommendedSection" /t REG_DWORD /d "1" /f

# Show Most Used Apps in Start Menu (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ShowOrHideMostUsedApps" /t REG_DWORD /d "1" /f
# Hide recent items in Start (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ShowOrHideMostUsedApps" /t REG_DWORD /d "2" /f

# Turn off Xbox Game Bar and Game DVR recording by policy (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f /reg:32
# Turn off Xbox Game Bar and Game DVR recording by policy (set by 6 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Disable Game Bar features (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowgameDVR" /t REG_SZ /d "0" /f

# OneDrive file sync, under Microsoft One Drive and Uninstall OneDrive (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "0" /f /reg:64
# OneDrive file sync, under Microsoft One Drive and Uninstall OneDrive (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 0 here, which leaves OneDrive file sync allowed, and 1 when it reverts, the wrong way round
# Prevent OneDrive from being used for file storage (set by 7 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Prevent OneDrive from being used for file storage (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f /reg:64
# Prevent OneDrive from being used for file storage (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Prevent OneDrive from being used for file storage (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f /reg:32
# Prevent OneDrive from being used for file storage (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\OneDrive" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Turn off OneDrive by policy (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /v "OneDrive" /t REG_SZ /d "DisableFileSyncNGSC" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program writes a value named OneDrive holding the text DisableFileSyncNGSC, while the policy needs DisableFileSyncNGSC set to 1
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# Turn off OneDrive by policy (set by 1 client)
dir /b "%USERPROFILE%\OneDrive" 2>nul | findstr "^" >nul || (reg query "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" >nul 2>&1 || reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /v "OneDrive" /t REG_SZ /d "DisableFileSyncNGSC" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program writes a value named OneDrive holding the text DisableFileSyncNGSC, while the policy needs DisableFileSyncNGSC set to 1
# Turn off OneDrive by policy (set by 1 client)
dir /b "%USERPROFILE%\OneDrive" 2>nul | findstr "^" >nul || reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /v "OneDrive" /t REG_SZ /d "DisableFileSyncNGSC" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program writes a value named OneDrive holding the text DisableFileSyncNGSC, while the policy needs DisableFileSyncNGSC set to 1

# Turn off the activity feed and Timeline history (set by 8 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f
# Turn off the activity feed and Timeline history (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f /reg:32
# Activity History - Disable (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "1" /f

# Disable Teredo Tunneling (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TCPIP\v6Transition" /v "Teredo_State" /t REG_SZ /d "Disabled" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Disabled turns off Teredo, the tunnel that carries IPv6 traffic over IPv4, which is a network setting rather than a privacy one

# Turn off Cortana and the data Microsoft collects through it for suggestions, reminders and alerts (set by 9 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Cortana and the data Microsoft collects through it for suggestions, reminders and alerts (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f /reg:32
# Turn off Cortana and the data Microsoft collects through it for suggestions, reminders and alerts (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Allow Cortana by policy (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "1" /f /reg:64
# Allow Cortana by policy (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Disable Bing in Windows Search (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads BingSearchEnabled from HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search, not from this policy key

# Turn off web search in Windows search (set by 8 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off web search in Windows search (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f /reg:32

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdates" /f
# Defer Windows feature updates for the longest period (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdates" /t REG_DWORD /d "1" /f

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdatesPeriodInDays" /f
# Defer Windows feature updates for the longest period (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdatesPeriodInDays" /t REG_DWORD /d "365" /f

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdates" /f
# Defer Windows quality updates (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdates" /t REG_DWORD /d "1" /f

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdatesPeriodInDays" /f
# Maximize quality update duration (disables resuming updates from settings) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdatesPeriodInDays" /t REG_DWORD /d "30" /f
# Apply Recommended (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferQualityUpdatesPeriodInDays" /t REG_DWORD /d "4" /f

# Activate deferring of upgrades (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferUpdatePeriod" /t REG_DWORD /d "0" /f
# Maximize update duration on older Windows versions (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferUpdatePeriod" /t REG_DWORD /d "4" /f

# Activate deferring of upgrades (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferUpgradePeriod" /t REG_DWORD /d "1" /f
# Maximize update duration on older Windows versions (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferUpgradePeriod" /t REG_DWORD /d "8" /f

# Apply Recommended (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableWindowsUpdateAccess" /f
# Access to all Windows Update features (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableWindowsUpdateAccess" /t REG_DWORD /d "1" /f

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /f
# Stop Windows Update from installing driver updates (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:32
# Stop Windows Update from installing driver updates (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Stop Windows Update from installing driver updates (set by 7 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f

# Apply Recommended (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "WUServer" 2>nul | findstr /i /e /c:"REG_SZ    http://localhost:8080" >nul && reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "WUServer" /f
# WUServer (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "WUServer" /t REG_SZ /d "\" \"" /f

# Apply Recommended (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "WUServer" 2>nul | findstr /i /e /c:"REG_SZ    http://localhost:8080" >nul && reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "WUStatusServer" /f
# WUStatusServer (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "WUStatusServer" /t REG_SZ /d "\" \"" /f

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /f
# Disable Updates (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /t REG_DWORD /d "1" /f
# Ask before downloading and installing Windows updates (set by 3 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /t REG_DWORD /d "2" /f
# Ask before downloading and installing Windows updates (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# Ask before downloading and installing Windows updates (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Download updates automatically but ask before installing them (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /t REG_DWORD /d "3" /f

# Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUPowerManagement" /f
# Apply Recommended (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUPowerManagement" /t REG_DWORD /d "0" /f

# Apply Recommended; Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoRebootWithLoggedOnUsers" /f
# Do not restart automatically for updates while a user is signed in (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d "1" /f /reg:64
# Do not restart automatically for updates while a user is signed in (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d "1" /f

# Apply Recommended; Restore Defaults (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /f
# Keep automatic Windows updates turned on by policy (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "0" /f
# Keep automatic Windows updates turned on by policy (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# Turn off automatic Windows updates (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f /reg:64
# Turn off automatic Windows updates (set by 6 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f
# Turn off automatic Windows updates (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f /reg:32
# Turn off automatic Windows updates (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Disable automatic daily installation of Windows updates (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /f
# Let scheduled Windows updates install on any day of the week (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /t REG_DWORD /d "0" /f
# Let scheduled Windows updates install on any day of the week (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# Let scheduled Windows updates install on any day of the week (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Disable scheduled automatic updates (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallTime" /f
# Let scheduled Windows updates install on any day of the week (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallTime" /t REG_DWORD /d "3" /f
# Let scheduled Windows updates install on any day of the week (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallTime" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# Let scheduled Windows updates install on any day of the week (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallTime" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Apply Recommended (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "WUServer" 2>nul | findstr /i /e /c:"REG_SZ    http://localhost:8080" >nul && reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "UseWUServer" /f
# UpdateServiceUrlAlternate (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "UseWUServer" /t REG_DWORD /d "1" /f

# Turn off automatic updates of Store apps (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" /v "AutoDownload" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off automatic updates of Store apps (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" /v "AutoDownload" /t REG_DWORD /d "2" /f /reg:32
# Turn off automatic updates of Store apps (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" /v "AutoDownload" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists

# Disable Windows Media DRM Internet Access (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "0" /f
# Block Internet access for Windows Media DRM, stopping its online data collection (set by 5 clients)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "1" /f
# Block Internet access for Windows Media DRM, stopping its online data collection (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "1" /f /reg:32

# Mozilla Firefox: Studies (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableFirefoxStudies" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 0 leaves Firefox studies turned on, the opposite of what this rule and its own macOS and Linux twin ask for

# Mozilla Firefox: Default Browser (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DontCheckDefaultBrowser" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 0 means Firefox still checks whether it is the default browser, the opposite of what this rule and its own macOS and Linux twin ask for

# Speed Up Shutdown (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control" /v "WaitToKillServiceTimeout" /t REG_SZ /d "1000" /f
# lower-ram-usage (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control" /v "WaitToKillServiceTimeout" /t REG_SZ /d "2000" /f

# Mitigate Spectre Variant 2 and Meltdown in host operating system (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettingsOverride" /t REG_DWORD /d "0" /f
# Mitigate Spectre Variant 2 and Meltdown in host operating system (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettingsOverride" /t REG_DWORD /d "64" /f

# Microsoft OneDrive (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Storage\EnabledDenyGP" /v "DenyAllGPState" /t REG_DWORD /d "0" /f /reg:64
# Disable OneDrive (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Storage\EnabledDenyGP" /v "DenyAllGPState" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DenyAllGPState 1 is the policy state that denies access to all removable storage, which Disable OneDrive does not say it does

# Keep the hardware clock in UTC (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\TimeZoneInformation" /v "RealTimeIsUniversal" /t REG_DWORD /d "1" /f
# Date ^& Time - Set Time to UTC (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\TimeZoneInformation" /v "RealTimeIsUniversal" /t REG_QWORD /d "1" /f

# Apply Recommended; Restore Defaults (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BITS" /v "Start" /t REG_DWORD /d "3" /f
# Disable Updates (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BITS" /v "Start" /t REG_DWORD /d "4" /f

# Delete Keylogger and Telemetry (set by 1 client)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Diagnostics Tracking Service" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Diagnostics Tracking Service is the display name of DiagTrack, not its service name, so no service of this name exists to delete

# Revert Changes; REVERT REGISTRY CHANGES (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "2" /f
# Services (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "3" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 3 (start by hand) here when it turns the service off and 4 (disabled) when it reverts, the wrong way round
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
# Turn off Connected User Experiences and Telemetry, the DiagTrack service (set by 17 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
# Turn off Connected User Experiences and Telemetry, the DiagTrack service (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f

# Start the WAP Push Message Routing Service (dmwappushservice) automatically (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "2" /f
# Turn off the WAP Push Message Routing Service (dmwappushservice) (set by 13 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the WAP Push Message Routing Service (dmwappushservice) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f

# Delete the dmwappushsvc telemetry service (set by 2 clients)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushsvc" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists to delete
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists

# Services (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushsvc" /v "Start" /t REG_DWORD /d "3" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking writes 3 (start by hand) here when it turns the service off and 4 (disabled) when it reverts, the wrong way round
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line
# Turn off the dmwappushsvc telemetry service (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\dmwappushsvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the dmwappushsvc telemetry service (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushsvc" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists to turn off
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line

# Turn off Windows location services (set by 6 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows location services (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f /reg:32
# Turn off Windows location services (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f /reg:32

# Trim background services by setting them to manual or disabled (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "3" /f
# Turn off the Downloaded Maps Manager (MapsBroker) (set by 6 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f

# Microsoft OneDrive (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc_Session1" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: per user copies of OneSyncSvc are named OneSyncSvc_ plus a random suffix, so no service called OneSyncSvc_Session1 exists

# Turn off Windows Defender (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows Defender (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off the Windows Defender Advanced Threat Protection service (Sense) (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off the Windows Defender Advanced Threat Protection service (Sense) (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Teredo - Disable (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters" /v "DisabledComponents" /t REG_DWORD /d "1" /f
# IPv6 - Disable (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters" /v "DisabledComponents" /t REG_DWORD /d "255" /f
# IPv6 - Set IPv4 as Preferred (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters" /v "DisabledComponents" /t REG_DWORD /d "32" /f

# Apply Recommended; Restore Defaults (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UsoSvc" /v "Start" /t REG_DWORD /d "2" /f
# Turn off the Update Orchestrator Service (UsoSvc) (set by 4 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UsoSvc" /v "Start" /t REG_DWORD /d "4" /f

# Restore Defaults (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WaaSMedicSvc" /v "Start" /t REG_DWORD /d "3" /f
# Turn off the Windows Update Medic Service (WaaSMedicSvc) (set by 3 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WaaSMedicSvc" /v "Start" /t REG_DWORD /d "4" /f

# Turn off Windows Defender (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows Defender (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off the Windows Defender Antivirus Network Inspection service (WdNisSvc) (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off the Windows Defender Antivirus Network Inspection service (WdNisSvc) (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet

# Turn off Windows Defender (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off Windows Defender (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the script never takes ownership of this key before writing to it

# Turn off the Windows Defender Antivirus service (WinDefend) (set by 2 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the Privatezilla script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Turn off the Windows Defender Antivirus service (WinDefend) (set by 2 clients)
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the script never takes ownership of this key before writing to it

# Removing Telemetry (Advanced) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wlidsvc" /v "Start" /t REG_DWORD /d "3" /f
# Turn off the Microsoft Account Sign-in Assistant service (wlidsvc) (set by 3 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wlidsvc" /v "Start" /t REG_DWORD /d "4" /f

# Disable AI Service Autostart (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSAIFabricSvc" /v "Start" /t REG_DWORD /d "3" /f
# Turn off the Windows AI Fabric service (WSAIFabricSvc) (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSAIFabricSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows AI Fabric service (WSAIFabricSvc) (set by 1 client)
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSAIFabricSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSAIFabricSvc" /v "Start" /t REG_DWORD /d "4" /f

# Apply Recommended; Restore Defaults (set by 1 client)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv" /v "Start" /t REG_DWORD /d "3" /f
# Turn off the Windows Update service (set by 6 clients)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv" /v "Start" /t REG_DWORD /d "4" /f

# Turn off PowerShell telemetry (set by 2 clients)
setx POWERSHELL_TELEMETRY_OPTOUT "1" /M
# Disable PowerShell telemetry (set by 1 client)
setx POWERSHELL_TELEMETRY_OPTOUT 1
