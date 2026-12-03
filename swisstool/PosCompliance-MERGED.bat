chcp 65001 >nul
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\*\shell\runas" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\*\shell\TakeOwnership" /f
# Remove New Bitmap from Context Menu
reg delete "HKEY_CLASSES_ROOT\.bmp\ShellNew" /f
# Remove New Contact from Context Menu
reg delete "HKEY_CLASSES_ROOT\.contact\ShellNew" /f
# Remove New RTF from Context Menu
reg delete "HKEY_CLASSES_ROOT\.rtf\ShellNew" /f
# Remove New Zip from Context Menu
reg delete "HKEY_CLASSES_ROOT\.zip\CompressedFolder\ShellNew" /f
# Tweaking registry for customization
reg delete "HKEY_CLASSES_ROOT\AllFilesystemObjects\shellex\ContextMenuHandlers\SendTo" /f
# Tweaking registry for customization
reg delete "HKEY_CLASSES_ROOT\AllFilesystemObjects\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# RemovePhotoViewerOpenWith
reg delete "HKEY_CLASSES_ROOT\Applications\photoviewer.dll\shell\open" /f
# Setup Windows Explorer View
reg delete "HKEY_CLASSES_ROOT\CABFolder\CLSID" /f
# Hide the "Install" item from the Cabinet (.cab) file context menu (default value)
reg delete "HKEY_CLASSES_ROOT\CABFolder\Shell\runas" /f
# Tweaking registry for customization
reg delete "HKEY_CLASSES_ROOT\CLSID\{450D8FBA-AD25-11D0-98A8-0800361B1103}\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Setup Windows Explorer View
reg delete "HKEY_CLASSES_ROOT\CompressedFolder\CLSID" /f
# remove-MultiPrompt
reg delete "HKEY_CLASSES_ROOT\Directory\background\shell\00MenuMultiPrompt" /f
# Adding privacy settings in registry...
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\cmd" /v "HideBasedOnVelocityId" /f
# Remove AMD Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\ACE" /f /reg:32
# Remove Intel Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\igfxcui" /f /reg:32
# Remove Intel Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\igfxDTCM" /f /reg:32
# Remove Intel Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\igfxui" /f /reg:32
# Remove NVIDIA Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\NvCplDesktopContext" /f /reg:32
# remove-MultiPrompt
reg delete "HKEY_CLASSES_ROOT\Directory\ContextMenus\MenuMultiPrompt" /f
# remove-MultiPrompt
reg delete "HKEY_CLASSES_ROOT\Directory\shell\00MenuMultiPrompt" /f
# Adding privacy settings in registry...
reg delete "HKEY_CLASSES_ROOT\Directory\shell\cmd" /v "HideBasedOnVelocityId" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\Directory\shell\TakeOwnership" /f
# Tweaking registry for customization
reg delete "HKEY_CLASSES_ROOT\Directory\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Tweaking registry for customization
reg delete "HKEY_CLASSES_ROOT\Directory\shellex\CopyHookHandlers\Sharing" /f
# Tweaking registry for customization
reg delete "HKEY_CLASSES_ROOT\Directory\shellex\PropertySheetHandlers\Sharing" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\dllfile\shell\runas" /f
# Tweaking registry for customization
reg delete "HKEY_CLASSES_ROOT\Drive\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Tweaking registry for customization
reg delete "HKEY_CLASSES_ROOT\Drive\shellex\PropertySheetHandlers\Sharing" /f
# Remove compatibility item from context menu
reg delete "HKEY_CLASSES_ROOT\exefile\shellex\ContextMenuHandlers\Compatibility" /f /reg:32
# Remove Include in library from the context menu
reg delete "HKEY_CLASSES_ROOT\Folder\ShellEx\ContextMenuHandlers\Library Location" /f
# Remove Give access to from the right-click menu
reg delete "HKEY_CLASSES_ROOT\LibraryFolder\background\shellex\ContextMenuHandlers\Sharing" /f
# CVE-2022-30190 Security gap
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 18362 reg delete "HKEY_CLASSES_ROOT\ms-msdt" /f
# Hide the "Extract all" item from the Windows Installer (.msi) context menu (default value)
reg delete "HKEY_CLASSES_ROOT\Msi.Package\shell\Extract" /f
# Setup Windows Explorer View
reg delete "HKEY_CLASSES_ROOT\SystemFileAssociations\.cab\CLSID" /f
# Setup Windows Explorer View
reg delete "HKEY_CLASSES_ROOT\SystemFileAssociations\.zip\CLSID" /f
# Remove Edit with Paint 3D and 3D Print from the context menu
for /f "tokens=1* delims=" %%I in (' reg query "HKEY_CLASSES_ROOT\SystemFileAssociations" /s /k /f "3D Edit" ^| find /i "3D Edit" ') do (reg delete "%%I" /f )
# Remove Edit with Paint 3D and 3D Print from the context menu
for /f "tokens=1* delims=" %%I in (' reg query "HKEY_CLASSES_ROOT\SystemFileAssociations" /s /k /f "3D Print" ^| find /i "3D Print" ') do (reg delete "%%I" /f )
# Remove Give access to from the right-click menu
reg delete "HKEY_CLASSES_ROOT\UserLibraryFolder\shellex\ContextMenuHandlers\Sharing" /f
# Override for default input method: use language list (default value)
reg delete "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "InputMethodOverride" /f
# Disable Caps Lock; Enable Caps Lock (default value)
reg delete "HKEY_CURRENT_USER\Keyboard Layout" /v "Attributes" /f
# Clear Adobe recent file history
reg delete "HKEY_CURRENT_USER\Software\Adobe\MediaBrowser\MRU" /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_CURRENT_USER\Software\Adobe\MediaBrowser\MRU" /va /f
# Use the same view for every folder in File Explorer
reg delete "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\BagMRU" /f
# Use the same view for every folder in File Explorer
reg delete "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags" /f
# Enable help lookup via F1 (default value)
reg delete "HKEY_CURRENT_USER\Software\Classes\Typelib\{8cec5860-07a1-11d9-b15e-000d56bfe6ee}" /f
# EnableF1HelpKey
reg delete "HKEY_CURRENT_USER\Software\Classes\TypeLib\{8cec5860-07a1-11d9-b15e-000d56bfe6ee}\1.0\0" /f
# Clear Windows Media Player recent activity history
reg delete "HKEY_CURRENT_USER\Software\Gabest\Media Player Classic\Recent File List" /va /f
# Clear the DirectX recent application history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Direct3D\MostRecentApplication" /va /f
# Tweaking settings app
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\International" /v "AcceptLanguage" /f
# Clear the Internet Explorer typed URLs
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\TypedURLs" /va /f
# Clear the Internet Explorer typed URLs
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\TypedURLsTime" /va /f
# Clear the Windows Media Player recent files and URLs
reg delete "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Player\RecentFileList" /va /f
# Clear the Windows Media Player recent files and URLs
reg delete "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Player\RecentURLList" /va /f
# Clear the search assistant history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Search Assistant\ACMru" /va /f
# Clear Windows Search history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Software\Microsoft\Search Assistant\ACMru" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Action Center\Checks" /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Action Center\Providers" /f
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
# Clear the Paint recent files list
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Applets\Paint\Recent File List" /va /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Applets\Regedit" /va /f
# Clear Windows Registry last-accessed key
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Regedit" /v "LastKey" /f
# Clear the Registry Editor favorites
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Regedit\Favorites" /va /f
# Clear the WordPad recent files list
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Wordpad\Recent File List" /va /f
# Run Windows10Debloater (Community)
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" /f
# Removing CloudStore from registry if it exists
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" >nul 2>&1 && reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" /f
# Clear recent application history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedMRU" /va /f
# Clear the recently visited folders history of open and save dialogs
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedPidlMRU" /va /f
# Clear the recently visited folders history of open and save dialogs
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedPidlMRULegacy" /va /f
# Clear the recent files and folders history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSaveMRU" /va /f
# Clear recent files and folders history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSaveMRU" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Clear recent files and folders history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSavePidlMRU" /va /f
# Clear recent files and folders history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSavePidlMRU" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Group files and folders by date modified in the Downloads folder (default value)
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}" /f
# Clear the network drive mapping history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Map Network Drive MRU" /va /f
# Clearing mapped drives cache
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\MountPoints2" /f
# Clear the recent files and folders history
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs" /va /f
# Clearing recent docs
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs" /f
# Clear recent files and folders history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Clear the Run command history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" /va /f
# Clearing command history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" /f
# Clear Windows Search history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\SearchHistory" /va /f
# Clear Windows Search history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\SearchHistory" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Unpin all apps from the taskbar
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband" /v "FavoritesResolve" /f
# Delete quicklaunch items
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband" /v "FavoritesResolve" /f /reg:32
# Clear the File Explorer address bar history
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\TypedPaths" /va /f
# Clearing typed paths
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\TypedPaths" /f
# Clear Windows Search history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\WordWheelQuery" /va /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Ext\Settings\{2781761E-28E1-4109-99FE-B9D127C57AFE}" /f
# Settings ^> Personalization ^> Lock screen ^> Background =^> Picture
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /f
# Post actions
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Sophia" /v "Enabled" /f
# Post actions
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Sophia" /v "ShowBanner" /f
# Post actions
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Sophia" /v "ShowInActionCenter" /f
# Post actions
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.ActionCenter.SmartOptOut" /v "Enable" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v "NoChangingWallpaper" /f
# View the Control Panel icons by category (default value); View the Control Panel icons by large icons; View the Control Panel icons by small icons
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ForceClassicControlPanel" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoChangeStartMenu" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoControlPanel" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoSetTaskbar" /f
# Combine taskbar buttons and always hide labels (default value); Combine taskbar buttons and hide labels when taskbar is full; Combine taskbar buttons and never hide labels
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoTaskGrouping" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThemesTab" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoDispAppearancePage" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoDispScrSavPage" /f
# Disable Defender Antivirus push notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Backup\Windows.Defender" /f
# Disable Security and Maintenance push notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Backup\Windows.SystemToast.SecurityAndMaintenance" /f
# Disable all Windows Security notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Backup\Windows.SystemToast.SecurityCenter" /f
# Disable ctfmon.exe
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "ctfmon.exe" /f /reg:64
# Install KeePassXC
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "KeePassXC" /f /reg:32
# Disable autostart
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "MSMSGS" /f /reg:64
# Disable autostart
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "MsnMsgr" /f /reg:64
# Stop OneDrive from starting with Windows
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "OneDrive" /f
# Disable automatic OneDrive installation
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "OneDriveSetup" /f
# Install Steam
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "Steam" /f /reg:32
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Security and Maintenance\Checks" /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Security and Maintenance\Providers" /f
# Turn off Storage Sense
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /f
# Set taskbar position to the bottom (default value); Set taskbar position to the left; Set taskbar position to the right; Set taskbar position to the top
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "DisableTaskbarPosition" /f
# Expand File Explorer ribbon; Minimize File Explorer ribbon (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "ExplorerRibbonStartsMinimized" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ForceStartSize" /f
# Use Category View for All Apps on Start (default value); Use Grid View for All Apps on Start; Use List View for All Apps on Start
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "HideCategoryView" /f
# Hide Recommended section on Start; Show Recommended section on Start (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "HideRecommendedSection" /f
# Hide the Task view button from the taskbar; Show the Task view button on the taskbar (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "HideTaskViewButton" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "LockedStartLayout" /f
# When I grab a window's title bar and shake it, don't minimize all other windows; When I grab a window's title bar and shake it, don't minimize all other windows (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "NoWindowMinimizingShortcuts" /f
# When I grab a window's title bar and shake it, minimize all other windows; When I grab a window's title bar and shake it, minimize all other windows (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "NoWindowMinimizingShortcuts" /f
# Hide Recommended section on Start; Show most used apps on Start; Show Recommended section on Start (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "ShowOrHideMostUsedApps" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingLockScreen" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingSoundScheme" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingStartMenuBackground" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLockScreenAppNotifications" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLogonBackgroundImage" /f
# Disable Windows AI functions; Enable Windows AI functions (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\WindowsStore" /v "RemoveWindowsStore" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\*\shellex\ContextMenuHandlers\EPP" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AllFilesystemObjects\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AllFilesystemObjects\shellex\PropertySheetHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Disable outdated "Windows Defender Security Center" interface
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AppID\{1111a26d-ef95-4a45-9f55-21e52adf9887}" /f
# Disable Defender Antivirus UAC AMSI provider
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\AppID\{2781761E-28E2-4109-99FE-B9D127C57AFE}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\AppID\{2EB6D15C-5239-41CF-82FB-353D20B816CF}" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\AppID\{2ED83BAA-B2FD-43B1-99BF-E6149C622692}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\AppID\{37096FBE-2F09-4FF6-8507-C6E4E1179893}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\AppID\{4fe95d37-3459-4ecc-ac3e-f7abbe4e8aed}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\AppID\{7E55A26D-EF95-4A45-9F55-21E52ADF9887}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AppId\{a463fcb9-6b1c-4e0d-a80b-a2ca7999e25d}" /f
# Disable Defender Antivirus service communication with apps
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\AppID\{A79DB36D-6218-48e6-9EC9-DCBA9A39BF0F}" /f
# Disable outdated "Windows Defender Security Center" interface
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\AppID\{FDA74D11-C4A6-4577-9F73-D7CA8586E10D}" /f
# Disable Defender Antivirus taskbar notifications
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AppUserModelId\Microsoft.Windows.Defender" /f
# Disable Security and Maintenance taskbar notifications
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AppUserModelId\Windows.ActionCenter.UrgentNotification" /f
# Disable Defender Antivirus taskbar notifications
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AppUserModelId\Windows.Defender" /f
# Disable outdated "Windows Defender Security Center" interface
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AppUserModelId\Windows.Defender.MpUxDlp" /f
# Disable Windows Security taskbar notifications
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AppUserModelId\Windows.Defender.SecurityCenter" /f
# Disable Security and Maintenance taskbar notifications
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AppUserModelId\Windows.SystemToast.SecurityAndMaintenance" /f
# Disable Windows Security taskbar notifications
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\AppUserModelId\Windows.SystemToast.SecurityCenter" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{01afc156-f2eb-4c1c-a722-8550417d396f}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{08728914-3F57-4D52-9E31-49DAECA5A80A}" /f
# Remove "Scan with Defender" from context menu
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{09A47860-11B0-4DA5-AFA5-26D86198A780}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{10964DDD-6A53-4C60-917F-7B5723014344}" /f
# Disable outdated "Windows Defender Security Center" interface
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{13F6A0B6-57AF-4BA7-ACAA-614BC89CA9D8}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{17072F7B-9ABE-4A74-A261-1EB76B55107A}" /f
# Disable Defender Antivirus remote configuration
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{195B4D07-3DE2-4744-BBF2-D90121AE785B}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{1B48339C-D15E-45F3-AD55-A851CB66BE6B}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{2557a77e-882d-4633-960e-0c718670c1c7}" /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{2781761E-28E0-4109-99FE-B9D127C57AFE}" /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{2781761E-28E1-4109-99FE-B9D127C57AFE}" /f
# Disable Defender Antivirus UAC AMSI provider
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{2781761E-28E2-4109-99FE-B9D127C57AFE}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{2981a36e-f22d-11e5-9ce9-5e5517507c66}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{2D15188C-D298-4E10-83B2-64666CCBEBBD}" /f
# Disable outdated "Windows Defender Security Center" interface
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{2DCD7FDB-8809-48E4-8E4F-3157C57CF987}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{2EF44DE8-80C9-42D9-8541-F40EF0862FA3}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{3213CD15-4DF2-415F-83F2-9FC58F3AEB3A}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{3522D7AF-4617-4237-AAD8-5860231FC9BA}" /f
# Disable Defender Antivirus remote commands
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{361290c0-cb1b-49ae-9f3e-ba1cbe5dab35}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{36383E77-35C2-4B45-8277-329E4BEDF47F}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{3886CA90-AB09-49D1-A047-7A62D096D275}" /f
# Disable outdated Internet Explorer SmartScreen Filter component
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{3BC4EE9F-1FC1-44DB-81FA-AD94DEC7AF30}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{3CD3CA1E-2232-4BBF-A733-18B700409DA0}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{434AEC1C-8583-45EC-B88F-750D6F380BC3}" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{450D8FBA-AD25-11D0-98A8-0800361B1103}\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{450D8FBA-AD25-11D0-98A8-0800361B1103}\shellex\PropertySheetHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{45F2C32F-ED16-4C94-8493-D72EF93A051B}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{470B9B9B-0E95-4963-B265-5D58E5808C3D}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{47782907-6A6D-44BC-8872-4E45E994E6F9}" /f
# Disable outdated "Windows Defender Security Center" interface
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{4DB116D1-9B24-4DFC-946B-BFE03E852002}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{5CF41123-E9E6-4AC0-85A7-C4001F513C6A}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{5ffab5c8-9a36-4b65-9fc6-fb69f451f99c}" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{63480537-5d3d-4c42-8ac4-22a2bc016244}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{6CED0DAA-4CDE-49C9-BA3A-AE163DC3D7AF}" /f
# Disable Defender Shell Service
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{6D40A6F9-3D32-4FCB-8A86-BE992E03DC76}" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{72566e27-1abb-4eb3-b4f0-eb431cb1cb32}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{7E66DBEF-2474-4E82-919B-9A855F4C2FE8}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{816A45F9-7406-42BB-B4FA-A655D96F2A8A}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{82345212-6ACA-4B38-8CD7-BF9DE8ED07BD}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{849F5497-5C61-4023-8E10-A28F1A8C6A70}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{88866959-07B0-4ED8-8EF5-54BC7443D28C}" /f
# Disable Defender Antivirus remote commands
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{8a696d12-576b-422e-9712-01b9dd84b446}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{8C38232E-3A45-4A27-92B0-1A16A975F669}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{8C9C0DB7-2CBA-40F1-AFE0-C55740DD91A0}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{8E67B5C5-BAD3-4263-9F80-F769D50884F7}" /f
# Disable outdated "Windows Defender Security Center" interface
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{94F35585-C5D7-4D95-BA71-A745AE76E2E2}" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{9ea82395-e31b-41ca-8df7-ec1cee7194df}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{A2A6D7C6-ECBD-439E-9244-9E784608439F}" /f
# Disable Defender Antivirus service communication with apps
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{A2D75874-6750-4931-94C1-C99D3BC9D0C7}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{a3b3c46c-05d8-429b-bf66-87068b4ce563}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{a463fcb9-6b1c-4e0d-a80b-a2ca7999e25d}" /f
# Disable Defender Antivirus WMI management
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{A7C452EF-8E9F-42EB-9F2B-245613CA0DC9}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{A973E7B2-131B-428E-8B2B-EAE73D731E98}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{AA00FB1F-4EC7-4b09-BDC1-E5D88D291440}" /f
# Disable Security and Maintenance Control Panel applet
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{BB64F8A7-BEE7-4E1A-AB8D-7D8273F7FDB6}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{BD8A8E7D-E42F-434A-8215-C7ECB6C32786}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{C8DFF91D-B243-4797-BAE6-C461B65EDED3}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{CC66E708-C687-42EA-806E-83D41C9D1A5F}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{d5c88c8b-eca2-4921-a2e4-b1a390bad510}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{D5F7E36B-5B38-445D-A50F-439B8FCBB87A}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{D6B0D1EB-456E-48FF-A3E3-F393C74B85DB}" /f
# Disable Defender Antivirus remote commands
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{DACA056E-216A-4FD1-84A6-C306A017ECEC}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{DBF393FC-230C-46CC-8A85-E9C599A81EFB}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{E041C90B-68BA-42C9-991E-477B73A75C90}" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{E2F1C91D-C762-4B5A-A8C1-4734E48C5FF4}" /f
# Disable Defender Shell Service
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{E3C9166D-1D39-4D4E-A45D-BC7BE9B00578}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{E476E4C0-409C-43CD-BBC0-5905B4138494}" /f
# Disable outdated Internet Explorer SmartScreen Filter component
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{E48B2549-D510-4A76-8A5F-FC126A6215F0}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{EDAE4045-CAE6-4706-8973-FA69715B8C10}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{F2102C37-90C3-450C-B3F6-92BE1693BDF2}" /f
# Disable Security and Maintenance desktop features
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{F56F6FDD-AA9D-4618-A949-C1B91AF43B1A}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{F6976CF5-68A8-436C-975A-40BE53616D59}" /f
# Disable Defender Application Guard remote configuration
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{F80FC80C-6A04-46FB-8555-D769E334E9FC}" /f
# Disable "Windows Security Service" interactions
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{F99A566C-42AE-4DE2-AD4D-D297A04C5433}" /f
# Disable outdated "Windows Defender Security Center" interface
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{FDA74D11-C4A6-4577-9F73-D7CA8586E10D}" /f
# Disable Defender for Endpoint remote configuration
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\CLSID\{FEEE9C23-C4E2-4A34-8C73-FE8F9786C8B4}" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\ContextMenuHandlers\EPP" /f
# Remove "Scan with Defender" from context menu
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\ContextMenuHandlers\EPP" /v "(Default)" /f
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
# Remove "Scan with Defender" from context menu
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\ContextMenuHandlers\EPP" /v "(Default)" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\ContextMenuHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\PropertySheetHandlers\Sharing" /f
# Removing Restore Previous Versions from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\PropertySheetHandlers\{596AB062-B4D2-4215-9F74-E9109B0A8153}" /f
# Tweaking registry for customization
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Folder\ShellEx\ContextMenuHandlers\Library Location" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{014a1425-828b-482a-a386-5763b23531c3}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{01afc156-f2eb-4c1c-a722-8550417d396f}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{024E9756-BA6C-4ad1-8321-87BAE78FD0E3}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{0476d69c-f21a-11e5-9ce9-5e5517507c66}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{0A4B1BED-FD27-4932-9094-F0738284DEB4}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{0acabbb8-8f37-4605-9d41-eec1c33eeb95}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{0b3418c4-edbd-5275-a27d-c814665bd20b}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{0cc6fe25-a88b-480d-956a-a9a20bd2c65a}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{16ae6386-0aa2-45fc-aab2-f2ee3a0f3188}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{17966E44-DA6F-4AA9-B30E-5D4CCA5F5933}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{1b988c32-1bc7-52fa-83ba-0b97e79c878b}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{1cf5e433-3cf8-498e-8b5a-f47e23200e07}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{1d5bc3a2-a3ff-4517-bb16-25bf18ef7378}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{206D9C96-ACDF-484B-833E-DEB914565E44}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{235e004e-c711-5d74-8895-25412ca30088}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{29A3AB33-0FD7-44F5-9BFF-C0B6C081FBFB}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{2A23AE77-9BFC-4B7B-8520-2D7B3E4A40B6}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{343baa78-e34f-466c-9ffa-81af5ce4cd34}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{3474d734-3408-4471-a344-a3439343634a}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{377f919e-1b1a-5ca1-9ac0-70f57dcf5f61}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{3901A765-AB91-4ba9-A553-5B8538DEB840}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{3d2eafc0-96d0-4925-9f7d-ff80b168f243}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{418ee892-56f0-4c3b-9238-696ba0cef799}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{48748dc6-576c-47c0-8169-b99cc31a68fe}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{4DCBAFAC-29BA-46B1-80FC-B8BDE3C0AE4D}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{55536524-D1D1-4726-8C7C-04996A1904E7}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{56ed2384-8491-4fbc-8f1d-141faf905d85}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{58d879fe-5b40-46aa-ab68-d146ff6a68a0}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{60f00258-24f8-5460-bb2d-853a614a50ec}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{62F698CB-094A-4C68-9419-8E8C49420E59}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{642D1BFD-FD78-488D-8E3B-AEB1195FE4DE}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{67e7f99b-1b65-4343-825d-eb17c9681805}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{680d04e6-9661-4ac5-b962-58b112ffa5e6}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{69c26f3c-53aa-56cc-818f-4be79004cd02}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{722A338C-6E8E-4E72-AC27-1417FB0C81C2}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{741baa78-e96f-466c-9ffa-81af5ce4cd59}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{7cbc33db-7a53-45c3-a0cc-610292bd7b9e}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{7fdde05c-d2db-495b-b06d-4a8d84f3ab99}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{8025d477-47d3-449c-9350-c676140ee829}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{824f0d64-069c-4383-9107-f18fc40c3ca6}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{8C38232E-3A45-4A27-92B0-1A16A975F669}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{8db6ae56-7ea1-421c-9c22-d3247c12c6c4}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{96AC500C-AED4-561D-BDE8-953520343A2D}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{9ad9b845-b683-493e-8d39-45a56d54617d}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{9B8F6C6E-8A4A-4891-AF63-1A2F50924040}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{a3104ea9-a816-4fdc-860c-75408a04b686}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{A61406C1-997B-4a4b-B622-AA7DACA6D575}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{a774d785-2808-4471-a254-ab93932b61ea}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{aad9a740-4131-5fe0-9888-c925750b8a99}" /f
# Disable Defender Antivirus service communication with apps
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{AC30C2BA-0109-403D-9D8E-140BB470379C}" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Interface\{ac889b17-df54-4854-a439-d7b68d1e16e8}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{ad6db2cf-0c8d-438b-b25d-9a9a82903b2b}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{B066DDE3-445D-45dc-BF2A-BC7BAA74C5C5}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{b2b6814f-02c2-5b0c-9e14-159eb77f4462}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{b387c51b-7fe4-4252-8cd4-585592b4dc7e}" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Interface\{B4C1D279-966E-44E9-A9C5-CCAF4A77023D}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{B529B7F5-76AA-431F-AD7F-1272FEEDFF07}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{c4c9b336-6104-586e-b35c-9f9029afb178}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{c729ad47-6f3a-46f4-af74-3b5c3311e6ed}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{CBBC9C52-0741-4E3C-8E87-711722F8740D}" /f
# Disable Defender Antivirus service communication with apps
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{CDFED399-7999-4309-B064-1EDE04BC580D}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{CF007CA2-F5E3-11E5-9CE9-5E5517507C66}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{d164f201-3f19-588a-a21e-06c60651d335}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{d9dc3975-1062-470a-994c-409151ff8f54}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{db62c52c-dbae-476c-aeac-fa9966e85326}" /f
# Disable Defender Antivirus service communication with apps
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{E2D74550-8E41-460E-BB51-52E1F9522134}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{e406ebb7-b140-562f-bcbc-40f0ef479d38}" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Interface\{e4dc719b-fe77-414f-9dbe-3e4ffea7a7a5}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{E8CE0994-D686-46F8-A719-9EB1436EC690}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{e90aad8b-7f0c-480d-b33e-16779c4cf59d}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{e9444d66-3ff9-5410-8984-f9063f825683}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{f84b2c99-2f3d-5877-bf78-4f40f6bd25c0}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{F896CA54-FE09-4403-86D4-23CB488D81D8}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Interface\{FAE9CE59-7621-4208-8BC3-2ACECD58FED2}" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\LibraryFolder\background\shellex\ContextMenuHandlers\Sharing" /f
# Clear Visual Studio 2022 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\10D17DBA-761D-4CD8-A627-984E75A58700" /f
# Clear Visual Studio 2022 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\1299B4B9-DFCC-476D-98F0-F65A2B46C96D" /f
# Clear Visual Studio 2019 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\41717607-F34E-432C-A138-A3CFD7E25CDA" /f
# Clear Visual Studio 2015 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\4D8CFBCB-2F6A-4AD2-BABF-10E28F6F2C8F" /f
# Clear Visual Studio 2017 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\5C505A59-E312-4B89-9508-E162F8150517" /f
# Clear Visual Studio 2010 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\77550D6B-6352-4E77-9DA3-537419DF564B" /f
# Clear Visual Studio 2022 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\B16F0CF0-8AD1-4A5B-87BC-CB0DBE9C48FC" /f
# Clear Visual Studio 2013 license
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Licenses\E79B3F9C-6543-4897-BBA5-5BFB0A02BB5C" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Microsoft.WaaSMedic" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Microsoft.WaaSMedic.1" /f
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
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\TypeLib\{3ff1aab8-f3d8-11d4-825d-00104b3646c0}" /f
# Disable Defender Antivirus service communication with apps
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\TypeLib\{8C389764-F036-48F2-9AE2-88C260DCF43B}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\TypeLib\{B52A4496-7753-4F74-BE64-C2072E308122}" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\UserLibraryFolder\shellex\ContextMenuHandlers\Sharing" /f
# Disable Defender Antivirus UAC AMSI provider
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Wow6432Node\AppID\{2781761E-28E2-4109-99FE-B9D127C57AFE}" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\AppID\{2ED83BAA-B2FD-43B1-99BF-E6149C622692}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\AppId\{37096FBE-2F09-4FF6-8507-C6E4E1179893}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\AppId\{4fe95d37-3459-4ecc-ac3e-f7abbe4e8aed}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\AppId\{7E55A26D-EF95-4A45-9F55-21E52ADF9887}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\AppId\{a463fcb9-6b1c-4e0d-a80b-a2ca7999e25d}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{01afc156-f2eb-4c1c-a722-8550417d396f}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{17072F7B-9ABE-4A74-A261-1EB76B55107A}" /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\WOW6432Node\CLSID\{2781761E-28E0-4109-99FE-B9D127C57AFE}" /f
# Disable Defender Antivirus UAC AMSI provider
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Wow6432Node\CLSID\{2781761E-28E2-4109-99FE-B9D127C57AFE}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{2981a36e-f22d-11e5-9ce9-5e5517507c66}" /f
# Disable outdated Internet Explorer SmartScreen Filter component
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{3BC4EE9F-1FC1-44DB-81FA-AD94DEC7AF30}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{7E66DBEF-2474-4E82-919B-9A855F4C2FE8}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{8C38232E-3A45-4A27-92B0-1A16A975F669}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{a3b3c46c-05d8-429b-bf66-87068b4ce563}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{a463fcb9-6b1c-4e0d-a80b-a2ca7999e25d}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{A973E7B2-131B-428E-8B2B-EAE73D731E98}" /f
# Disable Windows Security Health data sharing
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{AA00FB1F-4EC7-4b09-BDC1-E5D88D291440}" /f
# Disable Security and Maintenance Control Panel applet
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{BB64F8A7-BEE7-4E1A-AB8D-7D8273F7FDB6}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{d5c88c8b-eca2-4921-a2e4-b1a390bad510}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{D5F7E36B-5B38-445D-A50F-439B8FCBB87A}" /f
# Disable outdated Internet Explorer SmartScreen Filter component
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{E48B2549-D510-4A76-8A5F-FC126A6215F0}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{F2102C37-90C3-450C-B3F6-92BE1693BDF2}" /f
# Disable Security and Maintenance desktop features
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\CLSID\{F56F6FDD-AA9D-4618-A949-C1B91AF43B1A}" /f
# Disable Defender Application Guard remote configuration
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\WOW6432Node\CLSID\{F80FC80C-6A04-46FB-8555-D769E334E9FC}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{014a1425-828b-482a-a386-5763b23531c3}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{01afc156-f2eb-4c1c-a722-8550417d396f}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{024E9756-BA6C-4ad1-8321-87BAE78FD0E3}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{0476d69c-f21a-11e5-9ce9-5e5517507c66}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{0A4B1BED-FD27-4932-9094-F0738284DEB4}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{0acabbb8-8f37-4605-9d41-eec1c33eeb95}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{0b3418c4-edbd-5275-a27d-c814665bd20b}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{0cc6fe25-a88b-480d-956a-a9a20bd2c65a}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{16ae6386-0aa2-45fc-aab2-f2ee3a0f3188}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{17966E44-DA6F-4AA9-B30E-5D4CCA5F5933}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{1b988c32-1bc7-52fa-83ba-0b97e79c878b}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{1cf5e433-3cf8-498e-8b5a-f47e23200e07}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{1d5bc3a2-a3ff-4517-bb16-25bf18ef7378}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{206D9C96-ACDF-484B-833E-DEB914565E44}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{235e004e-c711-5d74-8895-25412ca30088}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{29A3AB33-0FD7-44F5-9BFF-C0B6C081FBFB}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{2A23AE77-9BFC-4B7B-8520-2D7B3E4A40B6}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{343baa78-e34f-466c-9ffa-81af5ce4cd34}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{3474d734-3408-4471-a344-a3439343634a}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{377f919e-1b1a-5ca1-9ac0-70f57dcf5f61}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{3901A765-AB91-4ba9-A553-5B8538DEB840}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{3d2eafc0-96d0-4925-9f7d-ff80b168f243}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{418ee892-56f0-4c3b-9238-696ba0cef799}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{48748dc6-576c-47c0-8169-b99cc31a68fe}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{4DCBAFAC-29BA-46B1-80FC-B8BDE3C0AE4D}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{55536524-D1D1-4726-8C7C-04996A1904E7}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{56ed2384-8491-4fbc-8f1d-141faf905d85}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{58d879fe-5b40-46aa-ab68-d146ff6a68a0}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{60f00258-24f8-5460-bb2d-853a614a50ec}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{62F698CB-094A-4C68-9419-8E8C49420E59}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{642D1BFD-FD78-488D-8E3B-AEB1195FE4DE}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{67e7f99b-1b65-4343-825d-eb17c9681805}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{680d04e6-9661-4ac5-b962-58b112ffa5e6}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{69c26f3c-53aa-56cc-818f-4be79004cd02}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{722A338C-6E8E-4E72-AC27-1417FB0C81C2}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{741baa78-e96f-466c-9ffa-81af5ce4cd59}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{7cbc33db-7a53-45c3-a0cc-610292bd7b9e}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{7fdde05c-d2db-495b-b06d-4a8d84f3ab99}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{8025d477-47d3-449c-9350-c676140ee829}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{824f0d64-069c-4383-9107-f18fc40c3ca6}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{8C38232E-3A45-4A27-92B0-1A16A975F669}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{8db6ae56-7ea1-421c-9c22-d3247c12c6c4}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{96AC500C-AED4-561D-BDE8-953520343A2D}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{9ad9b845-b683-493e-8d39-45a56d54617d}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{9B8F6C6E-8A4A-4891-AF63-1A2F50924040}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{a3104ea9-a816-4fdc-860c-75408a04b686}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{A61406C1-997B-4a4b-B622-AA7DACA6D575}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{a774d785-2808-4471-a254-ab93932b61ea}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{aad9a740-4131-5fe0-9888-c925750b8a99}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{ad6db2cf-0c8d-438b-b25d-9a9a82903b2b}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{B066DDE3-445D-45dc-BF2A-BC7BAA74C5C5}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{b2b6814f-02c2-5b0c-9e14-159eb77f4462}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{b387c51b-7fe4-4252-8cd4-585592b4dc7e}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{B529B7F5-76AA-431F-AD7F-1272FEEDFF07}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{c4c9b336-6104-586e-b35c-9f9029afb178}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{c729ad47-6f3a-46f4-af74-3b5c3311e6ed}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{CBBC9C52-0741-4E3C-8E87-711722F8740D}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{CF007CA2-F5E3-11E5-9CE9-5E5517507C66}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{d164f201-3f19-588a-a21e-06c60651d335}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{d9dc3975-1062-470a-994c-409151ff8f54}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{db62c52c-dbae-476c-aeac-fa9966e85326}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{e406ebb7-b140-562f-bcbc-40f0ef479d38}" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{E8CE0994-D686-46F8-A719-9EB1436EC690}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{e90aad8b-7f0c-480d-b33e-16779c4cf59d}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{e9444d66-3ff9-5410-8984-f9063f825683}" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{f84b2c99-2f3d-5877-bf78-4f40f6bd25c0}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{F896CA54-FE09-4403-86D4-23CB488D81D8}" /f
# Disable Security and Maintenance notification integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\Interface\{FAE9CE59-7621-4208-8BC3-2ACECD58FED2}" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Wow6432Node\TypeLib\{3ff1aab8-f3d8-11d4-825d-00104b3646c0}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\WOW6432Node\TypeLib\{B52A4496-7753-4F74-BE64-C2072E308122}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\wscAPI.WSCDefaultProduct" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\wscAPI.WSCProductList" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\wscAPI.WSCProductList.1" /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\AMSI\Providers\{2781761E-28E0-4109-99FE-B9D127C57AFE}" /f
# Disable Defender Antivirus UAC AMSI provider
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\AMSI\UacProviders\{2781761E-28E2-4109-99FE-B9D127C57AFE}" /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Direct3D\MostRecentApplication" /va /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Extension Validation\{2781761E-28E0-4109-99FE-B9D127C57AFE}" /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Extension Validation\{2781761E-28E1-4109-99FE-B9D127C57AFE}" /f
# Delete Alexa registry entry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Extensions\{c95fe080-8f5d-11d2-a20b-00aa003c157a}" /f /reg:64
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\MediaPlayer\Player\RecentFileList" /va /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\MediaPlayer\Player\RecentURLList" /va /f
# Disable Diagnostics Hub log collection
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\VisualStudio\DiagnosticsHub" /v "LogLevel" /f
# Disable Defender Antivirus data storage location
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "ProductAppDataPath" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags" /v "UpgradeEligible" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Appraiser" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\TelemetryController" /f
# Clearing intranet history
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\NetworkList\Nla\Cache\Intranet" /f
# Clearing network profiles
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\NetworkList\Profiles" /f
# Clearing managed network profiles
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\NetworkList\Signatures\Managed" /f
# Clearing unmanaged network profiles
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\NetworkList\Signatures\Unmanaged" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Svchost\WebThreatDefense" /f
# Disable WGA check at logon
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon\Notify\wgalogon" /f /reg:64
# Settings ^> Privacy ^> General ^> Let apps use advertising ID... =^> Off; Settings ^> Privacy ^> General ^> Let apps use my advertising ID... =^> Off
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /f
# Disable and Reset Advertising ID
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Paint\Recent File List" /va /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Regedit" /va /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Regedit\Favorites" /va /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /f
# Disable Security and Maintenance Control Panel applet
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{BB64F8A7-BEE7-4E1A-AB8D-7D8273F7FDB6}" /f
# Hide Duplicate Removable Drives
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Desktop\NameSpace\DelegateFolders\{F5FB2C77-0E2F-4A16-A381-3E560C68BC83}" /f
# Remove Retail Demo
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{12D4C69E-24AD-4923-BE19-31321C43A767}" /f
# Remove CameraRollLibrary
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{2B20DF75-1EDA-4039-8097-38798227D5B7}" /f
# Remove 3D Objects
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{31C0DD25-9439-4F12-BF41-7FF4EDA38722}" /f
# Remove the recent files and folders view from File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3134ef9c-6b18-4996-ad04-ed5912e00eb5}" /f
# Disable the display of recently used files in Quick Access
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3134ef9c-6b18-4996-ad04-ed5912e00eb5}" /v "(Default)" /f
# Disable Last Used Files and Folders View
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3936E9E4-D92C-4EEE-A85A-BC16D5EA0819}" /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Map Network Drive MRU" /va /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs" /va /f
# Disable Security and Maintenance desktop features
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShellServiceObjects\{F56F6FDD-AA9D-4618-A949-C1B91AF43B1A}" /f
# Remove Windows Defender and the Windows Security app
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" /v "SecurityHealth" /f
# Disable Windows Defender antivirus
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" /v "SecurityHealth" /f /reg:64
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v "NoChangingWallpaper" /f
# Display the recycle bin files delete confirmation dialog; Do not display the recycle bin files delete confirmation dialog (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ConfirmFileDelete" /f
# Always show all icons in the notification area; Hide all icons in the notification area (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoAutoTrayNotify" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoChangeStartMenu" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoControlPanel" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoSetTaskbar" /f
# Combine taskbar buttons and always hide labels (default value); Combine taskbar buttons and hide labels when taskbar is full; Combine taskbar buttons and never hide labels
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoTaskGrouping" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThemesTab" /f
# Install optional features. Internet connection required; Uninstall optional features
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing" /v "RepairContentServerSource" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoDispAppearancePage" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoDispScrSavPage" /f
# Disable Defender Antivirus push notifications
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Applications\Windows.Defender" /f
# Disable Security and Maintenance push notifications
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Applications\Windows.SystemToast.SecurityAndMaintenance" /f
# Disable all Windows Security notifications
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Applications\Windows.SystemToast.SecurityCenter" /f
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /f
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnceEx" /f
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunServices" /f
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunServicesOnce" /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Security and Maintenance\Providers" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Microsoft.OneCore.WebThreatDefense.Configuration.WTDUserSettings" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Microsoft.OneCore.WebThreatDefense.Service.UserSessionServiceManager" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.Internal.Security.SmartScreen.AppReputationService" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.Internal.Security.SmartScreen.EventLogger" /f
# Disable SmartScreen integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.Internal.Security.SmartScreen.UriReputationService" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.Internal.WaaSMedicDocked.CBSHelper" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.SecurityCenter.SecurityAppBroker" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.SecurityCenter.WscBrokerManager" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.SecurityCenter.WscCloudBackupProvider" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.SecurityCenter.WscDataProtection" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.UI.Shell.SecurityAppManager" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsRuntime\Server\WebThreatDefSvc" /f
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\Server\wscsvc" /f
# Disable installation of the "DevHome" app (option only applies for new Windows logins)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\DevHomeUpdate" /f /reg:64
# Prevents installation of DevHome and Outlook:
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\DevHomeUpdate" /f
# Disable installation of the "Outlook (new)" app (option only applies for new Windows logins)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate" /f /reg:64
# Prevents installation of DevHome and Outlook:
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate" /f
# Apply Recommended; Restore Defaults
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferFeatureUpdatesPeriodInDays" /f
# Apply Recommended; Restore Defaults
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferQualityUpdatesPeriodInDays" /f
# REMOVED / DEPRECATED
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "CECPQ2Enabled" /f
# REMOVED / DEPRECATED
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "CECPQ2Enabled" /f
# REMOVED / DEPRECATED
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DefaultPluginsSetting" /f
# REMOVED / DEPRECATED
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "SafeBrowsingEnabled" /f
# REMOVED / DEPRECATED
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShadowStackCrashRollbackBehavior" /f
# REMOVED / DEPRECATED
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TravelAssistanceEnabled" /f
# Enable DNS-over-HTTPS using AdGuard DNS; Enable DNS-over-HTTPS using Cloudflare DNS; Enable DNS-over-HTTPS using Comss.one DNS; Enable DNS-over-HTTPS using Google Public DNS; Enable DNS-over-HTTPS using OpenDNS
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DoHPolicy" /f
# Enable DNS-over-HTTPS using Quad9 DNS; Set default ISP's DNS records (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DoHPolicy" /f
# Enable DNS-over-HTTPS using AdGuard DNS; Enable DNS-over-HTTPS using Cloudflare DNS; Enable DNS-over-HTTPS using Comss.one DNS; Enable DNS-over-HTTPS using Google Public DNS; Enable DNS-over-HTTPS using OpenDNS
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DohPolicySetting" /f
# Enable DNS-over-HTTPS using Quad9 DNS; Set default ISP's DNS records (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DohPolicySetting" /f
# Enable DNS-over-HTTPS using AdGuard DNS; Enable DNS-over-HTTPS using Cloudflare DNS; Enable DNS-over-HTTPS using Comss.one DNS; Enable DNS-over-HTTPS using Google Public DNS; Enable DNS-over-HTTPS using OpenDNS
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DotPolicySetting" /f
# Enable DNS-over-HTTPS using Quad9 DNS; Set default ISP's DNS records (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DotPolicySetting" /f
# Post actions
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /f
# Set taskbar position to the bottom (default value); Set taskbar position to the left; Set taskbar position to the right; Set taskbar position to the top
reg delete "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableTaskbarPosition" /f
# Expand File Explorer ribbon; Minimize File Explorer ribbon (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ExplorerRibbonStartsMinimized" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ForceStartSize" /f
# Use Category View for All Apps on Start (default value); Use Grid View for All Apps on Start; Use List View for All Apps on Start
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideCategoryView" /f
# Hide People on the taskbar; Show People on the taskbar (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HidePeopleBar" /f
# Hide the Task view button from the taskbar; Show the Task view button on the taskbar (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideTaskViewButton" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "LockedStartLayout" /f
# When I grab a window's title bar and shake it, don't minimize all other windows; When I grab a window's title bar and shake it, don't minimize all other windows (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoWindowMinimizingShortcuts" /f
# When I grab a window's title bar and shake it, minimize all other windows; When I grab a window's title bar and shake it, minimize all other windows (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoWindowMinimizingShortcuts" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingLockScreen" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingStartMenuBackground" /f
# Disable Local Security Authority protection (default value); Enable Local Security Authority protection to prevent code injection
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "RunAsPPL" /f
# Hide the search on the taskbar; Show the search box on the taskbar (default value); Show the search icon and label on the taskbar; Show the search icon on the taskbar
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableSearch" /f
# Hide the search on the taskbar; Show the search box on the taskbar (default value); Show the search icon and label on the taskbar; Show the search icon on the taskbar
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "SearchOnTaskbarMode" /f
# Automatically adjust active hours for me based on daily usage; Don't restart as soon as possible to finish updating (default value); Manually adjust active hours (default value); Restart as soon as possible to finish updating
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ActiveHoursEnd" /f
# Automatically adjust active hours for me based on daily usage; Don't restart as soon as possible to finish updating (default value); Manually adjust active hours (default value); Restart as soon as possible to finish updating
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ActiveHoursStart" /f
# Automatically adjust active hours for me based on daily usage; Don't restart as soon as possible to finish updating (default value); Manually adjust active hours (default value); Restart as soon as possible to finish updating
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetActiveHours" /f
# Do not notify me when a restart is required to finish updating (default value); Notify me when a restart is required to finish updating
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetAutoRestartNotificationDisable" /f
# Do not get updates for other apps and services together with Windows updates (default value); Get updates for other apps and services together with Windows updates
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AllowMUUpdateService" /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\AMSI\Providers\{2781761E-28E0-4109-99FE-B9D127C57AFE}" /f
# Disable Security and Maintenance Control Panel applet
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{BB64F8A7-BEE7-4E1A-AB8D-7D8273F7FDB6}" /f
# Enabling Privacy and Security Focused
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3134ef9c-6b18-4996-ad04-ed5912e00eb5}" /f
# Disable the display of recently used files in Quick Access
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3134ef9c-6b18-4996-ad04-ed5912e00eb5}" /v "(Default)" /f
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Run" /f
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\RunOnce" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DefenderApiLogger" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DefenderAuditLogger" /f
# Disabling Windows Update...
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\UsoSvc" /f
# Disabling Windows Update...
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WaaSMedicSVC" /f
# Disable Defender Antivirus boot driver
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\EarlyLaunch" /v "BackupPath" /f
# Disable Defender Antivirus service in Safe Mode
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SafeBoot\Minimal\WinDefend" /f
# Disable Defender Antivirus service in Safe Mode
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SafeBoot\Network\WinDefend" /f
# Clearing app compat cache
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\AppCompatCache" /f
# Clearing USB flags
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\usbflags" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\Diagtrack-Listener" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\SQMLogger" /f
# Clearing USB history
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USBSTOR" /f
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
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\shpamsvc" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SysMain" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TermService" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TrkWks" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TroubleshootingSvc" /f
# Remove miscellaneous services
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "TroubleshootingSvc" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TroubleshootingSvc"') do reg delete "%%K" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UmRdpService" /f
# Disable Defender Antivirus minifilter driver
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdFilter\Instances\WdFilter Instance" /v "Altitude" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport" /f
# Disable Windows Error Reporting
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "wercplsupport" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport"') do reg delete "%%K" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /f
# Disable Windows Error Reporting
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "WerSvc" 2^>nul ^| findstr /b /c:"HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc"') do reg delete "%%K" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wisvc" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WMPNetworkSvc" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /f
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
# Adding privacy settings in registry...; Removing OneDrive...
reg delete "HKEY_USERS\Default\Software\Microsoft\Windows\CurrentVersion\Run" /v "OneDriveSetup" /f

# Add Open with Notepad to Context Menu
reg add "HKEY_CLASSES_ROOT\*\shell\Open with Notepad" /v "Icon" /t REG_SZ /d "\"%%WINDIR%%\System32\notepad.exe\"" /f
# Add Open with Notepad to Context Menu
reg add "HKEY_CLASSES_ROOT\*\shell\Open with Notepad\command" /ve /t REG_SZ /d "notepad.exe %%1" /f
# Add "Take Ownership" in context menu
reg add "HKEY_CLASSES_ROOT\*\shell\runas" /v "HasLUAShield" /t REG_SZ /d "" /f
# Add Take Ownership to the right-click menu
reg add "HKEY_CLASSES_ROOT\*\shell\runas" /v "NoWorkingDirectory" /t REG_SZ /d "" /f
# ShowShareMenu
reg add "HKEY_CLASSES_ROOT\*\shellex\ContextMenuHandlers\ModernSharing" /ve /t REG_SZ /d "{e2bf9676-5f8f-435c-97eb-11607a5bedf7}" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\*\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# Add Copy To Folder to Context Menu
reg add "HKEY_CLASSES_ROOT\AllFilesystemObjects\shellex\ContextMenuHandlers\{C2FBB630-2971-11D1-A18C-00C04FD75D13}" /f
# Add Move To Folder to Context Menu
reg add "HKEY_CLASSES_ROOT\AllFilesystemObjects\shellex\ContextMenuHandlers\{C2FBB631-2971-11D1-A18C-00C04FD75D13}" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Applications\photoviewer.dll\shell\open\command" /f /reg:32
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Applications\photoviewer.dll\shell\open\DropTarget" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\Applications\photoviewer.dll\shell\print" /v "NeverDefault" /t REG_SZ /d "" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\Applications\photoviewer.dll\shell\print" /v "NeverDefault" /t REG_SZ /d "" /f /reg:64
# Post actions
reg add "HKEY_CLASSES_ROOT\AppUserModelId\Sophia" /v "DisplayName" /t REG_SZ /d "Sophia" /f
# Post actions
reg add "HKEY_CLASSES_ROOT\AppUserModelId\Sophia" /v "ShowInSettings" /t REG_DWORD /d "0" /f
# FullDebloat; Uninstall OneDrive
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}\ShellFolder" /f /v "Attributes" /t REG_DWORD /d "0"
# Onedrive =^> Uninstall
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0" /f
# Open the device manager via 'My Computer'
reg query "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager" /f /reg:64
# Open the device manager via 'My Computer'
reg query "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager" /ve /t REG_EXPAND_SZ /d "Device Manager..." /f /reg:64
# Open the device manager via 'My Computer'
reg query "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager" /v "SuppressionPolicy" /t REG_DWORD /d "1073741884" /f /reg:64
# Open the device manager via 'My Computer'
reg query "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager\Command" /ve /t REG_EXPAND_SZ /d "%%windir%%\system32\mmc.exe /s %%SystemRoot%%\system32\devmgmt.msc /s" /f /reg:64
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\CLSID\{679f85cb-0220-4080-b29b-5540cc05aab6}\ShellFolder" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{679f85cb-0220-4080-b29b-5540cc05aab6}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0xA0100000" /f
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
# Tweaking registry for customization
reg query "HKEY_CLASSES_ROOT\CLSID\{B4FB3F98-C1EA-428d-A78A-D1F5659CBA93}\ShellFolder" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{B4FB3F98-C1EA-428d-A78A-D1F5659CBA93}\ShellFolder" /v "Attributes" /t REG_DWORD /d "2962489612" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}\ShellFolder" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0xB0940064" /f
# Tweaking registry for customization
reg query "HKEY_CLASSES_ROOT\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}\ShellFolder" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0xb0940064" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\Directory\Background\shell\cmd" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\cmd" /v "ShowBasedOnVelocityId" /t REG_DWORD /d "0x639bc8" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\Directory\Background\shell\cmdprompt" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\cmdprompt" /v "NoWorkingDirectory" /t REG_SZ /d "" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\Directory\shell\cmd" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\shell\cmd" /v "ShowBasedOnVelocityId" /t REG_DWORD /d "0x639bc8" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\Directory\shell\cmdprompt" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\shell\cmdprompt" /ve /t REG_SZ /d "@shell32.dll,-8506" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\Directory\shell\cmdprompt" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\shell\cmdprompt" /v "NoWorkingDirectory" /t REG_SZ /d "" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\Directory\shell\cmdprompt\command" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\shell\cmdprompt\command" /ve /t REG_SZ /d "cmd.exe /s /k pushd \"%%V\"" /f
# Command line prompt in the context menu
reg query "HKEY_CLASSES_ROOT\Directory\Shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew" /f /reg:64
# Command line prompt in the context menu
reg query "HKEY_CLASSES_ROOT\Directory\Shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew" /ve /t REG_SZ /d "Open commandline prompt here" /f /reg:64
# Command line prompt in the context menu
reg query "HKEY_CLASSES_ROOT\Directory\Shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew\Command" /f /reg:64
# Command line prompt in the context menu
reg query "HKEY_CLASSES_ROOT\Directory\Shell" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew\Command" /ve /t REG_SZ /d "cmd.exe /k cd %%1" /f /reg:64
# Add "Take Ownership" in context menu
reg add "HKEY_CLASSES_ROOT\Directory\shell\runas" /v "HasLUAShield" /t REG_SZ /d "" /f
# Tweaking registry
reg add "HKEY_CLASSES_ROOT\Directory\shell\runas\command" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\Directory\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\Drive\shell\cmdprompt" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Drive\shell\cmdprompt" /ve /t REG_SZ /d "@shell32.dll,-8506" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\Drive\shell\cmdprompt" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Drive\shell\cmdprompt" /v "NoWorkingDirectory" /t REG_SZ /d "" /f
# Adding privacy settings in registry...
reg query "HKEY_CLASSES_ROOT\Drive\shell\cmdprompt\command" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Drive\shell\cmdprompt\command" /ve /t REG_SZ /d "cmd.exe /s /k pushd \"%%V\"" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\Drive\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# ShowIncludeInLibraryMenu
reg add "HKEY_CLASSES_ROOT\Folder\ShellEx\ContextMenuHandlers\Library Location" /ve /t REG_SZ /d "{3dad6c5d-2167-4cae-9914-f99e41c12cfa}" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\giffile\shell\open" /f /reg:32
# UnsetPhotoViewerAssociation
reg query "HKEY_CLASSES_ROOT\giffile\shell\open" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\giffile\shell\open" /v "CommandId" /t REG_SZ /d "IE.File" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\giffile\shell\open\command" /f /reg:32
# UnsetPhotoViewerAssociation
reg query "HKEY_CLASSES_ROOT\giffile\shell\open\command" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\giffile\shell\open\command" /v "DelegateExecute" /t REG_SZ /d "{17FE9752-0B5A-4665-84CD-569794602F5C}" /f
# Always show *.url suffixes
reg query "HKEY_CLASSES_ROOT\InternetShortcut" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\InternetShortcut" /v "AlwaysShowExt" /t REG_SZ /d "" /f /reg:64
# Open photos with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\jpegfile\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\jpegfile\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f /reg:32
# Open photos with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\jpegfile\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\jpegfile\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:32
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\jpegfile\shell\open\command" /f /reg:32
# Always show *.lnk suffixes
reg query "HKEY_CLASSES_ROOT\lnkfile" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\lnkfile" /v "AlwaysShowExt" /t REG_SZ /d "" /f /reg:64
# Microsoft Edge Legacy ^> Settings ^> View advanced settings ^> Send Do Not Track requests =^> On
reg add "HKEY_CLASSES_ROOT\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Microsoft Edge Legacy ^> Settings ^> View advanced settings ^> Show search and site suggestions... =^> Off
reg add "HKEY_CLASSES_ROOT\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy ^> Settings ^> View advanced settings ^> Have Cortana assist me... =^> Off
reg add "HKEY_CLASSES_ROOT\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\ServiceUI" /v "EnableCortana" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy ^> Settings ^> Open new tabs with =^> Top sites
reg add "HKEY_CLASSES_ROOT\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\ServiceUI" /v "NewTabPageDisplayOption" /t REG_DWORD /d "1" /f
# Add Extract to the context menu of Windows Installer (.msi) files
reg add "HKEY_CLASSES_ROOT\Msi.Package\shell\Extract\Command" /ve /t REG_SZ /d "msiexec.exe /a \"%%1\" /qb TARGETDIR=\"%%1 extracted\"" /f
# Open photos with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Paint.Picture\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Paint.Picture\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f /reg:32
# Open photos with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Paint.Picture\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Paint.Picture\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:32
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Paint.Picture\shell\open\command" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF" /v "EditFlags" /t REG_DWORD /d "0x10000" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF" /v "EditFlags" /t REG_DWORD /d "65536" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg" /v "EditFlags" /t REG_DWORD /d "0x10000" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg" /v "EditFlags" /t REG_DWORD /d "65536" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp" /v "EditFlags" /t REG_DWORD /d "0x10000" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp" /v "EditFlags" /t REG_DWORD /d "65536" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f /reg:64
# Always show *.pif suffixes
reg query "HKEY_CLASSES_ROOT\piffile" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\piffile" /v "AlwaysShowExt" /t REG_SZ /d "" /f /reg:64
# Open photos with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\pngfile\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\pngfile\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f /reg:32
# Open photos with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\pngfile\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\pngfile\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:32
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\pngfile\shell\open\command" /f /reg:32
# Always show *.scf suffixes
reg query "HKEY_CLASSES_ROOT\SHCmdFile" /reg:64 >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\SHCmdFile" /v "AlwaysShowExt" /t REG_SZ /d "" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\DropTarget" /v "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /t REG_SZ /d "" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\DropTarget" /v "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /t REG_SZ /d "" /f /reg:64
# Remove Burn ISO from Context Menu
reg add "HKEY_CLASSES_ROOT\Windows.IsoFile\shell\burn" /v "ProgrammaticAccessOnly" /t REG_SZ /d "" /f
# FullDebloat; Uninstall OneDrive
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}\ShellFolder" /f /v "Attributes" /t REG_DWORD /d "0"
# Onedrive =^> Uninstall
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0" /f
# Tweaking registry for customization
reg query "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{B4FB3F98-C1EA-428d-A78A-D1F5659CBA93}\ShellFolder" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{B4FB3F98-C1EA-428d-A78A-D1F5659CBA93}\ShellFolder" /v "Attributes" /t REG_DWORD /d "2962489612" /f
# SetSoundSchemeDefault; SetSoundSchemeNone
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\AppEvents\Schemes\Apps" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do (for /f "delims=" %%L in ('reg query "%%K" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do (reg query "%%L\.Current" >nul 2>&1 || reg add "%%L\.Current" /f))
# SetSoundSchemeDefault
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\AppEvents\Schemes\Apps" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do (for /f "delims=" %%L in ('reg query "%%K" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do (reg query "%%L\.Default" >nul 2>&1 || reg add "%%L\.Default" /f))
# SetSoundSchemeNone
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\AppEvents\Schemes\Apps" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do (for /f "delims=" %%L in ('reg query "%%K" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do (reg query "%%L\.None" >nul 2>&1 || reg add "%%L\.None" /f))
# Set Windows Console Host as default terminal app to host the user interface for command-line applications (default value)
reg add "HKEY_CURRENT_USER\Console\%%Startup" /v "DelegationConsole" /t REG_SZ /d "{B23D10C0-E52E-411E-9D5B-C09FDF709C7D}" /f
# Set Windows Console Host as default terminal app to host the user interface for command-line applications (default value)
reg add "HKEY_CURRENT_USER\Console\%%Startup" /v "DelegationTerminal" /t REG_SZ /d "{B23D10C0-E52E-411E-9D5B-C09FDF709C7D}" /f
# Keep scrollbars always visible
reg add "HKEY_CURRENT_USER\Control Panel\Accessibility" /v "DynamicScrollbars" /t REG_DWORD /d "0" /f
# Underline keyboard shortcuts and access keys
reg add "HKEY_CURRENT_USER\Control Panel\Accessibility\Keyboard Preference" /v "On" /t REG_SZ /d "1" /f
# Tweaking registry
reg query "HKEY_CURRENT_USER\Control Panel\Desktop" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "DpiScalingVer" /t REG_DWORD /d "0x00001018" /f
# Tweaking registry
reg query "HKEY_CURRENT_USER\Control Panel\Desktop" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "Win8DpiScaling" /t REG_DWORD /d "0x00000001" /f
# Window Snapping
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "WindowArrangementActive" /t REG_SZ /d "1" /f
# When I snap a window, do not show what I can snap next to it; When I snap a window, show what I can snap next to it (default value)
reg query "HKEY_CURRENT_USER\Control Panel\Desktop" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "WindowArrangementActive" /t REG_SZ /d "1" /f
# Reduce vertical spacing of the icons on the desktop
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "IconVerticalSpacing" /t REG_SZ /d "-1150" /f /reg:32
# Change Clock and Date formats 24H, metric (Sign out required to see changes)
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "iMeasure" /t REG_SZ /d "0" /f
# Change Clock and Date formats 24H, metric (Sign out required to see changes)
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "iNegCurr" /t REG_SZ /d "1" /f
# Change Clock and Date formats 24H, metric (Sign out required to see changes)
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "iTime" /t REG_SZ /d "1" /f
# Num Lock on Startup
reg add "HKEY_CURRENT_USER\Control Panel\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d "2" /f
# Show all tray icons
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Control Panel\NotifyIconSettings" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "IsPromoted" /t REG_DWORD /d "1" /f
# Adobe Acrobat Reader DC Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\DC\UsageMeasurement" /v "bUsageMeasurement" /t REG_DWORD /d "0" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_CURRENT_USER\Software\Adobe\Adobe ARM\1.0\ARM" /v "iCheck" /t REG_SZ /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_CURRENT_USER\Software\Adobe\Adobe ARM\1.0\ARM" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Adobe\Adobe ARM\1.0\ARM" /v "iCheck" /t REG_SZ /d "0" /f
# Tweaking registry
reg add "HKEY_CURRENT_USER\Software\Classes\.bmp" /f
# Tweaking registry
reg add "HKEY_CURRENT_USER\Software\Classes\.gif" /f
# Tweaking registry
reg add "HKEY_CURRENT_USER\Software\Classes\.ico" /f
# Tweaking registry
reg add "HKEY_CURRENT_USER\Software\Classes\.jpeg" /f
# Tweaking registry
reg add "HKEY_CURRENT_USER\Software\Classes\.jpg" /f
# Tweaking registry
reg add "HKEY_CURRENT_USER\Software\Classes\.png" /f
# Tweaking registry
reg add "HKEY_CURRENT_USER\Software\Classes\.tiff" /f
# Remove OneDrive from the File Explorer sidebar in Windows 10
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f /reg:64
# Remove OneDrive from the File Explorer navigation pane
reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Bring back the full right-click menu
reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /v "" /t REG_SZ /d "" /f
# Bring back the classic right-click menu
reg add "HKEY_CURRENT_USER\SOFTWARE\CLASSES\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /ve /t REG_SZ /d "" /f
# Remove Gallery from the File Explorer navigation pane
reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{e88865ea-0e1c-4e20-9aa6-edcd0212c87c}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Remove Home from the File Explorer navigation pane
reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{f874310e-b6b7-47dc-bc84-b9e6b38f5903}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Disable Edge (Legacy) Books telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# Do not optimize web search results on the task bar for screen reader
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "OptimizeWindowsSearchResultsForScreenReaders" /t REG_DWORD /d "0" /f
# Disable Edge (Legacy) Live Tile data collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Disable form suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "Use FormSuggest" /t REG_SZ /d "no" /f
# Enable Edge (Legacy) SmartScreen warning dismissal
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Disable sites saving protected media licenses on my device
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Privacy" /v "EnableEncryptedMediaExtensions" /t REG_DWORD /d "0" /f
# Disable Edge (Legacy) search suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Disable showing search history
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\ServiceUI\ShowSearchHistory" /ve /t REG_DWORD /d "0" /f
# Use the same view for every folder in File Explorer
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags\AllFolders\Shell" /v "FolderType" /t REG_SZ /d "NotSpecified" /f
# Turn off the F1 Help key
reg add "HKEY_CURRENT_USER\Software\Classes\TypeLib\{8cec5860-07a1-11d9-b15e-000d56bfe6ee}\1.0\0\win32" /ve /t REG_SZ /d "" /f
# Turn off help lookup with the F1 key
reg add "HKEY_CURRENT_USER\Software\Classes\TypeLib\{8cec5860-07a1-11d9-b15e-000d56bfe6ee}\1.0\0\win64" /ve /t REG_SZ /d "" /f
# Remove OneDrive folder from File Explorer
reg add "HKEY_CURRENT_USER\Software\Classes\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Turn off the Help Experience Improvement Program
reg add "HKEY_CURRENT_USER\Software\Microsoft\Assistance\Client\1.0\Settings" /v "ImplicitFeedback" /t REG_DWORD /d "0" /f
# Turn off clipboard sync to other devices through the cloud
reg add "HKEY_CURRENT_USER\Software\Microsoft\Clipboard" /v "CloudClipboardAutomaticUpload" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Clipboard ^> Automatic syncing =^> Never automatically sync text that I copy; Settings ^> System ^> Clipboard ^> Paste text on your other devices... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Clipboard" /v "EnableCloudClipboard" /t REG_DWORD /d "0" /f
# Show Detailed Data Usage
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\DusmSvc\Settings" /v "DisableSystemBucket" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\DusmSvc\Settings" /v "DisableSystemBucket" /t REG_DWORD /d "1" /f
# Disable Windows Defender antivirus
reg add "HKEY_CURRENT_USER\Software\Microsoft\Edge\SmartScreenEnabled" /ve /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Defender antivirus
reg add "HKEY_CURRENT_USER\Software\Microsoft\Edge\SmartScreenPuaEnabled" /ve /t REG_DWORD /d "0" /f /reg:32
# Settings ^> Gaming ^> TruePlay ^> TruePlay =^> Off
reg add "HKEY_CURRENT_USER\Software\Microsoft\Games" /v "EnableXBGM" /t REG_DWORD /d "0" /f
# Disable Hardware Keyboard Word Suggestions
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\Settings" /v "EnableHwkbTextPrediction" /t REG_DWORD /d "0" /f
# Disable Typing Insights
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\Settings" /v "InsightsEnabled" /t REG_DWORD /d "0" /f
# Disable typing insights
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\Settings" /v "InsightsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Multilingual Text Prediction
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\Settings" /v "MultilingualEnabled" /t REG_DWORD /d "0" /f
# Microsoft Cortana Restrictions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Microsoft Cortana Restrictions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# Disable Personalization
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization" /v "HarvestContacts" /t REG_DWORD /d "0" /f /reg:32
# Disable autocomplete in the address bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\AutoComplete" /v "Append Completion" /t REG_SZ /d "no" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\AutoComplete" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\AutoComplete" /v "Append Completion" /t REG_SZ /d "no" /f
# Disable saving passwords
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\IntelliForms" /v "AskUser" /t REG_DWORD /d "0" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\IntelliForms" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\IntelliForms" /v "AskUser" /t REG_DWORD /d "0" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "DisableFirstRunCustomize" /t REG_DWORD /d "1" /f
# Send "Do Not Track" requests
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Send Do Not Track requests from Internet Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Do not autosuggest webforms and passwords anymore.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "FormSuggest Passwords" /t REG_SZ /d "no" /f /reg:64
# Disable saving passwords
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "FormSuggest PW Ask" /t REG_SZ /d "no" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "FormSuggest PW Ask" /t REG_SZ /d "no" /f
# Hide Edge button in Internet Explorer
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "HideNewEdgeButton" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "HideNewEdgeButton" /t REG_DWORD /d "1" /f
# No error reports through the Internet Explorer.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "IEWatsonDisabled" /t REG_DWORD /d "1" /f /reg:64
# Disable automatic updates
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "NoUpdateCheck" /t REG_DWORD /d "1" /f /reg:64
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "RunOnceComplete" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "RunOnceHasShown" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "Search Page" /t REG_SZ /d "http://www.google.com" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "Start Page" /t REG_SZ /d "https://start.duckduckgo.com" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "Start Page Redirect Cache" /t REG_SZ /d "http://www.google.com" /f
# Disable saving passwords
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "Use FormSuggest" /t REG_SZ /d "no" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "Use FormSuggest" /t REG_SZ /d "no" /f
# Do not autosuggest webforms and passwords anymore.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "Use FormSuggest" /t REG_SZ /d "no" /f /reg:64
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes" /v "DefaultScope" /t REG_SZ /d "{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /f
# Disable autocomplete in the address bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes" /v "ShowSearchSuggestionsInAddressGlobal" /t REG_DWORD /d "0" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\SearchScopes" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\SearchScopes" /v "ShowSearchSuggestionsInAddressGlobal" /t REG_DWORD /d "0" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "DisplayName" /t REG_SZ /d "Google" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "FaviconURL" /t REG_SZ /d "http://www.google.com/favicon.ico" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "FaviconURLFallback" /t REG_SZ /d "http://www.google.com/favicon.ico" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "OSDFileURL" /t REG_SZ /d "http://www.iegallery.com/en-us/AddOns/DownloadAddOn?resourceId=813" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "ShowSearchSuggestions" /t REG_DWORD /d "1" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "SuggestionsURL" /t REG_SZ /d "http://clients5.google.com/complete/search?q={searchTerms}&client=ie8&mw={ie:maxWidth}&sh={ie:sectionHeight}&rh={ie:rowHeight}&inputencoding={inputEncoding}&outputencoding={outputEncoding}" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "SuggestionsURLFallback" /t REG_SZ /d "http://clients5.google.com/complete/search?hl={language}&q={searchTerms}&client=ie8&inputencoding={inputEncoding}&outputencoding={outputEncoding}" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "TopResultURLFallback" /t REG_SZ /d "" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes\{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /v "URL" /t REG_SZ /d "http://www.google.com/search?q={searchTerms}&sourceid=ie7&rls=com.microsoft:{language}:{referrer:source}&ie={inputEncoding?}&oe={outputEncoding?}" /f
# Disable Dynamic Lighting
reg add "HKEY_CURRENT_USER\Software\Microsoft\Lighting" /v "AmbientLightingEnabled" /t REG_DWORD /d "0" /f
# Disable Dynamic Lighting
reg add "HKEY_CURRENT_USER\Software\Microsoft\Lighting" /v "ControlledByForegroundApp" /t REG_DWORD /d "0" /f
# Don't add media data to the Media library.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "AutoAddMusicToLibrary" /t REG_DWORD /d "0" /f /reg:64
# Don't get meta data from the internet.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "MetadataRetrieval" /t REG_DWORD /d "0" /f /reg:64
# Disable identification of player by websites
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "SendUserGUID" /t REG_BINARY /d "00" /f /reg:64
# Don't start player in media guide.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "StartInMediaGuide" /t REG_DWORD /d "0" /f /reg:64
# Stop Windows Media Player from sending usage statistics
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services; Enabling Privacy and Security Focused
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d "0" /f
# Don't send information about player usage to microsoft.
reg query "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d "0" /f /reg:64
# Don't lower other sounds during calls
reg add "HKEY_CURRENT_USER\Software\Microsoft\Multimedia\Audio" /v "UserDuckingPreference" /t REG_DWORD /d "3" /f
# Stop Narrator from sending diagnostic and performance data to Microsoft
reg add "HKEY_CURRENT_USER\Software\Microsoft\Narrator\NoRoam" /v "DetailedFeedback" /t REG_DWORD /d "0" /f
# Turn off Narrator online services, such as image descriptions and page titles
reg add "HKEY_CURRENT_USER\Software\Microsoft\Narrator\NoRoam" /v "OnlineServicesEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Narrator\NoRoam" /v "WinEnterLaunchEnabled" /t REG_DWORD /d "0" /f
# Remove "Narrator QuickStart" app
reg add "HKEY_CURRENT_USER\Software\Microsoft\Narrator\QuickStart" /v "SkipQuickStart" /t REG_DWORD /d "1" /f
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
# Turn off the Office 2013 Customer Experience Improvement Program
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
# Disable Microsoft Office client telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Disable Microsoft Office client telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
# Turn off feedback in Microsoft Office 2013
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off logging in Microsoft Office 2013
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Outlook\Options\Calendar" /v "EnableCalendarLogging" /t REG_DWORD /d "0" /f
# Turn off logging in Microsoft Office 2013
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Turn off logging in Microsoft Office 2013
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Turn off the Office 2016 Customer Experience Improvement Program
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
# Disable transmission of personal information to Microsoft via Office
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f /reg:32
# Disable Sending Personal Information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f
# Turn off Microsoft Office telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\16.0\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Turn off Microsoft Office telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\16.0\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
# Turn off feedback in Microsoft Office 2016
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Office feedback ("Send a Smile")
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common\Feedback" /v "enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Office feedback ("Send a Smile")
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f /reg:32
# Disable Option to Include Screenshots and Attachments in Feedback
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
# Disable LinkedIn Features
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common\LinkedIn\OfficeLinkedIn" /v "OfficeLinkedIn" /t REG_DWORD /d "0" /f
# Turn off calendar logging in Microsoft Office 2016
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Options\Calendar" /v "EnableCalendarLogging" /t REG_DWORD /d "0" /f
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Outlook\Options\General" /v "HideNewOutlookToggle" /t REG_DWORD /d "0" /f
# Turn off logging in Microsoft Outlook 2016
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Preferences" /v "UseNewOutlook" /t REG_DWORD /d "1" /f
# Turn off logging in Microsoft Word 2016
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Turn off Microsoft Office telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Disable Office diagnostic data transmission to Microsoft
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f /reg:32
# Turn off Microsoft Office telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
# Prevents users from syncing files from consumer (Microsoft Account based) OneDrive
reg add "HKEY_CURRENT_USER\Software\Microsoft\OneDrive" /v "DisablePersonalSync" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\OneDrive" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\OneDrive" /v "DisablePersonalSync" /t REG_DWORD /d "1" /f
# Disable OneDrive Network Traffic Pre User SignIn
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f
# Disable speech recognition, hands-free and input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Personalization\Settings" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Disable Bluetooth Advertising
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\Bluetooth" /v "AllowAdvertising" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\Bluetooth" /v "AllowAdvertising" /t REG_DWORD /d "0" /f
# Disable Experimentation
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" /t REG_DWORD /d "0" /f
# Disable automatic update of speech data
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Preferences" /v "ModelDownloadAllowed" /t REG_DWORD /d "0" /f
# Disable Cortana on locked device
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationEnableAboveLockscreen" /t REG_DWORD /d "0" /f
# Disable "Hey Cortana" voice activation
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationOn" /t REG_DWORD /d "0" /f
# Deny apps access to voice activation
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off voice activation for apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationEnabled" /t REG_DWORD /d "0" /f
# Deny apps access to voice activation
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationLastUsed" /t REG_DWORD /d "0" /f /reg:32
# Disable the standard app for the headset button
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationLastUsed" /t REG_DWORD /d "0" /f
# Deny apps access to voice activation
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationOnLockScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off voice activation for apps while the system is locked
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationOnLockScreenEnabled" /t REG_DWORD /d "0" /f
# Disable Autocorrection of Misspelled Words
reg add "HKEY_CURRENT_USER\Software\Microsoft\TabletTip\1.7" /v "EnableAutocorrection" /t REG_DWORD /d "0" /f
# Disable spell checker
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\TabletTip\1.7" /v "EnableAutocorrection" /t REG_DWORD /d "0" /f /reg:32
# Disable Highlighting of Misspelled Words
reg add "HKEY_CURRENT_USER\Software\Microsoft\TabletTip\1.7" /v "EnableSpellchecking" /t REG_DWORD /d "0" /f
# Disable spell checker
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\TabletTip\1.7" /v "EnableSpellchecking" /t REG_DWORD /d "0" /f /reg:32
# Turn off text suggestions on the touch keyboard
reg add "HKEY_CURRENT_USER\Software\Microsoft\TabletTip\1.7" /v "EnableTextPrediction" /t REG_DWORD /d "0" /f
# Disable text suggestions on the software keyboard
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\TabletTip\1.7" /v "EnableTextPrediction" /t REG_DWORD /d "0" /f /reg:32
# RDP Unsigned File Warnings - Disable
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Terminal Server Client" /v "RdpLaunchConsentAccepted" /t REG_DWORD /d "1" /f
# Disable Skype telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Tracing\WPPMediaPerApp\Skype" /v "EnableTracing" /t REG_DWORD /d "0" /f
# Disable Skype telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Tracing\WPPMediaPerApp\Skype" /v "WPPFilePath" /t REG_SZ /d "%%SYSTEMDRIVE%%\TEMP\Tracing\WPPMedia" /f
# Disable Skype telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Tracing\WPPMediaPerApp\Skype\ETW" /v "EnableTracing" /t REG_DWORD /d "0" /f
# Disable Skype telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Tracing\WPPMediaPerApp\Skype\ETW" /v "TraceLevelThreshold" /t REG_DWORD /d "0" /f
# Disable Skype telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Tracing\WPPMediaPerApp\Skype\ETW" /v "WPPFilePath" /t REG_SZ /d "%%SYSTEMDRIVE%%\TEMP\WPPMedia" /f
# Turn off Visual Studio telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VisualStudio\Telemetry" /v "TurnOffSwitch" /t REG_DWORD /d "1" /f
# Disable participation in IntelliCode data collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VSCommon\16.0\IntelliCode" /v "DisableRemoteAnalysis" /t REG_DWORD /d "1" /f
# Disable participation in IntelliCode data collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VSCommon\17.0\IntelliCode" /v "DisableRemoteAnalysis" /t REG_DWORD /d "1" /f
# disable location sensor
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /f
# Disable Antimalware Scan Interface (AMSI) for current user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows Script\Settings" /v "AmsiEnable" /t REG_DWORD /d "0" /f
# Do not let apps access my name, picture and other account info
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AccountPicture" /v "AppsReadAccess" /t REG_DWORD /d "0" /f /reg:32
# Enable SmartScreen warning dismissal for Store apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Do not offer the Windows Tour anymore
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Applets\Tour" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Applets\Tour" /v "RunCount" /t REG_DWORD /d "0" /f /reg:64
# Camera lock screen fast access
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Authentication\LogonUI\AccessPage\Camera" /v "CameraEnabled" /t REG_DWORD /d "0" /f /reg:64
# Camera lock screen fast access
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Authentication\LogonUI\AccessPage\Camera" /v "CameraEnabled" /t REG_DWORD /d "0" /f /reg:32
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "Disabled" /t REG_DWORD /d "1" /f
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Stop Store apps from running in the background
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
# Stop Windows apps from running in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f /reg:32
# Stop Windows apps from running in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f /reg:64
# Disable background functionality for the app "Twitter"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "9E2F88E3.Twitter" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Candy Crush"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "king.com.CandyCrushSodaSaga" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "3D Builder"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.3DBuilder" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Money"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.BingFinance" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "News"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.BingNews" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Sports"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.BingSports" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Weather"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.BingWeather" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Phone"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.CommsPhone" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Get Help"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.GetHelp" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "First steps"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Getstarted" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Skype-Video"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Messaging" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "3D Viewer"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Microsoft3DViewer" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Microsoft Edge"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftEdge" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.MicrosoftEdge.Stable_8wekyb3d8bbwe" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.MicrosoftEdge.Stable_8wekyb3d8bbwe" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Disable background functionality for the app "Get Office"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftOfficeHub" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Microsoft Solitaire Collection"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftSolitaireCollection" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Microsoft Sticky Notes"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftStickyNotes" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Paint 3D"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MSPaint" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.MSPaint_8wekyb3d8bbwe" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.MSPaint_8wekyb3d8bbwe" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Disable background functionality for the app "OneNote"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Office.OneNote" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Sway"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Office.Sway" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Wireless credits"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.OneConnect" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Contacts"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.People" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Connect"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.PPIProjection" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Print 3D"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Print3D" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Screen Sketch"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.ScreenSketch" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Skype download"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.SkypeApp" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Photos"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Windows.Photos" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.Windows.Photos_8wekyb3d8bbwe" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.Windows.Photos_8wekyb3d8bbwe" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Disable background functionality for the app "Windows Defender Security Center"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Windows.SecHealthUI" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.Windows.SecHealthUI_cw5n1h2txyewy" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.Windows.SecHealthUI_cw5n1h2txyewy" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Disable background functionality for the app "Alarm and clock"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsAlarms" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Calculator"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsCalculator" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.WindowsCalculator_8wekyb3d8bbwe" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.WindowsCalculator_8wekyb3d8bbwe" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Disable background functionality for the app "Camera"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsCamera" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the apps "Mail" and "Calendar"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "microsoft.windowscommunicationsapps" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Feedback Hub"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsFeedbackHub" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Maps"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsMaps" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Companion phone"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsPhone" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Voice Recorder"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsSoundRecorder" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Deactivate the background functionality for the app "Store"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsStore" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.WindowsStore_8wekyb3d8bbwe" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.WindowsStore_8wekyb3d8bbwe" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Disable background functionality for the app "Xbox"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.XboxApp" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Xbox Gaming Overlay"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.XboxGamingOverlay" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "YourPhone"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.YourPhone" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Groove music"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.ZuneMusic" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Movies and TV shows"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.ZuneVideo" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Contact Support"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Windows.ContactSupport" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Settings"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "windows.immersivecontrolpanel" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\windows.immersivecontrolpanel_cw5n1h2txyewy" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\windows.immersivecontrolpanel_cw5n1h2txyewy" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Settings ^> Devices ^> Bluetooth ^& other devices ^> Show notifications to connect using Swift Pair =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Bluetooth" /v "QuickPair" /t REG_DWORD /d "0" /f
# Stop Windows apps from accessing motion data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\activity" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from reading diagnostic information about other apps
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing diagnostic information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from reading diagnostic information about other apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the calendar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing Bluetooth devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\bluetooth" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from communicating with unpaired (loosely coupled) devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\bluetoothSync" /v "Value" /t REG_SZ /d "Deny" /f
# Turn off sharing and syncing with wireless devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\bluetoothSync" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Access to uncoupled devices
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\bluetoothSync" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the file system
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the file system
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f
# App file system access
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Deny apps access to the radio technology
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from using wireless technology such as cellular data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing messaging
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing messaging
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing messaging
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing contacts
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the document libraries
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the Documents library
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# App documents access
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to downloads folder
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\downloadsFolder" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps access my emails
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing email
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f
# Email
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing an eye tracker
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\gazeInput" /v "Value" /t REG_SZ /d "Deny" /f
# Deny app access to generative AI
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\generativeAI" /v "Value" /t REG_SZ /d "Deny" /f
# Disable the ability for apps to take screenshots
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureProgrammatic" /v "Value" /t REG_SZ /d "Deny" /f
# Disable the ability for desktop apps to take screenshots
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureProgrammatic\NonPackaged" /v "Value" /t REG_SZ /d "Deny" /f
# Disable the ability for apps to take screenshots without borders
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureWithoutBorder" /v "Value" /t REG_SZ /d "Deny" /f
# Disable the ability for desktop apps to take screenshots without margins
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureWithoutBorder\NonPackaged" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to human interface devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanInterfaceDevice" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps the use of the presence sensor
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny app access to presence sensing
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f
# Allow the computer to turn off the network adapters to save power (default value); Do not allow the computer to turn off the network adapters to save power. Not recommended for laptops
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location\NonPackaged" /v "Value" /t REG_SZ /d "Allow" /f
# Stop Windows apps from accessing the microphone
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to music libraries
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to passkeys
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeys" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to the list of stored passkeys
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeysEnumeration" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from making phone calls
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from making phone calls
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f
# App-phone access
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the call history
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the call history
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the call history
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the Pictures folder
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the Pictures library
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# App picture access
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from controlling radios
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from controlling wireless connections
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from controlling radios
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to custom sensors
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\sensors.custom" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to serial ports
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\serialCommunication" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps the use of on-device AI models
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny app access to generative AI
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to USB devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\usb" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing account information
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing account information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing account information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing tasks
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing tasks
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing tasks
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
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
# Disable app access to Wi-Fi information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wifiData" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to Wi-Fi Direct
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wiFiDirect" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> System ^> Shared experiences ^> I can share or receive content from =^> My devices only; Settings ^> System ^> Shared experiences ^> I can share or receive from =^> My devices only
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Let apps on other devices (including linked phones and tablets) open and message... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Share content with a nearby device by using Bluetooth and Wi-Fi =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> I can share or receive content from =^> My devices only; Settings ^> System ^> Shared experiences ^> I can share or receive from =^> My devices only
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP\SettingsPage" /v "BluetoothLastDisabledNearShare" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Let apps on other devices (including linked phones and tablets) open and message... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP\SettingsPage" /v "BluetoothLastDisabledNearShare" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Share content with a nearby device by using Bluetooth and Wi-Fi =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP\SettingsPage" /v "BluetoothLastDisabledNearShare" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> I can share or receive content from =^> My devices only; Settings ^> System ^> Shared experiences ^> I can share or receive from =^> My devices only
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP\SettingsPage" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "1" /f
# Settings ^> System ^> Shared experiences ^> Let apps on other devices (including linked phones and tablets) open and message... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP\SettingsPage" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "1" /f
# Settings ^> System ^> Shared experiences ^> Share content with a nearby device by using Bluetooth and Wi-Fi =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP\SettingsPage" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "1" /f
# Settings ^> System ^> Shared experiences ^> I can share or receive content from =^> My devices only; Settings ^> System ^> Shared experiences ^> I can share or receive from =^> My devices only
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP\SettingsPage" /v "RomeSdkChannelUserAuthzPolicy" /t REG_DWORD /d "1" /f
# Settings ^> System ^> Shared experiences ^> Let apps on other devices (including linked phones and tablets) open and message... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP\SettingsPage" /v "RomeSdkChannelUserAuthzPolicy" /t REG_DWORD /d "1" /f
# Settings ^> System ^> Shared experiences ^> Share content with a nearby device by using Bluetooth and Wi-Fi =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP\SettingsPage" /v "RomeSdkChannelUserAuthzPolicy" /t REG_DWORD /d "1" /f
# Disable Device Usage (Business)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudExperienceHost\Intent\business" /v "Intent" /t REG_DWORD /d "0" /f
# Disable Device Usage (Creativity)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudExperienceHost\Intent\creative" /v "Intent" /t REG_DWORD /d "0" /f
# Disable Device Usage (Entertainment)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudExperienceHost\Intent\entertainment" /v "Intent" /t REG_DWORD /d "0" /f
# Disable Device Usage (Family)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudExperienceHost\Intent\family" /v "Intent" /t REG_DWORD /d "0" /f
# Disable Device Usage (Gaming)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudExperienceHost\Intent\gaming" /v "Intent" /t REG_DWORD /d "0" /f
# Disable Device Usage (School)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudExperienceHost\Intent\schoolwork" /v "Intent" /t REG_DWORD /d "0" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" /v "Version" /t REG_DWORD /d "3" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.bluelightreduction.bluelightreductionstate\Current" /v "Data" /t REG_BINARY /d "02000000eebb9cc5dafdd301000000004342010000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.bluelightreduction.settings\Current" /v "Data" /t REG_BINARY /d "02000000028590f2339cd3010000000043420100ca140e1500ca1e0e0700ca3200ca3c0000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.calling.callfavorites\Current" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.calling.callhistory\Current" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.curatedtilecollection.rootcollection\Current" /v "Data" /t REG_BINARY /d "020000004e1369f3339cd30100000000434201000b0a02120e530074006100720074002e00540069006c0065004700720069006400001211530074006100720074002e00530075006700670065007300740069006f006e0073000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.messaging.settings\Current" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.notifications.quiethourssettings\Current" /v "Data" /t REG_BINARY /d "0200000016f9d75d3e9cd3010000000043420100c20a01d214284d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e0055006e00720065007300740072006900630074006500640000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.placeholdertilecollection\Current" /v "Data" /t REG_BINARY /d "02000000d6b219d13a9cd30100000000434201000d120a073050007e00410032003700380041004200300044002e004400690073006e00650079004d0061006700690063004b0069006e00670064006f006d0073005f0068003600610064006b0079003700670062006600360033006d002100410070007000123050007e00410032003700380041004200300044002e004400690073006e00650079004d0061006700690063004b0069006e00670064006f006d0073005f0068003600610064006b0079003700670062006600360033006d002100410070007000d20a154400690073006e006500790020004d00610067006900630020004b0069006e00670064006f006d007300d214072300310030003000450037004500d21e056c006900670068007400c62801d26e0c39004e0042004c00470047004800360042004e0047003300d278043000300031003000d28c2a410032003700380041004200300044002e004400690073006e00650079004d0061006700690063004b0069006e00670064006f006d0073005f0068003600610064006b0079003700670062006600360033006d00d09606cac812267b00460030003700300039003900350037002d0030003700310030002d0034003000450036002d0041004200350030002d003700410039004300320032003500310033003400370036007d0000ec2c0112010741006c006c004100700070007300002b50007e00410032003700380041004200300044002e004d0061007200630068006f00660045006d00700069007200650073005f0068003600610064006b0079003700670062006600360033006d002100410070007000122b50007e00410032003700380041004200300044002e004d0061007200630068006f00660045006d00700069007200650073005f0068003600610064006b0079003700670062006600360033006d002100410070007000d20a1e4d00610072006300680020006f006600200045006d00700069007200650073003a00200057006100720020006f00660020004c006f00720064007300d214072300300030003000300030003000d21e056c006900670068007400c62801d26e0c39004e0042004c00470047004800330033005a0044005600d278043000300031003000d28c25410032003700380041004200300044002e004d0061007200630068006f00660045006d00700069007200650073005f0068003600610064006b0079003700670062006600360033006d00d09606cac812267b00410032003500440034003300410044002d0044003500360031002d0034003300330038002d0042003600450032002d003500320033004100340041004600390044003700370036007d0000ec2c0112010741006c006c004100700070007300002c50007e004d006900630072006f0073006f00660074002e00420069006e0067004e006500770073005f003800770065006b007900620033006400380062006200770065002100410070007000650078004e00650077007300122c50007e004d006900630072006f0073006f00660074002e00420069006e0067004e006500770073005f003800770065006b007900620033006400380062006200770065002100410070007000650078004e00650077007300d20a084d0053004e0020004e00650077007300d214072300440031003300340033003800d21e056c006900670068007400c62801c24601d26e0c390057005a0044004e004300520046004800560046005700d278043000300031003000d28c204d006900630072006f0073006f00660074002e00420069006e0067004e006500770073005f003800770065006b00790062003300640038006200620077006500d09606cac812267b00310038003500460030004300310045002d0044003000300044002d0034004400420034002d0039004300380034002d003800340042003300410038003000440030003500350036007d0000ec2c0112010741006c006c004100700070007300002e50007e00530070006f007400690066007900410042002e00530070006f0074006900660079004d0075007300690063005f007a00700064006e0065006b00640072007a0072006500610030002100530070006f007400690066007900122e50007e00530070006f007400690066007900410042002e00530070006f0074006900660079004d0075007300690063005f007a00700064006e0065006b00640072007a0072006500610030002100530070006f007400690066007900d20a0d530070006f00740069006600790020004d007500730069006300d214072300310065006400370036003000d21e056c006900670068007400c62801d26e0c39004e0043004200430053005a0053004a00520053004200d278043000300031003000d28c24530070006f007400690066007900410042002e00530070006f0074006900660079004d0075007300690063005f007a00700064006e0065006b00640072007a007200650061003000d09606cac812267b00360033004200300041003900420031002d0030004400350030002d0034004200330046002d0042003800380033002d003700430031003000390031003300440045003900370043007d0000ec2c0112010741006c006c004100700070007300001f50007e00580049004e004700410047002e00580049004e0047005f0078007000660067003300660037006500390061006e00350032002100410070007000121f50007e00580049004e004700410047002e00580049004e0047005f0078007000660067003300660037006500390061006e00350032002100410070007000d20a04580049004e004700d214072300460046004600460046004600d21e056c006900670068007400c62801d26e0c390057005a0044004e00430052004400580042004b004300d278043000300031003000d28c19580049004e004700410047002e00580049004e0047005f0078007000660067003300660037006500390061006e0035003200d09606cac812267b00370041003500330041003500380042002d0044003800330031002d0034003400310030002d0038003300380046002d003800430046003900370046003900430036003900320030007d0000ec2c0112010741006c006c004100700070007300002d50007e006b0069006e0067002e0063006f006d002e0042007500620062006c00650057006900740063006800330053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000122d50007e006b0069006e0067002e0063006f006d002e0042007500620062006c00650057006900740063006800330053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000d20a1342007500620062006c0065002000570069007400630068002000330020005300610067006100d2140b7400720061006e00730070006100720065006e007400d21e056c006900670068007400c62801d26e0c3900500048004e004200370031004d004b00520034004a00d278043000300031003000d28c276b0069006e0067002e0063006f006d002e0042007500620062006c00650057006900740063006800330053006100670061005f006b006700710076006e0079006d00790066007600730033003200d09606cac812267b00420039003100420046004300340033002d0032003000310036002d0034003600380045002d0038003400300033002d004400320038004600460039004100410035004300350032007d0000ec2c0112010741006c006c004100700070007300002f50007e006b0069006e0067002e0063006f006d002e00430061006e00640079004300720075007300680053006f006400610053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000122f50007e006b0069006e0067002e0063006f006d002e00430061006e00640079004300720075007300680053006f006400610053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000d20a15430061006e0064007900200043007200750073006800200053006f006400610020005300610067006100d2140b7400720061006e00730070006100720065006e007400d21e056c006900670068007400c62801d26e0c39004e0042004c0047004700480031005a00520050005600d278043000300031003000d28c296b0069006e0067002e0063006f006d002e00430061006e00640079004300720075007300680053006f006400610053006100670061005f006b006700710076006e0079006d00790066007600730033003200d09606cac812267b00330044003100430046003300380042002d0046003200330035002d0034004600410036002d0041003400460031002d003000300039004400300043003600340037004500350038007d0000ec2c0112010741006c006c0041007000700073000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.platform.partitioning.activepartitions\Current" /v "Data" /t REG_BINARY /d "020000001038b95c3e9cd30100000000434201000d10120104267b00460031003300390030003400390045002d0035003900300038002d0034003900420043002d0039004200390038002d003100350046004200350045003800430039003000320045007d0000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.platform.partitioning.systempartitionindex\Current" /v "Data" /t REG_BINARY /d "02000000c3ac3acc439cd30100000000434201000d030a01020d120a01267b00460031003300390030003400390045002d0035003900300038002d0034003900420043002d0039004200390038002d003100350046004200350045003800430039003000320045007d004a094457696e646f77732e446174612e506c6174666f726d2e506172746974696f6e696e672e446576696365457870657269656e6365506172746974696f6e4d6574616461746126c1a8e4e5e587e7e9010110022a048014430300006c09012657696e646f77732e446174612e506c616365686f6c64657254696c65436f6c6c656374696f6e000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.signals.registrations\Current" /v "Data" /t REG_BINARY /d "02000000aa87774d5531d401000000004342010000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.unifiedtile.localstartglobalproperties\Current" /v "Data" /t REG_BINARY /d "020000005a7f50f3339cd301000000004342010000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.unifiedtile.localstartvolatiletilepropertiesmap\Current" /v "Data" /t REG_BINARY /d "020000000cfa8f423a9cd30100000000434201000d120a0c2850007e004d004900430052004f0053004f00460054002e0047004500540053005400410052005400450044005f003800570045004b005900420033004400380042004200570045002100410050005000c70a1ab76d3cc61eb8d5ed93bb86e7e901003550007e004d004900430052004f0053004f00460054002e004d004900430052004f0053004f004600540045004400470045005f003800570045004b0059004200330044003800420042005700450021004d004900430052004f0053004f00460054004500440047004500c70a036b9c3ac51404c61ee0b4be94a487e7e901003250007e004d004900430052004f0053004f00460054002e004d004900430052004f0053004f004600540053005400490043004b0059004e004f005400450053005f003800570045004b005900420033004400380042004200570045002100410050005000c70a6d4a163cc61eb8d5ed93bb86e7e901004750007e004d004900430052004f0053004f00460054002e00500045004f0050004c0045005f003800570045004b00590042003300440038004200420057004500210058003400430037004100330042003700440059003200310038003800590034003600440034005900410033003600320059003100390041004300350041003500380030003500450035005800c70a99252c3cc61eb8d5ed93bb86e7e901002f50007e004d004900430052004f0053004f00460054002e00570049004e0044004f0057005300430041004c00430055004c00410054004f0052005f003800570045004b005900420033004400380042004200570045002100410050005000c70a2d28d53bc61eb8d5ed93bb86e7e901003050007e004d004900430052004f0053004f00460054002e00570049004e0044004f005700530046004500450044004200410043004b004800550042005f003800570045004b005900420033004400380042004200570045002100410050005000c70aeddb573cc61eb8d5ed93bb86e7e901002950007e004d004900430052004f0053004f00460054002e00570049004e0044004f00570053004d004100500053005f003800570045004b005900420033004400380042004200570045002100410050005000c70ac200423cc61eb8d5ed93bb86e7e901001c57007e004d004900430052004f0053004f00460054002e00570049004e0044004f00570053002e004500580050004c004f00520045005200c70a347f223ac51404c61ed093e185de86e7e901003457007e007b00310041004300310034004500370037002d0030003200450037002d0034004500350044002d0042003700340034002d003200450042003100410045003500310039003800420037007d005c004d0053005000410049004e0054002e00450058004500c70a7db7983bc61eb8d5ed93bb86e7e901003457007e007b00310041004300310034004500370037002d0030003200450037002d0034004500350044002d0042003700340034002d003200450042003100410045003500310039003800420037007d005c004e004f00540045005000410044002e00450058004500c70abaa4613bc61eb8d5ed93bb86e7e901003957007e007b00310041004300310034004500370037002d0030003200450037002d0034004500350044002d0042003700340034002d003200450042003100410045003500310039003800420037007d005c0053004e0049005000500049004e00470054004f004f004c002e00450058004500c70ac181e83bc61eb8d5ed93bb86e7e901007057007e007b00370043003500410034003000450046002d0041003000460042002d0034004200460043002d0038003700340041002d004300300046003200450030004200390046004100380045007d005c00520041005a00450052005c00530059004e00410050005300450033005c00570050004600550049005c004600520041004d00450057004f0052004b005c00520041005a00450052002000530059004e00410050005300450020003300200048004f00530054005c00520041005a00450052002000530059004e004100500053004500200033002e00450058004500c70a333c9539c51402c61ea09bf1dbd786e7e9010000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.unifiedtile.startglobalproperties\Current" /v "Data" /t REG_BINARY /d "02000000ef9363f3339cd3010000000043420100cb320a01058691cc930524aaa30144c38401669ff79db187cbd1acd40100c23c0100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$0$windows.data.notifications.quietmoment\Current" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$1$windows.data.notifications.quietmoment\Current" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$2$windows.data.notifications.quietmoment\Current" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$3$windows.data.notifications.quietmoment\Current" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.curatedtilecollection.tilecollectioncontainer\Current" /v "Data" /t REG_BINARY /d "020000003d611be04a9cd30100000000434201000b0a05120e530074006100720074002e00540069006c0065004700720069006400001211530074006100720074002e00530075006700670065007300740069006f006e0073000012154c006f0063006b00530063007200650065006e00500069006e006e0065006400540069006c006500730000120947007200610076006500790061007200640000120a41006300740069007600690074006900650073000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.placeholdertilecollection\Current" /v "Data" /t REG_BINARY /d "02000000c8fbda88da21d40100000000434201000d120a073b50007e0034003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f00310073006400640037007900610077007600670036006e00650021004500610072005400720075006d00700065007400123b50007e0034003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f00310073006400640037007900610077007600670036006e00650021004500610072005400720075006d00700065007400d20a0a4500610072005400720075006d00700065007400d2140b7400720061006e00730070006100720065006e007400c62801d26e0c39004e0042004c0047004700480035003100360058005000d28c2e34003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f00310073006400640037007900610077007600670036006e006500cac812267b00350037004500460045003700450032002d0039003900320042002d0034003100320033002d0039003000390032002d003600310031003600330035004100370036003500330043007d0000ec2c0112010741006c006c004100700070007300003550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500123550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500cac812267b00300031003000430046004600310044002d0031004300330041002d0034003500330038002d0039003200300045002d003200340039004400430037004500430042003100300039007d0000ec2c0112010741006c006c004100700070007300002c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b007900620033006400380062006200770065002100410070007000122c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b007900620033006400380062006200770065002100410070007000d20a104d006900630072006f0073006f00660074002000500068006f0074006f007300d2140b7400720061006e00730070006100720065006e007400c62801d26e0c390057005a0044004e004300520046004a00420048003400d28c264d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b00790062003300640038006200620077006500cac812267b00350032003800430034003100460044002d0033004500460039002d0034003200410042002d0042004100360035002d004500450036004100310032004600380044003400460041007d0000ec2c0112010741006c006c004100700070007300003050007e004d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f003800770065006b007900620033006400380062006200770065002100410070007000123050007e004d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f003800770065006b007900620033006400380062006200770065002100410070007000d20a0c46006500650064006200610063006b002000480075006200d2140b7400720061006e00730070006100720065006e007400c62801d26e0c39004e0042004c0047004700480034005200330032004e00d28c2a4d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f003800770065006b00790062003300640038006200620077006500cac812267b00380036004400450045003400450031002d0046003700330030002d0034004500310039002d0041003900460045002d003900430043003000370031004400410033003700420034007d0000ec2c0112010741006c006c004100700070007300002a50007e004f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f003400330074006b00630036006e006d0079006b006d00620036002100410070007000122a50007e004f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f003400330074006b00630036006e006d0079006b006d00620036002100410070007000d20a1253007000650065006400740065007300740020006200790020004f006f006b006c006100d214072300300030003000300030003000c62801d26e0c39004e0042004c0047004700480034005a0031004a004300d28c244f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f003400330074006b00630036006e006d0079006b006d0062003600cac812267b00410041003900310043003500320044002d0032003600350035002d0034004100460034002d0041003800430037002d003600300038003200320031003700410034003200300041007d0000ec2c0112010741006c006c004100700070007300003a50007e0053006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f003200780063003600330078006e0033003000360064006e0077002100410070007000123a50007e0053006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f003200780063003600330078006e0033003000360064006e0077002100410070007000d20a1d53006f0075006e00640043006c006f0075006400200066006f0072002000570069006e0064006f00770073002000280042006500740061002900d2140b7400720061006e00730070006100720065006e007400c62801d26e0c39004e0056004a0042005400320039004200330036004c00d28c3453006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f003200780063003600330078006e0033003000360064006e007700cac812267b00460032003500340038004500420046002d0030003400440041002d0034004400380042002d0041004400430031002d004300440031003700370039003100420041004200330045007d0000ec2c0112010741006c006c004100700070007300002850007e00580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0034006e003200680070006d00780077007200760072003600700021004b006f0064006900122850007e00580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0034006e003200680070006d00780077007200760072003600700021004b006f0064006900d20a044b006f0064006900d2140b7400720061006e00730070006100720065006e007400d26e0c39004e0042004c0047004700480034005400380039003200d28c21580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0034006e003200680070006d007800770072007600720036007000cac812267b00350042003300300033003000320043002d0036004200440035002d0034004300450042002d0042004400320041002d004400350039004500360046004100410032004300390042007d0000ec2c0112010741006c006c0041007000700073000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.placeholdertilecollectionlocal\Current" /v "Data" /t REG_BINARY /d "02000000d2dadf948331d40100000000434201000d120a073b50007e0034003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f00310073006400640037007900610077007600670036006e00650021004500610072005400720075006d00700065007400123b34003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f0031002e0035002e0032002e0030005f007800380036005f005f00310073006400640037007900610077007600670036006e006500d00a06d01e02d02802003550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500d00a06c21501002c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b00790062003300640038006200620077006500210041007000700012464d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f0032003000310038002e00310038003000320032002e00310035003800310030002e0031003000300030005f006e00650075007400720061006c005f007e005f003800770065006b00790062003300640038006200620077006500d00a06d01e02d02802003050007e004d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f003800770065006b00790062003300640038006200620077006500210041007000700012434d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f0032003000310038002e003400320035002e003600350037002e0030005f006e00650075007400720061006c005f007e005f003800770065006b00790062003300640038006200620077006500d00a06d01e02d02802002a50007e004f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f003400330074006b00630036006e006d0079006b006d0062003600210041007000700012374f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f0031002e0035002e00380037002e0030005f006e00650075007400720061006c005f007e005f003400330074006b00630036006e006d0079006b006d0062003600d00a06d01e02d02802003a50007e0053006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f003200780063003600330078006e0033003000360064006e0077002100410070007000124753006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f0031002e0031002e00330035002e0030005f006e00650075007400720061006c005f007e005f003200780063003600330078006e0033003000360064006e007700d00a06d01e02d02802002850007e00580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0034006e003200680070006d00780077007200760072003600700021004b006f0064006900123c580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0032003000310037002e0031003200310039002e0031003200340034002e0030005f006e00650075007400720061006c005f007e005f0034006e003200680070006d007800770072007600720036007000d00a06d028020000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.unifiedtile.curatedtilecollectionsmanagerdata\Current" /v "Data" /t REG_BINARY /d "02000000bba174883e9cd30100000000434201000d120a0224410073007300690067006e00650064004100630063006500730073002e0041006c006c006f0077006500640041006c006c004100700070004c0069007300740028002e002a0029001014d2140336002e003300d21e0531003700300032003500000e530074006100720074002e00540069006c00650047007200690064001014d2140336002e003300d21e05310037003000320035000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.unifiedtile.localstartglobalproperties\Current" /v "Data" /t REG_BINARY /d "020000005a7f50f3339cd301000000004342010000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.unifiedtile.startglobalproperties\Current" /v "Data" /t REG_BINARY /d "020000003cde7f7aa1dfd3010000000043420100c21401cb320a02058691cc930524aaa30144c38401669ff79db187cbd1acd4010005bcc9a8a401248cac034489850166a081bacbbdd7a8a4820100c23c01c24601c55a0100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$activities$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "0200000023aa31e04a9cd30100000000434201000a0a00ca3200cc831202267b00340044004600310030003100440038002d0036003300370033002d0034004500330033002d0041003700430041002d003700340035004500370036003700360030003800330038007d00267b00350031003900340034003400360032002d0033003900420046002d0034003100420039002d0038003200310041002d003100460033004500340037004500330044004300300034007d0000cd0a120a02267b00340044004600310030003100440038002d0036003300370033002d0034004500330033002d0041003700430041002d003700340035004500370036003700360030003800330038007d000a05d883c4ef0424f3c60144b39c0166a795d3f3e5ce9d843800d20a2c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b007900620033006400380062006200770065002100410070007000ca1400ca1e0000267b00350031003900340034003400360032002d0033003900420046002d0034003100420039002d0038003200310041002d003100460033004500340037004500330044004300300034007d000a05e288d18c0524bf7344b983016682b5fcf0f3e8b8ee0400d20a3550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500ca1400ca1e000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$graveyard$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "0200000033416fe6dae6d30100000000434201000a0a00ca3200cc831201267b00300041003100390039003200310042002d0039003800390033002d0034004500360043002d0041003500390039002d004100350032004100440041003100330046004200420034007d0000cd0a120a01267b00300041003100390039003200310042002d0039003800390033002d0034004500360043002d0041003500390039002d004100350032004100440041003100330046004200420034007d000a059ba4e6502493b10244ec9c0166a5b396d5a2fbc4fdb40100d20a2a57007e003a003a007b00360034003500460046003000340030002d0035003000380031002d0031003000310042002d0039004600300038002d003000300041004100300030003200460039003500340045007d00ca14100400ca1e1004300400c23201cdc8121202166700720061007600650079006100720064005f0063006f006c006c0065006300740069006f006e00490064000e530074006100720074002e00540069006c0065004700720069006400126700720061007600650079006100720064005f0070006100720065006e00740049006400267b00410036003500330037003900300042002d0043003600380031002d0034003700330030002d0039004400360037002d003100350043004400310034004600430038004200330034007d000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$lockscreenpinnedtiles$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "0200000097b0d3df4a9cd30100000000434201000a0a00ca32000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$start.suggestions$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "020000005c27bf5c3e9cd30100000000434201000a0a00d0140cca32000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$start.tilegrid$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "020000002af9d6859431d40100000000434201000a0a00d0140cd01e02d02802ca3200cb8c0a0312267b00410036003500330037003900300042002d0043003600380031002d0034003700330030002d0039004400360037002d003100350043004400310034004600430038004200330034007d000012267b00320031004300430031003900350035002d0033003200300042002d0034003900300038002d0039003900440046002d003500440041003800330037003700330046004400320045007d000012267b00410031004500440045003600440045002d0033003400410034002d0034003600360035002d0039003200340041002d003400360042003500310044004600340041003100440039007d0000cc8d1201267b00380046003800370033003100380037002d0044003500390043002d0034004200450044002d0041003700310032002d004400330046003800420039003800440041003400430036007d00e22c010100cd0a120a03267b00300045003100420044003900460033002d0039004100360042002d0034003500370030002d0039003000380039002d004100440032003800430035004200410030003400380044007d000a05f3b3ef7024ebb40244f08a01669093b6c5d2d8ae828d0100d20a2f50007e004d006900630072006f0073006f00660074002e00570069006e0064006f0077007300430061006c00630075006c00610074006f0072005f003800770065006b007900620033006400380062006200770065002100410070007000ca14100400ca1e1004300400c2320100267b00410033004200440044003100320043002d0033004100380039002d0034003900410043002d0039003800420038002d004400340046003000390042004200380039003600440045007d000a05aca2f79d0a24897544ac93016698f1d286bf93aecbde0100d20a3550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500ca1400ca1e1004300400c2320100267b00450037003000340036003000440037002d0045003700450046002d0034004500370033002d0042003900300036002d004100390037004100340030004500320031003700360033007d000a05d7c191b80e24efcf0344f39c0166b98da4d587c8f88b6300d20a2a50007e004d006900630072006f0073006f00660074002e00570069006e0064006f0077007300530074006f00720065005f003800770065006b007900620033006400380062006200770065002100410070007000ca14100800ca1e1004300400c2320100cd14120a02267b00380046003800370033003100380037002d0044003500390043002d0034004200450044002d0041003700310032002d004400330046003800420039003800440041003400430036007d000a0587e39cfc08249cab0344ed970166a7a5ccc69fb7a3d2c60100d20a0553007400610072007400ca1e00cc3d1203267b00300045003100420044003900460033002d0039004100360042002d0034003500370030002d0039003000380039002d004100440032003800430035004200410030003400380044007d00267b00410033004200440044003100320043002d0033004100380039002d0034003900410043002d0039003800420038002d004400340046003000390042004200380039003600440045007d00267b00450037003000340036003000440037002d0045003700450046002d0034004500370033002d0042003900300036002d004100390037004100340030004500320031003700360033007d00ca500000267b00410036003500330037003900300042002d0043003600380031002d0034003700330030002d0039004400360037002d003100350043004400310034004600430038004200330034007d000a058bf2cdb20a24818d0344b08e01669dcfd5e8cc82ffc53400ca1e300600cb3c0a0512267b00370046003100430032003700380030002d0039003400350042002d0034003600370039002d0038003200360042002d003100340033003400350043003100450030003200380044007d000012267b00370035003200350038003600370046002d0037003500410033002d0034003100390037002d0038004200350041002d003200450031003300350035003500430033003900350037007d000012267b00460033004100310036003100380045002d0046004500380039002d0034004400420041002d0041003100460045002d004600370038003400350043003900390037003100460039007d000012267b00330032003900360045004200340034002d0046003000360044002d0034004600410036002d0038004400440043002d003500460041003300320030003000450037003400360045007d000012267b00340032003000330034004200340039002d0034003400390043002d0034003600380030002d0041003300350037002d003200310037004300310043004400300037003400300033007d0000ca50000000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$microsoft.quiethoursprofile.alarmsonly$windows.data.notifications.quiethoursprofile\Current" /v "Data" /t REG_BINARY /d "0200000066bf4a32419cd3010000000043420100c20a01cd14060204000001000200030000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$microsoft.quiethoursprofile.priorityonly$windows.data.notifications.quiethoursprofile\Current" /v "Data" /t REG_BINARY /d "020000003adf4b32419cd3010000000043420100c20a01cd14060204000101010201030100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$microsoft.quiethoursprofile.unrestricted$windows.data.notifications.quiethoursprofile\Current" /v "Data" /t REG_BINARY /d "020000004fee71a33f9cd3010000000043420100c20a01cd14060204000101010201030100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$quietmoment0$windows.data.notifications.quietmoment\Current" /v "Data" /t REG_BINARY /d "02000000d690d85d3e9cd3010000000043420100c20a01d21e284d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e005000720069006f0072006900740079004f006e006c007900c22801d13280e0aa8a9930d13c80e0f6c5d50e00" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$quietmoment1$windows.data.notifications.quietmoment\Current" /v "Data" /t REG_BINARY /d "02000000b4acd95d3e9cd3010000000043420100c20a01c21401d21e264d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e0041006c00610072006d0073004f006e006c007900c2280100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$quietmoment2$windows.data.notifications.quietmoment\Current" /v "Data" /t REG_BINARY /d "020000002b92da5d3e9cd3010000000043420100c20a01c21401d21e264d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e0041006c00610072006d0073004f006e006c007900c2280100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$quietmoment3$windows.data.notifications.quietmoment\Current" /v "Data" /t REG_BINARY /d "02000000ca79db5d3e9cd3010000000043420100c20a01c21401d21e284d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e005000720069006f0072006900740079004f006e006c007900c2280100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$start.suggestions$windows.data.curatedtilecollection.root\Current" /v "Data" /t REG_BINARY /d "02000000516669f3339cd30100000000434201000a00d0140cca320000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$start.tilegrid$windows.data.curatedtilecollection.root\Current" /v "Data" /t REG_BINARY /d "02000000641850f3339cd30100000000434201000a00d0140cd01e04d02804ca3200cb8c0a0312267b00410036003500330037003900300042002d0043003600380031002d0034003700330030002d0039004400360037002d003100350043004400310034004600430038004200330034007d000012267b00320031004300430031003900350035002d0033003200300042002d0034003900300038002d0039003900440046002d003500440041003800330037003700330046004400320045007d000012267b00410031004500440045003600440045002d0033003400410034002d0034003600360035002d0039003200340041002d003400360042003500310044004600340041003100440039007d0000e22c010100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${00d2d395-c38d-40fa-8d5f-2b38fe0160a6}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000604e989f389cd30100000000434201000a0595a7cb06248d870344fa8101668dbfadc1e3bf80b0a60100d20a2e50007e00530070006f007400690066007900410042002e00530070006f0074006900660079004d0075007300690063005f007a00700064006e0065006b00640072007a0072006500610030002100530070006f007400690066007900ca141004300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${074073a5-d94d-4dbc-94ce-8a0003a7e9ae}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000038cf4ff3339cd30100000000434201000a05a5e7813a24cdb20344bc9b0166949dab84b0e0e9f4ae0100d20a3750007e004d006900630072006f0073006f00660074002e005a0075006e00650056006900640065006f005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e005a0075006e00650056006900640065006f00ca14100400ca1e1002300200c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${082ccfa8-1b1a-4a54-9d79-2ddb997923f7}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000b9f24ff3339cd30100000000434201000a05a89fb341249a3644d49401669df3b5d99db3de91f70100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003400ca14300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${098bb8ad-fabb-4e4b-8bff-fa019a791f67}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000018de4ff3339cd30100000000434201000a05adf1ae4c24bbf50344cb9c01668bffeb8fa0b3de8f6700d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003200ca141004300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${0acd1b41-9dd8-4355-9db1-8e7c8a0f6b16}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000b7839a9f389cd30100000000434201000a05c1b6b45624d8bb0244d58601669de3bae4a7f1c3b51600d20a2950007e004d006900630072006f0073006f00660074002e00420069006e00670057006500610074006800650072005f003800770065006b007900620033006400380062006200770065002100410070007000ca14300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${0e1bd9f3-9a6b-4570-9089-ad28c5ba048d}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000049aa4ff3339cd30100000000434201000a05f3b3ef7024ebb40244f08a01669093b6c5d2d8ae828d0100d20a2f50007e004d006900630072006f0073006f00660074002e00570069006e0064006f0077007300430061006c00630075006c00610074006f0072005f003800770065006b007900620033006400380062006200770065002100410070007000ca141004300200ca1e1002300200c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${12b49a64-af83-4354-bd47-04c53db10133}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000004ec14ff3339cd30100000000434201000a05e4b4d295012483df0244d4860166bd8f91a8dca7ec803300d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003100ca14300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${14b5df5a-63f1-425b-bd3d-54dc7dee85c8}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000013e74ff3339cd30100000000434201000a05dabed7a50124f1c70144db840166bdfbd0e2ddcffbc2c80100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003300ca14300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${1e9ef872-ab41-4d6e-bc8e-a28b05de95cc}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000a1d24ff3339cd30100000000434201000a05f2f0fbf40124c1d60244ee9a0166bc9d8addd8c0f7cacc0100d20a3750007e004d006900630072006f0073006f00660074002e005a0075006e0065004d0075007300690063005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e005a0075006e0065004d007500730069006300ca14100600ca1e1002300200c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${21cc1955-320b-4908-99df-5da83773fd2e}$windows.data.curatedtilecollection.group\Current" /v "Data" /t REG_BINARY /d "02000000bfb0929f389cd30100000000434201000a05d5b2b08e02248b64448892016699bff7c2fae6dcfe2e00d20a0450006c0061007900ca1e100200cb3c0a0c12267b00410031004100370031004200420031002d0045003900320038002d0034004400440044002d0041004500310030002d004600330036003300380031004100350041004400330036007d000012267b00310045003900450046003800370032002d0041004200340031002d0034004400360045002d0042004300380045002d004100320038004200300035004400450039003500430043007d000012267b00300037003400300037003300410035002d0044003900340044002d0034004400420043002d0039003400430045002d003800410030003000300033004100370045003900410045007d000012267b00300045003100420044003900460033002d0039004100360042002d0034003500370030002d0039003000380039002d004100440032003800430035004200410030003400380044007d000012267b00430046004400360034003100430032002d0036003700440033002d0034004500420041002d0038004300460046002d003800460037003400350042004300300032003300350044007d000012267b00410046003900370037003600370039002d0035004200370043002d0034004300320043002d0042004100420033002d004100350041004100410033003300330036003600390031007d000012267b00370046004200340046003000460036002d0045003300390039002d0034004100340037002d0042003600450046002d003900440037003400320046004100460035003000360043007d000012267b00440042003700450035003100370039002d0046004300390031002d0034004600420046002d0041004400320037002d003700300041003400330038004600390036003400330035007d000012267b00320032003000450035004300380044002d0033004200380031002d0034003600390038002d0041003800450033002d004600360039003800460039003100320043003600300034007d000012267b00380033003200450032003900410046002d0041004400300046002d0034004300420031002d0042004600440031002d004600340046004600340034003200420035003800410030007d000012267b00430031003400360030004500310042002d0030003900360033002d0034003300310031002d0042003600370042002d003000330031004600390038003500340043004600370036007d000012267b00410044004200390045003100370046002d0031003100410033002d0034003000420030002d0041003400350032002d003300420039003700330046004400380037003500340033007d0000ca500000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${220e5c8d-3b81-4698-a8e3-f698f912c604}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000010e58b9f389cd30100000000434201000a058db9b9900224817744988d0166a8c7dbc799df84e30400d20a2d50007e006b0069006e0067002e0063006f006d002e0042007500620062006c00650057006900740063006800330053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000ca141004300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${24fe6c60-2e18-4b59-8cb4-54d1cb060b72}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000008dee4ff3339cd30100000000434201000a05e0d8f9a70224985c44d99601668ce9d28abdd9c1857200d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003300ca141008300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${3296eb44-f06d-4fa6-8ddc-5fa3200e746e}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000013cc4ff3339cd30100000000434201000a05c4d6db940324ede00344a69f01668db9ff9a8ac483ba6e00d20a4e50007e006d006900630072006f0073006f00660074002e00770069006e0064006f007700730063006f006d006d0075006e00690063006100740069006f006e00730061007000700073005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e00570069006e0064006f00770073004c006900760065002e004d00610069006c00ca14100400ca1e1008300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${42034b49-449c-4680-a357-217c1cd07403}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000008bc64ff3339cd30100000000434201000a05c9968d9004249c890144808d0166a3af85e1c783b4ba0300d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003600ca14300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${44c3482f-da74-41dd-b0ae-fbdd58e2405b}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000005fea4ff3339cd30100000000434201000a05af908da60424f4b40344dd830166b0ddeeef8dcbb8a05b00d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003200ca141004300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${4c1d0d36-3f4e-4770-8f06-6a8a6527658e}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000e00550f3339cd30100000000434201000a05b69af4e00424ce7e44f08e01668f8da8d3d8ecc9b28e0100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003400ca141004300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${5374dac1-5177-414e-b734-ea3b0d426ae4}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000d90250f3339cd30100000000434201000a05c1b5d39b0524f7a20144ce820166b7e9a8dfd3c190b5e40100d20a2650007e004d006900630072006f0073006f00660074002e0053006b007900700065004100700070005f006b007a0066003800710078006600330038007a006700350063002100410070007000ca141008300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${5fa92366-8942-4cd2-a6ea-af82e8c60359}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000112fa19f389cd30100000000434201000a05e6c6a4fd0524c2920244d2990166a6d5bf9588ddf1815900d20a1f50007e00580049004e004700410047002e00580049004e0047005f0078007000660067003300660037006500390061006e00350032002100410070007000ca14300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${6e950046-88b0-4244-8494-24fa6ed889ae}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000007cae4ff3339cd30100000000434201000a05c680d4f40624b0910244c484016684a992d1ef8df6c4ae0100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003600ca141008300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${7525867f-75a3-4197-8b5a-2e13555c3957}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000090a54ff3339cd30100000000434201000a05ff8c96a90724a3eb0144978301668bb5b999d18ad79c5700d20a4950007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f00660074004f00660066006900630065004800750062005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e004d006900630072006f0073006f00660074004f0066006600690063006500480075006200ca141004300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${7f1c2780-945b-4679-826b-14345c1e028d}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000000a04ff3339cd30100000000434201000a0580cff0f80724dba80244f98c016682d7d1a0c3cb87818d0100d20a3c50007e004d006900630072006f0073006f00660074002e004f00660066006900630065002e004f006e0065004e006f00740065005f003800770065006b0079006200330064003800620062007700650021006d006900630072006f0073006f00660074002e006f006e0065006e006f007400650069006d00ca141008300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${7fb4f0f6-e399-4a47-b6ef-9d742faf506c}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000c0e34ff3339cd30100000000434201000a05f6e1d3fd072499c70344c7940166b6dff7a4f7e5aba86c00d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003100ca14300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${832e29af-ad0f-4cb1-bfd1-f4ff442b58a0}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000037118e9f389cd30100000000434201000a05afd3b89908248fda0244b1990166bfa3d3ffcfe88aaca00100d20a3050007e00410032003700380041004200300044002e004400690073006e00650079004d0061006700690063004b0069006e00670064006f006d0073005f0068003600610064006b0079003700670062006600360033006d002100410070007000ca14300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a14b8ce7-76ee-4d95-95f6-420b42967310}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000e5c79e9f389cd30100000000434201000a05e799ae8a0a24eeed0144959b016695ed8bdaa0c8e5b91000d20a3350007e004d006900630072006f0073006f00660074002e004d0053005000610069006e0074005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e004d0053005000610069006e007400ca141008300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a1a71bb1-e928-4ddd-ae10-f36381a5ad36}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000016b84ff3339cd30100000000434201000a05b1b79c8d0a24a8d20344dd9b0166aea1cc9f96b0e9d63600d20a3350007e004d006900630072006f0073006f00660074002e00580062006f0078004100700070005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e00580062006f007800410070007000ca1400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a1ede6de-34a4-4665-924a-46b51df4a1d9}$windows.data.curatedtilecollection.group\Current" /v "Data" /t REG_BINARY /d "020000001834a19f389cd30100000000434201000a05decdb78f0a24a46944e58c0166929599aadb83fdd0d90100d20a074500780070006c006f0072006500ca1e300a00cb3c0a0812267b00450037003000340036003000440037002d0045003700450046002d0034004500370033002d0042003900300036002d004100390037004100340030004500320031003700360033007d000012267b00410033004200440044003100320043002d0033004100380039002d0034003900410043002d0039003800420038002d004400340046003000390042004200380039003600440045007d000012267b00350033003700340044004100430031002d0035003100370037002d0034003100340045002d0042003700330034002d004500410033004200300044003400320036004100450034007d000012267b00300030004400320044003300390035002d0043003300380044002d0034003000460041002d0038004400350046002d003200420033003800460045003000310036003000410036007d000012267b00300041004300440031004200340031002d0039004400440038002d0034003300350035002d0039004400420031002d003800450037004300380041003000460036004200310036007d000012267b00440044003200300039003700360043002d0036003900380046002d0034004500440038002d0041003900330043002d003000450046003800410045004600340034003800380037007d000012267b00410031003400420038004300450037002d0037003600450045002d0034004400390035002d0039003500460036002d003400320030004200340032003900360037003300310030007d000012267b00350046004100390032003300360036002d0038003900340032002d0034004300440032002d0041003600450041002d004100460038003200450038004300360030003300350039007d0000ca500000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a3bdd12c-3a89-49ac-98b8-d4f09bb896de}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000c8fe4ff3339cd30100000000434201000a05aca2f79d0a24897544ac93016698f1d286bf93aecbde0100d20a3550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500ca14100800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a653790b-c681-4730-9d67-15cd14fc8b34}$windows.data.curatedtilecollection.group\Current" /v "Data" /t REG_BINARY /d "02000000420a50f3339cd30100000000434201000a058bf2cdb20a24818d0344b08e01669dcfd5e8cc82ffc53400d20a06430072006500610074006500ca1e00cb3c0a0512267b00370046003100430032003700380030002d0039003400350042002d0034003600370039002d0038003200360042002d003100340033003400350043003100450030003200380044007d000012267b00370035003200350038003600370046002d0037003500410033002d0034003100390037002d0038004200350041002d003200450031003300350035003500430033003900350037007d000012267b00460033004100310036003100380045002d0046004500380039002d0034004400420041002d0041003100460045002d004600370038003400350043003900390037003100460039007d000012267b00330032003900360045004200340034002d0046003000360044002d0034004600410036002d0038004400440043002d003500460041003300320030003000450037003400360045007d000012267b00340032003000330034004200340039002d0034003400390043002d0034003600380030002d0041003300350037002d003200310037004300310043004400300037003400300033007d0000ca500000" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${adb9e17f-11a3-40b0-a452-3b973fd87543}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000d3ab929f389cd30100000000434201000a05ffc2e7ed0a24a32344b0810166a4a5edb9f987f6ba4300d20a3a50007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740053006f006c0069007400610069007200650043006f006c006c0065006300740069006f006e005f003800770065006b007900620033006400380062006200770065002100410070007000ca141004300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${af977679-5b7c-4c2c-bab3-a5aaa3336691}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000002da4ff3339cd30100000000434201000a05f9ecddfc0a24fcb60144ac980166bae796d5baf48cb3910100d20a2950007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073004d006100700073005f003800770065006b007900620033006400380062006200770065002100410070007000ca141006300200ca1e1002300200c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${ba205f4a-1ce3-4d82-9f6b-ae71691752fc}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000009f84ff3339cd30100000000434201000a05cabe81d10b24e33944829b01669fd7b98d97ed85a9fc0100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003500ca141008300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${ba96aecd-fc5b-49d5-be60-a4899c7f6888}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000031c94ff3339cd30100000000434201000a05cddddad40b24dbf80344d5930166bec191cdc8f39fb4880100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003500ca141004300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${c1460e1b-0963-4311-b67b-031f9854cf76}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000004f62909f389cd30100000000434201000a059b9c988a0c24e3124491860166b6f78df88193d5e77600d20a2f50007e006b0069006e0067002e0063006f006d002e00430061006e00640079004300720075007300680053006f006400610053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000ca141008300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${cfd641c2-67d3-4eba-8cff-8f745bc0235d}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000000d74ff3339cd30100000000434201000a05c283d9fe0c24d3cf0144ba9d01668cffbfa4b78bf0915d00d20a2c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b007900620033006400380062006200770065002100410070007000ca14100800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${db7e5179-fc91-4fbf-ad27-70a438f96435}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000009d9899f389cd30100000000434201000a05f9a2f9db0d2491f90344bf9f0166adcfc0a38aa7beb23500d20a2b50007e00410032003700380041004200300044002e004d0061007200630068006f00660045006d00700069007200650073005f0068003600610064006b0079003700670062006600360033006d002100410070007000ca141008300800ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${dd20976c-698f-4ed8-a93c-0ef8aef44887}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000001e8a9c9f389cd30100000000434201000a05ecae82e90d248fd30144d89d0166a9f9b8c0ef95bda4870100d20a2c50007e004d006900630072006f0073006f00660074002e00420069006e0067004e006500770073005f003800770065006b007900620033006400380062006200770065002100410070007000650078004e00650077007300ca141004300400ca1e1004300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${e70460d7-e7ef-4e73-b906-a97a40e21763}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000f1fb4ff3339cd30100000000434201000a05d7c191b80e24efcf0344f39c0166b98da4d587c8f88b6300d20a2a50007e004d006900630072006f0073006f00660074002e00570069006e0064006f0077007300530074006f00720065005f003800770065006b007900620033006400380062006200770065002100410070007000ca1400ca1e1008300400c2320100" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${f3a1618e-fe89-4dba-a1fe-f7845c9971f9}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000c0bd4ff3339cd30100000000434201000a058ec3859d0f2489fd0344ba9b0166a1fddfa7c8abe6b8f90100d20a5250007e006d006900630072006f0073006f00660074002e00770069006e0064006f007700730063006f006d006d0075006e00690063006100740069006f006e00730061007000700073005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e00570069006e0064006f00770073004c006900760065002e00430061006c0065006e00640061007200ca1400ca1e1004300400c2320100" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentAppsEnabled" /t REG_DWORD /d "0" /f
# Disable Lock Screen Slideshow
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SlideshowEnabled" /t REG_DWORD /d "0" /f
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338394Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338396Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Spotlight on Desktop
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000326Enabled" /t REG_DWORD /d "0" /f
# Turn off the location override
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CPSS\Store\UserLocationOverridePrivacySetting" /v "Value" /t REG_DWORD /d "0" /f
# Disable Windows Update Sharing
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# Disable Windows Update Sharing
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Settings" /v "DownloadMode" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Settings" /v "DownloadMode" /t REG_DWORD /d "0" /f
# Replace the Spotlight wallpaper
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DesktopSpotlight\Settings" /v "EnabledState" /t REG_DWORD /d "0" /f
# Deny the access to diagnosis data for apps
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable Access to Diagnostic Data
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing diagnostics information about other apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps use my microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "" /t REG_SZ /d "Deny" /f /reg:64
# Let apps use Cruzer Force
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{6ac27878-a6fa-4155-ba85-f98f491d4f33}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable private settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{9D9E0118-1807-4F2E-96E4-2CE57142E196}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable private settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{B19F89AF-E3EB-444B-8DEA-202575A71599}" /v "Value" /t REG_SZ /d "Deny" /f
# Windows Account Location
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# Windows Account Location
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Status" /t REG_SZ /d "Off" /f
# Disable Access to Tasks
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E390DF20-07DF-446D-B962-F5C953062741}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E390DF20-07DF-446D-B962-F5C953062741}" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing tasks
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E390DF20-07DF-446D-B962-F5C953062741}" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps use my camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing location
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E6AD100E-5F4E-44CD-BE0F-2265D88D14F5}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable private settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E83AF229-8640-4D18-A213-E22675EBB2C3}" /v "Value" /t REG_SZ /d "Deny" /f
# Cruzer Force apps - Microsoft Phone Companion
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-1227535392-783678415-19788749-859698564-2515149781-2716591593-3518111838\{6ac27878-a6fa-4155-ba85-f98f491d4f33}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Windows Shell Experience is allowed to access your contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-155514346-2573954481-755741238-1654018636-1233331829-3075935687-2861478708\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# The Mail and Calendar app is allowed to access your contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-2551677095-2355568638-4209445997-2436930744-3692183382-387691378-1866284433\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Mail and calendar app can access my calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-2551677095-2355568638-4209445997-2436930744-3692183382-387691378-1866284433\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Windows Voice Recorder is allowed to use the microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-2679466428-2257802901-1755839644-3032159574-3452485508-990264208-3332697187\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# The App Connector is allowed to access your contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3232211935-909325347-210818523-1333736584-3758124246-283266685-1557978965\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# App Connector can access my calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3232211935-909325347-210818523-1333736584-3758124246-283266685-1557978965\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# App connector is allowed to use your camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3232211935-909325347-210818523-1333736584-3758124246-283266685-1557978965\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# One Note is allowed to use your camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3445883232-1224167743-206467785-1580939083-2750001491-3097792036-3019341970\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Microsoft Edge is allowed to use the microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3624051433-2125758914-1423191267-1740899205-1073925389-3782572162-737981194\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Microsoft Edge is allowed to use your camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3624051433-2125758914-1423191267-1740899205-1073925389-3782572162-737981194\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# XBox apps are allowed to use the microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-4153522205-3718366397-1353898457-1332184198-1210887116-3116787857-2103916698\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable Automatic Driver Update
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowCortanaButton" /t REG_DWORD /d "0" /f
# Hide Drive Letters
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowDriveLettersFirst" /t REG_DWORD /d "2" /f
# Disabling SmartScreen Filter
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f
# Don't show BalloonTips anymore
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "EnableBalloonTips" /t REG_DWORD /d "0" /f /reg:64
# Disable Snap Layouts When Dragging
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "EnableSnapBar" /t REG_DWORD /d "0" /f
# Delay Taskbar pop-ups to 10 seconds
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ExtendedUIHoverTime" /t REG_DWORD /d "10000" /f
# Delivery Optimization
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "FileExplorerInTouchImprovement" /t REG_DWORD /d "1" /f
# System Tray Battery Percentage
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "IsBatteryPercentageEnabled" /t REG_DWORD /d "1" /f
# Return to Last Active Window on Click
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LastActiveClick" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "MultiTaskingAltTabFilter" /t REG_DWORD /d "3" /f
# Hide OneDrive Cloud states in File Explorer
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "NavPaneShowAllCloudStates" /t REG_DWORD /d "0" /f /reg:32
# Disable the thumbnail cache for pictures ( 2 / 2 )
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f
# Disable automatic path suggestion function in Windows Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f
# Do not autosuggest webforms and passwords anymore.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f /reg:64
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers\EventHandlersDefaultSelection\CameraAlternate\ShowPicturesOnArrival" /ve /t REG_SZ /d "MSTakeNoAction" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers\EventHandlersDefaultSelection\StorageOnArrival" /ve /t REG_SZ /d "MSTakeNoAction" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers\UserChosenExecuteHandlers\CameraAlternate\ShowPicturesOnArrival" /ve /t REG_SZ /d "MSTakeNoAction" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers\UserChosenExecuteHandlers\StorageOnArrival" /ve /t REG_SZ /d "MSTakeNoAction" /f
# Disable the search assistant
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\CabinetState" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\CabinetState" /v "Use Search Asst" /t REG_SZ /d "no" /f /reg:64
# Disable the Desktop Cleanup Wizard
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Desktop\CleanupWiz" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Desktop\CleanupWiz" /v "NoRun" /t REG_DWORD /d "1" /f /reg:64
# Do not group files and folders in the Downloads folder
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}\TopViews\{00000000-0000-0000-0000-000000000000}" /v "ColumnList" /t REG_SZ /d "System.Null" /f
# Do not group files and folders in the Downloads folder
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}\TopViews\{00000000-0000-0000-0000-000000000000}" /v "GroupBy" /t REG_SZ /d "System.Null" /f
# Do not group files and folders in the Downloads folder
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}\TopViews\{00000000-0000-0000-0000-000000000000}" /v "LogicalViewMode" /t REG_DWORD /d "1" /f
# Do not group files and folders in the Downloads folder
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}\TopViews\{00000000-0000-0000-0000-000000000000}" /v "Name" /t REG_SZ /d "NoName" /f
# Do not group files and folders in the Downloads folder
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}\TopViews\{00000000-0000-0000-0000-000000000000}" /v "Order" /t REG_DWORD /d "0" /f
# Do not group files and folders in the Downloads folder
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}\TopViews\{00000000-0000-0000-0000-000000000000}" /v "PrimaryProperty" /t REG_SZ /d "System.ItemNameDisplay" /f
# Do not group files and folders in the Downloads folder
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}\TopViews\{00000000-0000-0000-0000-000000000000}" /v "SortByList" /t REG_SZ /d "prop:System.ItemNameDisplay" /f
# Disable the desktop icon for information on "Windows Spotlight"
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel" /v "{2cc5ca98-6485-489a-920e-b3e88a6ccce3}" /t REG_DWORD /d "1" /f
# Remove "Pictures" folder from This PC in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HideMyComputerIcons" /v "{0ddd015d-b06c-45d5-8c4c-f59713854639}" /t REG_DWORD /d "1" /f
# Remove outdated "3D Objects" folder from This PC in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HideMyComputerIcons" /v "{31C0DD25-9439-4F12-BF41-7FF4EDA38722}" /t REG_DWORD /d "1" /f
# Remove "Videos" folder from This PC in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HideMyComputerIcons" /v "{35286a68-3c57-41a1-bbb1-0eae73d76c95}" /t REG_DWORD /d "1" /f
# Remove "Downloads" folder from This PC in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HideMyComputerIcons" /v "{7d83ee9b-2244-4e70-b1f5-5393042af1e4}" /t REG_DWORD /d "1" /f
# Remove "Music" folder from This PC in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HideMyComputerIcons" /v "{a0c69a99-21c8-4671-8703-7934162fcf1d}" /t REG_DWORD /d "1" /f
# Remove "Desktop" folder from This PC in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HideMyComputerIcons" /v "{B4BFCC3A-DB2C-424C-B029-7FE99A87C641}" /t REG_DWORD /d "1" /f
# Remove "Documents" folder from This PC in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HideMyComputerIcons" /v "{f42ee2d3-909f-4907-8871-4c22fc0bf756}" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Privacy" /v "Favorites" /t REG_DWORD /d "0" /f
# Disable autostart startup delay
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize" /v "Startupdelayinmsec" /t REG_DWORD /d "0" /f /reg:32
# Disable startup delay
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Serialize" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Serialize" /v "StartupDelayInMSec" /t REG_DWORD /d "0" /f /reg:32
# Unpin all apps from the taskbar
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband" /v "Favorites" /t REG_BINARY /d "ff" /f
# Delete quicklaunch items
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband" /v "Favorites" /t REG_BINARY /d "ff" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\AnimateMinMax" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\AnimateMinMax" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ComboBoxAnimation" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ComboBoxAnimation" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ControlAnimations" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ControlAnimations" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\CursorShadow" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\CursorShadow" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DropShadow" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DropShadow" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DWMAeroPeekEnabled" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DWMAeroPeekEnabled" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DWMEnabled" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DWMEnabled" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DWMSaveThumbnailEnabled" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DWMSaveThumbnailEnabled" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\FontSmoothing" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\FontSmoothing" /v "DefaultApplied" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ListBoxSmoothScrolling" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ListBoxSmoothScrolling" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ListviewAlphaSelect" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ListviewAlphaSelect" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ListviewShadow" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ListviewShadow" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\MenuAnimation" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\MenuAnimation" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\SelectionFade" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\SelectionFade" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\TaskbarAnimations" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\TaskbarAnimations" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Effects
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\TooltipAnimation" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\TooltipAnimation" /v "DefaultApplied" /t REG_DWORD /d "0" /f /reg:32
# Replace the Spotlight wallpaper
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers" /v "BackgroundType" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "HistoricalCaptureEnabled" /t REG_DWORD /d "0" /f
# Don't allow Windows 10 to repair itself from Windows Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy Objects\{7C0F6EBB-E44C-48D1-82A9-0561C4650831}Machine\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing" /f
# Don't allow Windows 10 to repair itself from Windows Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy Objects\{7C0F6EBB-E44C-48D1-82A9-0561C4650831}Machine\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing" /v "**del.RepairContentServerSource" /t REG_SZ /d " " /f
# Don't allow Windows 10 to repair itself from Windows Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy Objects\{7C0F6EBB-E44C-48D1-82A9-0561C4650831}Machine\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing" /v "UseWindowsUpdate" /t REG_DWORD /d "2" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "SignInMode" /t REG_DWORD /d "1" /f
# Replace Taskbar Calendar with 7 Edition
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ImmersiveShell" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "UseWin32TrayClockExperience" /t REG_DWORD /d "1" /f /reg:32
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
# Disable Location Tracking
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\LocationAndSensors" /v "LocationEnabled" /t REG_DWORD /d "0" /f
# Disable access to mobile devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Mobility" /v "CrossDeviceEnabled" /t REG_DWORD /d "0" /f
# Disable showing suggestions for using mobile devices with Windows
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Mobility" /v "OptedIn" /t REG_DWORD /d "0" /f
# Disable Phone Link app
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Mobility" /v "PhoneLinkEnabled" /t REG_DWORD /d "0" /f
# Disable Copilot auto-launch on start
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "AutoOpenCopilotLargeScreens" /t REG_DWORD /d "0" /f
# Disabling notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_TOASTS_ENABLED" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus push notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.Defender" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off Security and Maintenance notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable all Windows Security notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityCenter" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off suggested apps in the Windows Ink Workspace
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PenWorkspace" /v "PenWorkspaceAppSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /f
# Reduce Diagnostic Data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f
# Stop Microsoft Edge data from being sent as diagnostic data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
# Clear the list of recently opened documents when you sign out
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ClearRecentDocsOnExit" /t REG_DWORD /d "1" /f
# Clean history of recently used documents.
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ClearRecentDocsOnExit" /t REG_DWORD /d "1" /f /reg:64
# Disabling Telemetry and Related Services
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "DisallowRun" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "LinkResolveIgnoreLinkInfo" /t REG_DWORD /d "1" /f
# Tweaking registry for customization
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoCustomizeThisFolder" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoLowDiskSpaceChecks" /t REG_DWORD /d "1" /f
# Do not keep history of recently opened documents
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsMenu" /t REG_DWORD /d "1" /f /reg:64
# Avoid automatic links in the network neighbourhood
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsNetHood" /t REG_DWORD /d "1" /f /reg:64
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoResolveSearch" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoResolveTrack" /t REG_DWORD /d "1" /f
# Settings Home Page
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "SettingsPageVisibility" /t REG_SZ /d "show:home" /f
# Disabling Telemetry and Related Services
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" /v "1" /t REG_SZ /d "software_reporter_tool.exe" /f
# Security - Disable projecting (Connect) to the device, and require a pin for pairing.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\PresentationSettings" /v "NoPresentationSettings" /t REG_DWORD /d "1" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /f
# Deny starting regedit.exe
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\System" /f /reg:64
# Deny starting regedit.exe
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DisableRegistryTools" /t REG_DWORD /d "1" /f /reg:64
# Disable Handwriting Data Sharing
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
# Precision Trackpad: Disable keyboard block after clicking
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\PrecisionTouchPad" /v "AAPThreshold" /t REG_DWORD /d "0" /f /reg:32
# Disable Notifications on the Lock Screen
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications" /v "LockScreenToastEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotification" /t REG_DWORD /d "1" /f
# Stop Windows apps from running in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f /reg:32
# Stop Store apps from running in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f
# Background apps
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f /reg:64
# Stop Cortana from being turned on
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "CanCortanaBeEnabled" /t REG_DWORD /d "0" /f
# Enabling Privacy and Security Focused
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CanCortanaBeEnabled" /t REG_DWORD /d "0" /f
# Turn off Cortana in the Start menu
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaEnabled" /t REG_DWORD /d "0" /f
# Enabling Privacy and Security Focused
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaEnabled" /t REG_DWORD /d "0" /f
# Stop Cortana from using your device history
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "DeviceHistoryEnabled" /t REG_DWORD /d "0" /f
# Disable Bing search and recent search suggestions (breaks search history)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# Disable Bing search
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f /reg:32
# Disable Cortana keyboard shortcut (**Windows logo key** + **C**)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "VoiceShortcut" /t REG_DWORD /d "0" /f
# Disable cloud content search for the work or school account
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsAADCloudSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off work or school cloud content in Windows search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsAADCloudSearchEnabled" /t REG_DWORD /d "0" /f
# Disable cloud content search for the Microsoft account
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsMSACloudSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Microsoft account cloud content in Windows search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsMSACloudSearchEnabled" /t REG_DWORD /d "0" /f
# Turn off syncing of all settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "SyncPolicy" /t REG_DWORD /d "5" /f
# Enabling Privacy and Security Focused
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "SyncPolicy" /t REG_DWORD /d "5" /f
# Disable settings sync
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SettingSync" /v "SyncPolicy" /t REG_DWORD /d "5" /f /reg:32
# Settings ^> System ^> Shared experiences ^> I can share or receive content from =^> My devices only; Settings ^> System ^> Shared experiences ^> I can share or receive from =^> My devices only
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Let apps on other devices (including linked phones and tablets) open and message... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Share content with a nearby device by using Bluetooth and Wi-Fi =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f
# Disable Start Menu Phone Companion
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start" /v "RightCompanionToggledOpen" /t REG_DWORD /d "0" /f
# Hide recent items in Start
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start" /v "ShowRecentSection" /t REG_DWORD /d "0" /f
# Disable Start Menu Phone Companion
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start\Companions\Microsoft.YourPhone_8wekyb3d8bbwe" /v "IsEnabled" /t REG_DWORD /d "0" /f
# EnableStorageSense
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy" /v "StoragePoliciesNotified" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\TaskManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\TaskManager" /v "StartUpTab" /t REG_DWORD /d "5" /f
# Do not display number of unread mails on the log in screen
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\UnreadMail" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\UnreadMail" /v "MessageExpiryDays" /t REG_DWORD /d "0" /f /reg:64
# Disable scheduled updates
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Webcheck" /reg:64 >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Webcheck" /v "NoScheduledUpdates" /t REG_DWORD /d "1" /f /reg:64
# Disable and reset Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Windows Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Disable Automatic Windows Store Updates
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" /t REG_DWORD /d "2" /f
# Mark the user as not eligible for Bing Chat in Windows Copilot
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\Shell\Copilot\BingChat" /v "IsUserEligible" /t REG_DWORD /d "0" /f
# IsScreenSketchBannerExpanded
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\TabletPC\Snipping Tool" /v "IsScreenSketchBannerExpanded" /t REG_DWORD /d "0" /f
# Windows Error Reporting
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\WindowsMitigation" /v "UserPreference" /t REG_DWORD /d "0" /f
# Defer Windows Upgrades
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)GetIpmForTrial" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)HealthCheck" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)QuickClean" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)QuickCleanIpm" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdater" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdaterIpm" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_CURRENT_USER\Software\Piriform\CCleaner" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "HomeScreen" /t REG_SZ /d "2" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShareData1stParty" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShowOffers1stParty" /t REG_DWORD /d "0" /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "SystemMonitoringRunningNotification" /t REG_SZ /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "UpdateBackground" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome\Recommended" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome\Recommended" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Microsoft Biometrics
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Biometrics" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Widgets
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# Disable auto-completion in address bar (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Microsoft Search in Bing suggestions in the Microsoft Edge address bar for the user
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Ads setting for sites with intrusive ads =^> BlockAds
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AdsSettingForIntrusiveAdsSites" /t REG_DWORD /d "2" /f
# Disable AI-generated themes
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AIGenThemesEnabled" /t REG_DWORD /d "0" /f
# Disable the use of a web service in case of navigation errors (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from suggesting similar pages when a page cannot be found
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Disable the saving of form entries (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off address AutoFill in Microsoft Edge for the user
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f
# Disable the automatic filling in of credit card information (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off credit card AutoFill in Microsoft Edge
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f
# Disable Saving Credit Card Data
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> System ^> Continue running background apps when Microsoft Edge is closed =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enables background updates to the list of available templates for Collections and other features that use templates =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundTemplateListUpdatesEnabled" /t REG_DWORD /d "0" /f
# Block third-party cookies (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BlockThirdPartyCookies" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "BlockThirdPartyCookies" /t REG_DWORD /d "1" /f
# Turn off signing in to Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BrowserSignin" /t REG_DWORD /d "0" /f
# Disable built-in AI APIs for websites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BuiltInAIAPIsEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Use built-in DNS client =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BuiltInDnsClientEnabled" /t REG_DWORD /d "0" /f
# Disable inline Compose feature
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ComposeInlineEnabled" /t REG_DWORD /d "0" /f
# Send "Do Not Track" requests (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Send Do Not Track requests from Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure Online Text To Speech =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureOnlineTextToSpeech" /t REG_DWORD /d "0" /f
# Disable Copilot access to page context
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "CopilotPageContext" /t REG_DWORD /d "0" /f
# Stop Microsoft Edge from asking to be the default browser
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# Disable default browser campaigns
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingsCampaignEnabled" /t REG_DWORD /d "0" /f
# Websites must ask the user whether the physical location of the user may be used (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f /reg:32
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f
# Turn off diagnostic data in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DiagnosticData" /t REG_DWORD /d "0" /f
# Disable Edge 3P Telemetry (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "Edge3PSerpTelemetryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Microsoft Edge Follow Creators
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
# Disable "Follow creator" function (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable AI-powered history search
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeHistoryAISearchEnabled" /t REG_DWORD /d "0" /f
# Disable Edge Secure Network (built-in VPN)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeSecureNetworkEnabled" /t REG_DWORD /d "0" /f
# Disable Edge help while shopping
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off the shopping assistant in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Cast\Enable Google Cast =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EnableMediaRouter" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Force synchronization of browser data and do not show the sync consent prompt =^> Do not automatically start sync and show the sync consent
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ForceSync" /t REG_DWORD /d "0" /f
# Allow user control of local AI features
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "GenAILocalFoundationalModelSettings" /t REG_DWORD /d "1" /f
# Hide "Welcome Page" (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f /reg:32
# Hide first run experience and splash screen
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f
# Turn off the sidebar in Microsoft Edge
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "HubsSidebarEnabled" /t REG_DWORD /d "0" /f
# Disable sharing of browsing data with other Windows features
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "LocalBrowserDataShareEnabled" /t REG_DWORD /d "0" /f
# Disable display of suggestions from history, favourites and other data
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable address bar suggestions from browsing history and favorites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Allow Google Cast to connect to Cast devices on all IP addresses =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MediaRouterCastAllowAllIPs" /t REG_DWORD /d "0" /f
# Disable sending of information on usage behavior and program crashes to Microsoft (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off metrics reporting in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Hide Microsoft 365 Copilot chat icon
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "Microsoft365CopilotChatIconEnabled" /t REG_DWORD /d "0" /f
# Disable Enhanced Spell Checking
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MicrosoftEditorProofingEnabled" /t REG_DWORD /d "0" /f
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f /reg:32
# Turn off network prediction (page preloading) in Microsoft Edge
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f
# Disable Bing Chat on new tab page
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageBingChatEnabled" /t REG_DWORD /d "0" /f
# Disable content on new tab page
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageContentEnabled" /t REG_DWORD /d "0" /f
# Hide default top sites on the Microsoft Edge new tab page
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageHideDefaultTopSites" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> New tab page ^> Preload the new tab page for a faster experience =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure whether a user always has a default profile automatically signed in with their work or school account =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NonRemovableProfileEnabled" /t REG_DWORD /d "0" /f
# Disable saving passwords for websites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PasswordManagerEnabled" /t REG_DWORD /d "0" /f
# Prohibit websites to check for available payment methods (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop websites from checking for saved payment methods in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f
# Do not send browsing history to Microsoft (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from using browsing data to personalize ads, search and news
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable Proactive Authentication =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ProactiveAuthEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable full-tab promotional content =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PromotionalTabsEnabled" /t REG_DWORD /d "0" /f
# Disable use of a web service for network connectivity testing (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from using a web service to resolve navigation errors
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Disable Edge bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchbarAllowed" /t REG_DWORD /d "0" /f
# Disable search suggestions (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off search and site suggestions in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Disable sending information to Microsoft about web sites visited on Microsoft Edge (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from sending site information
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
# Hide Adobe Acrobat subscription button
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowAcrobatSubscriptionButton" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Cast\Show the cast icon in the toolbar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowCastIconInToolbar" /t REG_DWORD /d "0" /f
# Hide Microsoft Rewards in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowMicrosoftRewards" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Show Microsoft Office shortcut in favorites bar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowOfficeShortcutInFavoritesBar" /t REG_DWORD /d "0" /f
# Disable recommendations in settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Disable site safety services for more information about a visited website
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SiteSafetyServicesEnabled" /t REG_DWORD /d "0" /f
# Do not help protect me from malicious sites and downloads with SmartScreen Filter (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable SmartScreen Filter
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure Speech Recognition =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SpeechRecognitionEnabled" /t REG_DWORD /d "0" /f
# Turn off Spotlight recommendations in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SpotlightExperiencesAndRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Turn off Startup Boost in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Suppress the unsupported OS warning =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SuppressUnsupportedOSWarning" /t REG_DWORD /d "1" /f
# Disable cloud-based tab services
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TabServicesEnabled" /t REG_DWORD /d "0" /f
# Disable text prediction in forms
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TextPredictionEnabled" /t REG_DWORD /d "0" /f
# Disable the option to track the web browsing activities of users (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f /reg:32
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Block tracking of users' web-browsing activity =^> Strict; Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Tracking prevention =^> Strict
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable Translate =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Disable typosquatting checker for site addresses
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TyposquattingCheckerEnabled" /t REG_DWORD /d "0" /f
# Disable the smiley in the toolbar for user feedback (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f /reg:32
# Turn off user feedback in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f
# Disable visual search
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "VisualSearchEnabled" /t REG_DWORD /d "0" /f
# Disable automatic sign-in from web to browser
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "WebToBrowserSignInEnabled" /t REG_DWORD /d "0" /f
# Disable Edge bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "WebWidgetAllowed" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Block access to a specified list of services and export targets in Collections =^> pinterest_suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\CollectionsServicesAndExportsBlockList" /v "1" /t REG_SZ /d "pinterest_suggestions" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Show suggestions from Pinterest in Collections =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\CollectionsServicesAndExportsBlockList" /v "1" /t REG_SZ /d "pinterest_suggestions" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Suggest similar pages when a webpage can't be found =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Suggest similar pages when a webpage can't be found =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Suggest similar sites when a website can't be found =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> System ^> Continue running background apps when Microsoft Edge is closed =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Shopping in Microsoft Edge Enabled =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> New tab page ^> Preload the new tab page for a faster experience =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable resolution of navigation errors using a web service =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable resolution of navigation errors using a web service =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Use a web service to help resolve navigation errors =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable search suggestions =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable search suggestions =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Address bar and search ^> Show me search and site suggestions using my typed characters =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Show Microsoft Rewards experiences =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "ShowMicrosoftRewards" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Performance\Enable startup boost =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Disable synchronization of data using Microsoft sync services =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "SyncDisabled" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable Translate =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "1" /t REG_SZ /d "favorites" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "2" /t REG_SZ /d "settings" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "3" /t REG_SZ /d "passwords" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "4" /t REG_SZ /d "addressesAndMore" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "5" /t REG_SZ /d "extensions" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "6" /t REG_SZ /d "history" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "7" /t REG_SZ /d "openTabs" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "8" /t REG_SZ /d "collections" /f
# Turn on Live Sticker =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\InputMethod\Settings\CHS" /v "EnableLiveSticker" /t REG_DWORD /d "0" /f
# Turn off online speech recognition and input personalization
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
# Stop Windows from learning from your typing and handwriting by user policy
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Stop Windows from learning from your typing and handwriting by user policy
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Internet Explorer\Allow Microsoft services to provide enhanced suggestions as the user types in the Address Bar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer" /v "AllowServicePoweredQSA" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\RSS Feeds\Turn off background synchronization for feeds and Web Slices =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds" /v "BackgroundSyncStatus" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Internet Explorer\Internet Control Panel\Advanced Page\Turn off the flip ahead with page prediction feature =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\FlipAhead" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off geolocation in Internet Explorer
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Internet Explorer\Geolocation" /v "PolicyDisableGeolocation" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "DisableFirstRunCustomize" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Internet Explorer\Internet Control Panel\Advanced Page\Always send Do Not Track header =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "RunOnceComplete" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "RunOnceHasShown" /t REG_DWORD /d "1" /f
# Turn off the Internet Explorer Customer Experience Improvement Program
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Internet Explorer\SQM" /v "DisableCustomerImprovementProgram" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Internet Explorer\Turn on Suggested Sites =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f
# General (optional) - Disable Windows Messenger.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Messenger\Client" /v "PreventRun" /t REG_DWORD /d "1" /f
# Security (optional) - Disable Flash player in Edge.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Addons" /v "FlashPlayerEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Microsoft Edge\Allow configuration updates for the Books Library =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "AllowConfigurationUpdateForBooksLibrary" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AlwaysEnableBooksLibrary" /t REG_DWORD /d "0" /f
# Privacy (optional) - Disable third-party cookies in Edge.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Main" /v "Cookies" /t REG_DWORD /d "1" /f
# Send Do Not Track requests from Microsoft Edge
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Stop Microsoft Edge from collecting data for Live Tiles
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Privacy (optional) - Clear browsing history on exit in Edge.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Privacy" /v "ClearBrowsingHistoryOnExit" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Microsoft Edge\Configure search suggestions in Address bar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Stop Microsoft Edge (Legacy) from preloading the start and new tab pages
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# Disable user participation in Office Customer Experience Improvement Program (CEIP)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\15.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
# Turn off logging in Microsoft Office 2013
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
# Turn off logging in Microsoft Office 2013
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\access\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Leave the Customer Experience Improvement Program in Microsoft Office 2016
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "qmenable" /t REG_DWORD /d "0" /f
# Stop Microsoft Office 2016 from sending personal information
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f
# Stop Microsoft Office 2016 from receiving small reliability updates
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "updatereliabilitydata" /t REG_DWORD /d "0" /f
# Disable Get Diagnostics
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\common\diagnostics" /v "configuregetdiagnostics" /t REG_DWORD /d "0" /f
# Turn off feedback in Microsoft Office 2016
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\Feedback" /v "enabled" /t REG_DWORD /d "0" /f
# Stop Microsoft Office 2016 feedback from including screenshots
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
# Disable In-Product Surveys
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\feedback" /v "surveyenabled" /t REG_DWORD /d "0" /f
# Privacy - Disable data collection and telemetry in Office.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\general" /v "notrack" /t REG_DWORD /d "1" /f
# Privacy - Disable data collection and telemetry in Office.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\general" /v "optindisable" /t REG_DWORD /d "1" /f
# Turn off OneDrive sign in in Microsoft Office 2016
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Common\General" /v "skydrivesigninoption" /t REG_DWORD /d "0" /f
# Disable OneDrive Personal
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\common\internet" /v "onlinestorage" /t REG_DWORD /d "1" /f
# Stop Microsoft Office 2016 from using online content
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\internet" /v "useonlinecontent" /t REG_DWORD /d "0" /f
# Disable Additional Optional Connected Experiences
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\privacy" /v "controllerconnectedservicesenabled" /t REG_DWORD /d "2" /f
# Disable Connected Experiences
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\privacy" /v "disconnectedstate" /t REG_DWORD /d "2" /f
# Disable Connected Experiences That Download Online Content
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\privacy" /v "downloadcontentdisabled" /t REG_DWORD /d "2" /f
# Disable Connected Experiences That Analyze Content
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\privacy" /v "usercontentdisabled" /t REG_DWORD /d "2" /f
# Stop Microsoft Office 2016 proofing tools from sending reports to Microsoft
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\PTWatson" /v "ptwoptin" /t REG_DWORD /d "0" /f
# General - Disable online Fax services.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\services\fax" /v "nofax" /t REG_DWORD /d "1" /f
# Stop signing in to Microsoft Office 2016 with online accounts
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\signin" /v "signinoptions" /t REG_DWORD /d "3" /f
# Block macros in Office files that come from the internet
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\excel\security" /v "blockcontentexecutionfrominternet" /t REG_DWORD /d "1" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\excel\security" /v "excelbypassencryptedmacroscan" /t REG_DWORD /d "0" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\excel\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Privacy - Disable data collection and telemetry in Office.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\firstrun" /v "bootedrtm" /t REG_DWORD /d "1" /f
# Turn off the Microsoft Office 2016 first run movie
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Firstrun" /v "disablemovie" /t REG_DWORD /d "1" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Lync" /v "disableautomaticsendtracing" /t REG_DWORD /d "1" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\ms project\security" /v "level" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\ms project\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Disable Support Diagnostics in OneNote
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\onenote\general" /v "disablesupportdiagnostics" /t REG_DWORD /d "1" /f
# Disable OneNote Text Prediction
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\onenote\options\editing" /v "textprediction" /t REG_DWORD /d "0" /f
# Stop Microsoft Office 2016 from uploading telemetry data
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
# Keep Access solutions out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedapplications" /v "accesssolution" /t REG_DWORD /d "1" /f
# Keep Outlook solutions out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedapplications" /v "olksolution" /t REG_DWORD /d "1" /f
# Keep OneNote solutions out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedapplications" /v "onenotesolution" /t REG_DWORD /d "1" /f
# Keep PowerPoint solutions out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedapplications" /v "pptsolution" /t REG_DWORD /d "1" /f
# Keep Project solutions out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedapplications" /v "projectsolution" /t REG_DWORD /d "1" /f
# Keep Publisher solutions out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedapplications" /v "publishersolution" /t REG_DWORD /d "1" /f
# Keep Visio solutions out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedapplications" /v "visiosolution" /t REG_DWORD /d "1" /f
# Keep Word solutions out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedapplications" /v "wdsolution" /t REG_DWORD /d "1" /f
# Keep Excel solutions out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedapplications" /v "xlsolution" /t REG_DWORD /d "1" /f
# Keep apps for Office out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "agave" /t REG_DWORD /d "1" /f
# Keep application-specific add-ins out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "appaddins" /t REG_DWORD /d "1" /f
# Keep COM add-ins out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "comaddins" /t REG_DWORD /d "1" /f
# Keep Office document files out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "documentfiles" /t REG_DWORD /d "1" /f
# Keep Office template files out of the Microsoft Office 2016 Telemetry Dashboard
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "templatefiles" /t REG_DWORD /d "1" /f
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Outlook\Options\General" /v "DoNewOutlookAutoMigration" /t REG_DWORD /d "0" /f
# Privacy/Security - Disable external content by default in Outlook emails.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\outlook\options\mail" /v "blockextcontent" /t REG_DWORD /d "1" /f
# Privacy/Security - Disable external content by default in Outlook emails.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\outlook\options\mail" /v "junkmailenablelinks" /t REG_DWORD /d "0" /f
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Outlook\Preferences" /v "NewOutlookMigrationUserSetting" /t REG_DWORD /d "0" /f
# Block macros in Office files that come from the internet
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\powerpoint\security" /v "blockcontentexecutionfrominternet" /t REG_DWORD /d "1" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\powerpoint\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\publisher\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Disable Research and Translation Features in Visio
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\visio\application" /v "disablevisiornrpane" /t REG_DWORD /d "1" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\visio\security" /v "blockcontentexecutionfrominternet" /t REG_DWORD /d "1" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\visio\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\word\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\word\security" /v "wordbypassencryptedmacroscan" /t REG_DWORD /d "0" /f
# Microsoft Office 17 (2019)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
# Microsoft Office 17 (2019)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
# Microsoft Office 17 (2019)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
# Turn off Microsoft Office telemetry
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Stop Microsoft Office from sending telemetry
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\common\clienttelemetry" /v "sendtelemetry" /t REG_DWORD /d "3" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\common\security" /v "automationsecurity" /t REG_DWORD /d "3" /f
# S0 Sleep Network Connectivity
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9" /v "ACSettingIndex" /t REG_DWORD /d "1" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# Disable Windows Defender
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows Defender" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f /reg:32
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowSignedFiles" /t REG_DWORD /d "0" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowUnsignedFiles" /t REG_DWORD /d "0" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /f
# Turn off Windows Spotlight on the lock screen
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "ConfigureWindowsSpotlight" /t REG_DWORD /d "2" /f
# Turn off Windows Spotlight in the Action Center
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnActionCenter" /t REG_DWORD /d "1" /f
# Turn off Windows Spotlight in Settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnSettings" /t REG_DWORD /d "1" /f
# Turn off the Windows welcome experience
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightWindowsWelcomeExperience" /t REG_DWORD /d "1" /f
# Turn off Windows Spotlight on the lock screen and in Action Center
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "IncludeEnterpriseSpotlight" /t REG_DWORD /d "0" /f
# Hide the password reveal button for the user
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f
# Turn off cloud notifications and their network use for the user
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoCloudApplicationNotification" /t REG_DWORD /d "1" /f
# Windows Update Delivery Optimization
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "0" /f
# General - Disable help prompt in Edge UI.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\EdgeUI" /v "DisableHelpSticker" /t REG_DWORD /d "1" /f
# Turn off the recent apps list
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\EdgeUI" /v "DisableRecentApps" /t REG_DWORD /d "1" /f
# Turn off switching back through recent apps (backtracking)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\EdgeUI" /v "TurnOffBackstack" /t REG_DWORD /d "1" /f
# Create the Explorer policy keys (Some settings are managed fix)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /f
# Disable Notification center
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "EnableLegacyBalloonNotifications" /t REG_DWORD /d "1" /f /reg:32
# Remove Meet Now Button
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f
# Hide Edge Tabs in Alt Tab
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "MultiTaskingAltTabFilter" /t REG_DWORD /d "4" /f
# Turn off feature advertisement balloon notifications =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoBalloonFeatureAdvertisements" /t REG_DWORD /d "1" /f
# Show file extensions, hidden files, and more
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "ShowRunAsDifferentUserInStart" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Location and Sensors\Turn off location =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Disable OneDrive
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Personalization" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\System" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "AutoApproveOSDumps" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassDataThrottling" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassNetworkCostThrottling" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassPowerThrottling" /t REG_DWORD /d "0" /f
# Turn off Windows Error Reporting and stop it sending extra data or driver reports
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultConsent" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Disable News and Interests
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
# Disable and Reset Cortana
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# Disable Web Search
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# Disable Windows Recall (for logged-in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f /reg:32
# Disable Click To Do
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\WindowsAI" /v "DisableClickToDo" /t REG_DWORD /d "1" /f
# Disable Recall data providers
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableRecallDataProviders" /t REG_DWORD /d "1" /f /reg:32
# Prevent update installation on shutdown/reboot
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAUAsDefaultShutdownOption" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Updates
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /reg:32 >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f /reg:32
# Windows Media Player related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventCodecDownload" /t REG_DWORD /d "1" /f
# Wacom Experience Program
reg add "HKEY_CURRENT_USER\SOFTWARE\Wacom\Analytics" /v "Analytics_On" /t REG_SZ /d "FALSE" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Wow6432Node\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Disable Automatic Driver Update
reg query "HKEY_CURRENT_USER\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Disable Remote Assistance Connections to This Computer
reg query "HKEY_CURRENT_USER\System\CurrentControlSet\Control\Remote Assistance" /v "fAllowToGetHelp" >nul 2>&1 && reg add "HKEY_CURRENT_USER\System\CurrentControlSet\Control\Remote Assistance" /v "fAllowToGetHelp" /t REG_DWORD /d "0" /f
# Disable Telemetry
reg query "HKEY_CURRENT_USER\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Disable Telemetry
reg query "HKEY_CURRENT_USER\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# Disable Location
reg query "HKEY_CURRENT_USER\System\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" >nul 2>&1 && reg add "HKEY_CURRENT_USER\System\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_EFSEFeatureFlags" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "Win32_AutoGameModeDefaultProfile" /t REG_BINARY /d "01000100000000000000000000000000000000000000000000000000000000000000000000000000" /f
# lower-ram-usage
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "Win32_GameModeRelatedProcesses" /t REG_BINARY /d "010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\COMPONENTS\DerivedData\Components\amd64_microsoft-windows-c..lemetry.lib.cortana_31bf3856ad364e35_10.0.10240.16384_none_40ba2ec3d03bceb0" /v "f!dss-winrt-telemetry.js" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\COMPONENTS\DerivedData\Components\amd64_microsoft-windows-c..lemetry.lib.cortana_31bf3856ad364e35_10.0.10240.16384_none_40ba2ec3d03bceb0" /v "f!proactive-telemetry-event_8ac43a41e5030538" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\COMPONENTS\DerivedData\Components\amd64_microsoft-windows-c..lemetry.lib.cortana_31bf3856ad364e35_10.0.10240.16384_none_40ba2ec3d03bceb0" /v "f!proactive-telemetry-inter_58073761d33f144b" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\COMPONENTS\DerivedData\Components\amd64_microsoft-windows-c..lemetry.lib.cortana_31bf3856ad364e35_10.0.10240.16384_none_40ba2ec3d03bceb0" /v "f!proactive-telemetry.js" /t REG_DWORD /d "0" /f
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
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /v "System.ApplicationName" /t REG_SZ /d "Microsoft.Personalization" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /v "System.ControlPanel.Category" /t REG_DWORD /d "1" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /v "System.Software.TasksFileUrl" /t REG_SZ /d "Internal" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}\shell\Open\Command" /ve /t REG_SZ /d "explorer.exe shell:::{ED834ED6-4B5A-4bfe-8F11-A626DCB6A921}" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Gif\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.JFIF\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Jpeg\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Png" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Png" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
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
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Wdp\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restoring Windows Photo Viewer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\PhotoViewer.FileAssoc.Wdp\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Stop Microsoft Edge (Chromium) from being installed automatically
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\.NETFramework\v3.0" /v "SchUseStrongCrypto" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\.NETFramework\v3.0" /v "SystemDefaultTlsVersions" /t REG_DWORD /d "1" /f
# Network File System (NFS) - Enable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\ClientForNFS\CurrentVersion\Default" /v "AnonymousGID" /t REG_DWORD /d "0" /f
# Network File System (NFS) - Enable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\ClientForNFS\CurrentVersion\Default" /v "AnonymousUID" /t REG_DWORD /d "0" /f
# Show Detailed Data Usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\DusmSvc\Settings" /v "DisableSystemBucket" /t REG_DWORD /d "1" /f
# Block automatic "Microsoft Edge" installation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\EdgeUpdate" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f /reg:32
# Stop Windows Update from installing the new Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\EdgeUpdate" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f
# Stop sending Microsoft info about how you write
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Input\TIPC" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Typing behavior
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Typing behavior
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Configure privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Main" /v "DisableFirstRunCustomize" /t REG_DWORD /d "1" /f
# Internet Explorer ^> Internet Options ^> Advanced ^> Security\Send Do Not Track requests to sites... =^> On
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Main" /v "RunOnceComplete" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Main" /v "RunOnceHasShown" /t REG_DWORD /d "1" /f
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
# Turn off Messaging cloud sync
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Messaging" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Messaging" /v "CloudServiceSyncEnabled" /t REG_DWORD /d "0" /f
# Disable Miracast
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\MiracastReceiver" /v "ConsentToast" /t REG_DWORD /d "2" /f /reg:32
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\OEM\Device\Capture" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\OEM\Device\Capture" /v "NoPhysicalCameraLED" /t REG_DWORD /d "1" /f
# Don't start MS Messenger with Outlook Express
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Outlook Express" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Outlook Express" /v "Hide Messenger" /t REG_DWORD /d "2" /f /reg:64
# Disable installation of PC Health Check
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PCHC" /v "PreviousUninstall" /t REG_DWORD /d "1" /f
# Disable error reports
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PCHealth\ErrorReporting" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PCHealth\ErrorReporting" /v "DoReport" /t REG_DWORD /d "0" /f /reg:64
# Disable Getting to know me
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Disable automatic completion of web addresses in address bar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Browser" /v "AllowAddressBarDropdown" /t REG_DWORD /d "0" /f
# Microsoft Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Experience" /v "AllowCortana" /t REG_DWORD /d "0" /f
# Disabling Sponsored Apps:
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Start" /v "ConfigureStartPins" /t REG_SZ /d "{\"pinnedList\": [{}]}" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Do not include drivers in Windows quality updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\ADMX_MicrosoftDefenderAntivirus" /v "SpynetReporting" /t REG_DWORD /d "0" /f
# Disable Game DVR
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\ApplicationManagement\AllowGameDVR" /v "value" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "AllowCloudProtection" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowArchiveScanning
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowArchiveScanning" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowBehaviorMonitoring
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowBehaviorMonitoring" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowCloudProtection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowCloudProtection" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowEmailScanning
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowEmailScanning" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowIntrusionPreventionSystem
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowIntrusionPreventionSystem" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowIOAVProtection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowIOAVProtection" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowOnAccessProtection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowOnAccessProtection" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowRealtimeMonitoring
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowRealtimeMonitoring" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowScanningNetworkFiles
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowScanningNetworkFiles" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowScriptScanning
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowScriptScanning" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: EnableNetworkProtection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\EnableNetworkProtection" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: PUAProtection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\PUAProtection" /v "value" /t REG_DWORD /d "0" /f
# Setting RealTimeScanDirection to monitor only outgoing files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\RealTimeScanDirection" /v "value" /t REG_DWORD /d "2" /f
# Hide the search on the taskbar; Show the search box on the taskbar (default value); Show the search icon and label on the taskbar; Show the search icon on the taskbar
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Search\DisableSearch" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Search\DisableSearch" /v "value" /t REG_DWORD /d "0" /f
# Turn off Microsoft feature trials (experimentation)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\System\AllowExperimentation" /v "value" /t REG_DWORD /d "0" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\System\AllowExperimentation" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\System\AllowExperimentation" /v "value" /t REG_DWORD /d "0" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\PolicyManager\default\Update" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\PolicyManager\default\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Disabling Windows AllowAutoUpdate
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\AllowAutoUpdate" /v "value" /t REG_DWORD /d "5" /f
# Disabling Windows AllowUpdateService
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\AllowUpdateService" /v "value" /t REG_DWORD /d "0" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\ConfigureDeadlineForFeatureUpdates" /v "value" /t REG_DWORD /d "30" /f
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\ConfigureDeadlineForQualityUpdates" /v "value" /t REG_DWORD /d "30" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\DeferFeatureUpdatesPeriodInDays" /v "value" /t REG_DWORD /d "365" /f
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\DeferQualityUpdatesPeriodInDays" /v "value" /t REG_DWORD /d "30" /f
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\ExcludeWUDriversInQualityUpdate" /v "value" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\PolicyManager\default\Update\ExcludeWUDriversInQualityUpdates" /v "Value" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings); Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\Pause" /v "value" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\PauseFeatureUpdates" /v "value" /t REG_DWORD /d "1" /f
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\PauseQualityUpdates" /v "value" /t REG_DWORD /d "1" /f
# Maximize update duration on older Windows versions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\RequireDeferUpdate" /v "value" /t REG_DWORD /d "1" /f
# Maximize update duration on older Windows versions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\RequireDeferUpgrade" /v "value" /t REG_DWORD /d "1" /f
# Disable Wi-Fi Sense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Windows AI functions; Enable Windows AI functions (default value)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WindowsAI\DisableAIDataAnalysis" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WindowsAI\DisableAIDataAnalysis" /v "value" /t REG_DWORD /d "0" /f
# Settings ^> Update ^& Security ^> Find my device ^> Find my device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Settings\FindMyDevice" /v "LocationSyncEnabled" /t REG_DWORD /d "0" /f
# Windows Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# Windows Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# Turn off Hey Cortana voice activation
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationDefaultOn" /t REG_DWORD /d "0" /f
# Disabling Cortana and Search Bar Web Connectivity.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationEnableAboveLockscreen" /t REG_DWORD /d "0" /f
# Disable Customer Experience Improvement Program data uploads
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\SQMClient" /v "UploadDisableFlag" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\IE" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\IE" /v "SqmLoggerRunning" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\Reliability" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\Reliability" /v "SqmLoggerRunning" /t REG_DWORD /d "0" /f
# Turn off the Windows Customer Experience Improvement Program (CEIP)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\Windows" /v "DisableOptinExperience" /t REG_DWORD /d "1" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\WcmSvc\wifinetworkmanager\config" /v "WiFiSenseCredShared" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\WcmSvc\wifinetworkmanager\config" /v "WiFiSenseOpen" /t REG_DWORD /d "0" /f
# Disable chargeable Wi-Fi services (for Windows 10 v.10.0.10586 / November update 1511); Do not connect to proposed public hotspots; Do not connect to wireless networks shared by my contacts
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S" /v "FeatureStates" /t REG_DWORD /d "316" /f /reg:64
# Do not share my networks with my Outlook.com contacts
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S\SocialNetworks\ABCH" /v "OptInStatus" /t REG_DWORD /d "0" /f /reg:64
# Do not share my networks with my Skype contacts
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S\SocialNetworks\ABCH-SKYPE" /v "OptInStatus" /t REG_DWORD /d "0" /f /reg:64
# Do not share my networks with my Facebook contacts
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S\SocialNetworks\FACEBOOK" /v "OptInStatus" /t REG_DWORD /d "0" /f /reg:64
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "DisableAntiVirus" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "DisableRoutinelyTakingAction" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus service active state
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "IsServiceRunning" /t REG_DWORD /d "0" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "ManagedDefenderProductType" /t REG_DWORD /d "0" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "OneTimeSqmDataSent" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "ProductStatus" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus service automatic launch
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "ServiceStartStates" /t REG_DWORD /d "0" /f
# Disable non-critical Windows Security notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender Security Center\Notifications" /v "DisableEnhancedNotifications" /t REG_DWORD /d "1" /f
# Disable all Windows Security notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender Security Center\Notifications" /v "DisableNotifications" /t REG_DWORD /d "1" /f
# Windows Defender - No notifications about scans without detection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender Security Center\Virus and threat protection" /v "SummaryNotificationDisabled" /t REG_DWORD /d "1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows Defender Security Center\Virus and threat protection" /v "SummaryNotificationDisabled" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\CoreService" /v "DisableCoreService1DSTelemetry" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus remote experimentation and configurations
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\CoreService" /v "DisableCoreServiceECSIntegration" /t REG_DWORD /d "1" /f
# Disable Tamper Protection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Features" /v "TamperProtectionSource" /t REG_DWORD /d "2" /f
# Disable Defender Antivirus "Extended Cloud Check" feature
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\MpEngine" /v "MpBafsExtendedTimeout" /t REG_DWORD /d "50" /f
# Disable Defender Antivirus aggressive cloud protection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\MpEngine" /v "MpCloudBlockLevel" /t REG_DWORD /d "2" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Real-Time Protection" /v "DisableAntiSpywareRealtimeProtection" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Real-Time Protection" /v "DpaDisabled" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Scan" /v "AutomaticallyCleanAfterScan" /t REG_DWORD /d "0" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Scan" /v "ScheduleDay" /t REG_DWORD /d "8" /f
# Disable Defender Antivirus "Block at First Sight" feature
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows Defender\SpyNet" /v "DisableBlockAtFirstSeen" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\UX Configuration" /v "AllowNonAdminFunctionality" /t REG_DWORD /d "0" /f
# Hide Windows Defender threat history from users who are not administrators
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\UX Configuration" /v "DisablePrivacyMode" /t REG_DWORD /d "1" /f
# Set RegDone=1
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "RegDone" /t REG_SZ /d "1" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\Accessibility" /v "Configuration" /t REG_SZ /d "2" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Appraiser" /v "HaveUploadedForTarget" /t REG_DWORD /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /v "DontRetryOnError" /t REG_DWORD /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /v "IsCensusDisabled" /t REG_DWORD /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /v "TaskEnableRun" /t REG_DWORD /d "1" /f
# Disable Microsoft Security Client Policy Configuration Tool
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\ConfigSecurityPolicy.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# LSASS protection - audit level
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\LSASS.exe" /v "AuditLevel" /t REG_DWORD /d "8" /f
# Disable Edge update executable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MicrosoftEdgeUpdate.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable Defender Antivirus command-line utility
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MpCmdRun.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable Defender Antivirus copy accelerator utility
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MpCopyAccelerator.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable Microsoft Defender Core Service
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MpDefenderCoreService.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable Defender Antivirus DLP command-line utility
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MpDlpCmd.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable Microsoft Data Loss Prevention (DLP) service
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MpDlpService.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable Defender Antivirus service (breaks `Set-MpPreference` cmdlet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MsMpEng.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable Defender Antivirus network inspection service
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\NisSrv.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Remove Windows Defender and the Windows Security app
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SecHealthUI.exe" /v "Debugger" /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
# Disable "Windows Security Health Host" process
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SecurityHealthHost.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable "Windows Security Service" service
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SecurityHealthService.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable System Guard communication hub
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SgrmBroker.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable System Guard sandbox monitoring
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SgrmLpac.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable SmartScreen process
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\smartscreen.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable automatically enabling Windows Update Medic Service
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\upfc.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\WaaSMedicAgent.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "Affinity" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "Background Only" /t REG_SZ /d "True" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "Clock Rate" /t REG_DWORD /d "10000" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "GPU Priority" /t REG_DWORD /d "8" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "Priority" /t REG_DWORD /d "6" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "Scheduling Category" /t REG_SZ /d "Medium" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "SFIO Priority" /t REG_SZ /d "Normal" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture" /v "Affinity" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture" /v "Background Only" /t REG_SZ /d "True" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture" /v "Clock Rate" /t REG_DWORD /d "10000" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture" /v "GPU Priority" /t REG_DWORD /d "8" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture" /v "Priority" /t REG_DWORD /d "5" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture" /v "Scheduling Category" /t REG_SZ /d "Medium" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture" /v "SFIO Priority" /t REG_SZ /d "Normal" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\DisplayPostProcessing" /v "Affinity" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\DisplayPostProcessing" /v "Background Only" /t REG_SZ /d "True" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\DisplayPostProcessing" /v "BackgroundPriority" /t REG_DWORD /d "8" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\DisplayPostProcessing" /v "Clock Rate" /t REG_DWORD /d "10000" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\DisplayPostProcessing" /v "GPU Priority" /t REG_DWORD /d "8" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\DisplayPostProcessing" /v "Priority" /t REG_DWORD /d "8" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\DisplayPostProcessing" /v "Scheduling Category" /t REG_SZ /d "High" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\DisplayPostProcessing" /v "SFIO Priority" /t REG_SZ /d "Normal" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Distribution" /v "Affinity" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Distribution" /v "Background Only" /t REG_SZ /d "True" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Distribution" /v "Clock Rate" /t REG_DWORD /d "10000" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Distribution" /v "GPU Priority" /t REG_DWORD /d "8" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Distribution" /v "Priority" /t REG_DWORD /d "4" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Distribution" /v "Scheduling Category" /t REG_SZ /d "Medium" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Distribution" /v "SFIO Priority" /t REG_SZ /d "Normal" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Affinity" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Background Only" /t REG_SZ /d "False" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Clock Rate" /t REG_DWORD /d "10000" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d "8" /f
# Give games a higher priority in the scheduler
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d "6" /f
# Give games a higher priority in the scheduler
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f
# Give games a higher priority in the scheduler
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "SFIO Priority" /t REG_SZ /d "High" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Playback" /v "Affinity" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Playback" /v "Background Only" /t REG_SZ /d "False" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Playback" /v "BackgroundPriority" /t REG_DWORD /d "4" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Playback" /v "Clock Rate" /t REG_DWORD /d "10000" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Playback" /v "GPU Priority" /t REG_DWORD /d "8" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Playback" /v "Priority" /t REG_DWORD /d "3" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Playback" /v "Scheduling Category" /t REG_SZ /d "Medium" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Playback" /v "SFIO Priority" /t REG_SZ /d "Normal" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio" /v "Affinity" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio" /v "Background Only" /t REG_SZ /d "False" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio" /v "Clock Rate" /t REG_DWORD /d "10000" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio" /v "GPU Priority" /t REG_DWORD /d "8" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio" /v "Priority" /t REG_DWORD /d "1" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio" /v "Scheduling Category" /t REG_SZ /d "High" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio" /v "SFIO Priority" /t REG_SZ /d "Normal" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Window Manager" /v "Affinity" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Window Manager" /v "Background Only" /t REG_SZ /d "True" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Window Manager" /v "Clock Rate" /t REG_DWORD /d "10000" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Window Manager" /v "GPU Priority" /t REG_DWORD /d "8" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Window Manager" /v "Priority" /t REG_DWORD /d "5" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Window Manager" /v "Scheduling Category" /t REG_SZ /d "Medium" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Window Manager" /v "SFIO Priority" /t REG_SZ /d "Normal" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\Notifications\Data" /v "418A073AA3BC3475" /t REG_BINARY /d "3e000000000000000400040001020400" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\PasswordLess\Device" /v "DevicePasswordLessBuildVersion" /t REG_DWORD /d "0" /f
# Disable location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f
# Restore Point - Create
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "SystemRestorePointCreationFrequency" /t REG_DWORD /d "0" /f
# Mitigate Spectre Variant 2 and Meltdown in Hyper-V
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Virtualization" /v "MinVmVersionForCpuBasedMitigations" /t REG_SZ /d "1.0" /f
# Set Auto Logon
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v "AutoAdminLogon" /t REG_DWORD /d "1" /f
# Require Ctrl+Alt+Del to sign in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v "DisableCAD" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sign-in options ^> Use my sign-in info to automatically finish setting up my device... =^> Off
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon\UserARSO\%%~S" /v "OptOut" /t REG_DWORD /d "1" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".bmp" /t REG_SZ /d "PhotoViewer.FileAssoc.Bitmap" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".bmp" /t REG_SZ /d "PhotoViewer.FileAssoc.Bitmap" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".cr2" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".cr2" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".dib" /t REG_SZ /d "PhotoViewer.FileAssoc.Bitmap" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".dib" /t REG_SZ /d "PhotoViewer.FileAssoc.Bitmap" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".gif" /t REG_SZ /d "PhotoViewer.FileAssoc.Gif" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".gif" /t REG_SZ /d "PhotoViewer.FileAssoc.Gif" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jfif" /t REG_SZ /d "PhotoViewer.FileAssoc.JFIF" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jfif" /t REG_SZ /d "PhotoViewer.FileAssoc.JFIF" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpe" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpe" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpeg" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpeg" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpg" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpg" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".png" /t REG_SZ /d "PhotoViewer.FileAssoc.Png" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".png" /t REG_SZ /d "PhotoViewer.FileAssoc.Png" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".tif" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".tif" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".tiff" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".tiff" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f /reg:64
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".wdp" /t REG_SZ /d "PhotoViewer.FileAssoc.Wdp" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".wdp" /t REG_SZ /d "PhotoViewer.FileAssoc.Wdp" /f /reg:64
# Remove "Quicknote" menu item from the Info-Center
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ActionCenter\Quick Actions\All\SystemSettings_Launcher_QuickNote" /v "Type" /t REG_DWORD /d "0" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ActionCenter\Quick Actions\All\SystemSettings_Launcher_QuickNote" /v "Type" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\App Management\WindowsFeatureCategories" /v "COMMONSTART/Programs/Accessories/Calculator.lnk" /t REG_SZ /d "SOFTWARE_CATEGORY_UTILITIES" /f
# Disable SmartScreen web content checking for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off Windows SmartScreen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:64
# Turn off the SmartScreen filter for web content that Store apps use
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Enable SmartScreen warning dismissal for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationDescription" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe,-217" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationName" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities\URLAssociations" /v "calculator" /t REG_SZ /d "calculator" /f
# Disable app access to physical movement
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\backgroundSpatialPerception" /v "Value" /t REG_SZ /d "Deny" /f
# To disable access to radio equipment on this machine
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from using cellular data
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to downloads folder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\downloadsFolder" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to eye tracking
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\gazeInput" /v "Value" /t REG_SZ /d "Deny" /f
# Deny app access to generative AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\generativeAI" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from taking screenshots
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureProgrammatic" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from taking screenshots without a border
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureWithoutBorder" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing human interface devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanInterfaceDevice" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to the presence sensor on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop apps from using presence sensing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the microphone
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the microphone
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f
# General microphone access
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the music library
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to passkeys
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeys" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to the list of stored passkeys
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeysEnumeration" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to custom sensors
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\sensors.custom" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to serial ports
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\serialCommunication" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to physical movement
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\spatialPerception" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to on-device AI models on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Deny app access to generative AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to USB devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\usb" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# General camera access
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to Wi-Fi information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wifiData" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to Wi-Fi Direct
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wiFiDirect" /v "Value" /t REG_SZ /d "Deny" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "FeatureManagementEnabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
# Disable installation of advertising apps and games (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop Windows silently installing suggested apps
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Disabling Windows tips
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SoftLandingEnabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314559Enabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f
# Turn off tips about Windows
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContentEnabled" /t REG_DWORD /d "0" /f
# Turn off app suggestions in the Start menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Stop sharing Windows updates with other computers (Delivery Optimization)
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "0" /f
# Stop devices installing extra vendor software such as Razer apps automatically
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Installer" /v "DisableCoInstallers" /t REG_DWORD /d "1" /f
# Disable Windows Update hardware information collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "DeviceMetadataServiceURL" /t REG_SZ /d "http://127.0.0.1" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f /reg:64
# Stop Windows Update from collecting hardware information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# Disable Sync With Devices
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Diagnostic Data
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Microphone
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Notifications
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{52079E78-A92B-413F-B213-E8FE35712E72}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Contacts
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Call History
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{8BC668CF-7728-45BD-93F8-CF2B3B41D7AB}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Email
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{9231CB4C-BF57-4AF3-8C55-FDA7BFCC04C5}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Messaging
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{992AFA70-6F47-4148-B3E9-3003349C1548}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Radios
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{A8804298-2D5F-42E3-9531-9C8C39EB29CE}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Location Info
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Account Info
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{C1D23ACC-752B-43E5-8448-8D0E519CD6D6}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Calendar
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Tasks
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E390DF20-07DF-446D-B962-F5C953062741}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Camera
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable Windows Update driver installation wizard
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DriverUpdateWizardWuSearchEnabled" /t REG_DWORD /d "0" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:64
# Stop Windows from installing drivers automatically
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Turn off system sounds
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\EditionOverrides" /v "UserSetting_DisableStartupSound" /t REG_DWORD /d "1" /f
# Disable SmartScreen "App Install Control" feature
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "AicEnabled" /t REG_SZ /d "Anywhere" /f
# Disable app suggestions (e.g. use Edge instead of Firefox)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "AicEnabled" /t REG_SZ /d "Anywhere" /f /reg:32
# Increasing the Icon Cache Size.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "Max Cached Icons" /t REG_SZ /d "8192" /f
# Remove the Previous Versions tab in file Properties
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "NoPreviousVersionsPage" /t REG_DWORD /d "1" /f
# Enabling the Driver Letter before Drive Name.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowDriveLettersFirst" /t REG_DWORD /d "4" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "SpecialRoamingOverrideAllowed" /t REG_DWORD /d "0" /f
# Replace CMD with Powershell in Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DontUsePowerShellOnWinX" /t REG_DWORD /d "0" /f /reg:32
# Disable network crawling
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "NoNetCrawling" /t REG_DWORD /d "1" /f /reg:64
# Do Not Show Recently Opened Files
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackDocs" /t REG_DWORD /d "0" /f
# Do Not Show Recently Opened Applications
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
# Optimizing Taskbar Icons and Transparency.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "UseOLEDTaskbarTransparency" /t REG_DWORD /d "1" /f
# Security - Do not hide extensions for known file types.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\Folder\HideFileExt" /v "CheckedValue" /t REG_DWORD /d "0" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /ve /t REG_SZ /d "Personalization" /f
# Add Advanced User Accounts to the Control Panel
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{98641F47-8C25-4936-BEE4-C2CE1298969D}" /ve /t REG_SZ /d "Advanced User Accounts" /f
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
# Fast access for SkyDrive
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{8E74D236-7F35-4720-B138-1FED0B85EA75}" /f /reg:32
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
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\BranchCache" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\BranchCache" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\D3D Shader Cache" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\D3D Shader Cache" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Delivery Optimization Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Delivery Optimization Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Diagnostic Data Viewer database files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Diagnostic Data Viewer database files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Downloaded Program Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Downloaded Program Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Internet Cache Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Internet Cache Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Old ChkDsk Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Old ChkDsk Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Previous Installations" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Previous Installations" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Recycle Bin" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Recycle Bin" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\RetailDemo Offline Content" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\RetailDemo Offline Content" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Service Pack Cleanup" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Service Pack Cleanup" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Setup Log Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Setup Log Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\System error memory dump files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\System error memory dump files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\System error minidump files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\System error minidump files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Setup Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Setup Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Thumbnail Cache" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Thumbnail Cache" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Update Cleanup" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Update Cleanup" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Upgrade Discarded Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Upgrade Discarded Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\User file versions" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\User file versions" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Defender" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Defender" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Error Reporting Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Error Reporting Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows ESD installation files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows ESD installation files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Upgrade Log Files" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Upgrade Log Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "HistoricalCaptureEnabled" /t REG_DWORD /d "0" /f
# Old Windows clock/calendar
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "UseWin32TrayClockExperience" /t REG_DWORD /d "1" /f /reg:64
# Old Windows clock/calendar
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "UseWin32TrayClockExperience" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Defender antivirus
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\OEMInformation" /f
# Enabling Local Accounts on OOBE:; Local-account setup
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\OOBE" /v "BypassNRO" /t REG_DWORD /d "1" /f
# Disabling Windows Update...
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\OOBE" /v "DisableOnline" /t REG_DWORD /d "1" /f
# Turn off Cortana voice support during Windows setup
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\OOBE" /v "DisableVoice" /t REG_DWORD /d "1" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /f
# Security - Disable Active Desktop.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v "NoAddingComponents" /t REG_DWORD /d "1" /f
# Security - Disable Active Desktop.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v "NoComponents" /t REG_DWORD /d "1" /f
# Lowering attachment risk level
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Associations" /v "DefaultFileTypeRisk" /t REG_DWORD /d "6152" /f
# Disable Windows feedback collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Disable the thumbnail cache for pictures ( 1 / 2 )
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f
# Security - Disable Active Desktop.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ForceActiveDesktopOn" /t REG_DWORD /d "0" /f
# Security - Disable Active Desktop.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoActiveDesktop" /t REG_DWORD /d "1" /f
# Security - Disable Active Desktop.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoActiveDesktopChanges" /t REG_DWORD /d "1" /f
# Stop Windows from looking up unknown file types online
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoInternetOpenWith" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoInternetOpenWith" /t REG_DWORD /d "1" /f
# Enable camera on/off OSD notifications
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoPhysicalCameraLED" /t REG_DWORD /d "1" /f
# Disable the thumbnail cache for pictures ( 1 / 2 )
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f
# Disable automatic redirection from Internet Explorer to Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Ext\CLSID" /v "{1FD49718-1D00-4B19-AF5F-070AF6D5D54C}" /t REG_SZ /d "0" /f
# Disable "Cocreator" in Paint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableCocreator" /t REG_DWORD /d "1" /f /reg:64
# Turn off Cocreator in Paint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableCocreator" /t REG_DWORD /d "1" /f
# Disable Paint AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableGenerativeErase" /t REG_DWORD /d "1" /f
# Disable "Generative Fill" in Paint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableGenerativeFill" /t REG_DWORD /d "1" /f /reg:64
# Turn off Generative fill in Paint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableGenerativeFill" /t REG_DWORD /d "1" /f
# Disable "Image Creator" in Paint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableImageCreator" /t REG_DWORD /d "1" /f /reg:64
# Turn off Image Creator in Paint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableImageCreator" /t REG_DWORD /d "1" /f
# Disable Paint AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableRemoveBackground" /t REG_DWORD /d "1" /f
# Don't allow Windows 10 to repair itself from Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /f
# Don't show last logged-on user name.
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DontDisplayLastUserName" /t REG_DWORD /d "1" /f /reg:64
# Local Security Policy ^> Local Policies\Security Options\Interactive logon: Display user information when the session is locked =^> User display name only
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "DontDisplayLockedUserId" /t REG_DWORD /d "2" /f
# Choose when to be notified about changes to your computer: never notify; Choose when to be notified about changes to your computer: notify me only when apps try to make changes to my computer (default value)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableUIADesktopToggle" /t REG_DWORD /d "1" /f
# Block Microsoft accounts from being added or used to sign in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoConnectedUser" /t REG_DWORD /d "3" /f
# Choose when to be notified about changes to your computer: never notify; Choose when to be notified about changes to your computer: notify me only when apps try to make changes to my computer (default value)
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "ValidateAdminCodeSignatures" /t REG_DWORD /d "0" /f
# Disable reserved storage for updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "MiscPolicyInfo" /t REG_DWORD /d "2" /f
# Disable reserved storage for updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "PassedPolicy" /t REG_DWORD /d "0" /f
# Disabling Reserved Storage.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 18362 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "PassedPolicy" /t REG_DWORD /d "0" /f
# Turn off reserved storage for updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "ShippedWithReserves" /t REG_DWORD /d "0" /f
# Disabling Reserved Storage.
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B GEQ 18362 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "ShippedWithReserves" /t REG_DWORD /d "0" /f
# Disabling Windows Update...
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce" /v "DisableWUPostOOBE1" /t REG_SZ /d "reg add HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv /v Start /t REG_DWORD /d 4 /f" /f
# Disabling Windows Update...
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce" /v "DisableWUPostOOBE2" /t REG_SZ /d "reg add HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\wuauserv /v Start /t REG_DWORD /d 4 /f" /f
# Turn off Bing search in Windows search and Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# Disable Bing search
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Web Search
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Disable Bing search
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f /reg:32
# Turn off Cortana in the Start menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaEnabled" /t REG_DWORD /d "0" /f
# Disable Cortana in ambient mode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaInAmbientMode" /t REG_DWORD /d "0" /f
# Disable Bing search
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f /reg:32
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SecureAssessment" /v "AllowScreenMonitoring" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SecureAssessment" /v "AllowTextSuggestions" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SecureAssessment" /v "RequirePrinting" /t REG_DWORD /d "0" /f
# Remove "Edit with Paint" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{2430F218-B743-4FD6-97BF-5C76541B4AE9}" /t REG_SZ /d "Edit with Paint" /f
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{7AD84985-87B4-4a16-BE58-8B72A5B390F7}" /t REG_SZ /d "Play to Menu" /f
# Remove "Edit with Clipchamp" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{8AB635F8-9A67-4698-AB99-784AD929F3B4}" /t REG_SZ /d "Edit with Clipchamp" /f
# Remove "Edit with Photos" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{BFE0E2A4-C70C-4AD7-AC3D-10D1ECEBB5B4}" /t REG_SZ /d "Edit with Photos" /f
# Remove "Edit with Notepad" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{CA6CC9F1-867A-481E-951E-A28C5E4F01EA}" /t REG_SZ /d "Edit with Notepad" /f
# Remove "Ask Copilot” From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{CB3B0003-8088-4EDE-8769-8B354AB2FF8C}" /t REG_SZ /d "Ask Copilot" /f
# Use Windows 10 ribbon bar in Windows Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{e2bf9676-5f8f-435c-97eb-11607a5bedf7}" /t REG_SZ /d "" /f /reg:32
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ShellCompatibility\InboxApp" /v "56230F2FD0CC3EB4_Calculator_lnk_amd64.lnk" /t REG_SZ /d "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Accessories\Calculator.lnk" /f
# Disable opening apps through other devices (via Bluetooth)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "BluetoothPolicy" /t REG_DWORD /d "0" /f /reg:64
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\SmartGlass" /v "BluetoothPolicy" /t REG_DWORD /d "0" /f
# Disable opening apps through other devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f /reg:64
# Disable Smart Glass
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f
# Use the dark theme for apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f
# Turn off automatic Microsoft Store app updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" /t REG_DWORD /d "2" /f
# Disable automatic updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" /t REG_DWORD /d "2" /f /reg:64
# Do not force a reboot after Windows Update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d "1" /f /reg:64
# Prevents installation of DevHome and Outlook:
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Orchestrator\UScheduler\DevHomeUpdate" /v "workCompleted" /t REG_DWORD /d "1" /f
# Prevents installation of DevHome and Outlook:
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Orchestrator\UScheduler\OutlookUpdate" /v "workCompleted" /t REG_DWORD /d "1" /f
# Prevents installation of DevHome and Outlook:
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate" /v "workCompleted" /t REG_DWORD /d "1" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Assistant" /v "Enabled" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Assistant/Analytic" /v "Enabled" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Assistant/Compatibility-Infrastructure-Debug" /v "Enabled" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Assistant/Trace" /v "Enabled" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Compatibility-Troubleshooter" /v "Enabled" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Inventory" /v "Enabled" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Program-Telemetry" /v "Enabled" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Application-Experience/Steps-Recorder" /v "Enabled" /t REG_DWORD /d "0" /f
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
# Disable Windows Update hardware information collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-DeviceSetupManager/Admin" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Defender ETW provider (Windows Event Logs)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Windows Defender/Operational" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Defender ETW provider (Windows Event Logs)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Windows Defender/WHC" /v "Enabled" /t REG_DWORD /d "0" /f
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
# Disable SmartScreen Enhanced Phishing Protection automatic data collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\Components" /v "CaptureThreatWindow" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection "potentially malicious" notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\Components" /v "NotifyMalicious" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection "password reuse" notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\Components" /v "NotifyPasswordReuse" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection "unsafe apps" notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\Components" /v "NotifyUnsafeApp" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection audit mode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\Components" /v "ServiceEnabled" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection warnings and prompts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\FeatureFlags" /v "BlockUxDisabled" /t REG_DWORD /d "1" /f
# Disable SmartScreen Enhanced Phishing Protection telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\FeatureFlags" /v "TelemetryCallsEnabled" /t REG_DWORD /d "0" /f
# Disable Windows Update driver installation wizard
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\DriverSearching" /v "DriverUpdateWizardWuSearchEnabled" /t REG_DWORD /d "0" /f
# Optimizing Taskbar Icons and Transparency.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Dwm" /v "ForceEffectMode" /t REG_DWORD /d "1" /f
# Disable error reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Disable error reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "LoggingDisabled" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "LoggingDisabled" /t REG_DWORD /d "1" /f
# Disable error reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting\Consent" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Remove "Windows Insider Program" from Settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsSelfHost\UI\Visibility" /v "HideInsiderPage" /t REG_DWORD /d "1" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsSelfHost\UI\Visibility" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsSelfHost\UI\Visibility" /v "HideInsiderPage" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\PolicyState" /v "DeferFeatureUpdates" /t REG_DWORD /d "1" /f
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\PolicyState" /v "DeferQualityUpdates" /t REG_DWORD /d "1" /f
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\PolicyState" /v "ExcludeWUDrivers" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\PolicyState" /v "FeatureUpdatesPaused" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\Settings" /v "PausedFeatureStatus" /t REG_DWORD /d "1" /f
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\Settings" /v "PausedQualityStatus" /t REG_DWORD /d "1" /f
# Tweaking registry for customization
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsUpdate\UX" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsUpdate\UX" /v "IsConvergedUpdateStackEnabled" /t REG_DWORD /d "0" /f
# Delay / postpone upgrades (new features) for "several months"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f /reg:64
# Defer Windows Upgrades
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsUpdate\UX\Settings" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsUpdate\UX\Settings" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Keep Update Pause Available
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "FlightSettingsMaxPauseDays" /t REG_DWORD /d "36500" /f
# Settings ^> Update ^& Security ^> Windows Update ^> Advanced options ^> Choose the branch readiness level... =^> Semi-Annual Channel
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "InsiderProgramEnabled" /t REG_DWORD /d "0" /f
# Maximize update pause duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "PauseFeatureUpdatesEndTime" /t REG_SZ /d "2963-01-17T00:00:00Z" /f
# Maximize update pause duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "PauseQualityUpdatesEndTime" /t REG_SZ /d "2963-01-17T00:00:00Z" /f
# Maximize update pause duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "PauseUpdatesExpiryTime" /t REG_SZ /d "2963-01-17T00:00:00Z" /f
# Disable automatic restart, the user is instead asked to plan a restart
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f /reg:64
# Make Windows Update notify you to schedule a restart
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f
# No restart after update
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\MICROSOFT\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f /reg:64
# No restart after update
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SOFTWARE\MICROSOFT\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f /reg:32
# Prevent update installation on shutdown/reboot
reg query "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsUpdate\UX\Settings" /reg:32 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f /reg:32
# Turn off Nvidia telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID44231" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\NVIDIA Corporation\Global\FTS" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\NVIDIA Corporation\Global\FTS" /v "EnableRID44231" /t REG_DWORD /d "0" /f
# Turn off Nvidia telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID64640" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\NVIDIA Corporation\Global\FTS" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\NVIDIA Corporation\Global\FTS" /v "EnableRID64640" /t REG_DWORD /d "0" /f
# Turn off Nvidia telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID66610" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\NVIDIA Corporation\Global\FTS" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\NVIDIA Corporation\Global\FTS" /v "EnableRID66610" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\NVIDIA Corporation\Global\Startup\SendTelemetryData" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\NVIDIA Corporation\Global\Startup\SendTelemetryData" /v "0" /t REG_DWORD /d "0" /f
# Opt out of NVIDIA telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\NvControlPanel2\Client" /v "OptInOrOutPreference" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)HealthCheck" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)QuickClean" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)QuickCleanIpm" /t REG_DWORD /d "0" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockDown" /v "cSharePoint" /t REG_SZ /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockDown" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockDown" /v "cSharePoint" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bAdobeSendPluginToggle" /t REG_SZ /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bAdobeSendPluginToggle" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeDocumentServices" /t REG_SZ /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeDocumentServices" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeSign" /t REG_SZ /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeSign" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bTogglePrefSync" /t REG_SZ /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bTogglePrefSync" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleWebConnectors" /t REG_SZ /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleWebConnectors" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bUpdater" /t REG_SZ /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bUpdater" /t REG_SZ /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveAIChatEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveNewsDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveP3AEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveStatsPingEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveTalkDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveVPNDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "SafeBrowsingExtendedReportingEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "TorDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "UrlKeyedAnonymizedDataCollectionEnabled" /t REG_DWORD /d "0" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "AIModeSetting" /t REG_DWORD /d "1" /f
# Google Chrome: AI Mode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "AIModeSettings" /t REG_DWORD /d "1" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "AutofillPredictionSettings" /t REG_DWORD /d "2" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "ChromeSuggestionsSettings" /t REG_DWORD /d "1" /f
# Turn off AI theme creation in Google Chrome
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "CreateThemesSettings" /t REG_DWORD /d "2" /f
# Google Chrome: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DevToolsGenAiSettings" /t REG_DWORD /d "2" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "FindAndFillWithGeminiSettings" /t REG_DWORD /d "2" /f
# Turn off Gemini integration in Google Chrome
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "GeminiSettings" /t REG_DWORD /d "1" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "GeminiSparkSettings" /t REG_DWORD /d "1" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "GenAILocalFoundationalModelSettings" /t REG_DWORD /d "1" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "HelpMeWriteSettings" /t REG_DWORD /d "2" /f
# Turn off AI history search in Google Chrome
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "HistorySearchSettings" /t REG_DWORD /d "2" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "SearchContentSharingSettings" /t REG_DWORD /d "1" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "SmartTabSharingSettings" /t REG_DWORD /d "1" /f
# Turn off AI tab compare in Google Chrome
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "TabCompareSettings" /t REG_DWORD /d "2" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "ThirdPartyAiChatSettings" /t REG_DWORD /d "1" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "VoiceTypingSettings" /t REG_DWORD /d "2" /f
# Google Chrome: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Turn off Windows Defender Application Guard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\AppHVSI" /v "AllowAppHVSI_ProviderSet" /t REG_DWORD /d "0" /f
# Disable auditing events in Defender Application Guard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\AppHVSI" /v "AuditApplicationGuard" /t REG_DWORD /d "0" /f
# Turn off Online Assist
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Assistance\Client\1.0" /v "NoOnlineAssist" /t REG_DWORD /d "1" /f
# Privacy (optional) - Disable the camera.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Camera" /v "AllowCamera" /t REG_DWORD /d "0" /f
# Disable Widgets Board
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "DisableWidgetsBoard" /t REG_DWORD /d "1" /f
# Disable Widgets on Lock Screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "DisableWidgetsOnLockScreen" /t REG_DWORD /d "1" /f
# Disable Trending Suggestions in Address Bar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarTrendingSuggestEnabled" /t REG_DWORD /d "0" /f
# Turn off AI-generated themes in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AIGenThemesEnabled" /t REG_DWORD /d "0" /f
# Disable outdated Edge games menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AllowGamesMenu" /t REG_DWORD /d "0" /f
# Disable the use of a web service in case of navigation errors (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from suggesting similar pages when a page cannot be found
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Stop Microsoft Edge from running in the background
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enables background updates to the list of available templates for Collections and other features that use templates =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundTemplateListUpdatesEnabled" /t REG_DWORD /d "0" /f
# Turn off signing in to Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "BrowserSignin" /t REG_DWORD /d "0" /f
# Turn off built-in AI APIs for websites in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BuiltInAIAPIsEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Use built-in DNS client =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BuiltInDnsClientEnabled" /t REG_DWORD /d "0" /f
# Turn off AI writing assistance in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ComposeInlineEnabled" /t REG_DWORD /d "0" /f
# Stop Copilot in Microsoft Edge from collecting browsing data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "CopilotCDPPageContext" /t REG_DWORD /d "0" /f
# Stop Copilot from reading the browser page in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "CopilotPageContext" /t REG_DWORD /d "0" /f
# Stop Microsoft Edge from asking to be the default browser
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# Turn off default browser campaigns in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingsCampaignEnabled" /t REG_DWORD /d "0" /f
# Websites must ask the user whether the physical location of the user may be used (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f
# Turn off diagnostic data in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "DiagnosticData" /t REG_DWORD /d "0" /f
# Disable Edge Copilot browsing data collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DiscoverPageContextEnabled" /t REG_DWORD /d "0" /f
# Disable Edge 3P Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "Edge3PSerpTelemetryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable 3P SERP Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "Edge3PSerpTelemetryEnabled" /t REG_DWORD /d "0" /f
# Turn off the asset delivery service in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeAssetDeliveryServiceEnabled" /t REG_DWORD /d "0" /f
# Disable Machine Learning Autofill Suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeAutofillMlEnabled" /t REG_DWORD /d "0" /f
# Turn off Collections in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeCollectionsEnabled" /t REG_DWORD /d "0" /f
# Disable Copilot
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeCopilotEnabled" /t REG_DWORD /d "0" /f
# Disable outdated Edge automatic image enhancement
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeEnhanceImagesEnabled" /t REG_DWORD /d "0" /f
# Disable Edge AI Features
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "EdgeEntraCopilotPageContext" /t REG_DWORD /d "0" /f
# Turn off the Follow feature in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
# Disable "Follow creator" function (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off AI-enhanced history search in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeHistoryAISearchEnabled" /t REG_DWORD /d "0" /f
# Disable Edge Secure Network (built-in VPN)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeSecureNetworkEnabled" /t REG_DWORD /d "0" /f
# Disable Edge Family Safety settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "FamilySafetySettingsEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Force synchronization of browser data and do not show the sync consent prompt =^> Do not automatically start sync and show the sync consent
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ForceSync" /t REG_DWORD /d "0" /f
# Disable Edge Gamer Mode
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "GamerModeEnabled" /t REG_DWORD /d "0" /f
# Turn off the local generative AI model in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "GenAILocalFoundationalModelSettings" /t REG_DWORD /d "1" /f
# Hide "Welcome Page" (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f /reg:32
# Hide the Microsoft Edge first run experience
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f
# Disable Edge Import on Launch
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "ImportOnEachLaunch" /t REG_DWORD /d "0" /f
# Disable Edge in-app support
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "InAppSupportEnabled" /t REG_DWORD /d "0" /f
# Disable Live Video Translation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LiveVideoTranslationEnabled" /t REG_DWORD /d "0" /f
# Stop Microsoft Edge from sharing local browsing data with Windows features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LocalBrowserDataShareEnabled" /t REG_DWORD /d "0" /f
# Disable display of suggestions from history, favourites and other data (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off address bar suggestions from local providers in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f
# Hide the Microsoft 365 Copilot chat icon in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "Microsoft365CopilotChatIconEnabled" /t REG_DWORD /d "0" /f
# Turn off Microsoft Editor spell checking in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MicrosoftEditorProofingEnabled" /t REG_DWORD /d "0" /f
# Disable outdated Edge SmartScreen library update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewSmartScreenLibraryEnabled" /t REG_DWORD /d "0" /f
# Hide App Launcher on Microsoft Edge New Tab Page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageAppLauncherEnabled" /t REG_DWORD /d "0" /f
# Hide Copilot on the Microsoft Edge new tab page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageBingChatEnabled" /t REG_DWORD /d "0" /f
# Turn off Microsoft News content on the Microsoft Edge new tab page
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "NewTabPageContentEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> New tab page ^> Preload the new tab page for a faster experience =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Hide quick links on the Microsoft Edge new tab page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageQuickLinksEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure whether a user always has a default profile automatically signed in with their work or school account =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NonRemovableProfileEnabled" /t REG_DWORD /d "0" /f
# Prohibit websites to check for available payment methods (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop websites from checking for saved payment methods in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f
# Disable Customize Sidebar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizeTopSitesInCustomizeSidebarEnabled" /t REG_DWORD /d "0" /f
# Enable Edge SmartScreen warning dismissal
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PreventSmartScreenPromptOverride" /t REG_DWORD /d "0" /f
# Enable Edge SmartScreen warning dismissal for files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PreventSmartScreenPromptOverrideForFiles" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable Proactive Authentication =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ProactiveAuthEnabled" /t REG_DWORD /d "0" /f
# Disable Scareware Blocker Protection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ScarewareBlockerProtectionEnabled" /t REG_DWORD /d "0" /f
# Turn off the Microsoft Edge search bar on the desktop
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchbarAllowed" /t REG_DWORD /d "0" /f
# Disable Edge Search bar on desktop
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchbarIsEnabledOnStartup" /t REG_DWORD /d "0" /f
# Hide the Adobe Acrobat subscription button in the Microsoft Edge PDF viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowAcrobatSubscriptionButton" /t REG_DWORD /d "0" /f
# Disable Thumbnail Images for Browsing History
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowHistoryThumbnails" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Show Microsoft Office shortcut in favorites bar =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowOfficeShortcutInFavoritesBar" /t REG_DWORD /d "0" /f
# Turn off site safety services in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SiteSafetyServicesEnabled" /t REG_DWORD /d "0" /f
# Disable Edge SmartScreen DNS requests
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenDnsRequestsEnabled" /t REG_DWORD /d "0" /f
# Disable Edge SmartScreen checks on downloads from trusted sources
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenForTrustedDownloadsEnabled" /t REG_DWORD /d "0" /f
# Turn off speech recognition in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SpeechRecognitionEnabled" /t REG_DWORD /d "0" /f
# Disable Edge Copilot and Hubs Sidebar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "StandaloneHubsSidebarEnabled" /t REG_DWORD /d "0" /f
# Disable automatic start of the Edge browser (2 / 2)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Startup Boost in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Suppress the unsupported OS warning =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SuppressUnsupportedOSWarning" /t REG_DWORD /d "1" /f
# Turn off tab services in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TabServicesEnabled" /t REG_DWORD /d "0" /f
# Turn off text prediction in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TextPredictionEnabled" /t REG_DWORD /d "0" /f
# Disable visual search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "VisualSearchEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "WalletDonationEnabled" /t REG_DWORD /d "0" /f
# Disable automatic sign-in from web to browser
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "WebToBrowserSignInEnabled" /t REG_DWORD /d "0" /f
# Turn off the Microsoft Edge search bar on the desktop
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "WebWidgetAllowed" /t REG_DWORD /d "0" /f
# Disable Edge Search bar on desktop
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "WebWidgetIsEnabledOnStartup" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Block access to a specified list of services and export targets in Collections =^> pinterest_suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\CollectionsServicesAndExportsBlockList" /v "1" /t REG_SZ /d "pinterest_suggestions" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Show suggestions from Pinterest in Collections =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\CollectionsServicesAndExportsBlockList" /v "1" /t REG_SZ /d "pinterest_suggestions" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Suggest similar pages when a webpage can't be found =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Suggest similar pages when a webpage can't be found =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Suggest similar sites when a website can't be found =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> System ^> Continue running background apps when Microsoft Edge is closed =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Shopping in Microsoft Edge Enabled =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> New tab page ^> Preload the new tab page for a faster experience =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable resolution of navigation errors using a web service =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable resolution of navigation errors using a web service =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Use a web service to help resolve navigation errors =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable search suggestions =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable search suggestions =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Address bar and search ^> Show me search and site suggestions using my typed characters =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Show Microsoft Rewards experiences =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "ShowMicrosoftRewards" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Performance\Enable startup boost =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f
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
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "4" /t REG_SZ /d "addressesAndMore" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "5" /t REG_SZ /d "extensions" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "6" /t REG_SZ /d "history" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "7" /t REG_SZ /d "openTabs" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "8" /t REG_SZ /d "collections" /f
# Disable Edge automatic update checks
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "AutoUpdateCheckPeriodMinutes" /t REG_DWORD /d "0" /f
# Stop the Microsoft Edge installer from creating a desktop shortcut
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "CreateDesktopShortcutDefault" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "InstallDefault" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{0D50BFEC-CD6A-4F9A-964C-C7416E3ACB10}" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{2CD8A007-E189-409D-A2C8-9AF4EF3C72AA}" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{65C35B14-6C1D-4122-AC46-7148CC9D6497}" /t REG_DWORD /d "0" /f
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "UpdateDefault" /t REG_DWORD /d "0" /f
# Maximize Edge update suppression duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "UpdatesSuppressedDurationMin" /t REG_DWORD /d "1440" /f
# Maximize Edge update suppression duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "UpdatesSuppressedStartHour" /t REG_DWORD /d "0" /f
# Maximize Edge update suppression duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "UpdatesSuppressedStartMin" /t REG_DWORD /d "0" /f
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{0D50BFEC-CD6A-4F9A-964C-C7416E3ACB10}" /t REG_DWORD /d "0" /f
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{2CD8A007-E189-409D-A2C8-9AF4EF3C72AA}" /t REG_DWORD /d "0" /f
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{56EB18F8-B008-4CBD-B6D2-8C97FE7E9062}" /t REG_DWORD /d "0" /f
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{65C35B14-6C1D-4122-AC46-7148CC9D6497}" /t REG_DWORD /d "0" /f
# Disable Edge WebView and WebView2 updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}" /t REG_DWORD /d "0" /f
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{F3C4FE00-EFD5-403B-9569-398A20F1BA4A}" /t REG_DWORD /d "0" /f
# Disable Advanced Gaming Services
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Games" /v "AllowAdvancedGamingServices" /t REG_DWORD /d "0" /f
# Deny Microsoft services to provide advanced suggestions when text is typed into the address bar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer" /v "AllowServicePoweredQSA" /t REG_DWORD /d "0" /f /reg:32
# Turn off enhanced address bar suggestions in Internet Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer" /v "AllowServicePoweredQSA" /t REG_DWORD /d "0" /f
# Disable Compatibility View
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Internet Explorer\BrowserEmulation" /v "DisableSiteListEditing" /t REG_DWORD /d "1" /f
# Privacy - Disable continuous browsing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\ContinuousBrowsing" /v "Enabled" /t REG_DWORD /d "0" /f
# Privacy - Disable enhanced, and other, suggestions.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\DomainSuggestion" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off FlipAhead prediction in Internet Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\FlipAhead" /v "Enabled" /t REG_DWORD /d "0" /f
# Privacy - Disable enhanced, and other, suggestions.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "AutoSearch" /t REG_DWORD /d "0" /f
# Security - Enable DEP and isolation in Internet Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "DEPOff" /t REG_DWORD /d "0" /f
# Privacy/Security - Disable the password reveal button.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f
# Security - Enable DEP and isolation in Internet Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "Isolation64Bit" /t REG_DWORD /d "1" /f
# Privacy - Disable enhanced, and other, suggestions.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Main\WindowsSearch" /v "EnabledScopes" /t REG_DWORD /d "0" /f
# Privacy - Disable prefetching in Internet Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\PrefetchPrerender" /v "Enabled" /t REG_DWORD /d "0" /f
# Privacy (optional) - Clear browsing history on exit in Internet Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Privacy" /v "ClearBrowsingHistoryOnExit" /t REG_DWORD /d "1" /f
# Turn off InPrivate logging in Internet Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Safety\PrivacIE" /v "DisableLogging" /t REG_DWORD /d "1" /f
# Privacy - Disable enhanced, and other, suggestions.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\SearchScopes" /v "TopResult" /t REG_DWORD /d "0" /f
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Suggested Sites in Internet Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f
# Keep New Tabs Empty
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Internet Explorer\TabbedBrowsing" /v "NewTabPageShow" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus service high-priority startup
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Microsoft Antimalware" /v "AllowFastServiceStartup" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus service always-on state
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Microsoft Antimalware" /v "ServiceKeepAlive" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus cloud-based notifications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Microsoft Antimalware\Signature Updates" /v "SignatureDisableNotification" /t REG_DWORD /d "0" /f
# Stop configuration updates for the Microsoft Edge (Legacy) Books Library
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "AllowConfigurationUpdateForBooksLibrary" /t REG_DWORD /d "0" /f
# Don't Update Compatibility Lists
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\BrowserEmulation" /v "MSCompatibilityMode" /t REG_DWORD /d "0" /f
# Set Blank Start Page
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\Internet Settings" /v "ProvisionedHomePages" /t REG_SZ /d "<about:blank>" /f
# Microsoft Edge Legacy related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AlwaysEnableBooksLibrary" /t REG_DWORD /d "0" /f
# No Password Auto Complete
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "FormSuggest Passwords" /t REG_SZ /d "no" /f
# Enable Edge (Legacy) SmartScreen warning dismissal
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\PhishingFilter" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Privacy (optional) - Clear browsing history on exit in Edge.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Privacy" /v "ClearBrowsingHistoryOnExit" /t REG_DWORD /d "1" /f
# Turn off search suggestions in the Edge (Legacy) address bar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Keep New Tabs Empty
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\ServiceUI" /v "AllowWebContentOnNewTabPage" /t REG_DWORD /d "0" /f
# Disable AddressBar (drop down) Suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\ServiceUI" /v "ShowOneBox" /t REG_DWORD /d "0" /f
# do not report infection information
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MRT" /f
# Don't report to Microsoft if your system was infected by malware
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MRT" /f /reg:64
# Disable AI Training
reg add "HKEY_LOCAL_MACHINE\software\policies\microsoft\office\16.0\common\ai" /v "disabletraining" /t REG_DWORD /d "1" /f
# Security - Enable automatic updates for Office.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\office\16.0\common\officeupdate" /v "enableautomaticupdates" /t REG_DWORD /d "1" /f
# Privacy - Disable online repair in Office.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\office\16.0\common\officeupdate" /v "fallbacktocdn" /t REG_DWORD /d "0" /f
# Security - Enable automatic updates for Office.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\office\16.0\common\officeupdate" /v "hideenabledisableupdates" /t REG_DWORD /d "1" /f
# Privacy - Disable online repair in Office.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\office\16.0\common\officeupdate" /v "onlinerepair" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "AllOrNone" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "IncludeKernelFaults" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "IncludeMicrosoftApps" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "IncludeShutdownErrs" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "IncludeWindowsApps" /t REG_DWORD /d "0" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient" /v "CorporateSQMURL" /t REG_SZ /d "127.0.0.1" /f
# Disable automatic update of the root certificates
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SystemCertificates" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SystemCertificates\AuthRoot" /f /reg:64
# Disable outdated Snipping Tool
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\TabletPC" /v "DisableSnippingTool" /t REG_DWORD /d "1" /f
# Ads, recommendations and sponsored apps; Prevents installation of Teams:
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Teams" /v "DisableInstallation" /t REG_DWORD /d "1" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.BingFinance_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.BingMaps_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.BingNews_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.BingSports_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.BingTravel_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.BingWeather_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.Reader_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.XboxLIVEGames_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.ZuneMusic_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.ZuneVideo_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Hide the email field in Visual Studio feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableEmailInput" /t REG_DWORD /d "1" /f
# Turn off the Visual Studio feedback dialog
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableFeedbackDialog" /t REG_DWORD /d "1" /f
# Stop Visual Studio feedback from capturing screenshots
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableScreenshotCapture" /t REG_DWORD /d "1" /f
# Disable participation in IntelliCode data collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\IntelliCode" /v "DisableRemoteAnalysis" /t REG_DWORD /d "1" /f
# Turn off the Visual Studio Experience Improvement Program (PerfWatson2.exe)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\VisualStudio\SQM" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\VisualStudio\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Privacy - Change NTP server to pool.ntp.org
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\Parameters" /v "Type" /t REG_SZ /d "NTP" /f
# Privacy - Change NTP server to pool.ntp.org
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\TimeProviders\NtpClient" /v "CrossSiteSyncFlags" /t REG_DWORD /d "2" /f
# Privacy - Change NTP server to pool.ntp.org
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\TimeProviders\NtpClient" /v "EventLogFlags" /t REG_DWORD /d "0" /f
# Privacy - Change NTP server to pool.ntp.org
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\TimeProviders\NtpClient" /v "ResolvePeerBackoffMaxTimes" /t REG_DWORD /d "7" /f
# Privacy - Change NTP server to pool.ntp.org
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\TimeProviders\NtpClient" /v "ResolvePeerBackoffMinutes" /t REG_DWORD /d "15" /f
# Privacy - Change NTP server to pool.ntp.org
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\TimeProviders\NtpClient" /v "SpecialPollInterval" /t REG_DWORD /d "1024" /f
# Disabling Telemetry via Group Policies
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows" /v "DataCollection" /t REG_DWORD /d "0" /f
# Disable OneDrive everywhere
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows" /v  "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus service high-priority startup
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "AllowFastServiceStartup" /t REG_DWORD /d "0" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiVirus" /t REG_DWORD /d "1" /f
# Disabling Windows Anti Spyware Config
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "DisableConfig" /t REG_DWORD /d "1" /f
# Disable randomizing scheduled task times
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "RandomizeScheduleTaskTimes" /t REG_DWORD /d "0" /f
# Disable "Account protection" section in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Account protection" /v "UILockdown" /t REG_DWORD /d "1" /f
# Disable "App and browser control" section in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\App and Browser protection" /v "UILockdown" /t REG_DWORD /d "1" /f
# Disable "Device performance and health" section in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Device performance and health" /v "UILockdown" /t REG_DWORD /d "1" /f
# Disable "Clear TPM" button in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Device security" /v "DisableClearTpmButton" /t REG_DWORD /d "1" /f
# Disable "TPM Firmware Update" recommendation in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Device security" /v "DisableTpmFirmwareUpdateWarning" /t REG_DWORD /d "1" /f
# Disable "Secure boot" button in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Device security" /v "HideSecureBoot" /t REG_DWORD /d "1" /f
# Disable "Security processor (TPM) troubleshooter" page in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Device security" /v "HideTPMTroubleshooting" /t REG_DWORD /d "1" /f
# Disable "Device security" section in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Device security" /v "UILockdown" /t REG_DWORD /d "1" /f
# Disable "Family options" section in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Family options" /v "UILockdown" /t REG_DWORD /d "1" /f
# Disable non-critical Windows Security notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Notifications" /v "DisableEnhancedNotifications" /t REG_DWORD /d "1" /f
# Disable all Windows Security notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Notifications" /v "DisableNotifications" /t REG_DWORD /d "1" /f
# Disable "Ransomware data recovery" section in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Virus and threat protection" /v "HideRansomwareRecovery" /t REG_DWORD /d "1" /f
# Disable "Virus and threat protection" section in "Windows Security"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Virus and threat protection" /v "UILockdown" /t REG_DWORD /d "1" /f
# Disable Defender auto-exclusions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Exclusions" /v "DisableAutoExclusions" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus telemetry
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Features" /v "DisableCoreService1DSTelemetry" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus remote experimentation and configurations
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Features" /v "DisableCoreServiceECSIntegration" /t REG_DWORD /d "1" /f
# Disable file hash computation feature
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\MpEngine" /v "EnableFileHashComputation" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus "Extended Cloud Check" feature
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\MpEngine" /v "MpBafsExtendedTimeout" /t REG_DWORD /d "50" /f
# Disable Defender Antivirus aggressive cloud protection
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\MpEngine" /v "MpCloudBlockLevel" /t REG_DWORD /d "0" /f
# Disable protocol recognition
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\NIS" /v "DisableProtocolRecognition" /t REG_DWORD /d "1" /f
# Disable definition retirement
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\NIS\Consumers\IPS" /v "DisableSignatureRetirement" /t REG_DWORD /d "1" /f
# Minimize rate of detection events
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\NIS\Consumers\IPS" /v "ThrottleDetectionEventsRate" /t REG_DWORD /d "10000000" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Policy Manager" /v "AllowBehaviorMonitoring" /t REG_DWORD /d "2" /f
# Turn off Windows Defender cloud protection
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Policy Manager" /v "AllowCloudProtection" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Policy Manager" /v "AllowRealtimeMonitoring" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Policy Manager" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f
# Enable automatically purging items from quarantine folder
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Quarantine" /v "PurgeItemsAfterDelay" /t REG_DWORD /d "1" /f
# Disable Information Protection Control (IPC)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableInformationProtectionControl" /t REG_DWORD /d "1" /f
# Disable intrusion prevention system (IPS)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableIntrusionPreventionSystem" /t REG_DWORD /d "1" /f
# Turn off Windows Defender file and program activity monitoring
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableOnAccessProtection" /t REG_DWORD /d "1" /f
# Disable sending raw write notifications to behavior monitoring
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRawWriteNotification" /t REG_DWORD /d "1" /f
# Turn off Windows Defender process scanning when real-time protection is turned on
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableScanOnRealtimeEnable" /t REG_DWORD /d "1" /f
# Disable scanning files larger than 1 KB (minimum possible)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "IOAVMaxSize" /t REG_DWORD /d "1" /f
# Disable bidirectional scan for incoming and outgoing file and program activities
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "RealTimeScanDirection" /t REG_DWORD /d "1" /f
# Disable running scheduled auto-remediation
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Remediation" /v "Scan_ScheduleDay" /t REG_DWORD /d "8" /f
# Turn off non-critical Windows Security notifications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Reporting" /v "DisableEnhancedNotifications" /t REG_DWORD /d "1" /f
# Stop Windows Defender from sending Watson error reports
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Reporting" /v "DisableGenericRePorts" /t REG_DWORD /d "1" /f
# Minimize Windows software trace preprocessor (WPP Software Tracing)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Reporting" /v "WppTracingLevel" /t REG_DWORD /d "1" /f
# Minimize scanning depth of archive files
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "ArchiveMaxDepth" /t REG_DWORD /d "0" /f
# Minimize file size for scanning archive files
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "ArchiveMaxSize" /t REG_DWORD /d "1" /f
# Minimize CPU usage during scans
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "AvgCPULoadFactor" /t REG_DWORD /d "1" /f
# Disable Defender archive file scanning
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableArchiveScanning" /t REG_DWORD /d "1" /f
# Disable catch-up full scans
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableCatchupFullScan" /t REG_DWORD /d "1" /f
# Disable catch-up quick scans
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableCatchupQuickScan" /t REG_DWORD /d "1" /f
# Minimize CPU usage during idle scans
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableCpuThrottleOnIdleScans" /t REG_DWORD /d "0" /f
# Disable e-mail scanning
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableEmailScanning" /t REG_DWORD /d "1" /f
# Disable scanning packed executables
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisablePackedExeScanning" /t REG_DWORD /d "1" /f
# Disable reparse point scanning
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableReparsePointScanning" /t REG_DWORD /d "1" /f
# Disable creation of daily system restore points
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableRestorePoint" /t REG_DWORD /d "1" /f
# Disable scanning mapped network drives during full scan
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableScanningMappedNetworkDrivesForFullScan" /t REG_DWORD /d "1" /f
# Disable network file scanning
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableScanningNetworkFiles" /t REG_DWORD /d "1" /f
# Maximize days until mandatory catch-up scan
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "MissedScheduledScanCountBeforeCatchup" /t REG_DWORD /d "20" /f
# Minimize retention time for files in scan history
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "PurgeItemsAfterDelay" /t REG_DWORD /d "1" /f
# Minimize daily quick scan frequency
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "QuickScanInterval" /t REG_DWORD /d "24" /f
# Disable scanning when not idle
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "ScanOnlyIfIdle" /t REG_DWORD /d "1" /f
# Disable scheduled full-scans
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "ScanParameters" /t REG_DWORD /d "1" /f
# Disable scheduled scans
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "ScheduleDay" /t REG_DWORD /d "8" /f
# Minimize spyware security intelligence (signature) updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "ASSignatureDue" /t REG_DWORD /d "4294967295" /f
# Minimize virus security intelligence (signature) updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "AVSignatureDue" /t REG_DWORD /d "4294967295" /f
# Disable definition updates through both WSUS and Windows Update
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "CheckAlternateDownloadLocation" /t REG_DWORD /d "0" /f
# Disable definition updates via WSUS and Microsoft Malware Protection Center
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "CheckAlternateHttpLocation" /t REG_DWORD /d "0" /f
# Disable scanning after security intelligence (signature) update
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "DisableScanOnUpdate" /t REG_DWORD /d "1" /f
# Disable security intelligence (signature) updates when running on battery power
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "DisableScheduledSignatureUpdateOnBattery" /t REG_DWORD /d "1" /f
# Disable security intelligence (signature) update on startup
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "DisableUpdateOnStartupWithoutEngine" /t REG_DWORD /d "1" /f
# Disable forced security intelligence (signature) updates from Microsoft Update
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "ForceUpdateFromMU" /t REG_DWORD /d "1" /f
# Turn off real-time Windows Defender security intelligence updates based on reports to MAPS
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "RealtimeSignatureDelivery" /t REG_DWORD /d "0" /f
# Disable automatic checks for security intelligence (signature) updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "ScheduleDay" /t REG_DWORD /d "8" /f
# Turn off Windows Defender notifications that disable security intelligence based reports to MAPS
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "SignatureDisableNotification" /t REG_DWORD /d "0" /f
# Disable catch-up security intelligence (signature) updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "SignatureUpdateCatchupInterval" /t REG_DWORD /d "0" /f
# Minimize checks for security intelligence (signature) updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "SignatureUpdateInterval" /t REG_DWORD /d "24" /f
# Disable startup check for latest virus and spyware security intelligence (signature)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "UpdateOnStartUp" /t REG_DWORD /d "1" /f
# Disable SmartScreen "App Install Control" feature
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\SmartScreen" /v "ConfigureAppInstall" /t REG_SZ /d "Anywhere" /f
# disable defender antimalware service; do not submit defender samples
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Spynet" /f
# Turn off the Windows Defender Block at First Sight feature
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\SpyNet" /v "DisableBlockAtFirstSeen" /t REG_DWORD /d "1" /f
# Remove Windows Defender and the Windows Security app
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f
# Disable remediation actions
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Threats" /v "Threats_ThreatSeverityDefaultAction" /t REG_DWORD /d "1" /f
# Disable remediation actions
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Threats\ThreatSeverityDefaultAction" /v "1" /t REG_SZ /d "9" /f
# Disable remediation actions
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Threats\ThreatSeverityDefaultAction" /v "2" /t REG_SZ /d "9" /f
# Disable remediation actions
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Threats\ThreatSeverityDefaultAction" /v "3" /t REG_SZ /d "9" /f
# Disable remediation actions
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Threats\ThreatSeverityDefaultAction" /v "4" /t REG_SZ /d "9" /f
# Disable remediation actions
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Threats\ThreatSeverityDefaultAction" /v "5" /t REG_SZ /d "9" /f
# Turn off Windows Defender Antivirus notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\UX Configuration" /v "Notification_Suppress" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus reboot notifications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\UX Configuration" /v "SuppressRebootNotification" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus interface
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\UX Configuration" /v "UILockdown" /t REG_DWORD /d "1" /f
# Turn off Controlled folder access
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Controlled Folder Access" /v "EnableControlledFolderAccess" /t REG_DWORD /d "0" /f
# Opt out of sending KMS client activation data to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoAcquireGT" /t REG_DWORD /d "1" /f
# Turn off smart multi-homed name resolution
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DisableSmartNameResolution" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\DNSClient" /v "DisableSmartNameResolution" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\PasswordLess\Device" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\PasswordLess\Device" /v "DevicePasswordLessBuildVersion" /t REG_DWORD /d "0" /f
# Disable Windows Remote Assistance feature
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowBasic" /t REG_DWORD /d "0" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowSignedFiles" /t REG_DWORD /d "0" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowUnsignedFiles" /t REG_DWORD /d "0" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "CreateEncryptedOnlyTickets" /t REG_DWORD /d "1" /f
# Turn off Remote Desktop and unsolicited Remote Assistance by policy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fDenyTSConnections" /t REG_DWORD /d "1" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client" /v "fEnableUsbBlockDeviceBySetupClass" /t REG_DWORD /d "1" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client" /v "fEnableUsbNoAckIsochWriteToDevice" /t REG_DWORD /d "80" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client" /v "fEnableUsbSelectDeviceByInterface" /t REG_DWORD /d "1" /f
# RDP Unsigned File Warnings - Disable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client" /v "RedirectionWarningDialogVersion" /t REG_DWORD /d "1" /f
# Deny access to 16-Bit-Applications
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /f /reg:64
# Disable the application telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppCompat" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Disable API Sampling
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableAPISamping" /t REG_DWORD /d "1" /f
# Disable Application Footprint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableApplicationFootprint" /t REG_DWORD /d "1" /f
# Disable Application Compatibility Engine
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppCompat" /v "DisableEngine" /t REG_DWORD /d "1" /f
# Disable Install Tracing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInstallTracing" /t REG_DWORD /d "1" /f
# Remove "Program Compatibility" tab from file properties (context menu)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppCompat" /v "DisablePropPage" /t REG_DWORD /d "1" /f
# Disable Compatibility Scan for Backed Up Applications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableWin32AppBackup" /t REG_DWORD /d "1" /f
# Deny app access to generative AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGenerativeAI" /t REG_DWORD /d "2" /f
# Stop Windows apps from taking screenshots
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGraphicsCaptureProgrammatic" /t REG_DWORD /d "2" /f
# Disable app access to screen capture
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGraphicsCaptureProgrammatic_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to screen capture
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGraphicsCaptureProgrammatic_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to screen capture
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGraphicsCaptureProgrammatic_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from turning off the screenshot border
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGraphicsCaptureWithoutBorder" /t REG_DWORD /d "2" /f
# Disable app access to screen capture
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGraphicsCaptureWithoutBorder_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to screen capture
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGraphicsCaptureWithoutBorder_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to screen capture
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGraphicsCaptureWithoutBorder_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop apps from using presence sensing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessHumanPresence" /t REG_DWORD /d "2" /f
# Disable app access to human presence
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessHumanPresence_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to human presence
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessHumanPresence_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to human presence
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessHumanPresence_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop apps from using the Windows generative AI models
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessSystemAIModels" /t REG_DWORD /d "2" /f
# Disable app access to voice activation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to voice activation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to voice activation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to voice activation on locked system
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoiceAboveLock_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to voice activation on locked system
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoiceAboveLock_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to voice activation on locked system
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoiceAboveLock_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Restrict Bluetooth pairing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Bluetooth" /v "AllowBluetooth" /t REG_DWORD /d "0" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /f
# Do not use diagnostic data for tailored experiences
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f /reg:32
# Turn off tailored experiences that use diagnostic data for all users
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
# Turn off third-party suggestions in Windows Spotlight
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d "1" /f
# Disabling Telemetry via Group Policies
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeature" /t REG_DWORD /d "1" /f
# Turn off all Windows Spotlight features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f /reg:32
# Turn off Windows Spotlight
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f
# Disable wireless display (Miracast/WiDi)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Connect" /v "AllowProjectionToPC" /t REG_DWORD /d "0" /f
# Disable SmartScreen web content checking for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Turn off AutoSuggest in address bars and the Run box
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f
# Turn off legacy WCM policy calls in Internet Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings" /v "CallLegacyWCMPolicies" /t REG_DWORD /d "0" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings" /v "CallLegacyWCMPolicies" /t REG_DWORD /d "0" /f
# General - Force enabled HTTP/2 in Internet Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings" /v "EnableHTTP2" /t REG_DWORD /d "1" /f
# Turn off SSL 3.0 fallback in Internet Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings" /v "EnableSSL3Fallback" /t REG_DWORD /d "0" /f
# Stop Internet Explorer users from ignoring certificate errors
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings" /v "PreventIgnoreCertErrors" /t REG_DWORD /d "1" /f
# Disable outdated Internet Explorer SmartScreen
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\0" /v "2301" /t REG_DWORD /d "3" /f
# Disable outdated Internet Explorer SmartScreen
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\1" /v "2301" /t REG_DWORD /d "3" /f
# Disable outdated Internet Explorer SmartScreen
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\2" /v "2301" /t REG_DWORD /d "3" /f
# Disable outdated Internet Explorer SmartScreen
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\3" /v "2301" /t REG_DWORD /d "3" /f
# Disable outdated Internet Explorer SmartScreen
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CurrentVersion\Internet Settings\Zones\4" /v "2301" /t REG_DWORD /d "3" /f
# Security - Disable Mobile Device Management (MDM) enrollment.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\MDM" /v "DisableRegistration" /t REG_DWORD /d "1" /f
# Disabling telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Disable app notifications (toast notifications) system-wide
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotification" /t REG_DWORD /d "1" /f /reg:32
# Disable processing of Desktop Analytics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowDesktopAnalyticsProcessing" /t REG_DWORD /d "0" /f
# Disable Update Compliance processing of diagnostics data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowUpdateComplianceProcessing" /t REG_DWORD /d "0" /f
# Disable diagnostics data processing for Business cloud
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowWUfBCloudProcessing" /t REG_DWORD /d "0" /f
# Disable Windows diagnostic data level notifications on first login or when changes are made
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DisableTelemetryOptInChangeNotification" /t REG_DWORD /d "1" /f /reg:32
# Turn off notifications about changes to the telemetry opt-in setting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DisableTelemetryOptInChangeNotification" /t REG_DWORD /d "1" /f
# Limit collection of additional diagnostic logs
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitDiagnosticLogCollection" /t REG_DWORD /d "1" /f /reg:32
# Limit diagnostic log collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitDiagnosticLogCollection" /t REG_DWORD /d "1" /f
# Limit crash dump collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitDumpCollection" /t REG_DWORD /d "1" /f
# Disable collection of Edge browsing data for Desktop Analytics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "MicrosoftEdgeDataOptIn" /t REG_DWORD /d "0" /f
# Select a method to restrict Peer Selection =^> Subnet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DORestrictPeerSelectionBy" /t REG_DWORD /d "1" /f
# Don't Search Windows Update for device drivers
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /f /reg:64
# Disable Windows Update driver download server
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DriverSearching" /v "DriverServerSelection" /t REG_DWORD /d "1" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /f
# Stop File Explorer from showing office.com files
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableGraphRecentItems" /t REG_DWORD /d "1" /f
# Disable local search history (breaks recent suggestions)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableSearchHistory" /t REG_DWORD /d "1" /f
# Disable the thumbnail cache for pictures ( 1 / 2 )
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableThumbsDBOnNetworkFolders" /t REG_DWORD /d "1" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableThumbsDBOnNetworkFolders" /t REG_DWORD /d "1" /f
# Hide "AI Actions" menu in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideAIActionsMenu" /t REG_DWORD /d "1" /f /reg:64
# Disable AI actions in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideAIActionsMenu" /t REG_DWORD /d "1" /f
# Disable Website Recommendations in Recommended Section
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "HideRecommendedPersonalizedSites" /t REG_DWORD /d "1" /f
# Disabling AutoRun
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoAutorun" /t REG_DWORD /d "1" /f
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Gwx" /v "DisableGwx" /t REG_DWORD /d "1" /f /reg:32
# Disable Handwriting Error Reports
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\HandwritingErrorReport" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f
# Turn off passive connectivity tests, which breaks the internet connection status
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator" /v "DisablePassivePolling" /t REG_DWORD /d "1" /f
# turn off onedrive file sync; uninstall onedrive
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /f
# Microsoft OneDrive
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Prevent OneDrive from generating network traffic before user sign-in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f /reg:64
# Disable Privacy Settings Experience at Sign-in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OOBE" /v "DisablePrivacyExperience" /t REG_DWORD /d "1" /f /reg:32
# Turn off the privacy settings experience during Windows setup
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OOBE" /v "DisablePrivacyExperience" /t REG_DWORD /d "1" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /f
# Disable Registration
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Registration Wizard Control" /v "NoRegistration" /t REG_DWORD /d "1" /f
# Turn off the Microsoft Support Diagnostic Tool (MSDT)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\ScriptedDiagnosticsProvider\Policy" /v "DisableQueryRemoteServer" /t REG_DWORD /d "0" /f
# Privacy - Disable setting sync.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "EnableBackupForWin8Apps" /t REG_DWORD /d "0" /f
# Disable backup of Windows settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "EnableWindowsBackup" /t REG_DWORD /d "0" /f
# Disable all settings synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "SyncPolicy" /t REG_DWORD /d "5" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /f
# Disable online tips
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowOnlineTips" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\Logon\Block user from showing account details on sign-in =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "BlockUserFromShowingAccountDetailsOnSignin" /t REG_DWORD /d "1" /f
# Microsoft Clipboard Cloud Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "CloudClipboardAutomaticUpload" /t REG_DWORD /d "0" /f
# Keep Data Execution Prevention (DEP) turned on
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableHHDEP" /t REG_DWORD /d "0" /f
# Microsoft Clipboard Cloud Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableCloudClipboard" /t REG_DWORD /d "0" /f
# Turn off linking this PC to a phone
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableMmx" /t REG_DWORD /d "0" /f
# Disable the "Stand By" state
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "HiberbootEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off the Windows Connect Now wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "DisableFlashConfigRegistrar" /t REG_DWORD /d "0" /f
# Turn off the Windows Connect Now wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "DisableInBand802DOT11Registrar" /t REG_DWORD /d "0" /f
# Turn off the Windows Connect Now wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "DisableUPnPRegistrar" /t REG_DWORD /d "0" /f
# Turn off the Windows Connect Now wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "DisableWPDRegistrar" /t REG_DWORD /d "0" /f
# Turn off the Windows Connect Now wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "EnableRegistrars" /t REG_DWORD /d "0" /f
# Disabling Chat icon:; Setup privacy and finish-setting-up nags
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Chat" /v "ChatIcon" /t REG_DWORD /d "3" /f
# Deny Windows to automatically send memory dumps for OS-generated error reports
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "AutoApproveOSDumps" /t REG_DWORD /d "0" /f /reg:32
# Stop Windows Error Reporting from sending system memory dumps on its own
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "AutoApproveOSDumps" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassDataThrottling" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Microsoft Windows 11 Feeds Diagnostics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# Ads, recommendations and sponsored apps; Prevent installation of New Outlook:
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Mail" /v "PreventRun" /t REG_DWORD /d "1" /f
# Disable automatic language detection when indexing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AlwaysUseAutoLangDetection" /t REG_DWORD /d "0" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AlwaysUseAutoLangDetection" /t REG_DWORD /d "0" /f
# Disable Search Box Suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# Disable remote access to search index
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "PreventRemoteQueries" /t REG_DWORD /d "1" /f
# Disable iFilters and protocol handlers
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "PreventUnwantedAddIns" /t REG_SZ /d " " /f
# Turn off Click to Do
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableClickToDo" /t REG_DWORD /d "1" /f
# Disable AI-powered assistant in Windows Settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableSettingsAgent" /t REG_DWORD /d "1" /f /reg:64
# Turn off the AI agent in Settings search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableSettingsAgent" /t REG_DWORD /d "1" /f
# Disable Recall
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Do not force a reboot after Windows Update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /f /reg:64
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineForFeatureUpdates" /t REG_DWORD /d "30" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineForQualityUpdates" /t REG_DWORD /d "30" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineGracePeriod" /t REG_DWORD /d "7" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineGracePeriodForFeatureUpdates" /t REG_DWORD /d "7" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineNoAutoRebootForFeatureUpdates" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineNoAutoRebootForQualityUpdates" /t REG_DWORD /d "1" /f
# Maximize update duration on older Windows versions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferUpdate" /t REG_DWORD /d "1" /f
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableOSUpgrade" /t REG_DWORD /d "1" /f /reg:32
# Disable safeguards for feature updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableWUfBSafeguards" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings); Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "Pause" /t REG_DWORD /d "1" /f
# Maximize update duration on older Windows versions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "PauseDeferrals" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "PauseFeatureUpdates" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "PauseFeatureUpdatesPeriodInDays" /t REG_DWORD /d "365" /f
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "PauseQualityUpdates" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetComplianceDeadlineForFU" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetComplianceDeadlineForQU" /t REG_DWORD /d "1" /f
# Keep Update Pause Available
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetDisablePauseUXAccess" /t REG_DWORD /d "0" /f
# Block major Windows updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WindowsUpdate" /v "TargetReleaseVersion" /t REG_DWORD /d "1" /f
# Do not force a reboot after Windows Update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /f /reg:64
# Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AutoInstallMinorUpdates" /t REG_DWORD /d "0" /f
# Defer Windows Upgrades
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service\WinRS" /v "AllowRemoteShellAccess" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection automatic data collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WTDS\Components" /v "CaptureThreatWindow" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection "potentially malicious" notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WTDS\Components" /v "NotifyMalicious" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection "password reuse" notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WTDS\Components" /v "NotifyPasswordReuse" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection "unsafe apps" notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WTDS\Components" /v "NotifyUnsafeApp" /t REG_DWORD /d "0" /f
# Disable SmartScreen Enhanced Phishing Protection audit mode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WTDS\Components" /v "ServiceEnabled" /t REG_DWORD /d "0" /f
# Disable mobile broadband (cellular/WWAN)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WwanSvc" /v "WwanAutoConfig" /t REG_DWORD /d "0" /f
# No automatic updates.
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /f /reg:64
# Prevent sharing of media library
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft" /reg:32 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /f /reg:32
# No automatic updates.
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WindowsMediaPlayer" /v "DisableAutoUpdate" /t REG_DWORD /d "1" /f /reg:64
# Turn off the Mozilla Firefox default browser agent
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableDefaultBrowserAgent" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\Software\Policies\Mozilla\Firefox" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Policies\Mozilla\Firefox" /v "DisableDefaultBrowserAgent" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Default" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Default" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\LinkPreviewKeyPoints" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\LinkPreviewKeyPoints" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\PDFAltText" /v "Locked" /t REG_DWORD /d "0" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\PDFAltText" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SidebarChatbot" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SidebarChatbot" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartTabGroups" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartTabGroups" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartWindow" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartWindow" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Translations" /v "Locked" /t REG_DWORD /d "0" /f
# Mozilla Firefox: AI Controls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Translations" /v "Value" /t REG_SZ /d "0" /f
# Extensions
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\Extensions\Locked" >nul 2>&1 || reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\Extensions\Locked" /f
# Mozilla Firefox: Home
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\FirefoxHome" /v "SponsoredStories" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Home
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\FirefoxHome" /v "SponsoredTopSites" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Home
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\FirefoxHome" /v "Stories" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Generative AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Chatbot" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Generative AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Enabled" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Generative AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "LinkPreviews" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Generative AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: Generative AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "TabGroups" /t REG_DWORD /d "0" /f
# Disable AI features in Notepad
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\WindowsNotepad" /v "DisableAIFeatures" /t REG_DWORD /d "1" /f /reg:64
# Turn off AI features in Notepad
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\WindowsNotepad" /v "DisableAIFeatures" /t REG_DWORD /d "1" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\RegisteredApplications" /v "Windows Calculator" /t REG_SZ /d "SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /f
# TrendMicro Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\TrendMicro\UniClient\1700\UBM" /v "UBMEnable" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Classes\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0xB0940064" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\CLSID\{679f85cb-0220-4080-b29b-5540cc05aab6}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0xA0100000" /f
# Adding privacy settings in registry...
reg query "HKEY_LOCAL_MACHINE\Software\Wow6432Node\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\.NETFramework\v3.0" /v "SchUseStrongCrypto" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\.NETFramework\v3.0" /v "SystemDefaultTlsVersions" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\WOW6432Node\Microsoft\EdgeUpdate" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Disable participation in Visual Studio Customer Experience Improvement Program (VSCEIP)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\17.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\ActionCenter\Quick Actions\All\SystemSettings_Launcher_QuickNote" /v "Type" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\App Management\WindowsFeatureCategories" /v "COMMONSTART/Programs/Accessories/Calculator.lnk" /t REG_SZ /d "SOFTWARE_CATEGORY_UTILITIES" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationDescription" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe,-217" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationName" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities\URLAssociations" /v "calculator" /t REG_SZ /d "calculator" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Automatic driver update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:64
# Disable Automatic Driver Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Disable automatic driver updates through Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:32
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f
# Integrating the Microsoft Edge Administrative Policy Templates.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Microsoft\EdgeUpdate" /v "CreateDesktopShortcutDefault" /t REG_DWORD /d "0" /f
# Disable Notification Center Completely in Windows 10.reg
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender\Policy Manager" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\RegisteredApplications" /v "Windows Calculator" /t REG_SZ /d "SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /f
# Start Menu Previous Layout - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\FeatureManagement\Overrides\8\3036241548" /v "EnabledState" /t REG_DWORD /d "1" /f
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdBoot" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WdBoot" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\xbgm" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\xbgm" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\xboxgip" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\xboxgip" /v "Start" /t REG_DWORD /d "4" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "67108864" /f
# Turn off memory dumps when Windows crashes
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\CrashControl" /v "CrashDumpEnabled" /t REG_DWORD /d "0" /f
# Show details on the blue screen instead of the sad face
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\CrashControl" /v "DisableEmoticon" /t REG_DWORD /d "1" /f
# EnableVirtualizationBasedSecurity
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "ConfigureSystemGuardLaunch" /t REG_DWORD /d "1" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "Locked" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "Mandatory" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "NoLock" /t REG_DWORD /d "1" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "Unlocked" /t REG_DWORD /d "1" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "HVCIMATRequired" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "Locked" /t REG_DWORD /d "0" /f
# Disable System Guard startup verification
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\SystemGuard" /v "Enabled" /t REG_DWORD /d "0" /f
# LSASS protection - DisableRestrictedAdmin
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /v "DisableRestrictedAdmin" /t REG_DWORD /d "0" /f
# LSASS protection - DisableRestrictedAdminOutboundCreds
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /v "DisableRestrictedAdminOutboundCreds" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Network\NewNetworkWindowOff" /ve /t REG_SZ /d "" /f
# Disable message "Windows cannot connect to all network drives".
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\NetworkProvider" /v "RestoreConnection" /t REG_DWORD /d "0" /f /reg:32
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\NetworkProvider" /v "RestoreConnection" /t REG_DWORD /d "0" /f
# Hibernate
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HiberFileSizePercent" /t REG_DWORD /d "0" /f /reg:64
# Hibernate
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HiberFileSizePercent" /t REG_DWORD /d "0" /f /reg:32
# Disable the "Hibernate" state
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Hibernation
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f
# Hibernate
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f /reg:64
# Hibernate
for /f "tokens=3" %%B in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"') do if %%B LEQ 15063 reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f /reg:32
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabledDefault" /t REG_DWORD /d "0" /f
# S3 Sleep
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "PlatformAoAcOverride" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\2a737441-1930-4402-8d77-b2bebba308a3\d4e98f31-5ffe-4ce1-be31-1b38b384c009\DefaultPowerSchemeValues\381b4222-f694-41f0-9685-ff5bb260df2e" /v "ACSettingIndex" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\2a737441-1930-4402-8d77-b2bebba308a3\d4e98f31-5ffe-4ce1-be31-1b38b384c009\DefaultPowerSchemeValues\381b4222-f694-41f0-9685-ff5bb260df2e" /v "DCSettingIndex" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\2a737441-1930-4402-8d77-b2bebba308a3\d4e98f31-5ffe-4ce1-be31-1b38b384c009\DefaultPowerSchemeValues\8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c" /v "ACSettingIndex" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\3b04d4fd-1cc7-4f23-ab1c-d1337819c4bb\DefaultPowerSchemeValues\381b4222-f694-41f0-9685-ff5bb260df2e" /v "ACSettingIndex" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\3b04d4fd-1cc7-4f23-ab1c-d1337819c4bb\DefaultPowerSchemeValues\381b4222-f694-41f0-9685-ff5bb260df2e" /v "DCSettingIndex" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\3b04d4fd-1cc7-4f23-ab1c-d1337819c4bb\DefaultPowerSchemeValues\8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c" /v "ACSettingIndex" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\943c8cb6-6f93-4227-ad87-e9a3feec08d1" /v "Attributes" /t REG_DWORD /d "2" /f
# Turn off Power Throttling
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v "PowerThrottlingOff" /t REG_DWORD /d "1" /f
# Stop Remote Assistance helpers from taking control of this computer
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Remote Assistance" /v "fAllowFullControl" /t REG_DWORD /d "0" /f
# Enabling Privacy and Security Focused
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Remote Assistance" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Remote Assistance" /v "fAllowFullControl" /t REG_DWORD /d "0" /f
# Disable insecure renegotiation
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL" /v "AllowInsecureRenegoClients" /t REG_DWORD /d "0" /f
# Disable insecure renegotiation
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL" /v "AllowInsecureRenegoServers" /t REG_DWORD /d "0" /f
# Disable insecure renegotiation
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL" /v "DisableRenegoOnClient" /t REG_DWORD /d "1" /f
# Disable insecure renegotiation
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL" /v "DisableRenegoOnServer" /t REG_DWORD /d "1" /f
# Disable insecure renegotiation
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL" /v "UseScsvForTls" /t REG_DWORD /d "1" /f
# Disable insecure "DES" cipher
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\DES 56/56" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "NULL" cipher
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\NULL" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "RC2" ciphers
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC2 128/128" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "RC2" ciphers
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC2 40/128" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "RC2" ciphers
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC2 56/128" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "RC4" ciphers
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 128/128" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "RC4" ciphers
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 40/128" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "RC4" ciphers
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 56/128" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "RC4" ciphers
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 64/128" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "Triple DES" cipher
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\Triple DES 168/168" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "MD5" hash
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Hashes\MD5" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "SHA-1" hash
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Hashes\SHA" /v "Enabled" /t REG_DWORD /d "0" /f
# Enable strong Diffie-Hellman key requirement
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\KeyExchangeAlgorithms\Diffie-Hellman" /v "ClientMinKeyBitLength" /t REG_DWORD /d "2048" /f
# Enable strong Diffie-Hellman key requirement
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\KeyExchangeAlgorithms\Diffie-Hellman" /v "ServerMinKeyBitLength" /t REG_DWORD /d "2048" /f
# Enable strong RSA key requirement (breaks Hyper-V VMs)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\KeyExchangeAlgorithms\PKCS" /v "ClientMinKeyBitLength" /t REG_DWORD /d "2048" /f
# Enable strong RSA key requirement (breaks Hyper-V VMs)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\KeyExchangeAlgorithms\PKCS" /v "ServerMinKeyBitLength" /t REG_DWORD /d "2048" /f
# Disable insecure "DTLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.0\Client" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "DTLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.0\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Enable secure "DTLS 1.2" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.2\Client" /v "DisabledByDefault" /t REG_DWORD /d "0" /f
# Enable secure "DTLS 1.2" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.2\Client" /v "Enabled" /t REG_DWORD /d "1" /f
# Enable secure "DTLS 1.2" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.2\Server" /v "DisabledByDefault" /t REG_DWORD /d "0" /f
# Enable secure "DTLS 1.2" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.2\Server" /v "Enabled" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client" /f
# Disable insecure "SSL 2.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "SSL 2.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client" /v "Enabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server" /f
# Disable insecure "SSL 2.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "SSL 2.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server" /v "Enabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client" /f
# Disable insecure "SSL 3.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "SSL 3.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client" /v "Enabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server" /f
# Disable insecure "SSL 3.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "SSL 3.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server" /v "Enabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client" /f
# Disable insecure "TLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server" /f
# Disable insecure "TLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client" /f
# Disable insecure "TLS 1.1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server" /f
# Disable insecure "TLS 1.1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Client" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Server" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Client" /f
# Enable secure "TLS 1.3" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Client" /v "DisabledByDefault" /t REG_DWORD /d "0" /f
# Enable secure "TLS 1.3" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Client" /v "Enabled" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Server" /f
# Enable secure "TLS 1.3" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Server" /v "DisabledByDefault" /t REG_DWORD /d "0" /f
# Enable secure "TLS 1.3" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Server" /v "Enabled" /t REG_DWORD /d "1" /f
# LSASS protection - Disable WDigest Negotiate
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\WDigest" /v "Negotiate" /t REG_DWORD /d "0" /f
# Block apps hidden in the firmware of the PC (WPBT)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager" /v "DisableWpbtExecution" /t REG_DWORD /d "1" /f
# Registry Backup (Daily Task 12:30am) - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Configuration Manager" /v "BackupCount" /t REG_DWORD /d "2" /f
# ResetSystemMitigations
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "MitigationOptions" /t REG_BINARY /d "00010100000000000000000000000000" /f
# Delete virtual memory pagefile at shutdown
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "ClearPageFileAtShutdown" /t REG_DWORD /d "1" /f /reg:32
# Clear pagefile at shutdown
reg query "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Session Manager\Memory Management" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Session Manager\Memory Management" /v "ClearPageFileAtShutdown" /t REG_DWORD /d "1" /f /reg:64
# Mitigate Spectre Variant 2 and Meltdown in host operating system
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettingsOverrideMask" /t REG_DWORD /d "3" /f
# Microsoft Windows Hard Disk Health Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryDeviceHealthEnabled" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryErrorDataEnabled" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryPerformanceEnabled" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\TimeZoneInformation" /v "TimeZoneKeyName" /t REG_SZ /d "Eastern Standard Time" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\AppModel" /v "Start" /t REG_DWORD /d "0" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\Audio" /v "Start" /t REG_DWORD /d "0" /f
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\Circular Kernel Context Logger" /v "Start" /t REG_DWORD /d "0" /f
# Turn off the Windows Defender boot loggers
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger" /v "Start" /t REG_DWORD /d "0" /f
# Turn off the Windows Defender boot loggers
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger" /v "Start" /t REG_DWORD /d "0" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\EventLog-Security" /v "Start" /t REG_DWORD /d "0" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\EventLog-System" /v "Start" /t REG_DWORD /d "0" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\FaceRecoTel" /v "Start" /t REG_DWORD /d "0" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\FaceUnlock" /v "Start" /t REG_DWORD /d "0" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\NtfsLog" /v "Start" /t REG_DWORD /d "0" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\UBPM" /v "Start" /t REG_DWORD /d "0" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\WiFiSession" /v "Start" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Adobe Acrobat Update Task" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Adobe Flash Player Updater" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Adobe Acrobat Update Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AdobeARMservice" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\adobeflashplayerupdatesvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Adobe Update Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\adobeupdateservice" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Application Experience service (AeLookupSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AeLookupSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Application Management
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppMgmt" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppMgmt" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppReadiness" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppReadiness" /v "Start" /t REG_DWORD /d "3" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AssignedAccessManagerSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AssignedAccessManagerSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AudioEndpointBuilder" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AudioEndpointBuilder" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\autotimesvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\autotimesvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the ActiveX Installer service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AxInstSV" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AxInstSV" /v "Start" /t REG_DWORD /d "4" /f
# Disable GameDVR and Broadcast User Service (BcastDVRUserService)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BcastDVRUserService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BcastDVRUserService" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BcastDVRUserService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BDESVC" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BDESVC" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BluetoothUserService" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BluetoothUserService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Bonjour Service" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Bonjour Service" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BTAGService" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BTAGService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BthAvctpSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BthAvctpSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Capability Access Manager Service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\camsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\camsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CaptureService" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CaptureService" /v "Start" /t REG_DWORD /d "4" /f
# Disable background clipboard data collection (`cbdhsvc`) (breaks clipboard history and sync)
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "cbdhsvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Disable the indexing service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CiSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ClipSVC" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ClipSVC" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Dropbox Update services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dbupdate" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Dropbox Update services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dbupdatem" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Data Collection Publishing Service (DcpSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DcpSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\defragsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\defragsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DevQueryBroker" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DevQueryBroker" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Display Policy Service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DispBrokerDesktopSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DispBrokerDesktopSvc" /v "Start" /t REG_DWORD /d "4" /f
# EnableWAPPush
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "DelayedAutoStart" /t REG_DWORD /d "1" /f
# Disable Smart Multi-Homed Name Resolution
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Dnscache\Parameters" /v "DisableParallelAandAAAA" /t REG_DWORD /d "1" /f /reg:32
# Enabling DNS over HTTPS
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Dnscache\Parameters" /v "EnableAutoDoh" /t REG_DWORD /d "2" /f
# Turn off the Diagnostic Policy Service (DPS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DPS" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Microsoft Edge update service (edgeupdate)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\edgeupdate" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Microsoft Edge update service (edgeupdatem)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\edgeupdatem" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\EFS" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\EFS" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\embeddedmode" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\embeddedmode" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\EntAppSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\EntAppSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Fax service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Fax" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Fax" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\fdPHost" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\fdPHost" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\FDResPub" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\FDResPub" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\fhsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\fhsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Google Update Service" services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\gupdate" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Google Update Service" services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\gupdatem" /v "Start" /t REG_DWORD /d "4" /f
# Disable Help and Support Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HelpSvc" /v "Start" /t REG_DWORD /d "4" /f
# HP Touch Point Analytics
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HPTouchpointAnalyticsService" /v "Start" /t REG_DWORD /d "4" /f
# Disable SMB Protocol (sharing files and printers)
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "lanmanserver" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\LanmanServer\Parameters" /v "DisableStrictNameChecking" /t REG_DWORD /d "1" /f
# Hide Computer in Network.
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanManServer\Parameters" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanManServer\Parameters" /v "hidden" /t REG_DWORD /d "1" /f /reg:64
# Disable SMB Protocol (sharing files and printers)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters" /v "SMB2" /t REG_DWORD /d "0" /f
# Disable insecure "SMBv1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters" /v "SMBv1" /t REG_DWORD /d "0" /f
# Disable insecure "SMBv1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lanmanworkstation" /v "DependOnService" /t REG_MULTI_SZ /d "bowser\0mrxsmb20\0nsi" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lltdsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lltdsvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Logitech Gaming Registry Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LogiRegistryService" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Data Loss Prevention (DLP) service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MDDlpSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Messaging Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MessagingService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MessagingService" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MessagingService" /v "Start" /t REG_DWORD /d "4" /f
# Disable Messaging Service
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "MessagingService_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Disable Messaging Service.
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Messenger" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Distributed Transaction Coordinator
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MSDTC" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MSDTC" /v "Start" /t REG_DWORD /d "4" /f
# Disable Secure Boot driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MsSecCore" /v "Start" /t REG_DWORD /d "4" /f
# Disable security event monitoring
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MsSecFlt" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Security WFP callout driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MsSecWfp" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NaturalAuthentication" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NaturalAuthentication" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NcaSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NcaSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NcdAutoSetup" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NcdAutoSetup" /v "Start" /t REG_DWORD /d "4" /f
# Turn off Windows services that are not needed
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ndu" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Network Data Usage Monitor
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Ndu" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Ndu" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Network List Service (NLS)" service (breaks connectivity status, network identification, network connection icon, connectivity with some Microsoft apps)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\netprofm" /v "Start" /t REG_DWORD /d "4" /f
# Turn off Windows services that are not needed
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NetTcpPortSharing" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NetTcpPortSharing" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NetTcpPortSharing" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Network Location Awareness (NLA)" service (breaks auto-reconnect, connectivity status, network identification)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Internet polling to check online status
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f /reg:32
# Turn off the active Internet connectivity tests (NCSI)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f
# Disable Network Connectivity Status Indicator
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f /reg:64
# Disable passive connectivity tests (breaks internet connection status)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "PassivePollPeriod" /t REG_DWORD /d "0" /f
# Turn off Nvidia telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup" /v "SendTelemetryData" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup" /v "SendTelemetryData" /t REG_DWORD /d "0" /f
# Turn off the Nvidia Telemetry Container service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NvTelemetryContainer" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the NVIDIA telemetry service (NvTelemetryContainer)
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\services\NvTelemetryContainer" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\services\NvTelemetryContainer" /v "Start" /t REG_DWORD /d "4" /f
# Disable Sync Host
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "OneSyncSvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\p2pimsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\p2pimsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\p2ppimsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\p2ppimsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\p2psvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\p2psvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\perceptionsimulation" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\perceptionsimulation" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PerfHost" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PerfHost" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PNRPAutoReg" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PNRPAutoReg" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PNRPSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PNRPSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PushToInstall" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PushToInstall" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\QWAVE" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\QWAVE" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RasMan" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RasMan" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Razer Game Scanner Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Razer Game Scanner Service" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Radio Management service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RmSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RmSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable task-scheduler service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Schedule" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SDRSVC" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SDRSVC" /v "Start" /t REG_DWORD /d "4" /f
# Disable System Guard kernel monitoring
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SgrmAgent" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SharedRealitySvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SharedRealitySvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\smphost" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\smphost" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\spectrum" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\spectrum" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Print Spooler service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Spooler" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Spooler" /v "Start" /t REG_DWORD /d "4" /f
# OpenSSH Server - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\sshd" /v "Start" /t REG_DWORD /d "2" /f
# Disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SystemEventsBroker" /v "Start" /t REG_DWORD /d "3" /f
# Intel Computing Improvement Program
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SystemUsageReportSvc_QUEENCREEK" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TapiSvr" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TapiSvr" /v "Start" /t REG_DWORD /d "4" /f
# Disable Web Proxy Auto-Discovery
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "UseDomainNameDevolution" /t REG_DWORD /d "0" /f /reg:32
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Themes" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Themes" /v "Start" /t REG_DWORD /d "4" /f
# Disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\tiledatamodelsvc" /v "Start" /t REG_DWORD /d "3" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TokenBroker" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TokenBroker" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TroubleshootingSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TroubleshootingSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable User Data Storage
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UnistoreSvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Disable User Data Access
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UserDataSvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VacSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VacSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Visual Studio Standard Collector Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VSStandardCollectorService150" /v "Start" /t REG_DWORD /d "4" /f
# Disable time server service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\W32Time" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WarpJITSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WarpJITSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wcncsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wcncsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Defender Antivirus boot driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdBoot" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Windows Defender service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdBoot" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdBoot" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Diagnostic Service Host
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\services\WdiServiceHost" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdiServiceHost" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdiServiceHost" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Diagnostic System Host
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\services\WdiSystemHost" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdiSystemHost" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdiSystemHost" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WebClient" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WebClient" /v "Start" /t REG_DWORD /d "4" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\webthreatdefsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Windows Defender service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\webthreatdefsvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\webthreatdefsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\webthreatdefusersvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Windows Defender service
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\webthreatdefusersvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\webthreatdefusersvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "webthreatdefusersvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WEPHOSTSVC" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WEPHOSTSVC" /v "Start" /t REG_DWORD /d "4" /f
# Disable WiFi Direct
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WFDSConMgrSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WFDSConMgrSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WFDSConMgrSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling WLAN AutoConfig
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WlanSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WlanSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable service for serial numbers of mobile media
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WmdmPmSN" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wmiApSrv" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wmiApSrv" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\workfolderssvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\workfolderssvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Push Notifications
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WpnService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WpnService" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WpnService" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Push Notifications
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "WpnUserService_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wsappx" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wsappx" /v "Start" /t REG_DWORD /d "4" /f
# EnableIndexing
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /v "DelayedAutoStart" /t REG_DWORD /d "1" /f
# Xbox related =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\xbgm" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "0" /f
# Bypassing system requirements(on the setup image):
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Setup" /v "CmdLine" /t REG_SZ /d "X:\sources\setup.exe" /f
# Bypass setup hardware requirements; Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Setup\LabConfig" /v "BypassCPUCheck" /t REG_DWORD /d "1" /f
# Bypass setup hardware requirements; Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Setup\LabConfig" /v "BypassRAMCheck" /t REG_DWORD /d "1" /f
# Bypass setup hardware requirements; Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Setup\LabConfig" /v "BypassSecureBootCheck" /t REG_DWORD /d "1" /f
# Bypass setup hardware requirements; Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Setup\LabConfig" /v "BypassStorageCheck" /t REG_DWORD /d "1" /f
# Bypass setup hardware requirements; Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Setup\LabConfig" /v "BypassTPMCheck" /t REG_DWORD /d "1" /f
# Bypass setup hardware requirements; Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Setup\MoSetup" /v "AllowUpgradesWithUnsupportedTPMOrCPU" /t REG_DWORD /d "1" /f
# Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_USERS\.DEFAULT\Control Panel\UnsupportedHardwareNotificationCache" /v "SV1" /t REG_DWORD /d "0" /f
# Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_USERS\.DEFAULT\Control Panel\UnsupportedHardwareNotificationCache" /v "SV2" /t REG_DWORD /d "0" /f
# OfficeXP: Don't send error reports
reg query "HKEY_USERS\.DEFAULT\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\10.0" /f /reg:64
# OfficeXP: Don't send error reports
reg query "HKEY_USERS\.DEFAULT\Software\Microsoft" /reg:64 >nul 2>&1 && reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\10.0\Common" /f /reg:64

# Cleaning Up Install Files and Cleanining Up the Image
net user defaultuser0 /delete
# Clear event logs in Event Viewer application
for /f "tokens=*" %%i in ('wevtutil.exe el') DO (echo Deleting event log: "%%i" & wevtutil.exe cl %1 "%%i")
# Clear event logs in Event Viewer application
wevtutil sl Microsoft-Windows-LiveId/Operational /ca:O:BAG:SYD:(A;;0x1;;;SY)(A;;0x5;;;BA)(A;;0x1;;;LA)
# Disable TEREDO adapter
netsh interface ipv6 set teredo disable
# Disable Teredo tunneling
netsh interface teredo set state disabled
# Disable Test mode
bcdedit /set TESTSIGNING OFF
# Disable ZIP functionality
regsvr32 /s /u zipfldr.dll
# Enable process sandbox
setx /M MP_FORCE_USE_SANDBOX 1
# Flushed DNS cache
ipconfig /flushdns
# licdll.dll
regsvr32 /s /u licdll.dll
# Lockscreen Image Downloader
mkdir C:\W10-Backgrounds
# Performing Group Policy Update; Removing Existing Local GPOs
gpupdate /force
# Regwizc.dll
regsvr32 /s /u regwizc.dll
# Remove the controversial `default0` user
net user defaultuser0 /delete 2>nul
# Remove Windows product key from registry
cscript.exe //nologo "%SYSTEMROOT%\System32\slmgr.vbs" /cpky
# Repair Windows
sfc /scannow
# Set NTP (time) server to `pool.ntp.org`
w32tm /config /update
# Set NTP (time) server to `pool.ntp.org`
w32tm /resync
# Stop encrypting the paging file
fsutil behavior set EncryptPagingFile 0
# Turn off the ISATAP tunnel adapter
netsh interface isatap set state disabled
# Use the pool.ntp.org time servers
w32tm /config /syncfromflags:manual /manualpeerlist:"0.pool.ntp.org 1.pool.ntp.org 2.pool.ntp.org 3.pool.ntp.org"
