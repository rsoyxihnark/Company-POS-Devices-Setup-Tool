chcp 65001 >nul
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\*\shell\runas" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\*\shell\TakeOwnership" /f
# Remove New Zip from Context Menu
reg delete "HKEY_CLASSES_ROOT\.zip\CompressedFolder\ShellNew" /f
# Tweaking registry for customization
reg delete "HKEY_CLASSES_ROOT\AllFilesystemObjects\shellex\ContextMenuHandlers\SendTo" /f
# RemovePhotoViewerOpenWith
reg delete "HKEY_CLASSES_ROOT\Applications\photoviewer.dll\shell\open" /f
# Hide the "Install" item from the Cabinet (.cab) file context menu (default value)
reg delete "HKEY_CLASSES_ROOT\CABFolder\Shell\runas" /f
# remove-MultiPrompt
reg delete "HKEY_CLASSES_ROOT\Directory\background\shell\00MenuMultiPrompt" /f
# Adding privacy settings in registry...
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\cmd" /v "HideBasedOnVelocityId" /f
# Remove AMD Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\ACE" /f
# Remove Intel Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\igfxcui" /f
# Remove Intel Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\igfxDTCM" /f
# Remove Intel Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\igfxui" /f
# Remove NVIDIA Control Panel from context menus
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\NvCplDesktopContext" /f
# remove-MultiPrompt
reg delete "HKEY_CLASSES_ROOT\Directory\ContextMenus\MenuMultiPrompt" /f
# remove-MultiPrompt
reg delete "HKEY_CLASSES_ROOT\Directory\shell\00MenuMultiPrompt" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\Directory\shell\TakeOwnership" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\dllfile\shell\runas" /f
# Remove compatibility item from context menu
reg delete "HKEY_CLASSES_ROOT\exefile\shellex\ContextMenuHandlers\Compatibility" /f
# Hide the "Extract all" item from the Windows Installer (.msi) context menu (default value)
reg delete "HKEY_CLASSES_ROOT\Msi.Package\shell\Extract" /f
# Disable Caps Lock; Enable Caps Lock (default value)
reg delete "HKEY_CURRENT_USER\Keyboard Layout" /v "Attributes" /f
# Clear Adobe recent file history
reg delete "HKEY_CURRENT_USER\Software\Adobe\MediaBrowser\MRU" /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_CURRENT_USER\Software\Adobe\MediaBrowser\MRU" /va /f
# Use the same view for every folder in File Explorer
reg delete "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags" /f
# Clear Windows Media Player recent activity history
reg delete "HKEY_CURRENT_USER\Software\Gabest\Media Player Classic\Recent File List" /va /f
# Clear the DirectX recent application history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Direct3D\MostRecentApplication" /va /f
# Tweaking settings app
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\International" /v "AcceptLanguage" /f
# Clear the Internet Explorer typed URLs
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\TypedURLsTime" /va /f
# Clear the Windows Media Player recent files and URLs
reg delete "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Player\RecentFileList" /va /f
# Clear the Windows Media Player recent files and URLs
reg delete "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Player\RecentURLList" /va /f
# Clear the search assistant history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Search Assistant\ACMru" /va /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Action Center\Checks" /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Action Center\Providers" /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Applets\Regedit" /va /f
# Clear the Registry Editor favorites
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Regedit\Favorites" /va /f
# Clear recent application history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedMRU" /va /f
# Clear the recently visited folders history of open and save dialogs
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedPidlMRU" /va /f
# Clear the recently visited folders history of open and save dialogs
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedPidlMRULegacy" /va /f
# Clear the recent files and folders history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSaveMRU" /va /f
# Clear recent files and folders history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSavePidlMRU" /va /f
# Group files and folders by date modified in the Downloads folder (default value)
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes\{885a186e-a440-4ada-812b-db871b942259}" /f
# Clear the network drive mapping history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Map Network Drive MRU" /va /f
# Clearing mapped drives cache
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\MountPoints2" /f
# Clear the Run command history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" /va /f
# Clearing command history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" /f
# Clear Windows Search history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\SearchHistory" /va /f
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
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "ctfmon.exe" /f
# Install KeePassXC
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "KeePassXC" /f
# Disable autostart
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "MSMSGS" /f
# Disable autostart
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "MsnMsgr" /f
# Install Steam
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "Steam" /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Security and Maintenance\Checks" /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Security and Maintenance\Providers" /f
# Set taskbar position to the bottom (default value); Set taskbar position to the left; Set taskbar position to the right; Set taskbar position to the top
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "DisableTaskbarPosition" /f
# Expand File Explorer ribbon; Minimize File Explorer ribbon (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "ExplorerRibbonStartsMinimized" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ForceStartSize" /f
# Use Category View for All Apps on Start (default value); Use Grid View for All Apps on Start; Use List View for All Apps on Start
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "HideCategoryView" /f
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
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.3ds\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.3mf\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.dae\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.dxf\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.obj\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.ply\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.stl\shell\3D Print" /f
# Removing Edit with Paint 3D and 3D Print from the Context Menu.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\SystemFileAssociations\.wrl\shell\3D Print" /f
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
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Extensions\{c95fe080-8f5d-11d2-a20b-00aa003c157a}" /f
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
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Svchost\WebThreatDefense" /f
# Disable WGA check at logon
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon\Notify\wgalogon" /f
# Disable and Reset Advertising ID
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Paint\Recent File List" /va /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Regedit" /va /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Regedit\Favorites" /va /f
# Disable Security and Maintenance Control Panel applet
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{BB64F8A7-BEE7-4E1A-AB8D-7D8273F7FDB6}" /f
# Remove Retail Demo
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{12D4C69E-24AD-4923-BE19-31321C43A767}" /f
# Remove 3D Objects
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{31C0DD25-9439-4F12-BF41-7FF4EDA38722}" /f
# Disable Last Used Files and Folders View
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3936E9E4-D92C-4EEE-A85A-BC16D5EA0819}" /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Map Network Drive MRU" /va /f
# Cleaning Up Install Files and Cleanining Up the Image
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs" /va /f
# Disable Security and Maintenance desktop features
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShellServiceObjects\{F56F6FDD-AA9D-4618-A949-C1B91AF43B1A}" /f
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
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsRuntime\Server\WebThreatDefSvc" /f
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
# Set taskbar position to the bottom (default value); Set taskbar position to the left; Set taskbar position to the right; Set taskbar position to the top
reg delete "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableTaskbarPosition" /f
# Expand File Explorer ribbon; Minimize File Explorer ribbon (default value)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ExplorerRibbonStartsMinimized" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ForceStartSize" /f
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
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\AMSI\Providers\{2781761E-28E0-4109-99FE-B9D127C57AFE}" /f
# Disable Security and Maintenance Control Panel applet
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{BB64F8A7-BEE7-4E1A-AB8D-7D8273F7FDB6}" /f
# Disable Defender Antivirus boot driver
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\EarlyLaunch" /v "BackupPath" /f
# Disable Defender Antivirus service in Safe Mode
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SafeBoot\Minimal\WinDefend" /f
# Disable Defender Antivirus service in Safe Mode
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SafeBoot\Network\WinDefend" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\shpamsvc" /f
# Delete telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TroubleshootingSvc" /f
# Disable Defender Antivirus minifilter driver
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdFilter\Instances\WdFilter Instance" /v "Altitude" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wisvc" /f

# Add Open with Notepad to Context Menu
reg add "HKEY_CLASSES_ROOT\*\shell\Open with Notepad" /v "Icon" /t REG_SZ /d "\"%%WINDIR%%\System32\notepad.exe\"" /f
# Add Open with Notepad to Context Menu
reg add "HKEY_CLASSES_ROOT\*\shell\Open with Notepad\command" /ve /t REG_SZ /d "notepad.exe %%1" /f
# Add "Take Ownership" in context menu
reg add "HKEY_CLASSES_ROOT\*\shell\runas" /v "HasLUAShield" /t REG_SZ /d "" /f
# Add Take Ownership to the right-click menu
reg add "HKEY_CLASSES_ROOT\*\shell\runas" /v "NoWorkingDirectory" /t REG_SZ /d "" /f
# Add Copy To Folder to Context Menu
reg add "HKEY_CLASSES_ROOT\AllFilesystemObjects\shellex\ContextMenuHandlers\{C2FBB630-2971-11D1-A18C-00C04FD75D13}" /f
# Add Move To Folder to Context Menu
reg add "HKEY_CLASSES_ROOT\AllFilesystemObjects\shellex\ContextMenuHandlers\{C2FBB631-2971-11D1-A18C-00C04FD75D13}" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Applications\photoviewer.dll\shell\open\command" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Applications\photoviewer.dll\shell\open\DropTarget" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Applications\photoviewer.dll\shell\print" /v "NeverDefault" /t REG_SZ /d "" /f
# Post actions
reg add "HKEY_CLASSES_ROOT\AppUserModelId\Sophia" /v "DisplayName" /t REG_SZ /d "Sophia" /f
# Post actions
reg add "HKEY_CLASSES_ROOT\AppUserModelId\Sophia" /v "ShowInSettings" /t REG_DWORD /d "0" /f
# Open the device manager via 'My Computer'
reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager" /f
# Open the device manager via 'My Computer'
reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager" /ve /t REG_EXPAND_SZ /d "Device Manager..." /f
# Open the device manager via 'My Computer'
reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager" /v "SuppressionPolicy" /t REG_DWORD /d "1073741884" /f
# Open the device manager via 'My Computer'
reg add "HKEY_CLASSES_ROOT\CLSID\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\shell\DeviceManager\Command" /ve /t REG_EXPAND_SZ /d "%%windir%%\system32\mmc.exe /s %%SystemRoot%%\system32\devmgmt.msc /s" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\CLSID\{679f85cb-0220-4080-b29b-5540cc05aab6}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0xA0100000" /f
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
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\cmd" /v "ShowBasedOnVelocityId" /t REG_DWORD /d "0x639bc8" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\cmdprompt" /v "NoWorkingDirectory" /t REG_SZ /d "" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\Directory\shell\cmdprompt" /ve /t REG_SZ /d "@shell32.dll,-8506" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\Directory\shell\cmdprompt" /v "NoWorkingDirectory" /t REG_SZ /d "" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\Directory\shell\cmdprompt\command" /ve /t REG_SZ /d "cmd.exe /s /k pushd \"%%V\"" /f
# Command line prompt in the context menu
reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew" /f
# Command line prompt in the context menu
reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew" /ve /t REG_SZ /d "Open commandline prompt here" /f
# Command line prompt in the context menu
reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew\Command" /f
# Command line prompt in the context menu
reg add "HKEY_CLASSES_ROOT\Directory\Shell\OpenNew\Command" /ve /t REG_SZ /d "cmd.exe /k cd %%1" /f
# Add "Take Ownership" in context menu
reg add "HKEY_CLASSES_ROOT\Directory\shell\runas" /v "HasLUAShield" /t REG_SZ /d "" /f
# Tweaking registry
reg add "HKEY_CLASSES_ROOT\Directory\shell\runas\command" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\Drive\shell\cmdprompt" /ve /t REG_SZ /d "@shell32.dll,-8506" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\Drive\shell\cmdprompt" /v "NoWorkingDirectory" /t REG_SZ /d "" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\Drive\shell\cmdprompt\command" /ve /t REG_SZ /d "cmd.exe /s /k pushd \"%%V\"" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\giffile\shell\open" /f
# UnsetPhotoViewerAssociation
reg add "HKEY_CLASSES_ROOT\giffile\shell\open" /v "CommandId" /t REG_SZ /d "IE.File" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\giffile\shell\open\command" /f
# UnsetPhotoViewerAssociation
reg add "HKEY_CLASSES_ROOT\giffile\shell\open\command" /v "DelegateExecute" /t REG_SZ /d "{17FE9752-0B5A-4665-84CD-569794602F5C}" /f
# Always show *.url suffixes
reg add "HKEY_CLASSES_ROOT\InternetShortcut" /v "AlwaysShowExt" /t REG_SZ /d "" /f
# Open pictures with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\jpegfile\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Open pictures with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\jpegfile\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\jpegfile\shell\open\command" /f
# Always show *.lnk suffixes
reg add "HKEY_CLASSES_ROOT\lnkfile" /v "AlwaysShowExt" /t REG_SZ /d "" /f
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
# Open pictures with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Paint.Picture\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Open pictures with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Paint.Picture\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\Paint.Picture\shell\open\command" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Bitmap\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Gif\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF" /v "EditFlags" /t REG_DWORD /d "0x10000" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.JFIF\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg" /v "EditFlags" /t REG_DWORD /d "0x10000" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Jpeg\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Png\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp" /v "EditFlags" /t REG_DWORD /d "0x10000" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp" /v "EditFlags" /t REG_DWORD /d "65536" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp" /v "ImageOptionFlags" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\PhotoViewer.FileAssoc.Wdp\shell\open\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f
# Always show *.pif suffixes
reg add "HKEY_CLASSES_ROOT\piffile" /v "AlwaysShowExt" /t REG_SZ /d "" /f
# Open pictures with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\pngfile\shell\open" /v "MuiVerb" /t REG_EXPAND_SZ /d "@%%ProgramFiles%%\Windows Photo Viewer\photoviewer.dll,-3043" /f
# Open pictures with Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\pngfile\shell\open\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Enable Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\pngfile\shell\open\command" /f
# Always show *.scf suffixes
reg add "HKEY_CLASSES_ROOT\SHCmdFile" /v "AlwaysShowExt" /t REG_SZ /d "" /f
# Tweaking registry for customization
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{B4FB3F98-C1EA-428d-A78A-D1F5659CBA93}\ShellFolder" /v "Attributes" /t REG_DWORD /d "2962489612" /f
# Set Windows Console Host as default terminal app to host the user interface for command-line applications (default value)
reg add "HKEY_CURRENT_USER\Console\%%Startup" /v "DelegationConsole" /t REG_SZ /d "{B23D10C0-E52E-411E-9D5B-C09FDF709C7D}" /f
# Set Windows Console Host as default terminal app to host the user interface for command-line applications (default value)
reg add "HKEY_CURRENT_USER\Console\%%Startup" /v "DelegationTerminal" /t REG_SZ /d "{B23D10C0-E52E-411E-9D5B-C09FDF709C7D}" /f
# Tweaking registry
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "DpiScalingVer" /t REG_DWORD /d "0x00001018" /f
# Tweaking registry
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "Win8DpiScaling" /t REG_DWORD /d "0x00000001" /f
# Change Clock and Date formats 24H, metric (Sign out required to see changes)
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "iNegCurr" /t REG_SZ /d "1" /f
# Adobe Acrobat Reader DC Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\DC\UsageMeasurement" /v "bUsageMeasurement" /t REG_DWORD /d "0" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_CURRENT_USER\Software\Adobe\Adobe ARM\1.0\ARM" /v "iCheck" /t REG_SZ /d "0" /f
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
# Remove Home from the File Explorer navigation pane
reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{f874310e-b6b7-47dc-bc84-b9e6b38f5903}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Disable Edge (Legacy) Books telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# Disable Edge (Legacy) Live Tile data collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Enable Edge (Legacy) SmartScreen warning dismissal
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Disable Edge (Legacy) search suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Use the same view for every folder in File Explorer
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags\AllFolders\Shell" /v "FolderType" /t REG_SZ /d "NotSpecified" /f
# Turn off clipboard sync to other devices through the cloud
reg add "HKEY_CURRENT_USER\Software\Microsoft\Clipboard" /v "CloudClipboardAutomaticUpload" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Clipboard ^> Automatic syncing =^> Never automatically sync text that I copy; Settings ^> System ^> Clipboard ^> Paste text on your other devices... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Clipboard" /v "EnableCloudClipboard" /t REG_DWORD /d "0" /f
# Show Detailed Data Usage
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\DusmSvc\Settings" /v "DisableSystemBucket" /t REG_DWORD /d "1" /f
# Settings ^> Gaming ^> TruePlay ^> TruePlay =^> Off
reg add "HKEY_CURRENT_USER\Software\Microsoft\Games" /v "EnableXBGM" /t REG_DWORD /d "0" /f
# Microsoft Cortana Restrictions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "DisableFirstRunCustomize" /t REG_DWORD /d "1" /f
# No error reports through the Internet Explorer.
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "IEWatsonDisabled" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "RunOnceComplete" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "RunOnceHasShown" /t REG_DWORD /d "1" /f
# Google as default search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes" /v "DefaultScope" /t REG_SZ /d "{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /f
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
reg add "HKEY_CURRENT_USER\Software\Microsoft\Lighting" /v "ControlledByForegroundApp" /t REG_DWORD /d "0" /f
# Remove "Narrator QuickStart" app
reg add "HKEY_CURRENT_USER\Software\Microsoft\Narrator\QuickStart" /v "SkipQuickStart" /t REG_DWORD /d "1" /f
# OfficeXP: Don't send error reports
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0" /f
# OfficeXP: Don't send error reports
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /f
# OfficeXP: Don't send error reports
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /v "DWNeverUpload" /t REG_DWORD /d "1" /f
# OfficeXP: Don't send error reports
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /v "DWNoExternalURL" /t REG_DWORD /d "1" /f
# OfficeXP: Don't send error reports
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /v "DWNoFileCollection" /t REG_DWORD /d "1" /f
# OfficeXP: Don't send error reports
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Common" /v "DWNoSecondLevelCollection" /t REG_DWORD /d "1" /f
# Disable Microsoft Office client telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Disable Microsoft Office client telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Preferences" /v "UseNewOutlook" /t REG_DWORD /d "1" /f
# Disable Bluetooth Advertising
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\Bluetooth" /v "AllowAdvertising" /t REG_DWORD /d "0" /f
# Disable Experimentation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" /t REG_DWORD /d "0" /f
# Disable automatic update of speech data
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Preferences" /v "ModelDownloadAllowed" /t REG_DWORD /d "0" /f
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
# Disable participation in IntelliCode data collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VSCommon\16.0\IntelliCode" /v "DisableRemoteAnalysis" /t REG_DWORD /d "1" /f
# Disable participation in IntelliCode data collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VSCommon\17.0\IntelliCode" /v "DisableRemoteAnalysis" /t REG_DWORD /d "1" /f
# disable location sensor
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /f
# Disable Antimalware Scan Interface (AMSI) for current user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows Script\Settings" /v "AmsiEnable" /t REG_DWORD /d "0" /f
# Do not let apps access my name, picture and other account info
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AccountPicture" /v "AppsReadAccess" /t REG_DWORD /d "0" /f
# Do not offer the Windows Tour anymore
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Applets\Tour" /v "RunCount" /t REG_DWORD /d "0" /f
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "Disabled" /t REG_DWORD /d "1" /f
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.MSPaint_8wekyb3d8bbwe" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\Microsoft.Windows.Photos_8wekyb3d8bbwe" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\windows.immersivecontrolpanel_cw5n1h2txyewy" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Settings ^> Devices ^> Bluetooth ^& other devices ^> Show notifications to connect using Swift Pair =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Bluetooth" /v "QuickPair" /t REG_DWORD /d "0" /f
# Stop Windows apps from accessing Bluetooth devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\bluetooth" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the file system
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to downloads folder
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\downloadsFolder" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing email
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f
# Disable the ability for apps to take screenshots
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureProgrammatic" /v "Value" /t REG_SZ /d "Deny" /f
# Disable the ability for desktop apps to take screenshots
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureProgrammatic\NonPackaged" /v "Value" /t REG_SZ /d "Deny" /f
# Disable the ability for apps to take screenshots without borders
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureWithoutBorder" /v "Value" /t REG_SZ /d "Deny" /f
# Disable the ability for desktop apps to take screenshots without margins
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureWithoutBorder\NonPackaged" /v "Value" /t REG_SZ /d "Deny" /f
# Stop apps from using presence sensing
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f
# Allow the computer to turn off the network adapters to save power (default value); Do not allow the computer to turn off the network adapters to save power. Not recommended for laptops
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location\NonPackaged" /v "Value" /t REG_SZ /d "Allow" /f
# Stop Windows apps from accessing the microphone
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to passkeys
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeys" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to the list of stored passkeys
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeysEnumeration" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from making phone calls
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the call history
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the Pictures library
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to custom sensors
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\sensors.custom" /v "Value" /t REG_SZ /d "Deny" /f
# Stop apps from using the Windows generative AI models for the current user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to Wi-Fi information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wifiData" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to Wi-Fi Direct
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wiFiDirect" /v "Value" /t REG_SZ /d "Deny" /f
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
# Disable Lock Screen Slideshow
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SlideshowEnabled" /t REG_DWORD /d "0" /f
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338394Enabled" /t REG_DWORD /d "0" /f
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338396Enabled" /t REG_DWORD /d "0" /f
# Disable Windows Update Sharing
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# Disable Windows Update Sharing
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Settings" /v "DownloadMode" /t REG_DWORD /d "0" /f
# Replace the Spotlight wallpaper
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DesktopSpotlight\Settings" /v "EnabledState" /t REG_DWORD /d "0" /f
# Do not let apps use my microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "" /t REG_SZ /d "Deny" /f
# Let apps use Cruzer Force
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{6ac27878-a6fa-4155-ba85-f98f491d4f33}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable private settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{9D9E0118-1807-4F2E-96E4-2CE57142E196}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable private settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{B19F89AF-E3EB-444B-8DEA-202575A71599}" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing tasks
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E390DF20-07DF-446D-B962-F5C953062741}" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps use my camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "" /t REG_SZ /d "Deny" /f
# Disable private settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E83AF229-8640-4D18-A213-E22675EBB2C3}" /v "Value" /t REG_SZ /d "Deny" /f
# Cruzer Force apps - Microsoft Phone Companion
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-1227535392-783678415-19788749-859698564-2515149781-2716591593-3518111838\{6ac27878-a6fa-4155-ba85-f98f491d4f33}" /v "Value" /t REG_SZ /d "Deny" /f
# Windows Shell Experience is allowed to access your contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-155514346-2573954481-755741238-1654018636-1233331829-3075935687-2861478708\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f
# The Mail and Calendar app is allowed to access your contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-2551677095-2355568638-4209445997-2436930744-3692183382-387691378-1866284433\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f
# Mail and calendar app can access my calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-2551677095-2355568638-4209445997-2436930744-3692183382-387691378-1866284433\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" /t REG_SZ /d "Deny" /f
# Windows Voice Recorder is allowed to use the microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-2679466428-2257802901-1755839644-3032159574-3452485508-990264208-3332697187\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f
# The App Connector is allowed to access your contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3232211935-909325347-210818523-1333736584-3758124246-283266685-1557978965\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f
# App Connector can access my calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3232211935-909325347-210818523-1333736584-3758124246-283266685-1557978965\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" /t REG_SZ /d "Deny" /f
# App connector is allowed to use your camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3232211935-909325347-210818523-1333736584-3758124246-283266685-1557978965\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f
# One Note is allowed to use your camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3445883232-1224167743-206467785-1580939083-2750001491-3097792036-3019341970\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f
# Microsoft Edge is allowed to use the microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3624051433-2125758914-1423191267-1740899205-1073925389-3782572162-737981194\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f
# Microsoft Edge is allowed to use your camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-3624051433-2125758914-1423191267-1740899205-1073925389-3782572162-737981194\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f
# XBox apps are allowed to use the microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\S-1-15-2-4153522205-3718366397-1353898457-1332184198-1210887116-3116787857-2103916698\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Automatic Driver Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowCortanaButton" /t REG_DWORD /d "0" /f
# Disabling SmartScreen Filter
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f
# Don't show BalloonTips anymore
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "EnableBalloonTips" /t REG_DWORD /d "0" /f
# Delivery Optimization
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "FileExplorerInTouchImprovement" /t REG_DWORD /d "1" /f
# Return to Last Active Window on Click
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LastActiveClick" /t REG_DWORD /d "1" /f
# Turn off the thumbnail cache for the current user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f
# Disable the search assistant
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\CabinetState" /v "Use Search Asst" /t REG_SZ /d "no" /f
# Disable the Desktop Cleanup Wizard
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Desktop\CleanupWiz" /v "NoRun" /t REG_DWORD /d "1" /f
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
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\AnimateMinMax" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ComboBoxAnimation" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ControlAnimations" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\CursorShadow" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DropShadow" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DWMAeroPeekEnabled" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DWMEnabled" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DWMSaveThumbnailEnabled" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\FontSmoothing" /v "DefaultApplied" /t REG_DWORD /d "1" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ListBoxSmoothScrolling" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ListviewAlphaSelect" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\ListviewShadow" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\MenuAnimation" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\SelectionFade" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\TaskbarAnimations" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Disable Windows Effects
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\TooltipAnimation" /v "DefaultApplied" /t REG_DWORD /d "0" /f
# Replace the Spotlight wallpaper
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers" /v "BackgroundType" /t REG_DWORD /d "0" /f
# Don't allow Windows 10 to repair itself from Windows Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy Objects\{7C0F6EBB-E44C-48D1-82A9-0561C4650831}Machine\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing" /f
# Don't allow Windows 10 to repair itself from Windows Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy Objects\{7C0F6EBB-E44C-48D1-82A9-0561C4650831}Machine\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing" /v "**del.RepairContentServerSource" /t REG_SZ /d " " /f
# Don't allow Windows 10 to repair itself from Windows Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Group Policy Objects\{7C0F6EBB-E44C-48D1-82A9-0561C4650831}Machine\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing" /v "UseWindowsUpdate" /t REG_DWORD /d "2" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "SignInMode" /t REG_DWORD /d "1" /f
# Replace Taskbar Calendar with 7 Edition
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "UseWin32TrayClockExperience" /t REG_DWORD /d "1" /f
# Check for revoked server certificates
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings" /v "CertificateRevocation" /t REG_DWORD /d "1" /f
# Disable Location Tracking
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\LocationAndSensors" /v "LocationEnabled" /t REG_DWORD /d "0" /f
# Disable access to mobile devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Mobility" /v "CrossDeviceEnabled" /t REG_DWORD /d "0" /f
# Disable showing suggestions for using mobile devices with Windows
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Mobility" /v "OptedIn" /t REG_DWORD /d "0" /f
# Disable Phone Link app
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Mobility" /v "PhoneLinkEnabled" /t REG_DWORD /d "0" /f
# Disabling notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_TOASTS_ENABLED" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus push notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.Defender" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable all Windows Security notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityCenter" /v "Enabled" /t REG_DWORD /d "0" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /f
# Stop Microsoft Edge data from being sent as diagnostic data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
# Tweaking registry for customization
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoCustomizeThisFolder" /t REG_DWORD /d "1" /f
# Settings Home Page
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "SettingsPageVisibility" /t REG_SZ /d "show:home" /f
# Make sure the current user's System policies key exists
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /f
# Disable Handwriting Data Sharing
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
# Precision Trackpad: Disable keyboard block after clicking
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\PrecisionTouchPad" /v "AAPThreshold" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotification" /t REG_DWORD /d "1" /f
# Disable Bing search and recent search suggestions (breaks search history)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# Disable Bing search
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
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
# EnableStorageSense
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy" /v "StoragePoliciesNotified" /t REG_DWORD /d "1" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\TaskManager" /v "StartUpTab" /t REG_DWORD /d "5" /f
# Do not display number of unread mails on the log in screen
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\UnreadMail" /v "MessageExpiryDays" /t REG_DWORD /d "0" /f
# Disable scheduled updates
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Webcheck" /v "NoScheduledUpdates" /t REG_DWORD /d "1" /f
# Disable Automatic Windows Store Updates
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" /t REG_DWORD /d "2" /f
# IsScreenSketchBannerExpanded
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\TabletPC\Snipping Tool" /v "IsScreenSketchBannerExpanded" /t REG_DWORD /d "0" /f
# Defer Windows Upgrades
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)HealthCheck" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShareData1stParty" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShowOffers1stParty" /t REG_DWORD /d "0" /f
# Disable CCleaner Monitoring, Update ^&^& telemetry features
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "SystemMonitoringRunningNotification" /t REG_SZ /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "UpdateBackground" /t REG_DWORD /d "0" /f
# Microsoft Biometrics
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Biometrics" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off signing in to Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BrowserSignin" /t REG_DWORD /d "0" /f
# Disable Edge Secure Network (built-in VPN)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeSecureNetworkEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Force synchronization of browser data and do not show the sync consent prompt =^> Do not automatically start sync and show the sync consent
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ForceSync" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Allow Google Cast to connect to Cast devices on all IP addresses =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MediaRouterCastAllowAllIPs" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure whether a user always has a default profile automatically signed in with their work or school account =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NonRemovableProfileEnabled" /t REG_DWORD /d "0" /f
# Disable saving passwords for websites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PasswordManagerEnabled" /t REG_DWORD /d "0" /f
# Disable automatic sign-in from web to browser
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "WebToBrowserSignInEnabled" /t REG_DWORD /d "0" /f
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
# Stop Windows from learning from your typing and handwriting by user policy
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Stop Windows from learning from your typing and handwriting by user policy
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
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
# Stop Microsoft Edge from collecting data for Live Tiles
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Privacy (optional) - Clear browsing history on exit in Edge.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Privacy" /v "ClearBrowsingHistoryOnExit" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Microsoft Edge\Configure search suggestions in Address bar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Disable user participation in Office Customer Experience Improvement Program (CEIP)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\15.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\access\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Privacy - Disable data collection and telemetry in Office.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\general" /v "notrack" /t REG_DWORD /d "1" /f
# Privacy - Disable data collection and telemetry in Office.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\general" /v "optindisable" /t REG_DWORD /d "1" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\excel\security" /v "excelbypassencryptedmacroscan" /t REG_DWORD /d "0" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\excel\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\ms project\security" /v "level" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\ms project\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Outlook\Options\General" /v "DoNewOutlookAutoMigration" /t REG_DWORD /d "0" /f
# Privacy/Security - Disable external content by default in Outlook emails.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\outlook\options\mail" /v "blockextcontent" /t REG_DWORD /d "1" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\powerpoint\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\publisher\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\visio\security" /v "blockcontentexecutionfrominternet" /t REG_DWORD /d "1" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\visio\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\word\security" /v "vbawarnings" /t REG_DWORD /d "4" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\word\security" /v "wordbypassencryptedmacroscan" /t REG_DWORD /d "0" /f
# Security - Block Macros and other content execution.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\common\security" /v "automationsecurity" /t REG_DWORD /d "3" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# Disable Windows Defender
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /f
# Turn off Windows Spotlight in Settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnSettings" /t REG_DWORD /d "1" /f
# Hide the password reveal button for the user
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f
# Turn off cloud notifications and their network use for the user
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoCloudApplicationNotification" /t REG_DWORD /d "1" /f
# Turn off switching back through recent apps (backtracking)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\EdgeUI" /v "TurnOffBackstack" /t REG_DWORD /d "1" /f
# Create the Explorer policy keys (Some settings are managed fix)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /f
# Disable Notification center
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "EnableLegacyBalloonNotifications" /t REG_DWORD /d "1" /f
# Hide Edge Tabs in Alt Tab
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "MultiTaskingAltTabFilter" /t REG_DWORD /d "4" /f
# Disable OneDrive
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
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
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultConsent" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Disable News and Interests
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
# Disable and Reset Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# Disable Web Search
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# Disable Windows Recall (for logged-in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f
# Disable Recall data providers
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableRecallDataProviders" /t REG_DWORD /d "1" /f
# Prevent update installation on shutdown/reboot
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAUAsDefaultShutdownOption" /t REG_DWORD /d "1" /f
# Disable Windows Updates
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f
# Windows Media Player related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventCodecDownload" /t REG_DWORD /d "1" /f
# Disable Automatic Driver Update
reg add "HKEY_CURRENT_USER\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Disable Remote Assistance Connections to This Computer
reg add "HKEY_CURRENT_USER\System\CurrentControlSet\Control\Remote Assistance" /v "fAllowToGetHelp" /t REG_DWORD /d "0" /f
# Disable Telemetry
reg add "HKEY_CURRENT_USER\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Disable Location
reg add "HKEY_CURRENT_USER\System\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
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
# Configure privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Main" /v "DisableFirstRunCustomize" /t REG_DWORD /d "1" /f
# Internet Explorer ^> Internet Options ^> Advanced ^> Security\Send Do Not Track requests to sites... =^> On
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Main" /v "RunOnceComplete" /t REG_DWORD /d "1" /f
# Configure privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Main" /v "RunOnceHasShown" /t REG_DWORD /d "1" /f
# Disable automatic installation of the Internet Explorer 7
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Setup" /f
# Disable automatic installation of the Internet Explorer 7
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Setup\7.0" /f
# Disable automatic installation of the Internet Explorer 7
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Setup\7.0" /v "DoNotAllowIE70" /t REG_DWORD /d "1" /f
# Allow uninstallation of the Windows Mediaplayer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\MediaPlayer" /v "BlockUninstall" /t REG_SZ /d "no" /f
# No automatic updates.
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\MediaPlayer\PlayerUpgrade" /v "AskMeAgain" /t REG_SZ /d "no" /f
# Turn off Messaging cloud sync
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Messaging" /v "CloudServiceSyncEnabled" /t REG_DWORD /d "0" /f
# Don't start MS Messenger with Outlook Express
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Outlook Express" /v "Hide Messenger" /t REG_DWORD /d "2" /f
# Disabling Sponsored Apps:
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Start" /v "ConfigureStartPins" /t REG_SZ /d "{\"pinnedList\": [{}]}" /f
# Do not include drivers in Windows quality updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\ADMX_MicrosoftDefenderAntivirus" /v "SpynetReporting" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "AllowCloudProtection" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowArchiveScanning
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowArchiveScanning" /v "value" /t REG_DWORD /d "0" /f
# Configuring Windows Defender policy: AllowBehaviorMonitoring
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender\AllowBehaviorMonitoring" /v "value" /t REG_DWORD /d "0" /f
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
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Search\DisableSearch" /v "value" /t REG_DWORD /d "0" /f
# Turn off Microsoft feature trials (experimentation)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\System\AllowExperimentation" /v "value" /t REG_DWORD /d "0" /f
# Do not include drivers in Windows quality updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\ConfigureDeadlineForFeatureUpdates" /v "value" /t REG_DWORD /d "30" /f
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\ConfigureDeadlineForQualityUpdates" /v "value" /t REG_DWORD /d "30" /f
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\DeferQualityUpdatesPeriodInDays" /v "value" /t REG_DWORD /d "30" /f
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\ExcludeWUDriversInQualityUpdate" /v "value" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\PolicyManager\default\Update\ExcludeWUDriversInQualityUpdates" /v "Value" /t REG_DWORD /d "1" /f
# Maximize update duration on older Windows versions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\RequireDeferUpdate" /v "value" /t REG_DWORD /d "1" /f
# Maximize update duration on older Windows versions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\RequireDeferUpgrade" /v "value" /t REG_DWORD /d "1" /f
# Disable Wi-Fi Sense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Windows AI functions; Enable Windows AI functions (default value)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WindowsAI\DisableAIDataAnalysis" /v "value" /t REG_DWORD /d "0" /f
# Turn off Hey Cortana voice activation
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationDefaultOn" /t REG_DWORD /d "0" /f
# Disable Customer Experience Improvement Program data uploads
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\SQMClient" /v "UploadDisableFlag" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\WcmSvc\wifinetworkmanager\config" /v "WiFiSenseCredShared" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\WcmSvc\wifinetworkmanager\config" /v "WiFiSenseOpen" /t REG_DWORD /d "0" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "DisableRoutinelyTakingAction" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus service active state
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "IsServiceRunning" /t REG_DWORD /d "0" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "ManagedDefenderProductType" /t REG_DWORD /d "0" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "OneTimeSqmDataSent" /t REG_DWORD /d "1" /f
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
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Scan" /v "ScheduleDay" /t REG_DWORD /d "8" /f
# Disable Defender Antivirus "Block at First Sight" feature
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows Defender\SpyNet" /v "DisableBlockAtFirstSeen" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\UX Configuration" /v "AllowNonAdminFunctionality" /t REG_DWORD /d "0" /f
# Hide Windows Defender threat history from users who are not administrators
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\UX Configuration" /v "DisablePrivacyMode" /t REG_DWORD /d "1" /f
# Set RegDone=1
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v "RegDone" /t REG_SZ /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Appraiser" /v "HaveUploadedForTarget" /t REG_DWORD /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /v "TaskEnableRun" /t REG_DWORD /d "1" /f
# LSASS protection - audit level
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\LSASS.exe" /v "AuditLevel" /t REG_DWORD /d "8" /f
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
# Disable location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".bmp" /t REG_SZ /d "PhotoViewer.FileAssoc.Bitmap" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".cr2" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".dib" /t REG_SZ /d "PhotoViewer.FileAssoc.Bitmap" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".gif" /t REG_SZ /d "PhotoViewer.FileAssoc.Gif" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jfif" /t REG_SZ /d "PhotoViewer.FileAssoc.JFIF" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpe" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpeg" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".jpg" /t REG_SZ /d "PhotoViewer.FileAssoc.Jpeg" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".png" /t REG_SZ /d "PhotoViewer.FileAssoc.Png" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".tif" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".tiff" /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Restore Windows Photo Viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations" /v ".wdp" /t REG_SZ /d "PhotoViewer.FileAssoc.Wdp" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\App Management\WindowsFeatureCategories" /v "COMMONSTART/Programs/Accessories/Calculator.lnk" /t REG_SZ /d "SOFTWARE_CATEGORY_UTILITIES" /f
# Disable SmartScreen web content checking for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "Enabled" /t REG_DWORD /d "0" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationDescription" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe,-217" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /v "ApplicationName" /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\win32calc.exe" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities\URLAssociations" /v "calculator" /t REG_SZ /d "calculator" /f
# Disable app access to physical movement
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\backgroundSpatialPerception" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to downloads folder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\downloadsFolder" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from taking screenshots
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureProgrammatic" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from taking screenshots without a border
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureWithoutBorder" /v "Value" /t REG_SZ /d "Deny" /f
# Stop apps from using presence sensing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the microphone
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to passkeys
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeys" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to the list of stored passkeys
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeysEnumeration" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to custom sensors
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\sensors.custom" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to physical movement
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\spatialPerception" /v "Value" /t REG_SZ /d "Deny" /f
# Stop apps from using the Windows generative AI models for all users
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f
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
# Turn off app suggestions in the Start menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Stop devices installing extra vendor software such as Razer apps automatically
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Installer" /v "DisableCoInstallers" /t REG_DWORD /d "1" /f
# Disable Windows Update hardware information collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "DeviceMetadataServiceURL" /t REG_SZ /d "http://127.0.0.1" /f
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
# Turn off system sounds
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\EditionOverrides" /v "UserSetting_DisableStartupSound" /t REG_DWORD /d "1" /f
# Enabling the Driver Letter before Drive Name.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowDriveLettersFirst" /t REG_DWORD /d "4" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "SpecialRoamingOverrideAllowed" /t REG_DWORD /d "0" /f
# Security - Do not hide extensions for known file types.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\Folder\HideFileExt" /v "CheckedValue" /t REG_DWORD /d "0" /f
# Enabling the Classic Personalization Panel.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /ve /t REG_SZ /d "Personalization" /f
# Add Advanced User Accounts to the Control Panel
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{98641F47-8C25-4936-BEE4-C2CE1298969D}" /ve /t REG_SZ /d "Advanced User Accounts" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\BranchCache" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\D3D Shader Cache" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Delivery Optimization Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Diagnostic Data Viewer database files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Downloaded Program Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Internet Cache Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Old ChkDsk Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Previous Installations" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Recycle Bin" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Service Pack Cleanup" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Setup Log Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\System error memory dump files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\System error minidump files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Setup Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Thumbnail Cache" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Update Cleanup" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Upgrade Discarded Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\User file versions" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Error Reporting Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows ESD installation files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Upgrade Log Files" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "HistoricalCaptureEnabled" /t REG_DWORD /d "0" /f
# Old Windows clock/calendar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "UseWin32TrayClockExperience" /t REG_DWORD /d "1" /f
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
# Lowering attachment risk level
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Associations" /v "DefaultFileTypeRisk" /t REG_DWORD /d "6152" /f
# Stop Windows from asking for feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Turn off the thumbnail cache for all users
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f
# Security - Disable Active Desktop.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ForceActiveDesktopOn" /t REG_DWORD /d "0" /f
# Security - Disable Active Desktop.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoActiveDesktopChanges" /t REG_DWORD /d "1" /f
# Enable camera on/off OSD notifications
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoPhysicalCameraLED" /t REG_DWORD /d "1" /f
# Turn off the thumbnail cache for all users
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f
# Disable automatic redirection from Internet Explorer to Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Ext\CLSID" /v "{1FD49718-1D00-4B19-AF5F-070AF6D5D54C}" /t REG_SZ /d "0" /f
# Don't allow Windows 10 to repair itself from Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /f
# Choose when to be notified about changes to your computer: never notify; Choose when to be notified about changes to your computer: notify me only when apps try to make changes to my computer (default value)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableUIADesktopToggle" /t REG_DWORD /d "1" /f
# Disable reserved storage for updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "MiscPolicyInfo" /t REG_DWORD /d "2" /f
# Turn off web search in Windows Search
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Disable Cortana in ambient mode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaInAmbientMode" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SecureAssessment" /v "AllowScreenMonitoring" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SecureAssessment" /v "AllowTextSuggestions" /t REG_DWORD /d "0" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SecureAssessment" /v "RequirePrinting" /t REG_DWORD /d "0" /f
# Remove "Edit with Paint" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{2430F218-B743-4FD6-97BF-5C76541B4AE9}" /t REG_SZ /d "Edit with Paint" /f
# Remove "Edit with Photos" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{BFE0E2A4-C70C-4AD7-AC3D-10D1ECEBB5B4}" /t REG_SZ /d "Edit with Photos" /f
# Remove "Edit with Notepad" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{CA6CC9F1-867A-481E-951E-A28C5E4F01EA}" /t REG_SZ /d "Edit with Notepad" /f
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ShellCompatibility\InboxApp" /v "56230F2FD0CC3EB4_Calculator_lnk_amd64.lnk" /t REG_SZ /d "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Accessories\Calculator.lnk" /f
# Use the dark theme for apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f
# Do not force a reboot after Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d "1" /f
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
# Disable SmartScreen Enhanced Phishing Protection warnings and prompts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\FeatureFlags" /v "BlockUxDisabled" /t REG_DWORD /d "1" /f
# Disable SmartScreen Enhanced Phishing Protection telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\FeatureFlags" /v "TelemetryCallsEnabled" /t REG_DWORD /d "0" /f
# Turn off Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Tweaking registry for customization
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsUpdate\UX" /v "IsConvergedUpdateStackEnabled" /t REG_DWORD /d "0" /f
# Defer Windows feature upgrades for several months
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f
# Do not include drivers in Windows quality updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Settings ^> Update ^& Security ^> Windows Update ^> Advanced options ^> Choose the branch readiness level... =^> Semi-Annual Channel
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "InsiderProgramEnabled" /t REG_DWORD /d "0" /f
# Stop Windows from restarting by itself after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\NVIDIA Corporation\Global\Startup\SendTelemetryData" /v "0" /t REG_DWORD /d "0" /f
# Opt out of NVIDIA telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\NvControlPanel2\Client" /v "OptInOrOutPreference" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)HealthCheck" /t REG_DWORD /d "0" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockDown" /v "cSharePoint" /t REG_SZ /d "1" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bAdobeSendPluginToggle" /t REG_SZ /d "1" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeDocumentServices" /t REG_SZ /d "1" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeSign" /t REG_SZ /d "1" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bTogglePrefSync" /t REG_SZ /d "1" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleWebConnectors" /t REG_SZ /d "1" /f
# Stop Acrobat Reader DC from storing sensitive data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bUpdater" /t REG_SZ /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveP3AEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveStatsPingEnabled" /t REG_DWORD /d "0" /f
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
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "AutofillPredictionSettings" /t REG_DWORD /d "2" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "ChromeSuggestionsSettings" /t REG_DWORD /d "1" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "FindAndFillWithGeminiSettings" /t REG_DWORD /d "2" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "GeminiSparkSettings" /t REG_DWORD /d "1" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "HelpMeWriteSettings" /t REG_DWORD /d "2" /f
# Turn off AI history search in Google Chrome
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "HistorySearchSettings" /t REG_DWORD /d "2" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "SmartTabSharingSettings" /t REG_DWORD /d "1" /f
# Turn off AI tab compare in Google Chrome
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "TabCompareSettings" /t REG_DWORD /d "2" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "ThirdPartyAiChatSettings" /t REG_DWORD /d "1" /f
# Disable Chrome AI Features
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "VoiceTypingSettings" /t REG_DWORD /d "2" /f
# Disable auditing events in Defender Application Guard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\AppHVSI" /v "AuditApplicationGuard" /t REG_DWORD /d "0" /f
# Disable Widgets Board
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "DisableWidgetsBoard" /t REG_DWORD /d "1" /f
# Disable Widgets on Lock Screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "DisableWidgetsOnLockScreen" /t REG_DWORD /d "1" /f
# Turn off signing in to Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "BrowserSignin" /t REG_DWORD /d "0" /f
# Disable Copilot
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeCopilotEnabled" /t REG_DWORD /d "0" /f
# Disable Edge Secure Network (built-in VPN)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeSecureNetworkEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Force synchronization of browser data and do not show the sync consent prompt =^> Do not automatically start sync and show the sync consent
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ForceSync" /t REG_DWORD /d "0" /f
# Disable Live Video Translation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LiveVideoTranslationEnabled" /t REG_DWORD /d "0" /f
# Disable outdated Edge SmartScreen library update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewSmartScreenLibraryEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure whether a user always has a default profile automatically signed in with their work or school account =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NonRemovableProfileEnabled" /t REG_DWORD /d "0" /f
# Enable Edge SmartScreen warning dismissal
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PreventSmartScreenPromptOverride" /t REG_DWORD /d "0" /f
# Enable Edge SmartScreen warning dismissal for files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PreventSmartScreenPromptOverrideForFiles" /t REG_DWORD /d "0" /f
# Disable automatic sign-in from web to browser
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "WebToBrowserSignInEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Block access to a specified list of services and export targets in Collections =^> pinterest_suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\CollectionsServicesAndExportsBlockList" /v "1" /t REG_SZ /d "pinterest_suggestions" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Show suggestions from Pinterest in Collections =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\CollectionsServicesAndExportsBlockList" /v "1" /t REG_SZ /d "pinterest_suggestions" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> System ^> Continue running background apps when Microsoft Edge is closed =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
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
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "InstallDefault" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{2CD8A007-E189-409D-A2C8-9AF4EF3C72AA}" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{65C35B14-6C1D-4122-AC46-7148CC9D6497}" /t REG_DWORD /d "0" /f
# Disable Compatibility View
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Internet Explorer\BrowserEmulation" /v "DisableSiteListEditing" /t REG_DWORD /d "1" /f
# Privacy - Disable continuous browsing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\ContinuousBrowsing" /v "Enabled" /t REG_DWORD /d "0" /f
# Security - Enable DEP and isolation in Internet Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "DEPOff" /t REG_DWORD /d "0" /f
# Privacy/Security - Disable the password reveal button.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f
# Security - Enable DEP and isolation in Internet Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "Isolation64Bit" /t REG_DWORD /d "1" /f
# Privacy (optional) - Clear browsing history on exit in Internet Explorer.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Privacy" /v "ClearBrowsingHistoryOnExit" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus service high-priority startup
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Microsoft Antimalware" /v "AllowFastServiceStartup" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus service always-on state
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Microsoft Antimalware" /v "ServiceKeepAlive" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus cloud-based notifications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Microsoft Antimalware\Signature Updates" /v "SignatureDisableNotification" /t REG_DWORD /d "0" /f
# Don't Update Compatibility Lists
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\BrowserEmulation" /v "MSCompatibilityMode" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AlwaysEnableBooksLibrary" /t REG_DWORD /d "0" /f
# Enable Edge (Legacy) SmartScreen warning dismissal
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\PhishingFilter" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Privacy (optional) - Clear browsing history on exit in Edge.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Privacy" /v "ClearBrowsingHistoryOnExit" /t REG_DWORD /d "1" /f
# Stop the Malicious Software Removal Tool from reporting infections to Microsoft
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MRT" /f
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
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SystemCertificates\AuthRoot" /f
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
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.ZuneMusic_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Privacy - Disable app syncing.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\UEV\Agent\Configuration\Windows8AppList\Microsoft.ZuneVideo_8wekyb3d8bbwe" /v "SyncSettings" /t REG_DWORD /d "0" /f
# Disable participation in IntelliCode data collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\IntelliCode" /v "DisableRemoteAnalysis" /t REG_DWORD /d "1" /f
# Disabling Telemetry via Group Policies
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows" /v "DataCollection" /t REG_DWORD /d "0" /f
# Disable OneDrive everywhere
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows" /v  "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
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
# Disable sending raw write notifications to behavior monitoring
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRawWriteNotification" /t REG_DWORD /d "1" /f
# Disable scanning files larger than 1 KB (minimum possible)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "IOAVMaxSize" /t REG_DWORD /d "1" /f
# Disable bidirectional scan for incoming and outgoing file and program activities
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "RealTimeScanDirection" /t REG_DWORD /d "1" /f
# Disable running scheduled auto-remediation
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Remediation" /v "Scan_ScheduleDay" /t REG_DWORD /d "8" /f
# Minimize Windows software trace preprocessor (WPP Software Tracing)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Reporting" /v "WppTracingLevel" /t REG_DWORD /d "1" /f
# Minimize scanning depth of archive files
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "ArchiveMaxDepth" /t REG_DWORD /d "0" /f
# Minimize file size for scanning archive files
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "ArchiveMaxSize" /t REG_DWORD /d "1" /f
# Minimize CPU usage during scans
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "AvgCPULoadFactor" /t REG_DWORD /d "1" /f
# Minimize CPU usage during idle scans
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableCpuThrottleOnIdleScans" /t REG_DWORD /d "0" /f
# Disable scanning packed executables
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisablePackedExeScanning" /t REG_DWORD /d "1" /f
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
# Disable security intelligence (signature) updates when running on battery power
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "DisableScheduledSignatureUpdateOnBattery" /t REG_DWORD /d "1" /f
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
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\PasswordLess\Device" /v "DevicePasswordLessBuildVersion" /t REG_DWORD /d "0" /f
# Disable Windows Remote Assistance feature
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowBasic" /t REG_DWORD /d "0" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "CreateEncryptedOnlyTickets" /t REG_DWORD /d "1" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client" /v "fEnableUsbBlockDeviceBySetupClass" /t REG_DWORD /d "1" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client" /v "fEnableUsbNoAckIsochWriteToDevice" /t REG_DWORD /d "80" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client" /v "fEnableUsbSelectDeviceByInterface" /t REG_DWORD /d "1" /f
# RDP Unsigned File Warnings - Disable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client" /v "RedirectionWarningDialogVersion" /t REG_DWORD /d "1" /f
# Deny access to 16-Bit-Applications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /f
# Disable API Sampling
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableAPISamping" /t REG_DWORD /d "1" /f
# Disable Application Footprint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableApplicationFootprint" /t REG_DWORD /d "1" /f
# Disable Install Tracing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInstallTracing" /t REG_DWORD /d "1" /f
# Remove "Program Compatibility" tab from file properties (context menu)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppCompat" /v "DisablePropPage" /t REG_DWORD /d "1" /f
# Disable Compatibility Scan for Backed Up Applications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableWin32AppBackup" /t REG_DWORD /d "1" /f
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
# Disabling Telemetry via Group Policies
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeature" /t REG_DWORD /d "1" /f
# Disable wireless display (Miracast/WiDi)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Connect" /v "AllowProjectionToPC" /t REG_DWORD /d "0" /f
# Disable SmartScreen web content checking for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Turn off legacy WCM policy calls in Internet Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings" /v "CallLegacyWCMPolicies" /t REG_DWORD /d "0" /f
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
# Disabling telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Disable app notifications (toast notifications) system-wide
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotification" /t REG_DWORD /d "1" /f
# Disable processing of Desktop Analytics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowDesktopAnalyticsProcessing" /t REG_DWORD /d "0" /f
# Disable Update Compliance processing of diagnostics data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowUpdateComplianceProcessing" /t REG_DWORD /d "0" /f
# Disable diagnostics data processing for Business cloud
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowWUfBCloudProcessing" /t REG_DWORD /d "0" /f
# Disable collection of Edge browsing data for Desktop Analytics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "MicrosoftEdgeDataOptIn" /t REG_DWORD /d "0" /f
# Select a method to restrict Peer Selection =^> Subnet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DORestrictPeerSelectionBy" /t REG_DWORD /d "1" /f
# Don't Search Windows Update for device drivers
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /f
# Disable Windows Update driver download server
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DriverSearching" /v "DriverServerSelection" /t REG_DWORD /d "1" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /f
# Disable local search history (breaks recent suggestions)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableSearchHistory" /t REG_DWORD /d "1" /f
# Hide the AI actions menu in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideAIActionsMenu" /t REG_DWORD /d "1" /f
# Disabling AutoRun
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoAutorun" /t REG_DWORD /d "1" /f
# Disable Handwriting Error Reports
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\HandwritingErrorReport" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f
# turn off onedrive file sync; uninstall onedrive
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /f
# Disable all settings synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "SyncPolicy" /t REG_DWORD /d "5" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /f
# Disable online tips
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowOnlineTips" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\Logon\Block user from showing account details on sign-in =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "BlockUserFromShowingAccountDetailsOnSignin" /t REG_DWORD /d "1" /f
# Keep Data Execution Prevention (DEP) turned on
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableHHDEP" /t REG_DWORD /d "0" /f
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
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Microsoft Windows 11 Feeds Diagnostics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# Ads, recommendations and sponsored apps; Prevent installation of New Outlook:
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Mail" /v "PreventRun" /t REG_DWORD /d "1" /f
# Turn off automatic language detection when indexing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AlwaysUseAutoLangDetection" /t REG_DWORD /d "0" /f
# Disable iFilters and protocol handlers
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "PreventUnwantedAddIns" /t REG_SZ /d " " /f
# Disable Recall
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Do not force a reboot after Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /f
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
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetComplianceDeadlineForFU" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetComplianceDeadlineForQU" /t REG_DWORD /d "1" /f
# Do not force a reboot after Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /f
# Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AutoInstallMinorUpdates" /t REG_DWORD /d "0" /f
# Defer Windows Upgrades
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f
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
# No automatic updates.; Prevent sharing of media library
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /f
# No automatic updates.
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WindowsMediaPlayer" /v "DisableAutoUpdate" /t REG_DWORD /d "1" /f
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
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\Extensions\Locked" /f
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
# Integrating the Win32 Calculator.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\RegisteredApplications" /v "Windows Calculator" /t REG_SZ /d "SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Calculator\Capabilities" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\CLSID\{679f85cb-0220-4080-b29b-5540cc05aab6}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0xA0100000" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\.NETFramework\v3.0" /v "SchUseStrongCrypto" /t REG_DWORD /d "1" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\.NETFramework\v3.0" /v "SystemDefaultTlsVersions" /t REG_DWORD /d "1" /f
# Typing behavior
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Miracast
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\MiracastReceiver" /v "ConsentToast" /t REG_DWORD /d "2" /f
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
# General microphone access
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows from installing drivers automatically
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Disable app suggestions (e.g. use Edge instead of Firefox)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer" /v "AicEnabled" /t REG_SZ /d "Anywhere" /f
# Fast access for SkyDrive
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{8E74D236-7F35-4720-B138-1FED0B85EA75}" /f
# Old Windows clock/calendar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "UseWin32TrayClockExperience" /t REG_DWORD /d "1" /f
# Disable Bing search
reg add "HKEY_LOCAL_MACHINE\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# Disable Bing search
reg add "HKEY_LOCAL_MACHINE\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Disable Bing search
reg add "HKEY_LOCAL_MACHINE\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# Disable Smart Glass
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f
# Stop Windows from restarting by itself after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\MICROSOFT\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f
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
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "67108864" /f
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
# Registry Backup (Daily Task 12:30am) - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Configuration Manager" /v "BackupCount" /t REG_DWORD /d "2" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\AppModel" /v "Start" /t REG_DWORD /d "0" /f
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\Audio" /v "Start" /t REG_DWORD /d "0" /f
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f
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
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppReadiness" /v "Start" /t REG_DWORD /d "3" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BluetoothUserService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Bonjour Service" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BTAGService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BthAvctpSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CaptureService" /v "Start" /t REG_DWORD /d "4" /f
# Disable the indexing service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CiSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Dropbox Update services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dbupdate" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Dropbox Update services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dbupdatem" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Data Collection Publishing Service (DcpSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DcpSvc" /v "Start" /t REG_DWORD /d "4" /f
# EnableWAPPush
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "DelayedAutoStart" /t REG_DWORD /d "1" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\embeddedmode" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\EntAppSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Fax service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Fax" /v "Start" /t REG_DWORD /d "4" /f
# Disable Help and Support Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HelpSvc" /v "Start" /t REG_DWORD /d "4" /f
# HP Touch Point Analytics
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HPTouchpointAnalyticsService" /v "Start" /t REG_DWORD /d "4" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\LanmanServer\Parameters" /v "DisableStrictNameChecking" /t REG_DWORD /d "1" /f
# Disable insecure "SMBv1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters" /v "SMBv1" /t REG_DWORD /d "0" /f
# Disable insecure "SMBv1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lanmanworkstation" /v "DependOnService" /t REG_MULTI_SZ /d "bowser\0mrxsmb20\0nsi" /f
# Turn off the Logitech Gaming Registry Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LogiRegistryService" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Data Loss Prevention (DLP) service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MDDlpSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Messaging Service.
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Messenger" /v "Start" /t REG_DWORD /d "4" /f
# Disable Secure Boot driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MsSecCore" /v "Start" /t REG_DWORD /d "4" /f
# Disable security event monitoring
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MsSecFlt" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Security WFP callout driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MsSecWfp" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NcaSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NcdAutoSetup" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Network Data Usage Monitor
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ndu" /v "Start" /t REG_DWORD /d "4" /f
# Disable passive connectivity tests (breaks internet connection status)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "PassivePollPeriod" /t REG_DWORD /d "0" /f
# Opt out of NVIDIA telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup" /v "SendTelemetryData" /t REG_DWORD /d "0" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\p2ppimsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PerfHost" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\QWAVE" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Razer Game Scanner Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Razer Game Scanner Service" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SDRSVC" /v "Start" /t REG_DWORD /d "4" /f
# Disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SystemEventsBroker" /v "Start" /t REG_DWORD /d "3" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TapiSvr" /v "Start" /t REG_DWORD /d "4" /f
# Disable services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\tiledatamodelsvc" /v "Start" /t REG_DWORD /d "3" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TroubleshootingSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VacSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Visual Studio Standard Collector Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VSStandardCollectorService150" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Diagnostic Service Host
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\services\WdiServiceHost" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Diagnostic System Host
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\services\WdiSystemHost" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WEPHOSTSVC" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Wi-Fi Direct Services Connection Manager service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WFDSConMgrSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable service for serial numbers of mobile media
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WmdmPmSN" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wmiApSrv" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows Push Notifications service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WpnService" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "0" /f
# Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_USERS\.DEFAULT\Control Panel\UnsupportedHardwareNotificationCache" /v "SV1" /t REG_DWORD /d "0" /f
# Bypassing system requirements(on the setup image):; Bypassing system requirements(on the system image):
reg add "HKEY_USERS\.DEFAULT\Control Panel\UnsupportedHardwareNotificationCache" /v "SV2" /t REG_DWORD /d "0" /f
# OfficeXP: Don't send error reports
reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\10.0" /f
# OfficeXP: Don't send error reports
reg add "HKEY_USERS\.DEFAULT\Software\Microsoft\Office\10.0\Common" /f

# Disable TEREDO adapter
netsh interface ipv6 set teredo disable
# Enable process sandbox
setx /M MP_FORCE_USE_SANDBOX 1
# Flushed DNS cache
ipconfig /flushdns
# licdll.dll
regsvr32 /s /u licdll.dll
# Lockscreen Image Downloader
mkdir C:\W10-Backgrounds
# Regwizc.dll
regsvr32 /s /u regwizc.dll
# Remove Windows product key from registry
cscript.exe //nologo "%SYSTEMROOT%\System32\slmgr.vbs" /cpky
# Repair Windows
sfc /scannow
# Turn off the ISATAP tunnel adapter
netsh interface isatap set state disabled
