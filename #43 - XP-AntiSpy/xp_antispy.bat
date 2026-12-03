chcp 65001 >nul
# Always show *.url suffixes
reg delete "HKEY_CLASSES_ROOT\InternetShortcut" /v "NeverShowExt" /f /reg:64
# Always show *.lnk suffixes
reg delete "HKEY_CLASSES_ROOT\lnkfile" /v "NeverShowExt" /f /reg:64
# Always show *.pif suffixes
reg delete "HKEY_CLASSES_ROOT\piffile" /v "NeverShowExt" /f /reg:64
# Always show *.scf suffixes
reg delete "HKEY_CLASSES_ROOT\SHCmdFile" /v "NeverShowExt" /f /reg:64
# Disable ctfmon.exe
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "ctfmon.exe" /f /reg:64
# Disable autostart
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "MSMSGS" /f /reg:64
# Disable autostart
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "MsnMsgr" /f /reg:64
# Delete Alexa registry entry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Extensions\{c95fe080-8f5d-11d2-a20b-00aa003c157a}" /f /reg:64
# Disable WGA check at logon
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon\Notify\wgalogon" /f /reg:64

# Open the device manager via 'My Computer'
reg query "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager" /f /reg:64
# Open the device manager via 'My Computer'
reg query "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager" /ve /t REG_EXPAND_SZ /d "Device Manager..." /f /reg:64
# Open the device manager via 'My Computer'
reg query "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager" /v "SuppressionPolicy" /t REG_DWORD /d "1073741884" /f /reg:64
# Open the device manager via 'My Computer'
reg query "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager\Command" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Open the device manager via 'My Computer'
reg query "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager\Command" /ve /t REG_EXPAND_SZ /d "%%windir%%\system32\mmc.exe /s %%SystemRoot%%\system32\devmgmt.msc /s" /f /reg:64
# Command line prompt in the context menu
reg query "HKEY_CLASSES_ROOT\Directory\Shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew" /f /reg:64
# Command line prompt in the context menu
reg query "HKEY_CLASSES_ROOT\Directory\Shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew" /ve /t REG_SZ /d "Open commandline prompt here" /f /reg:64
# Command line prompt in the context menu
reg query "HKEY_CLASSES_ROOT\Directory\Shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew\Command" /f /reg:64
# Command line prompt in the context menu
reg query "HKEY_CLASSES_ROOT\Directory\Shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew\Command" /ve /t REG_SZ /d "cmd.exe /k cd %%1" /f /reg:64
# Always show *.url suffixes
reg query "HKEY_CLASSES_ROOT\InternetShortcut" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\InternetShortcut" /v "AlwaysShowExt" /t REG_SZ /d "" /f /reg:64
# Always show *.lnk suffixes
reg query "HKEY_CLASSES_ROOT\lnkfile" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\lnkfile" /v "AlwaysShowExt" /t REG_SZ /d "" /f /reg:64
# Always show *.pif suffixes
reg query "HKEY_CLASSES_ROOT\piffile" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\piffile" /v "AlwaysShowExt" /t REG_SZ /d "" /f /reg:64
# Always show *.scf suffixes
reg query "HKEY_CLASSES_ROOT\SHCmdFile" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\SHCmdFile" /v "AlwaysShowExt" /t REG_SZ /d "" /f /reg:64
# Enable fast shutdown
reg query "HKEY_CURRENT_USER\Control Panel\Desktop" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "AutoEndTasks" /t REG_SZ /d "1" /f /reg:64
# Disable JavaScript in the PDF-Reader
reg query "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\7.0" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\7.0\JSPrefs" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable JavaScript in the PDF-Reader
reg query "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\7.0" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\7.0\JSPrefs" /v "bEnableJS" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable JavaScript in the PDF-Reader
reg query "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\8.0" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\8.0\JSPrefs" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable JavaScript in the PDF-Reader
reg query "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\8.0" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\8.0\JSPrefs" /v "bEnableJS" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable JavaScript in the PDF-Reader
reg query "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\9.0" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\9.0\JSPrefs" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable JavaScript in the PDF-Reader
reg query "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\9.0" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\9.0\JSPrefs" /v "bEnableJS" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Do not autosuggest webforms and passwords anymore.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "FormSuggest Passwords" /t REG_SZ /d "no" /f /reg:64
# No error reports through the Internet Explorer.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "IEWatsonDisabled" /t REG_DWORD /d "1" /f /reg:64
# Disable automatic updates
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "NoUpdateCheck" /t REG_DWORD /d "1" /f /reg:64
# Do not autosuggest webforms and passwords anymore.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "Use FormSuggest" /t REG_SZ /d "no" /f /reg:64
# Enable pop-up blocking
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\New Windows" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\New Windows" /v "PopupMgr" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Activate phishing filter; Enable pop-up blocking
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\PhishingFilter" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Activate phishing filter
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\PhishingFilter" /v "Enabled" /t REG_DWORD /d "2" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Activate phishing filter
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\PhishingFilter" /v "EnabledV8" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Activate phishing filter
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Do not take part in the Customer Experience Improvement Program from Microsoft.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\SQM" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\SQM" /v "DisableCustomerImprovementProgram" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Do not take part in the Customer Experience Improvement Program from Microsoft.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\SQM" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\SQM" /v "SqmOptInForIE" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Do not take part in the Customer Experience Improvement Program from Microsoft.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\SQM" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\SQM" /v "SqmOptInForIE8" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable 'Suggested Sites'.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Suggested Sites" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Don't add media data to the Media library.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "AutoAddMusicToLibrary" /t REG_DWORD /d "0" /f /reg:64
# Don't save data and url's in the most recently used file.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "DisableMRU" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Don't save data and url's in the most recently used file.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "DisableMRUMusic" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Don't save data and url's in the most recently used file.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "DisableMRUPictures" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Don't save data and url's in the most recently used file.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "DisableMRUPlaylists" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Don't save data and url's in the most recently used file.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "DisableMRUVideo" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Don't get meta data from the internet.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "MetadataRetrieval" /t REG_DWORD /d "0" /f /reg:64
# Disable identification of player by websites
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "SendUserGUID" /t REG_BINARY /d "00" /f /reg:64
# Do not acquire licenses automatically
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "SilentAcquisition" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Don't start player in media guide.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "StartInMediaGuide" /t REG_DWORD /d "0" /f /reg:64
# Disable automatic codec download
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "UpgradeCodecPrompt" /t REG_BINARY /d "00" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable automatic codec download
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "UpgradeCodecPrompt" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Don't send information about player usage to microsoft.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d "0" /f /reg:64
# Office 2003: Don't send error reports.; OfficeXP: Don't send error reports
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# OfficeXP: Don't send error reports
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0" /f /reg:64
# OfficeXP: Don't send error reports
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /f /reg:64
# OfficeXP: Don't send error reports
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /v "DWNeverUpload" /t REG_DWORD /d "1" /f /reg:64
# OfficeXP: Don't send error reports
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /v "DWNoExternalURL" /t REG_DWORD /d "1" /f /reg:64
# OfficeXP: Don't send error reports
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /v "DWNoFileCollection" /t REG_DWORD /d "1" /f /reg:64
# OfficeXP: Don't send error reports
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /v "DWNoSecondLevelCollection" /t REG_DWORD /d "1" /f /reg:64
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\11.0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\11.0\Common" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\11.0\Common" /v "DWNeverUpload" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\11.0\Common" /v "DWNoExternalURL" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\11.0\Common" /v "DWNoFileCollection" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\11.0\Common" /v "DWNoSecondLevelCollection" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\12.0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Common" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Common" /v "DWNeverUpload" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Common" /v "DWNoExternalURL" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Common" /v "DWNoFileCollection" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_CURRENT_USER\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Common" /v "DWNoSecondLevelCollection" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Do not offer the Windows Tour anymore
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Applets\Tour" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Applets\Tour" /v "RunCount" /t REG_DWORD /d "0" /f /reg:64
# Disable File Association Web Service
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "InternetOpenWith" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Do not cache thumbnails
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f /reg:64
# Don't show BalloonTips anymore
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "EnableBalloonTips" /t REG_DWORD /d "0" /f /reg:64
# Also show suffixes of known files
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f /reg:64
# Do not autosuggest webforms and passwords anymore.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f /reg:64
# No AutoPlay
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers" /v "DisableAutoplay" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable the search assistant
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\CabinetState" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\CabinetState" /v "Use Search Asst" /t REG_SZ /d "no" /f /reg:64
# Disable the Desktop Cleanup Wizard
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Desktop\CleanupWiz" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Desktop\CleanupWiz" /v "NoRun" /t REG_DWORD /d "1" /f /reg:64
# Check for revoked server certificates
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings" /v "CertificateRevocation" /t REG_DWORD /d "1" /f /reg:64
# Do not cache HTTPS web sites
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings" /v "DisableCachingOfSSLPages" /t REG_DWORD /d "1" /f /reg:64
# Disable integrated Windows authentication
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v "EnableNegotiate" /t REG_DWORD /d "0" /f /reg:64
# Increase MaxConnectionsPerServer to 10
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v "MaxConnectionsPer1_0Server" /t REG_DWORD /d "10" /f /reg:64
# Increase MaxConnectionsPerServer to 10
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v "MaxConnectionsPerServer" /t REG_DWORD /d "10" /f /reg:64
# Clean website cache on shutdown.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Cache" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Cache" /v "Persistent" /t REG_DWORD /d "0" /f /reg:64
# Disable ActiveX Controls
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "1001" /t REG_DWORD /d "3" /f /reg:64
# Disable ActiveX Controls
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "1004" /t REG_DWORD /d "3" /f /reg:64
# Disable ActiveX Controls
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "1200" /t REG_DWORD /d "3" /f /reg:64
# Disable ActiveX Controls
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "1201" /t REG_DWORD /d "3" /f /reg:64
# Disable Javascript
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "1400" /t REG_DWORD /d "3" /f /reg:64
# Disable Javascript
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "1402" /t REG_DWORD /d "3" /f /reg:64
# Disable ActiveX Controls
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "1405" /t REG_DWORD /d "3" /f /reg:64
# Disable Javascript
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "1407" /t REG_DWORD /d "3" /f /reg:64
# Enable pop-up blocking
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "1809" /t REG_DWORD /d "0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Avoid automatic links in the network neighbourhood; Clean history of recently used documents.; Disable File Association Web Service; Do not keep history of recently opened documents; No AutoPlay
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Clean history of recently used documents.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ClearRecentDocsOnExit" /t REG_DWORD /d "1" /f /reg:64
# No AutoPlay
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HonorAutorunSetting" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# No AutoPlay
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoDriveAutoRun" /t REG_DWORD /d "67108863" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# No AutoPlay
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoDriveTypeAutoRun" /t REG_DWORD /d "255" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable File Association Web Service
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoInternetOpenWith" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Do not keep history of recently opened documents
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsHistory" /t REG_DWORD /d "1" /f /reg:64
# Do not keep history of recently opened documents
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsMenu" /t REG_DWORD /d "1" /f /reg:64
# Avoid automatic links in the network neighbourhood
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsNetHood" /t REG_DWORD /d "1" /f /reg:64
# Deny starting regedit.exe
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\System" /f /reg:64
# Deny starting regedit.exe
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DisableRegistryTools" /t REG_DWORD /d "1" /f /reg:64
# Do not display number of unread mails on the log in screen
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\UnreadMail" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\UnreadMail" /v "MessageExpiryDays" /t REG_DWORD /d "0" /f /reg:64
# Disable scheduled updates
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Webcheck" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Webcheck" /v "NoScheduledUpdates" /t REG_DWORD /d "1" /f /reg:64
# Check for publisher's certificate revocation
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\WinTrust\Trust Providers\Software Publishing" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\WinTrust\Trust Providers\Software Publishing" /v "State" /t REG_DWORD /d "146432" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program clears the 512 bit of the State value it finds and writes nothing when that bit is clear, so 146432, the Windows default, was worked out for it
# Disable automatic installation of the Internet Explorer 7
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Setup" /f /reg:64
# Disable automatic installation of the Internet Explorer 7
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Setup\7.0" /f /reg:64
# Disable automatic installation of the Internet Explorer 7
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Setup\7.0" /v "DoNotAllowIE70" /t REG_DWORD /d "1" /f /reg:64
# Allow uninstallation of the Windows Mediaplayer
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\MediaPlayer" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\MediaPlayer" /v "BlockUninstall" /t REG_SZ /d "no" /f /reg:64
# No automatic updates.
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\MediaPlayer\PlayerUpgrade" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\MediaPlayer\PlayerUpgrade" /v "AskMeAgain" /t REG_SZ /d "no" /f /reg:64
# Don't start MS Messenger with Outlook Express
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Outlook Express" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Outlook Express" /v "Hide Messenger" /t REG_DWORD /d "2" /f /reg:64
# Disable error reports
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PCHealth\ErrorReporting" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PCHealth\ErrorReporting" /v "DoReport" /t REG_DWORD /d "0" /f /reg:64
# Set RegDone=1
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "RegDone" /t REG_SZ /d "1" /f /reg:64
# Deactivate Scripting Host.
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows Script Host\Settings" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows Script Host\Settings" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Disable network crawling
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "NoNetCrawling" /t REG_DWORD /d "1" /f /reg:64
# No AutoPlay
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# No AutoPlay
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HonorAutorunSetting" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# No AutoPlay
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoDriveAutoRun" /t REG_DWORD /d "67108863" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# No AutoPlay
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoDriveTypeAutoRun" /t REG_DWORD /d "255" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable UAC
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "ConsentPromptBehaviorAdmin" /t REG_DWORD /d "0" /f /reg:64
# Don't show last logged-on user name.
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DontDisplayLastUserName" /t REG_DWORD /d "1" /f /reg:64
# Do not force a reboot after Windows Update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d "1" /f /reg:64
# Don't report to Microsoft if your system was infected by malware
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MRT" /f /reg:64
# Don't report to Microsoft if your system was infected by malware
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f /reg:64
# Disable automatic update of the root certificates
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SystemCertificates" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SystemCertificates\AuthRoot" /f /reg:64
# Disable automatic update of the root certificates
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SystemCertificates" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SystemCertificates\AuthRoot" /v "DisableRootAutoUpdate" /t REG_DWORD /d "1" /f /reg:64
# Deny access to 16-Bit-Applications
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /f /reg:64
# Deny access to 16-Bit-Applications
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "VDMDisallowed" /t REG_DWORD /d "1" /f /reg:64
# Don't Search Windows Update for device drivers
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /f /reg:64
# Don't Search Windows Update for device drivers
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f /reg:64
# Do not force a reboot after Windows Update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /f /reg:64
# Do not force a reboot after Windows Update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /f /reg:64
# Do not force a reboot after Windows Update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d "1" /f /reg:64
# No automatic updates.
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /f /reg:64
# Prevent sharing of media library
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft" /reg:32 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /f /reg:32
# No automatic updates.
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WindowsMediaPlayer" /v "DisableAutoUpdate" /t REG_DWORD /d "1" /f /reg:64
# Prevent sharing of media library
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft" /reg:32 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventLibrarySharing" /t REG_DWORD /d "1" /f /reg:32
# Enable fast shutdown
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control" /v "WaitToKillServiceTimeout" /t REG_SZ /d "2000" /f /reg:64
# Disable automatic reboot on system crashes
reg query "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\CrashControl" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\CrashControl" /v "AutoReboot" /t REG_DWORD /d "0" /f /reg:64
# Do not generate Lan Manager Hashes
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /v "NoLMHash" /t REG_DWORD /d "1" /f /reg:64
# Restrict anonymous network access
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /v "restrictanonymous" /t REG_DWORD /d "2" /f /reg:64
# Clear pagefile at shutdown
reg query "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Session Manager\Memory Management" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Session Manager\Memory Management" /v "ClearPageFileAtShutdown" /t REG_DWORD /d "1" /f /reg:64
# Explorer: Turn off remotedesktop support
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Terminal Server" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Terminal Server" /v "fDenyTSConnections" /t REG_DWORD /d "1" /f /reg:64
# No AutoPlay
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Cdrom" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Cdrom" /v "AutoRun" /t REG_DWORD /d "1" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: AutoRun 1 turns AutoPlay on for CD drives, the opposite of No AutoPlay, while 0 turns it off
# Disable the indexing service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CiSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable error-report service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ERSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable Help and Support Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HelpSvc" /v "Start" /t REG_DWORD /d "4" /f
# Hide Computer in Network.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanManServer\Parameters" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanManServer\Parameters" /v "hidden" /t REG_DWORD /d "1" /f /reg:64
# Disable Messaging Service.
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Messenger" /v "Start" /t REG_DWORD /d "4" /f
# Disable Network Connectivity Status Indicator
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f /reg:64
# Disable the RPC Locator Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RpcLocator" /v "Start" /t REG_DWORD /d "4" /f
# Disable task-scheduler service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Schedule" /v "Start" /t REG_DWORD /d "4" /f
# Disable UPNP Service (Universal Plug and Play)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\upnphost" /v "Start" /t REG_DWORD /d "4" /f
# Disable time server service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\W32Time" /v "Start" /t REG_DWORD /d "4" /f
# Don't synchronize with internet time
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\W32Time\Parameters" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\W32Time\Parameters" /v "Type" /t REG_SZ /d "NoSync" /f /reg:64
# Disable error-report service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Enable Windows Defender System Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "Start" /t REG_DWORD /d "2" /f
# Disable service for serial numbers of mobile media
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WmdmPmSN" /v "Start" /t REG_DWORD /d "4" /f
# Disable Security Center
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wscsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable auto-updates service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv" /v "Start" /t REG_DWORD /d "4" /f
# Office 2003: Don't send error reports.; OfficeXP: Don't send error reports
reg query "HKEY_USERS\.DEFAULT\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# OfficeXP: Don't send error reports
reg query "HKEY_USERS\.DEFAULT\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\10.0" /f /reg:64
# OfficeXP: Don't send error reports
reg query "HKEY_USERS\.DEFAULT\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\10.0\Common" /f /reg:64
# Office 2003: Don't send error reports.
reg query "HKEY_USERS\.DEFAULT\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\11.0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_USERS\.DEFAULT\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\11.0\Common" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_USERS\.DEFAULT\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\12.0" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Office 2003: Don't send error reports.
reg query "HKEY_USERS\.DEFAULT\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\12.0\Common" /f /reg:64
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way

# Disable ctfmon.exe
regsvr32 /s /u msctf.dll
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable ctfmon.exe
regsvr32 /s /u msimtf.dll
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
# Disable ISATAP adapter
netsh interface isatap set state disabled
# Disable TEREDO adapter
netsh interface ipv6 set teredo disable
# Disable ZIP functionality
regsvr32 /s /u zipfldr.dll
# licdll.dll
regsvr32 /s /u licdll.dll
# Regwizc.dll
regsvr32 /s /u regwizc.dll
# Remove MS-support user
net user SUPPORT_388945a0 /delete
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the computer comes out a certain way
