chcp 65001 >nul
# Remove New Bitmap from Context Menu
reg delete "HKEY_CLASSES_ROOT\.bmp\ShellNew" /f
# Remove New Contact from Context Menu
reg delete "HKEY_CLASSES_ROOT\.contact\ShellNew" /f
# Remove New RTF from Context Menu
reg delete "HKEY_CLASSES_ROOT\.rtf\ShellNew" /f
# Remove New Zip from Context Menu
reg delete "HKEY_CLASSES_ROOT\.zip\CompressedFolder\ShellNew" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\*\shellex\ContextMenuHandlers\EPP" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\*\shellex\ContextMenuHandlers\ModernSharing" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\*\shellex\ContextMenuHandlers\Sharing" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AllFilesystemObjects\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AllFilesystemObjects\shellex\PropertySheetHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{450D8FBA-AD25-11D0-98A8-0800361B1103}\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{450D8FBA-AD25-11D0-98A8-0800361B1103}\shellex\PropertySheetHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\Background\shellex\ContextMenuHandlers\Sharing" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\ContextMenuHandlers\EPP" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\ContextMenuHandlers\Sharing" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\CopyHookHandlers\Sharing" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\PropertySheetHandlers\Sharing" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\PropertySheetHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\ContextMenuHandlers\EPP" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\ContextMenuHandlers\Sharing" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\PropertySheetHandlers\Sharing" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\PropertySheetHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\LibraryFolder\background\shellex\ContextMenuHandlers\Sharing" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.3ds\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.3mf\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.3mf\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.bmp\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.dae\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.dxf\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.fbx\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.gif\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.jfif\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.jpe\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.jpeg\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.jpg\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.obj\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.ply\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.png\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.stl\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.tif\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.tiff\shell\3D Edit" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.wrl\shell\3D Print" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\UserLibraryFolder\shellex\ContextMenuHandlers\Sharing" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{088E3905-0323-4B02-9826-5D99428E115F}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{1CF1260C-4DD0-4ebb-811F-33C572699FDE}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{24AD3AD4-A569-4530-98E1-AB02F9417AA8}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{374DE290-123F-4565-9164-39C4925E467B}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3ADD1653-EB32-4cb0-BBD7-DFA0ABB5ACCA}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3DFDF296-DBEC-4FB4-81D1-6A3438BCF4DE}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A0953C92-50DC-43bf-BE83-3742FED03C9C}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A8CDFF1C-4878-43be-B5FD-F8091C1C60D0}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{B4BFCC3A-DB2C-424C-B029-7FE99A87C641}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{D3162B92-9365-467A-956B-92703ACA08AF}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{F86FA3AB-70D2-4FC7-9C99-FCBF05467F3A}" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "SecurityHealth" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{088E3905-0323-4B02-9826-5D99428E115F}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{1CF1260C-4DD0-4ebb-811F-33C572699FDE}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{24AD3AD4-A569-4530-98E1-AB02F9417AA8}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{374DE290-123F-4565-9164-39C4925E467B}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3ADD1653-EB32-4cb0-BBD7-DFA0ABB5ACCA}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3DFDF296-DBEC-4FB4-81D1-6A3438BCF4DE}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A0953C92-50DC-43bf-BE83-3742FED03C9C}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A8CDFF1C-4878-43be-B5FD-F8091C1C60D0}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{B4BFCC3A-DB2C-424C-B029-7FE99A87C641}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{D3162B92-9365-467A-956B-92703ACA08AF}" /f
# Removing User Folders from Explorer.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{F86FA3AB-70D2-4FC7-9C99-FCBF05467F3A}" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DefenderApiLogger" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DefenderAuditLogger" /f

# Add Open with Notepad to Context Menu
reg add "HKEY_CLASSES_ROOT\*\shell\Open with Notepad" /v "Icon" /t REG_SZ /d "\"%%WINDIR%%\System32\notepad.exe\"" /f
# Add Open with Notepad to Context Menu
reg add "HKEY_CLASSES_ROOT\*\shell\Open with Notepad\command" /ve /t REG_SZ /d "notepad.exe %%1" /f
# Add Copy To Folder to Context Menu
reg add "HKEY_CLASSES_ROOT\AllFilesystemObjects\shellex\ContextMenuHandlers\{C2FBB630-2971-11D1-A18C-00C04FD75D13}" /f
# Add Move To Folder to Context Menu
reg add "HKEY_CLASSES_ROOT\AllFilesystemObjects\shellex\ContextMenuHandlers\{C2FBB631-2971-11D1-A18C-00C04FD75D13}" /f
# Add Advanced User Accounts to the Control Panel
reg add "HKEY_CLASSES_ROOT\CLSID\{98641F47-8C25-4936-BEE4-C2CE1298969D}" /ve /t REG_SZ /d "User Accounts (Advanced)" /f
# Add Advanced User Accounts to the Control Panel
reg add "HKEY_CLASSES_ROOT\CLSID\{98641F47-8C25-4936-BEE4-C2CE1298969D}" /v "InfoTip" /t REG_SZ /d "Opens netplwiz.exe" /f
# Add Advanced User Accounts to the Control Panel
reg add "HKEY_CLASSES_ROOT\CLSID\{98641F47-8C25-4936-BEE4-C2CE1298969D}" /v "System.ControlPanel.Category" /t REG_SZ /d "9" /f
# Add Advanced User Accounts to the Control Panel
reg add "HKEY_CLASSES_ROOT\CLSID\{98641F47-8C25-4936-BEE4-C2CE1298969D}\DefaultIcon" /ve /t REG_SZ /d "%%SystemRoot%%\System32\netplwiz.exe" /f
# Add Advanced User Accounts to the Control Panel
reg add "HKEY_CLASSES_ROOT\CLSID\{98641F47-8C25-4936-BEE4-C2CE1298969D}\Shell\Open\command" /ve /t REG_SZ /d "netplwiz.exe" /f
# Add Extract for Msi file types to Context Menu
reg add "HKEY_CLASSES_ROOT\Msi.Package\shell\Extract" /v "Icon" /t REG_SZ /d "shell32.dll,-16817" /f
# Add Extract for Msi file types to Context Menu
reg add "HKEY_CLASSES_ROOT\Msi.Package\shell\Extract" /v "MUIVerb" /t REG_SZ /d "@shell32.dll,-31382" /f
# Add Extract for Msi file types to Context Menu
reg add "HKEY_CLASSES_ROOT\Msi.Package\shell\Extract\Command" /ve /t REG_SZ /d "msiexec.exe /a \"%%1\" /qb TARGETDIR=\"%%1 extracted\"" /f
# Remove Burn ISO from Context Menu
reg add "HKEY_CLASSES_ROOT\Windows.IsoFile\shell\burn" /v "ProgrammaticAccessOnly" /t REG_SZ /d "" /f
# Disabling the Sticky Keys Prompt.
reg add "HKEY_CURRENT_USER\Control Panel\Accessibility\StickyKeys" /v "Flags" /t REG_SZ /d "506" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Wallpaper .JPEG Quality Reduction.
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "JPEGImportQuality" /t REG_DWORD /d "100" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Reducing Start Menu Delay.
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "MenuShowDelay" /t REG_SZ /d "50" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Enhanced Pointer Precision.
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Enhanced Pointer Precision.
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Enhanced Pointer Precision.
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\FirstRun" /v "LastFirstRunVersionDelivered" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\FlipAhead" /v "FPEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling the Prompt to make Microsoft Edge the default browser.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DisallowDefaultBrowserPrompt" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Windows Tracking.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "IE10TourShown" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Windows Tracking.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Cortana and Search Bar Web Connectivity.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\ServiceUI" /v "EnableCortana" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Setting Additional Privacy Settings...
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 reg add "HKEY_CURRENT_USER\Software\Microsoft\Clipboard" /v "EnableClipboardHistory" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\GameBar" /v "AllowAutoGameMode" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\GameBar" /v "ShowStartupPanel" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\GameBar" /v "UseNexusForGameBarEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization\TrainedDataStore" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Windows Tracking.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows Security Health\State" /v "AccountProtection_MicrosoftAccount_Disconnected" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows Security Health\State" /v "AppAndBrowser_EdgeSmartScreenOff" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AppHost" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cross-Device Sharing and Shared Experiences.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CDP" /v "CdpSessionUserAuthzPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cross-Device Sharing and Shared Experiences.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CDP" /v "RomeSdkChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "FeatureManagementEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenOverlayEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SoftLandingEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-202913Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-202914Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-280797Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-280810Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-280811Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-280812Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-280813Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-280814Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-280815Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-280817Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-310091Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-310092Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-310093Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-310094Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314558Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314559Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314562Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314563Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314566Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314567Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338380Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338381Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338382Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338386Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-346480Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-346481Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353694Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353695Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353696Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353697Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353698Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353699Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000044Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000045Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000105Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000106Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000161Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000162Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000163Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000164Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000165Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000166Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContentEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling the Trailing Text for Shortcuts.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "link" /t REG_BINARY /d "00000000" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling File Explorer Launch to This PC.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowFrequent" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling File Explorer Launch to This PC.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowRecent" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling Command Prompt on the Win+X Quick Link Menu.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DontUsePowerShellOnWinX" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Show extensions for known file types
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling File Explorer Launch to This PC.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 18362 reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowCortanaButton" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Windows Tracking.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackDocs" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling TaskBar Icon Combining with Small Icons.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarGlomLevel" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling TaskBar Icon Combining with Small Icons.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarSmallIcons" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Pinned Windows Store, Windows Mail and People Icons.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Connected Drive Autoplay and Autorun.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers" /v "DisableAutoplay" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling the Classic Personalization Panel.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel" /v "AllItemsIconView" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling the Classic Personalization Panel.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel" /v "StartupPage" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling This PC Desktop Icon.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\ClassicStartMenu" /v "{20D04FE0-3AEA-1069-A2D8-08002B30309D}" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling This PC Desktop Icon.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel" /v "{20D04FE0-3AEA-1069-A2D8-08002B30309D}" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Pinned Windows Store, Windows Mail and People Icons.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband\AuxilliaryPins" /v "MailPin" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Interests and News on Taskbar.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19041 reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Feeds" /v "ShellFeedsTaskbarViewMode" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AudioCaptureEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "CursorCaptureEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Microsoft Toast and Lockscreen Notifications.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Microsoft Toast and Lockscreen Notifications.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Automatic Download File Blocking.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Attachments" /v "SaveZoneInformation" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling the Meet Now on Taskbar.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaInAmbientMode" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "HasAboveLockTips" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "HistoryViewEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling the Floating Immersive Control Panel.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 if %%B LSS 19041 reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "ImmersiveSearch" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling the Search Icon on Taskbar.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling the Floating Immersive Control Panel.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 if %%B LSS 19041 reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search\Flighting\Override" /v "CenterScreenRoundedCornerRadius" /t REG_DWORD /d "9" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Enabling the Floating Immersive Control Panel.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 if %%B LSS 19041 reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search\Flighting\Override" /v "ImmersiveSearchFull" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "SafeSearchMode" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Optimizing Taskbar Icons and Transparency.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "EnableTransparency" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling the Get More out of Windows Start-up Notification.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 18362 reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement" /v "ScoobeSystemSettingEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling the Automatic Clean-up of Downloads by Storage Sense.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersionStorageSense\Parameters\StoragePolicy" /v "512" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the key is missing the backslash between CurrentVersion and StorageSense, so Windows never reads this value
# Disabling Windows Tracking.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Assistance\Client\1.0" /v "NoExplicitFeedback" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Messenger\Client" /v "CEIP" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoCloudApplicationNotification" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the key repeats Microsoft, so Windows never reads this value
# Disabling Microsoft Edge Desktop Shortcut Creation and Pre-Launching.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Microsoft Edge Desktop Shortcut Creation and Pre-Launching.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "PreventTabPreloading" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Microsoft Toast and Lockscreen Notifications.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotification" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Microsoft Toast and Lockscreen Notifications.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotificationOnLockScreen" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Pinned Windows Store, Windows Mail and People Icons.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "NoPinningStoreToTaskbar" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_FSEBehavior" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_FSEBehaviorMode" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\calculator" /ve /t REG_SZ /d "URL:calculator" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\calculator" /v "URL Protocol" /t REG_SZ /d "" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\calculator\DefaultIcon" /ve /t REG_SZ /d "C:\Windows\System32\win32calc.exe,0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\calculator\shell\open\command" /ve /t REG_SZ /d "C:\Windows\System32\win32calc.exe" /f
# Adding Reboot to Recovery to This PC.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\Reboot to Recovery" /v "Icon" /t REG_SZ /d "%%SystemRoot%%\System32\imageres.dll,-110" /f
# Adding Reboot to Recovery to This PC.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\Reboot to Recovery\command" /ve /t REG_SZ /d "shutdown.exe /r /o /f /t 00" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /ve /t REG_SZ /d "Personalization (Classic)" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /v "InfoTip" /t REG_EXPAND_SZ /d "@%%SystemRoot%%\\System32\\themecpl.dll,-2#immutable1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the value carries doubled backslashes copied from .reg file syntax, which PowerShell writes as they stand
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /v "System.ApplicationName" /t REG_SZ /d "Microsoft.Personalization" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /v "System.ControlPanel.Category" /t REG_DWORD /d "1" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /v "System.Software.TasksFileUrl" /t REG_SZ /d "Internal" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}\DefaultIcon" /ve /t REG_SZ /d "%%SystemRoot%%\\System32\\themecpl.dll,-1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the value carries doubled backslashes copied from .reg file syntax, which PowerShell writes as they stand
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}\shell\Open\Command" /ve /t REG_SZ /d "explorer.exe shell:::{ED834ED6-4B5A-4bfe-8F11-A626DCB6A921}" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif" /v "FriendlyTypeName" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll,-3055" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif\DefaultIcon" /ve /t REG_SZ /d "%%SystemRoot%%\System32\imageres.dll,-72" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF" /v "FriendlyTypeName" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll,-3055" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF\DefaultIcon" /ve /t REG_SZ /d "%%SystemRoot%%\System32\imageres.dll,-72" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg" /v "FriendlyTypeName" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll,-3055" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg\DefaultIcon" /ve /t REG_SZ /d "%%SystemRoot%%\System32\imageres.dll,-72" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Png" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Png" /v "FriendlyTypeName" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll,-3055" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Png" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Png\DefaultIcon" /ve /t REG_SZ /d "%%SystemRoot%%\System32\imageres.dll,-72" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Png\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Png\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Png\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Wdp" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Wdp" /v "FriendlyTypeName" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll,-3055" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Wdp" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Wdp\DefaultIcon" /ve /t REG_SZ /d "%%SystemRoot%%\System32\imageres.dll,-72" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Wdp\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Wdp\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Wdp\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Enabling Strong Cryptography for .NET Applications.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\.NETFramework\v4.0.30319" /v "SchUseStrongCrypto" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\EdgeUpdate" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\System\AllowExperimentation" /v "value" /t REG_DWORD /d "0" /f
# Disabling WiFi Sense.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "value" /t REG_DWORD /d "0" /f
# Disabling WiFi Sense.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "value" /t REG_DWORD /d "0" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Speech_OneCore\Preferences" /v "ModelDownloadAllowed" /t REG_DWORD /d "0" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationDefaultOn" /t REG_DWORD /d "0" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationEnableAboveLockscreen" /t REG_DWORD /d "0" /f
# Setting Additional Privacy Settings...
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Terminal Server Client" /v "DisableClipboardRedirection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Disabling WiFi Sense.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# Disabling WiFi Sense.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "WiFISenseAllowed" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Features" /v "TamperProtection" /t REG_DWORD /d "0" /f
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe" /v "Debugger" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\taskkill.exe" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".bmp" /t REG_SZ /d "PhotoViewer.FileAssoc.Bitmap" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".cr2" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".dib" /t REG_SZ /d "PhotoViewer.FileAssoc.Bitmap" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".gif" /t REG_SZ /d "PhotoViewer.FileAssoc.Gif" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jfif" /t REG_SZ /d "PhotoViewer.FileAssoc.JFIF" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpe" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpeg" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpg" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jxr" /t REG_SZ /d "PhotoViewer.FileAssoc.Jxr" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".png" /t REG_SZ /d "PhotoViewer.FileAssoc.Png" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".tif" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".tiff" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".wdp" /t REG_SZ /d "PhotoViewer.FileAssoc.Wdp" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\App Management\WindowsFeatureCategories" /v "COMMONSTART/Programs/Accessories/Calculator.lnk" /t REG_SZ /d "SOFTWARE_CATEGORY_UTILITIES" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationDescription" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe,-217" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationName" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities\URLAssociations" /v "calculator" /t REG_SZ /d "calculator" /f
# Integrating the Developer Mode Feature Package.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock" /v "AllowAllTrustedApps" /t REG_DWORD /d "1" /f
# Integrating the Developer Mode Feature Package.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock" /v "AllowDevelopmentWithoutDevLicense" /t REG_DWORD /d "1" /f
# Disabling the Windows Start-up Sound.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Authentication\LogonUI\BootAnimation" /v "DisableStartupSound" /t REG_DWORD /d "1" /f
# Disabling System Location Sensors.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f
# Disabling Microsoft Edge Desktop Shortcut Creation and Pre-Launching.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "DisableEdgeDesktopShortcutCreation" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Increasing the Icon Cache Size.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "Max Cached Icons" /t REG_SZ /d "8192" /f
# Enabling the Driver Letter before Drive Name.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowDriveLettersFirst" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f
# Optimizing Taskbar Icons and Transparency.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "UseOLEDTaskbarTransparency" /t REG_DWORD /d "1" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /ve /t REG_SZ /d "Personalization" /f
# Add Advanced User Accounts to the Control Panel
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{98641F47-8C25-4936-BEE4-C2CE1298969D}" /ve /t REG_SZ /d "Advanced User Accounts" /f
# Removing User Folders from Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{31C0DD25-9439-4F12-BF41-7FF4EDA38722}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\OOBE" /v "DisableVoice" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling the Meet Now on Taskbar.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Connected Drive Autoplay and Autorun.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoDriveTypeAutoRun" /t REG_DWORD /d "255" /f
# Disabling the First Log-on Animation.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableFirstLogonAnimation" /t REG_DWORD /d "0" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\TextInput" /v "AllowLinguisticDataCollection" /t REG_DWORD /d "0" /f
# Disabling Reserved Storage.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 18362 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "PassedPolicy" /t REG_DWORD /d "0" /f
# Disabling Reserved Storage.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 18362 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "ShippedWithReserves" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SecureAssessment" /v "AllowScreenMonitoring" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SecureAssessment" /v "AllowTextSuggestions" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SecureAssessment" /v "RequirePrinting" /t REG_DWORD /d "0" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{7AD84985-87B4-4a16-BE58-8B72A5B390F7}" /t REG_SZ /d "Play to Menu" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ShellCompatibility\InboxApp" /v "56230F2FD0CC3EB4_Calculator_lnk_amd64.lnk" /t REG_SZ /d "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Accessories\Calculator.lnk" /f
# Enable full image rebasing (ResetBase)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SideBySide\Configuration" /v "DisableResetbase" /t REG_DWORD /d "0" /f
# Performing a Clean-up of the {0} Component Store. This may take some time to complete.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SideBySide\Configuration" /v "DisableResetbase" /t REG_DWORD /d "1" /f
# Performing a Clean-up of the {0} Component Store. This may take some time to complete.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 18362 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SideBySide\Configuration" /v "SupersededActions" /t REG_DWORD /d "3" /f
# Performing a Clean-up of the {0} Component Store. This may take some time to complete.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LSS 18362 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SideBySide\Configuration" /v "SupersededActions" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Debug" /v "ChannelAccess" /t REG_SZ /d "O:BAG:SYD:(A;;0x2;;;S-1-15-2-1)(A;;0xf0007;;;SY)(A;;0x7;;;BA)(A;;0x7;;;SO)(A;;0x3;;;IU)(A;;0x3;;;SU)(A;;0x3;;;S-1-5-3)(A;;0x3;;;S-1-5-33)(A;;0x1;;;S-1-5-32-573)" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Debug" /v "Enabled" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Debug" /v "Isolation" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Debug" /v "OwningPublisher" /t REG_SZ /d "{75f48521-4131-4ac3-9887-65473224fcb2}" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Debug" /v "Type" /t REG_DWORD /d "3" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Diagnostic" /v "ChannelAccess" /t REG_SZ /d "O:BAG:SYD:(A;;0x2;;;S-1-15-2-1)(A;;0xf0007;;;SY)(A;;0x7;;;BA)(A;;0x7;;;SO)(A;;0x3;;;IU)(A;;0x3;;;SU)(A;;0x3;;;S-1-5-3)(A;;0x3;;;S-1-5-33)(A;;0x1;;;S-1-5-32-573)" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Diagnostic" /v "Enabled" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Diagnostic" /v "Isolation" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Diagnostic" /v "OwningPublisher" /t REG_SZ /d "{75f48521-4131-4ac3-9887-65473224fcb2}" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Calculator/Diagnostic" /v "Type" /t REG_DWORD /d "2" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}" /ve /t REG_SZ /d "Microsoft-Windows-Calculator" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}" /v "MessageFileName" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}" /v "ResourceFileName" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}\ChannelReferences" /v "Count" /t REG_DWORD /d "2" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}\ChannelReferences\0" /ve /t REG_SZ /d "Microsoft-Windows-Calculator/Diagnostic" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}\ChannelReferences\0" /v "Flags" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}\ChannelReferences\0" /v "Id" /t REG_DWORD /d "16" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}\ChannelReferences\1" /ve /t REG_SZ /d "Microsoft-Windows-Calculator/Debug" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}\ChannelReferences\1" /v "Flags" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Publishers\{75f48521-4131-4ac3-9887-65473224fcb2}\ChannelReferences\1" /v "Id" /t REG_DWORD /d "17" /f
# Optimizing Taskbar Icons and Transparency.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Dwm" /v "ForceEffectMode" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\AppV\CEIP" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Biometrics" /v "Enabled" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Biometrics\Credential Provider" /v "Enabled" /t REG_DWORD /d "0" /f
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f
# Integrating the Microsoft Edge Chromium Application Package.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Allowsxs" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "CreateDesktopShortcutDefault" /t REG_DWORD /d "0" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\SQM" /v "DisableCustomerImprovementProgram" /t REG_DWORD /d "0" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Messenger\Client" /v "CEIP" /t REG_DWORD /d "2" /f
# Disabling Windows Tracking.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Addons" /v "FlashPlayerEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Microsoft Edge Desktop Shortcut Creation and Pre-Launching.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Windows Tracking.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Services, Drivers and Integration Content for Removed Apps.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Microsoft Edge Desktop Shortcut Creation and Pre-Launching.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "PreventTabPreloading" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontOfferThroughWUAU" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Systray" /v "HideSystray" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\MpEngine" /v "MpEnablePus" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Policy Manager" /v "AllowBehaviorMonitoring" /t REG_DWORD /d "2" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Policy Manager" /v "AllowCloudProtection" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Policy Manager" /v "AllowRealtimeMonitoring" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Policy Manager" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableBehaviorMonitoring" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableIOAVProtection" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableOnAccessProtection" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableScanOnRealtimeEnable" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Reporting" /v "DisableEnhancedNotifications" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\SmartScreen" /v "ConfigureAppInstallControl" /t REG_SZ /d "Anywhere" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\SmartScreen" /v "ConfigureAppInstallControlEnabled" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\UX Configuration" /v "Notification_Suppress" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoGenTicket" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisablePCA" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# Disabling the Password Reveal Button.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitEnhancedDiagnosticDataWindowsAnalytics" /t REG_DWORD /d "0" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DODownloadMode" /t REG_DWORD /d "100" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# Disabling the Open File Prompt.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoNewAppAlert" /t REG_DWORD /d "1" /f
# Disabling the Open File Prompt.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoUseStoreOpenWith" /t REG_DWORD /d "1" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f
# Disabling System Location Sensors.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Disabling System Location Sensors.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocationScripting" /t REG_DWORD /d "1" /f
# Disabling System Location Sensors.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableSensors" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Messaging" /v "AllowMessageSync" /t REG_DWORD /d "0" /f
# Setting Additional Privacy Settings...
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowClipboardHistory" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowCrossDeviceClipboard" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Disabling the Sign-in Screen Acrylic Blur.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 18362 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableAcrylicBackgroundOnLogon" /t REG_DWORD /d "1" /f
# Disabling Windows Tracking.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d "0" /f
# Disabling Windows Tracking.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
# Disabling Windows Tracking.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
# Disabling Interests and News on Taskbar.; Integrating the Microsoft Edge Administrative Policy Templates.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19041 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /t REG_DWORD /d "0" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace" /v "AllowSuggestedAppsInWindowsInkWorkspace" /t REG_DWORD /d "0" /f
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace" /v "AllowWindowsInkWorkspace" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\RegisteredApplications" /v "Windows Calculator" /t REG_SZ /d "SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /f
# Enabling Strong Cryptography for .NET Applications.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\.NETFramework\v4.0.30319" /v "SchUseStrongCrypto" /t REG_DWORD /d "1" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\App Management\WindowsFeatureCategories" /v "COMMONSTART/Programs/Accessories/Calculator.lnk" /t REG_SZ /d "SOFTWARE_CATEGORY_UTILITIES" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationDescription" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe,-217" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationName" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities\URLAssociations" /v "calculator" /t REG_SZ /d "calculator" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f
# Removing User Folders from Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{31C0DD25-9439-4F12-BF41-7FF4EDA38722}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\EdgeUpdate" /v "CreateDesktopShortcutDefault" /t REG_DWORD /d "0" /f
# Disabling Windows Tracking.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\MicrosoftEdge\Addons" /v "FlashPlayerEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling System Telemetry, Logging, Data Collecting and Advertisements.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Microsoft Edge Desktop Shortcut Creation and Pre-Launching.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Windows Tracking.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Services, Drivers and Integration Content for Removed Apps.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Disabling Microsoft Edge Desktop Shortcut Creation and Pre-Launching.; Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "PreventTabPreloading" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\RegisteredApplications" /v "Windows Calculator" /t REG_SZ /d "SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /f
# Enabling the 20H2 New Start Menu.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19041 reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\FeatureManagement\Overrides\0\2093230218" /v "EnabledState" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Enabling the 20H2 New Start Menu.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B EQU 19041 reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\FeatureManagement\Overrides\0\2093230218" /v "EnabledStateOptions" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Enabling Long File Paths.
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\FileSystem" /v "LongPathsEnabled" /t REG_DWORD /d "1" /f
# Disabling the Modern UI Swap File.
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\Session Manager\Memory Management" /v "SwapfileControl" /t REG_DWORD /d "0" /f
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AITEventLog" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AITEventLog" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DiagLog" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DiagLog" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\EventLog-Microsoft-RMS-MSIPC-Debug" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\EventLog-Microsoft-RMS-MSIPC-Debug" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\EventLog-Microsoft-Windows-WorkFolders-WHC" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\EventLog-Microsoft-Windows-WorkFolders-WHC" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\FamilySafetyAOT" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\FamilySafetyAOT" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\LwtNetLog" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\LwtNetLog" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\Microsoft-Windows-Setup" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\Microsoft-Windows-Setup" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\NBSMBLOGGER" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\NBSMBLOGGER" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\PEAuthLog" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\PEAuthLog" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\RdrLog" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\RdrLog" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\ReadyBoot" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\ReadyBoot" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\SetupPlatform" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\SetupPlatform" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\SQMLogger" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\SQMLogger" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\TCPIPLOGGER" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\TCPIPLOGGER" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\Tpm" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\Tpm" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\WdiContextLog" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\WdiContextLog" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Disabling System Location Sensors.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\lfsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\lfsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling System Location Sensors.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\lfsvc\Service\Configuration" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\MapsBroker" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\PhoneSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\PhoneSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\SecurityHealthService" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\SecurityHealthService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\Sense" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\Sense" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WalletService" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WalletService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WbioSrvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WbioSrvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdBoot" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdBoot" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdFilter" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdFilter" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdNisDrv" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdNisDrv" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdNisSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdNisSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WinDefend" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WinDefend" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\xbgm" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\xbgm" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\XblAuthManager" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\XblAuthManager" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\XblGameSave" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\XblGameSave" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\xboxgip" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\xboxgip" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\XboxGipSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\XboxGipSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\XboxNetApiSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\XboxNetApiSvc" /v "Start" /t REG_DWORD /d "4" /f
# Setting Additional Privacy Settings...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "SwapfileControl" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" /v "EnablePrefetcher" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" /v "EnableSuperfetch" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this logger off with Set-AutologgerConfig, so the registry value Windows keeps it in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SQMLogger" /v "Start" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this logger off with Set-AutologgerConfig, so the registry value Windows keeps it in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AJRouter" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ALG" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppVClient" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\bthserv" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 17763 reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\cbdhsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\cbdhsvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CDPSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "CDPUserSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds CDPUserSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "CDPUserSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "UserServiceFlags" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds CDPUserSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CertPropSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CscService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagsvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DoSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DsSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DusmSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\FrameServer" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HvHost" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\icssvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\iphlpsvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MSiSCSI" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NcbService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "OneSyncSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds OneSyncSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "OneSyncSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "UserServiceFlags" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds OneSyncSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PeerDistSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PhoneSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "PimIndexMaintenanceSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds PimIndexMaintenanceSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "PimIndexMaintenanceSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "UserServiceFlags" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds PimIndexMaintenanceSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteAccess" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteRegistry" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RetailDemo" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "RetailDemo" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds RetailDemo, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "RetailDemo" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "UserServiceFlags" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds RetailDemo, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RpcLocator" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SCardSvr" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ScDeviceEnum" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SCPolicySvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SEMgrSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SensorDataService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SensorService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SensrSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SessionEnv" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SgrmBroker" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SharedAccess" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\shpamsvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SmsRouter" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SNMPTRAP" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SSDPSRV" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\stisvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SysMain" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TabletInputService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TermService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TrkWks" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\tzautoupdate" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UevAgentService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UmRdpService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UnistoreSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds UnistoreSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UnistoreSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "UserServiceFlags" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds UnistoreSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\upnphost" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UserDataSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds UserDataSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UserDataSvc" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "UserServiceFlags" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds UserDataSvc, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\vmicguestinterface" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\vmicheartbeat" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\vmickvpexchange" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\vmicrdv" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\vmicshutdown" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\vmictimesync" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\vmicvmsession" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\vmicvss" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WalletService" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WbioSrvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Wecsvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinHttpAutoProxySvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinRM" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wisvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WMPNetworkSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WpcMonSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "WpnUserService" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds WpnUserService, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "WpnUserService" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "UserServiceFlags" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program changes every service whose name holds WpnUserService, so a reg query loop finds those keys here
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WwanSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxGipSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Setting Additional Privacy Settings...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Maps" /v "AutoUpdateEnabled" /t REG_DWORD /d "0" /f

# Setting Additional Privacy Settings...
FSUTIL BEHAVIOR SET DISABLEDELETENOTIFY NTFS 0
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program runs this through PowerShell, so the fsutil command was written on its own
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
# Setting Additional Privacy Settings...
FSUTIL BEHAVIOR SET DISABLEDELETENOTIFY REFS 0
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program runs this through PowerShell, so the fsutil command was written on its own
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way
