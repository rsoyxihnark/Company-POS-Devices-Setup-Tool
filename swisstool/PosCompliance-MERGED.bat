chcp 65001 >nul
# Remove Give Access To from Context Menu
reg delete "HKEY_CLASSES_ROOT\*\shellex\ContextMenuHandlers\Sharing" /f
# Disable OneDrive everywhere
reg delete "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f
# Remove Give Access To from Context Menu
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\Sharing" /f
# Remove Give Access To from Context Menu
reg delete "HKEY_CLASSES_ROOT\Directory\shellex\ContextMenuHandlers\Sharing" /f
# Remove Give Access To from Context Menu
reg delete "HKEY_CLASSES_ROOT\Drive\shellex\ContextMenuHandlers\Sharing" /f
# Remove Include in Library from Context Menu
reg delete "HKEY_CLASSES_ROOT\Folder\ShellEx\ContextMenuHandlers\Library Location" /f
# Remove Give Access To from Context Menu
reg delete "HKEY_CLASSES_ROOT\LibraryFolder\background\shellex\ContextMenuHandlers\Sharing" /f
# Remove Paint 3D; Remove Print 3D
for /f "tokens=1* delims=" %%I in (' reg query "HKEY_CLASSES_ROOT\SystemFileAssociations" /s /k /f "3D Edit" ^| find /i "3D Edit" ') do (reg delete "%%I" /f )
# Remove Paint 3D; Remove Print 3D
for /f "tokens=1* delims=" %%I in (' reg query "HKEY_CLASSES_ROOT\SystemFileAssociations" /s /k /f "3D Print" ^| find /i "3D Print" ') do (reg delete "%%I" /f )
# Remove Give Access To from Context Menu
reg delete "HKEY_CLASSES_ROOT\UserLibraryFolder\shellex\ContextMenuHandlers\Sharing" /f
# Remove OneDrive from File Explorer everywhere
reg delete "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f
# Clear Adobe recent file history
reg delete "HKEY_CURRENT_USER\Software\Adobe\MediaBrowser\MRU" /f
# Use the same view for every folder in File Explorer
reg delete "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\BagMRU" /f
# Use the same view for every folder in File Explorer
reg delete "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags" /f
# Clear Windows Media Player recent activity history
reg delete "HKEY_CURRENT_USER\Software\Gabest\Media Player Classic\Recent File List" /va /f
# Clear DirectX recent application history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Direct3D\MostRecentApplication" /va /f
# Clear Internet Explorer typed URLs
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\TypedURLs" /va /f
# Clear Internet Explorer typed URLs
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\TypedURLsTime" /va /f
# Clear Windows Media Player recent activity history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Player\RecentFileList" /va /f
# Clear Windows Media Player recent activity history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\MediaPlayer\Player\RecentURLList" /va /f
# Clear Windows Search history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Search Assistant\ACMru" /va /f
# Clear Windows Search history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Software\Microsoft\Search Assistant\ACMru" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Action Center\Checks" /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Action Center\Providers" /f
# Disable and Reset Advertising ID
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" >nul 2>&1 && reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" /f
# Clear Microsoft Paint recent files history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Applets\Paint\Recent File List" /va /f
# Clear Windows Registry last-accessed key
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Regedit" /v "LastKey" /f
# Clear Windows Registry favorite locations
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Regedit\Favorites" /va /f
# Clear WordPad recent file history
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Applets\Wordpad\Recent File List" /va /f
# Run Windows10Debloater (Community)
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" /f
# Clear recent application history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedMRU" /va /f
# Clear recent application history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedPidlMRU" /va /f
# Clear recent application history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedPidlMRULegacy" /va /f
# Clear recent files and folders history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSaveMRU" /va /f
# Clear recent files and folders history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSaveMRU" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Clear recent files and folders history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSavePidlMRU" /va /f
# Clear recent files and folders history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSavePidlMRU" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Clear network drive mapping history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Map Network Drive MRU" /va /f
# Clear recent files and folders history
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs" /va /f
# Clear recent files and folders history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Clear Windows Run command history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" /va /f
# Clear Windows Search history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\SearchHistory" /va /f
# Clear Windows Search history
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\SearchHistory" /s /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg delete "%%K" /va /f
# Clear File Explorer address bar history
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\TypedPaths" /va /f
# Clear Windows Search history
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\WordWheelQuery" /va /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Ext\Settings\{2781761E-28E1-4109-99FE-B9D127C57AFE}" /f
# Disable Defender Antivirus push notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Backup\Windows.Defender" /f
# Disable Security and Maintenance push notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Backup\Windows.SystemToast.SecurityAndMaintenance" /f
# Disable all Windows Security notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Backup\Windows.SystemToast.SecurityCenter" /f
# Stop OneDrive from starting with Windows
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "OneDrive" /f
# Disable automatic OneDrive installation
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "OneDriveSetup" /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Security and Maintenance\Checks" /f
# Disable all Security and Maintenance notifications
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Security and Maintenance\Providers" /f
# Disable Click To Do
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\Shell\ClickToDo" /v "DisableClickToDo" /f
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
# Remove "Scan with Defender" from context menu
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\ContextMenuHandlers\EPP" /v "(Default)" /f
# Remove "Scan with Defender" from context menu
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\ContextMenuHandlers\EPP" /v "(Default)" /f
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
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\TypeLib\{3ff1aab8-f3d8-11d4-825d-00104b3646c0}" /f
# Disable Defender Antivirus service communication with apps
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\TypeLib\{8C389764-F036-48F2-9AE2-88C260DCF43B}" /f
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\TypeLib\{B52A4496-7753-4F74-BE64-C2072E308122}" /f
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
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Extension Validation\{2781761E-28E0-4109-99FE-B9D127C57AFE}" /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Extension Validation\{2781761E-28E1-4109-99FE-B9D127C57AFE}" /f
# Disable Diagnostics Hub log collection
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\VisualStudio\DiagnosticsHub" /v "LogLevel" /f
# Disable Defender Antivirus data storage location
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "ProductAppDataPath" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Svchost\WebThreatDefense" /f
# Disable and Reset Advertising ID
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" /f
# Disable Security and Maintenance Control Panel applet
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{BB64F8A7-BEE7-4E1A-AB8D-7D8273F7FDB6}" /f
# Hide Duplicate Removable Drives
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Desktop\NameSpace\DelegateFolders\{F5FB2C77-0E2F-4A16-A381-3E560C68BC83}" /f
# Disable the display of recently used files in Quick Access
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3134ef9c-6b18-4996-ad04-ed5912e00eb5}" /v "(Default)" /f
# Remove "Downloads" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{088e3905-0323-4b02-9826-5d99428e115f}" /f
# Remove the 3D Objects folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f
# Remove "Music" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{1CF1260C-4DD0-4ebb-811F-33C572699FDE}" /f
# Remove "Pictures" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{24ad3ad4-a569-4530-98e1-ab02f9417aa8}" /f
# Remove "Downloads" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{374DE290-123F-4565-9164-39C4925E467B}" /f
# Remove "Pictures" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3ADD1653-EB32-4cb0-BBD7-DFA0ABB5ACCA}" /f
# Remove "Music" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{3dfdf296-dbec-4fb4-81d1-6a3438bcf4de}" /f
# Remove "Videos" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A0953C92-50DC-43bf-BE83-3742FED03C9C}" /f
# Remove "Documents" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{A8CDFF1C-4878-43be-B5FD-F8091C1C60D0}" /f
# Remove "Desktop" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{B4BFCC3A-DB2C-424C-B029-7FE99A87C641}" /f
# Remove "Documents" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{d3162b92-9365-467a-956b-92703aca08af}" /f
# Remove "Videos" folder from This PC in File Explorer
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{f86fa3ab-70d2-4fc7-9c99-fcbf05467f3a}" /f
# Disable Security and Maintenance desktop features
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShellServiceObjects\{F56F6FDD-AA9D-4618-A949-C1B91AF43B1A}" /f
# Remove Windows Defender (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" /v "SecurityHealth" /f
# Disable Defender Antivirus push notifications
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Applications\Windows.Defender" /f
# Disable Security and Maintenance push notifications
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Applications\Windows.SystemToast.SecurityAndMaintenance" /f
# Disable all Windows Security notifications
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\PushNotifications\Applications\Windows.SystemToast.SecurityCenter" /f
# Remove the Windows Security icon from the taskbar
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "SecurityHealth" /f
# Disable Windows Defender
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "WindowsDefender" /f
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
# Disable installation of the "Outlook (new)" app (option only applies for new Windows logins)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate" /f /reg:64
# Apply Recommended; Restore Defaults
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "BranchReadinessLevel" /f
# Apply Recommended; Restore Defaults
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferFeatureUpdatesPeriodInDays" /f
# Apply Recommended; Restore Defaults
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferQualityUpdatesPeriodInDays" /f
# Disable Defender Antivirus AMSI provider
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\AMSI\Providers\{2781761E-28E0-4109-99FE-B9D127C57AFE}" /f
# Disable Security and Maintenance Control Panel applet
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{BB64F8A7-BEE7-4E1A-AB8D-7D8273F7FDB6}" /f
# Disable the display of recently used files in Quick Access
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3134ef9c-6b18-4996-ad04-ed5912e00eb5}" /v "(Default)" /f
# Run Windows10Debloater (Community)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f
# Disable Defender Antivirus boot driver
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\EarlyLaunch" /v "BackupPath" /f
# Disable Defender Antivirus service in Safe Mode
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SafeBoot\Minimal\WinDefend" /f
# Disable Defender Antivirus service in Safe Mode
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SafeBoot\Network\WinDefend" /f
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "BcastDVRUserService" ^| find /i "BcastDVRUserService"') do (reg delete "%%I" /f)
# Delete Keylogger and Telemetry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Diagnostics Tracking Service" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Diagnostics Tracking Service is the display name of DiagTrack, not its service name, so no service of this name exists to delete
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /f
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagsvc" /f
# Delete the DiagTrack telemetry service
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /f
# Remove a telemetry service as part of clearing the DiagTrack log
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /f
# Delete the dmwappushsvc telemetry service
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushsvc" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists to delete
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the service is named dmwappushservice, so no service called dmwappushsvc exists
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MessagingService" /f
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "MessagingService" ^| find /i "MessagingService"') do (reg delete "%%I" /f)
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc" /f
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "OneSyncSvc" ^| find /i "OneSyncSvc"') do (reg delete "%%I" /f)
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc" /f
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "PimIndexMaintenanceSvc" ^| find /i "PimIndexMaintenanceSvc"') do (reg delete "%%I" /f)
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RetailDemo" /f
# Remove Windows Defender (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /f
# Remove Windows Defender (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /f
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SessionEnv" /f
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "Sgrmbroker" ^| find /i "Sgrmbroker"') do (reg delete "%%I" /f)
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\shpamsvc" /f
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TermService" /f
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TroubleshootingSvc" /f
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UmRdpService" /f
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UnistoreSvc" ^| find /i "UnistoreSvc"') do (reg delete "%%I" /f)
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UserDataSvc" ^| find /i "UserDataSvc"') do (reg delete "%%I" /f)
# Disable Defender Antivirus minifilter driver
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdFilter\Instances\WdFilter Instance" /v "Altitude" /f
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport" /f
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /f
# Removing Telemetry (Advanced)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wisvc" /f
# Removing Telemetry (Advanced)
for /f "tokens=1" %%I in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "wscsvc" ^| find /i "wscsvc"') do (reg delete "%%I" /f)

# Run Windows10Debloater (Community)
reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" /t REG_SZ /d "" /f
# Run Windows10Debloater (Community)
reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f
# Run Windows10Debloater (Community)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" /t REG_SZ /d "" /f
# Run Windows10Debloater (Community)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f
# Run Windows10Debloater (Community)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" /t REG_SZ /d "" /f
# Run Windows10Debloater (Community)
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f
# Run Windows10Debloater (Community)
reg add "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /ve /t REG_SZ /d "AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /f
# Turn off system sounds
reg add "HKEY_CURRENT_USER\AppEvents\Schemes" /ve /t REG_SZ /d ".None" /f
# Scrollbars Always Visible
reg add "HKEY_CURRENT_USER\Control Panel\Accessibility" /v "DynamicScrollbars" /t REG_DWORD /d "0" /f
# Automatically close not responding applications during the shutdown
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "AutoEndTasks" /t REG_DWORD /d "1" /f /reg:32
# Set visual effects for best performance
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "DragFullWindows" /t REG_SZ /d "0" /f
# Lock after 15 minutes away
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "ScreenSaveActive" /t REG_SZ /d "1" /f
# Lock after 15 minutes away
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "ScreenSaverIsSecure" /t REG_SZ /d "1" /f
# Lock after 15 minutes away
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "ScreenSaveTimeOut" /t REG_SZ /d "900" /f
# Lock after 15 minutes away
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "SCRNSAVE.EXE" /t REG_SZ /d "%SystemRoot%\system32\scrnsave.scr" /f
# Visual Effects - Set to Best Performance
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "UserPreferencesMask" /t REG_BINARY /d "9012038010000000" /f
# Window Snapping
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "WindowArrangementActive" /t REG_SZ /d "1" /f
# Reduce vertical spacing of the icons on the desktop
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "IconVerticalSpacing" /t REG_SZ /d "-1150" /f /reg:32
# Turn off window and taskbar animations
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "MinAnimate" /t REG_SZ /d "0" /f
# Use year-month-day dates
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "sShortDate" /t REG_SZ /d "yyyy-MM-dd" /f
# Use a 24-hour clock
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "sShortTime" /t REG_SZ /d "HH:mm" /f
# Use a 24-hour clock
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "sTimeFormat" /t REG_SZ /d "HH:mm:ss" /f
# Do not let websites provide locally relevant content by accessing my language list
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f /reg:32
# Stop websites from using your language list to show local content
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
# Let websites provide locally relevant content by accessing my language list
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f /reg:64
# Num Lock on Startup
reg add "HKEY_CURRENT_USER\Control Panel\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d "2" /f
# Visual Effects - Set to Best Performance
reg add "HKEY_CURRENT_USER\Control Panel\Keyboard" /v "KeyboardDelay" /t REG_SZ /d "0" /f
# Disable Print Screen keyboard shortcut for Snipping Tool
reg add "HKEY_CURRENT_USER\Control Panel\Keyboard" /v "PrintScreenKeyForSnippingEnabled" /t REG_DWORD /d "0" /f
# Show all tray icons
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Control Panel\NotifyIconSettings" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "IsPromoted" /t REG_DWORD /d "1" /f
# Adobe Acrobat Reader DC Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\DC\UsageMeasurement" /v "bUsageMeasurement" /t REG_DWORD /d "0" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_CURRENT_USER\Software\Adobe\Adobe ARM\1.0\ARM" /v "iCheck" /t REG_SZ /d "0" /f
# Set default photo viewer
reg add "HKEY_CURRENT_USER\Software\Classes\.bmp" /ve /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Set default photo viewer
reg add "HKEY_CURRENT_USER\Software\Classes\.gif" /ve /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Set default photo viewer
reg add "HKEY_CURRENT_USER\Software\Classes\.ico" /ve /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Set default photo viewer
reg add "HKEY_CURRENT_USER\Software\Classes\.jpeg" /ve /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Set default photo viewer
reg add "HKEY_CURRENT_USER\Software\Classes\.jpg" /ve /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Set default photo viewer
reg add "HKEY_CURRENT_USER\Software\Classes\.png" /ve /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Set default photo viewer
reg add "HKEY_CURRENT_USER\Software\Classes\.tiff" /ve /t REG_SZ /d "PhotoViewer.FileAssoc.Tiff" /f
# Remove OneDrive from the File Explorer sidebar in Windows 10
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f /reg:64
# Remove OneDrive from the File Explorer navigation pane
reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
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
# Disable page prediction
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\FlipAhead" /v "FPEnabled" /t REG_DWORD /d "0" /f
# Do not optimize web search results on the task bar for screen reader
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "OptimizeWindowsSearchResultsForScreenReaders" /t REG_DWORD /d "0" /f
# Disable Edge (Legacy) Live Tile data collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Disable search and website suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Disable form suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "Use FormSuggest" /t REG_SZ /d "no" /f
# Turn off SmartScreen in Microsoft Edge (Legacy)
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# Enable Edge (Legacy) SmartScreen warning dismissal
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Disable sites saving protected media licenses on my device
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Privacy" /v "EnableEncryptedMediaExtensions" /t REG_DWORD /d "0" /f
# Disable Edge (Legacy) search suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Disable Cortana in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\ServiceUI" /v "EnableCortana" /t REG_DWORD /d "0" /f
# Disable showing search history
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\ServiceUI\ShowSearchHistory" /ve /t REG_DWORD /d "0" /f
# Use the same view for every folder in File Explorer
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags\AllFolders\Shell" /v "FolderType" /t REG_SZ /d "NotSpecified" /f
# Remove OneDrive folder from File Explorer
reg add "HKEY_CURRENT_USER\Software\Classes\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Turn off the Help Experience Improvement Program
reg add "HKEY_CURRENT_USER\Software\Microsoft\Assistance\Client\1.0\Settings" /v "ImplicitFeedback" /t REG_DWORD /d "0" /f
# Disable Cloud Clipboard (breaks clipboard sync)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Clipboard" /v "CloudClipboardAutomaticUpload" /t REG_DWORD /d "0" /f
# Disable clipboard history (for logged-in user)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Clipboard" /v "EnableClipboardHistory" /t REG_DWORD /d "0" /f /reg:32
# Turn off clipboard history
reg add "HKEY_CURRENT_USER\Software\Microsoft\Clipboard" /v "EnableClipboardHistory" /t REG_DWORD /d "0" /f
# Show Detailed Data Usage
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\DusmSvc\Settings" /v "DisableSystemBucket" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\DusmSvc\Settings" /v "DisableSystemBucket" /t REG_DWORD /d "1" /f
# Game Mode
reg add "HKEY_CURRENT_USER\Software\Microsoft\GameBar" /v "AllowAutoGameMode" /t REG_DWORD /d "1" /f
# Turn on Game Mode
reg add "HKEY_CURRENT_USER\Software\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d "1" /f
# Disable Game Bar
reg add "HKEY_CURRENT_USER\Software\Microsoft\GameBar" /v "ShowStartupPanel" /t REG_DWORD /d "0" /f
# Disable Game Bar
reg add "HKEY_CURRENT_USER\Software\Microsoft\GameBar" /v "UseNexusForGameBarEnabled" /t REG_DWORD /d "0" /f
# Disable Hardware Keyboard Word Suggestions
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\Settings" /v "EnableHwkbTextPrediction" /t REG_DWORD /d "0" /f
# Disable Typing Insights
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\Settings" /v "InsightsEnabled" /t REG_DWORD /d "0" /f
# Disable Multilingual Text Prediction
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\Settings" /v "MultilingualEnabled" /t REG_DWORD /d "0" /f
# Disable sending of information on writing behavior
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Send Microsoft info about how I write to help us improve typing and writing in the future
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Stop sending Microsoft info about how you write
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Sending Writing Info
reg query "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Microsoft Cortana Restrictions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Microsoft Cortana Restrictions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# Restrict what Cortana and telemetry collect from your input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Speech, inking and typing (Windows and Cortana)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f /reg:64
# Restrict what Cortana and telemetry collect from your input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# Disable speech recognition, hands-free and input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f /reg:32
# Speech, inking and typing (Windows and Cortana)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f /reg:64
# Disable speech recognition, hands-free and input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f /reg:32
# Speech, inking and typing (Windows and Cortana)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f /reg:64
# Turn off text and handwriting data collection
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# Disable autocomplete in the address bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\AutoComplete" /v "Append Completion" /t REG_SZ /d "no" /f /reg:32
# Disable saving passwords
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\IntelliForms" /v "AskUser" /t REG_DWORD /d "0" /f /reg:32
# Send "Do Not Track" requests
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Disable saving passwords
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "FormSuggest PW Ask" /t REG_SZ /d "no" /f /reg:32
# Hide Edge button in Internet Explorer
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "HideNewEdgeButton" /t REG_DWORD /d "1" /f /reg:32
# Disable saving passwords
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "Use FormSuggest" /t REG_SZ /d "no" /f /reg:32
# Removing Telemetry (Advanced)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# Disable autocomplete in the address bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes" /v "ShowSearchSuggestionsInAddressGlobal" /t REG_DWORD /d "0" /f /reg:32
# Disable Dynamic Lighting
reg add "HKEY_CURRENT_USER\Software\Microsoft\Lighting" /v "AmbientLightingEnabled" /t REG_DWORD /d "0" /f
# Disable Dynamic Lighting
reg add "HKEY_CURRENT_USER\Software\Microsoft\Lighting" /v "ControlledByForegroundApp" /t REG_DWORD /d "0" /f
# Stop Windows Media Player from sending usage statistics
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d "0" /f
# Turn off cloud sync of text messages
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Messaging" /v "CloudServiceSyncEnabled" /t REG_DWORD /d "0" /f
# Don't lower other sounds during calls
reg add "HKEY_CURRENT_USER\Software\Microsoft\Multimedia\Audio" /v "UserDuckingPreference" /t REG_DWORD /d "3" /f
# Disable Help Make Narrator Better
reg add "HKEY_CURRENT_USER\Software\Microsoft\Narrator\NoRoam" /v "DetailedFeedback" /t REG_DWORD /d "0" /f
# Disable Narrator Online Services
reg add "HKEY_CURRENT_USER\Software\Microsoft\Narrator\NoRoam" /v "OnlineServicesEnabled" /t REG_DWORD /d "0" /f
# Remove "Narrator QuickStart" app
reg add "HKEY_CURRENT_USER\Software\Microsoft\Narrator\QuickStart" /v "SkipQuickStart" /t REG_DWORD /d "1" /f
# Microsoft Office 15 (2013)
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
# Microsoft Office 16 (2016)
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
# Disable OneDrive Network Traffic Pre User SignIn
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f
# Disable speech recognition, hands-free and input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f /reg:32
# Speech, inking and typing (Windows and Cortana)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f /reg:64
# Opt out of the Windows privacy policy consent
reg add "HKEY_CURRENT_USER\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Disable Getting to know me
reg query "HKEY_CURRENT_USER\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Disable speech recognition, hands-free and input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f /reg:32
# Disable Bluetooth Advertising
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\Bluetooth" /v "AllowAdvertising" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\Bluetooth" /v "AllowAdvertising" /t REG_DWORD /d "0" /f
# Disable Experimentation
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" /t REG_DWORD /d "0" /f
# Stop Windows from asking for feedback (SIUF)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# Disable asking for Feedback
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic update of speech data
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Preferences" /v "ModelDownloadAllowed" /t REG_DWORD /d "0" /f
# Disable Cortana on locked device
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationEnableAboveLockscreen" /t REG_DWORD /d "0" /f
# Disable "Hey Cortana" voice activation
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationOn" /t REG_DWORD /d "0" /f
# Turn off online speech recognition
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy" /v "HasAccepted" /t REG_DWORD /d "0" /f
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
# Disable Highlighting of Misspelled Words
reg add "HKEY_CURRENT_USER\Software\Microsoft\TabletTip\1.7" /v "EnableSpellchecking" /t REG_DWORD /d "0" /f
# Turn off text suggestions on the touch keyboard
reg add "HKEY_CURRENT_USER\Software\Microsoft\TabletTip\1.7" /v "EnableTextPrediction" /t REG_DWORD /d "0" /f
# RDP Unsigned File Warnings - Disable
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Terminal Server Client" /v "RdpLaunchConsentAccepted" /t REG_DWORD /d "1" /f
# Turn off Visual Studio telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VisualStudio\Telemetry" /v "TurnOffSwitch" /t REG_DWORD /d "1" /f
# Disable participation in IntelliCode data collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VSCommon\16.0\IntelliCode" /v "DisableRemoteAnalysis" /t REG_DWORD /d "1" /f
# Disable participation in IntelliCode data collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VSCommon\17.0\IntelliCode" /v "DisableRemoteAnalysis" /t REG_DWORD /d "1" /f
# Disable WiFi Sense
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# Disable app access to your location
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_SZ /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: O&O ShutUp10 writes 0 here as text (REG_SZ), though Windows reads SensorPermissionState as a number (REG_DWORD)
# Disable Antimalware Scan Interface (AMSI) for current user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows Script\Settings" /v "AmsiEnable" /t REG_DWORD /d "0" /f
# Do not let apps access my name, picture and other account info
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AccountPicture" /v "AppsReadAccess" /t REG_DWORD /d "0" /f /reg:32
# Turn off the advertising ID used for relevant ads
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Do not let apps use my advertising ID for experiences across apps (turning this off will reset your ID, setting for logged in users)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Let apps use my advertising ID for experiences across apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Disable and Reset Advertising ID
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off SmartScreen Filter to check web content (URLs) that Windows Store apps use
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:32
# Turn on SmartScreen Filter to check web content (URLs)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:64
# Turn off the SmartScreen filter for web content that Store apps use
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Enable SmartScreen warning dismissal for Store apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "Disabled" /t REG_DWORD /d "1" /f
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Stop Store apps from running in the background
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
# Deny apps to run in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f /reg:32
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
# Disable background functionality for the app "Get Office"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftOfficeHub" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Microsoft Solitaire Collection"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftSolitaireCollection" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Microsoft Sticky Notes"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftStickyNotes" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Paint 3D"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MSPaint" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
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
# Disable background functionality for the app "Windows Defender Security Center"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Windows.SecHealthUI" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Alarm and clock"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsAlarms" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Calculator"
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsCalculator" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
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
# Disable app access to movements
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\activity" /v "Value" /t REG_SZ /d "Deny" /f
# Deny the access to diagnosis data for apps
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to diagnostics information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps access my calendar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to Bluetooth devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\bluetooth" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to loosely coupled devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\bluetoothSync" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps access to my file system
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to the file system
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps access to the radio technology
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to wireless technology
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps read or send messages (text or MMS)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to messages
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps the access to my contacts
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps access to my document libraries
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to documents
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to downloads folder
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\downloadsFolder" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps access my emails
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to email
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to eye tracking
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
# Deny apps access to localization
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing location
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps use my microphone
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to music libraries
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to passkeys
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeys" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to the list of stored passkeys
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeysEnumeration" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps permission to make phone calls
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to phone calls
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps access my call list
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to call history
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps access to my picture libraries
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to images
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps access to the radio technology
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to wireless connections
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f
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
# Do not let apps access my name, picture and other account info
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to user account information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps access to my tasks
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to tasks
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps the access to my notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f
# Deny apps access to my video libraries
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to videos
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps use my camera
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable app access to camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to Wi-Fi information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wifiData" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to Wi-Fi Direct
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wiFiDirect" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Share Across Devices
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CDP" /v "CdpSessionUserAuthzPolicy" /t REG_DWORD /d "0" /f
# Disable Share Across Devices
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CDP" /v "RomeSdkChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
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
# Turn off Windows Spotlight and suggested content
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
# Turn off apps that the PC maker preinstalls
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Turn off preinstalled app suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Keep preinstalled app suggestions turned off for good
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
# Disable rotating lock screen backgrounds (Windows Spotlight) for the logged-in user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Windows Spotlight on the lock screen
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenEnabled" /t REG_DWORD /d "0" /f
# Disable rotating lock screen backgrounds (Windows Spotlight) for the logged-in user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenOverlayEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Windows Spotlight tips on the lock screen
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenOverlayEnabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentAppsEnabled" /t REG_DWORD /d "0" /f
# Disable installation of advertising apps and games (for the logged on user)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop recommended apps from installing automatically
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Disable Silent Installed Apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Disable Lock Screen Slideshow
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SlideshowEnabled" /t REG_DWORD /d "0" /f
# Disable hints for Windows use
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SoftLandingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off tips, tricks and suggestions while using Windows
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SoftLandingEnabled" /t REG_DWORD /d "0" /f
# Turn off the Windows welcome experience
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-310093Enabled" /t REG_DWORD /d "0" /f
# Disable My People App Suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314563Enabled" /t REG_DWORD /d "0" /f
# Turn off tips and suggestions on the lock screen
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# Do not show app suggestions (advertising) in the Start menu
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off app suggestions in the Start menu
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f
# Turn off Windows tips and suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# Disable hints for Windows use
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Tips about Windows
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# Turn off ads and suggested content in the Settings app
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338394Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338396Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off ads and suggested content in the Settings app
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353694Enabled" /t REG_DWORD /d "0" /f
# Turn off ads and suggested content in the Settings app
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353696Enabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353697Enabled" /t REG_DWORD /d "0" /f
# Disable timeline suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353698Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off suggestions in the Timeline
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353698Enabled" /t REG_DWORD /d "0" /f
# Disable Windows Spotlight on Desktop
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-88000326Enabled" /t REG_DWORD /d "0" /f
# Turn off app suggestions in the Start menu
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Do not show app suggestions (advertising) in the Start menu
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Start Menu App Suggestions
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Turn off the location override
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CPSS\Store\UserLocationOverridePrivacySetting" /v "Value" /t REG_DWORD /d "0" /f
# Disable Windows Update Sharing
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# Disable Windows Update Sharing
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Settings" /v "DownloadMode" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Settings" /v "DownloadMode" /t REG_DWORD /d "0" /f
# Replace the Spotlight wallpaper
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DesktopSpotlight\Settings" /v "EnabledState" /t REG_DWORD /d "0" /f
# Turn off sharing and syncing with wireless devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "value" /t REG_SZ /d "Deny" /f
# Let your apps automatically share and sync info with wireless devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable Sync With Devices
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing messaging
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{21157C1F-2651-4CC1-90CA-1F28B02263F6}" /v "Value" /t REG_SZ /d "Deny" /f
# Deny the access to diagnosis data for apps
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable Access to Diagnostic Data
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing diagnostics information about other apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps use my microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "" /t REG_SZ /d "Deny" /f /reg:64
# Let apps use my microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Microphone
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Notifications
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{52079E78-A92B-413F-B213-E8FE35712E72}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{52079E78-A92B-413F-B213-E8FE35712E72}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{52079E78-A92B-413F-B213-E8FE35712E72}" /v "Value" /t REG_SZ /d "Deny" /f
# Let apps use Cruzer Force
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{6ac27878-a6fa-4155-ba85-f98f491d4f33}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing contacts
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Contacts
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Call History
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{8BC668CF-7728-45BD-93F8-CF2B3B41D7AB}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{8BC668CF-7728-45BD-93F8-CF2B3B41D7AB}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to call history
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{8BC668CF-7728-45BD-93F8-CF2B3B41D7AB}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Email
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{9231CB4C-BF57-4AF3-8C55-FDA7BFCC04C5}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{9231CB4C-BF57-4AF3-8C55-FDA7BFCC04C5}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to email
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{9231CB4C-BF57-4AF3-8C55-FDA7BFCC04C5}" /v "Value" /t REG_SZ /d "Deny" /f
# Let apps read or send messages (text or MMS)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{992AFA70-6F47-4148-B3E9-3003349C1548}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing messaging
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{992AFA70-6F47-4148-B3E9-3003349C1548}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Messaging
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{992AFA70-6F47-4148-B3E9-3003349C1548}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{992AFA70-6F47-4148-B3E9-3003349C1548}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable private settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{9D9E0118-1807-4F2E-96E4-2CE57142E196}" /v "Value" /t REG_SZ /d "Deny" /f
# Let apps use radios (i.e. Bluetooth) to send and receive data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{A8804298-2D5F-42E3-9531-9C8C39EB29CE}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from controlling radios
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{A8804298-2D5F-42E3-9531-9C8C39EB29CE}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Radios
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{A8804298-2D5F-42E3-9531-9C8C39EB29CE}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{A8804298-2D5F-42E3-9531-9C8C39EB29CE}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable private settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{B19F89AF-E3EB-444B-8DEA-202575A71599}" /v "Value" /t REG_SZ /d "Deny" /f
# Windows Account Location
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# Windows Account Location
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Status" /t REG_SZ /d "Off" /f
# Let apps access my name, picture, and other account info
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{C1D23ACC-752B-43E5-8448-8D0E519CD6D6}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing account information
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{C1D23ACC-752B-43E5-8448-8D0E519CD6D6}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Account Info
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{C1D23ACC-752B-43E5-8448-8D0E519CD6D6}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{C1D23ACC-752B-43E5-8448-8D0E519CD6D6}" /v "Value" /t REG_SZ /d "Deny" /f
# Let apps access my calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the calendar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Calendar
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Tasks
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E390DF20-07DF-446D-B962-F5C953062741}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E390DF20-07DF-446D-B962-F5C953062741}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to tasks
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E390DF20-07DF-446D-B962-F5C953062741}" /v "Value" /t REG_SZ /d "Deny" /f
# Do not let apps use my camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "" /t REG_SZ /d "Deny" /f /reg:64
# Let apps use my camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Stop Windows apps from accessing the camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable Access to Camera
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f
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
# Always Show All Tray Icons
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "EnableAutoTray" /t REG_DWORD /d "0" /f
# Remove " - Shortcut" suffix from future shortcut file names
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "link" /t REG_BINARY /d "00000000" /f /reg:32
# Hide Drive Letters
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowDriveLettersFirst" /t REG_DWORD /d "2" /f
# Do not show frequently used folders in Quick access
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowFrequent" /t REG_DWORD /d "0" /f /reg:32
# Do not show frequently used files in Quick access
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowRecent" /t REG_DWORD /d "0" /f /reg:32
# Disable the display of recently used files in Quick Access
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowRecent" /t REG_DWORD /d "0" /f
# Disable the thumbnail cache for pictures ( 2 / 2 )
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Disable Snap Assist Flyout
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "EnableSnapAssistFlyout" /t REG_DWORD /d "0" /f
# Disable Snap Layouts When Dragging
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "EnableSnapBar" /t REG_DWORD /d "0" /f
# Show hidden files, folders or drives in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d "1" /f /reg:32
# Show hidden files and folders
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d "1" /f
# Show file extensions, hidden files, and more
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideDrivesWithNoMedia" /t REG_DWORD /d "0" /f
# Show extensions for known file types in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f /reg:32
# Show file extensions
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f
# Disable the creation of thumbnails for different file formats
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "IconsOnly" /t REG_DWORD /d "1" /f /reg:32
# System Tray Battery Percentage
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "IsBatteryPercentageEnabled" /t REG_DWORD /d "1" /f
# Return to Last Active Window on Click
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LastActiveClick" /t REG_DWORD /d "1" /f
# File Explorer opens at "This PC" instead of "Quick Access"
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f /reg:32
# Open File Explorer in This PC
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f
# Visual Effects - Set to Best Performance
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ListviewAlphaSelect" /t REG_DWORD /d "0" /f
# Visual Effects - Set to Best Performance
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ListviewShadow" /t REG_DWORD /d "0" /f
# Combine taskbar buttons only when it's full
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "MMTaskbarGlomLevel" /t REG_DWORD /d "1" /f
# Disable the thumbnail cache for pictures ( 2 / 2 )
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Hide the "Copilot" button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowCopilotButton" /t REG_DWORD /d "0" /f /reg:32
# Hide the Copilot button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowCopilotButton" /t REG_DWORD /d "0" /f
# Hide the Cortana button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowCortanaButton" /t REG_DWORD /d "0" /f
# Show protected operating system files in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSuperHidden" /t REG_DWORD /d "1" /f /reg:32
# Disable advertising in Windows Explorer
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f /reg:32
# Turn off sync provider notifications (ads) in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f
# Disable Snap Suggestions
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "SnapAssist" /t REG_DWORD /d "0" /f
# Turn off account notifications in the Start menu
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_AccountNotifications" /t REG_DWORD /d "0" /f
# Turn off recommendations for tips, shortcuts and new apps in Start
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_IrisRecommendations" /t REG_DWORD /d "0" /f
# Set Start Menu to More Pins Layout
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_Layout" /t REG_DWORD /d "1" /f
# Stop tracking recently opened documents in Start and Jump Lists
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackDocs" /t REG_DWORD /d "0" /f
# Do Not Show Recently Opened Files
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackDocs" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackDocs" /t REG_DWORD /d "0" /f
# Stop Windows from tracking app launches to tune Start and search results
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
# Deny Windows to trace app starts
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f /reg:32
# Do Not Show Recently Opened Applications
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
# Turn off window and taskbar animations
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarAnimations" /t REG_DWORD /d "0" /f
# Hide the Widgets button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarDa" /t REG_DWORD /d "0" /f
# Combine taskbar buttons only when it's full
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarGlomLevel" /t REG_DWORD /d "1" /f
# Hide "chat" button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarMn" /t REG_DWORD /d "0" /f /reg:32
# Hide the Chat button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarMn" /t REG_DWORD /d "0" /f
# Use Small Taskbar Icons
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarSmallIcons" /t REG_DWORD /d "1" /f
# Hide "contacts" button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f /reg:32
# Hide the People icon on the taskbar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f
# Add End task to the taskbar right-click menu
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" /v "TaskbarEndTask" /t REG_DWORD /d "1" /f
# Disable automatic path suggestion function in Windows Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f /reg:32
# Show file extensions, hidden files, and more
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\CabinetState" /v "FullPath" /t REG_DWORD /d "1" /f
# Show a desktop icon for "Computer"
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel" /v "{20D04FE0-3AEA-1069-A2D8-08002B30309D}" /t REG_DWORD /d "0" /f /reg:32
# Disable the desktop icon for information on "Windows Spotlight"
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel" /v "{2cc5ca98-6485-489a-920e-b3e88a6ccce3}" /t REG_DWORD /d "1" /f
# Show a desktop icon for "Network"
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel" /v "{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" /t REG_DWORD /d "0" /f /reg:32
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
# Remove " - Shortcut" suffix from future shortcut file names
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\NamingTemplates" /v "ShortcutNameTemplate" /t REG_SZ /d "\"%%s.lnk\"" /f /reg:32
# Set visual effects for best performance
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v "VisualFXSetting" /t REG_DWORD /d "3" /f
# Replace the Spotlight wallpaper
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers" /v "BackgroundType" /t REG_DWORD /d "0" /f
# Disable news and interests in the task bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Feeds" /v "ShellFeedsTaskbarViewMode" /t REG_DWORD /d "2" /f
# Run Windows10Debloater (Community)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" /v "FirstRunSucceeded" /t REG_DWORD /d "0" /f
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
# Disable Reminders and Voip Calls on Lock Screen
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK" /t REG_DWORD /d "0" /f
# Turn off notifications on the lock screen
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus push notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.Defender" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off Security and Maintenance notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable all Windows Security notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityCenter" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable App Suggestions in Windows Ink Workspace
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PenWorkspace" /v "PenWorkspaceAppSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
# Clear recently opened document history upon exit
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ClearRecentDocsOnExit" /t REG_DWORD /d "1" /f
# Hide "Meet now" button on the taskbar (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f /reg:32
# Hide the Meet Now button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f
# Disable Internet OpenWith (user)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoInternetOpenWith" /t REG_DWORD /d "1" /f
# Disable the "Recent Documents" history list
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsHistory" /t REG_DWORD /d "1" /f /reg:32
# Removing Telemetry (Advanced)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsHistory" /t REG_DWORD /d "1" /f
# Settings Home Page
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "SettingsPageVisibility" /t REG_SZ /d "show:home" /f
# Disable Handwriting Data Sharing
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
# Turn off tailored experiences that use diagnostic data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
# Deny Microsoft to use diagnosis data
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Tailored Experience using Diagnostic Data
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
# Disable Notifications on the Lock Screen
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications" /v "LockScreenToastEnabled" /t REG_DWORD /d "0" /f
# Enabled Notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications" /v "ToastEnabled" /t REG_DWORD /d "0" /f /reg:64
# Turn off app notification banners
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications" /v "ToastEnabled" /t REG_DWORD /d "0" /f
# Deny apps to run in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f /reg:32
# Stop Store apps from running in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f
# Disable enabling of Cortana
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "CanCortanaBeEnabled" /t REG_DWORD /d "0" /f
# Turn off web results in Windows search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Disable the retrieve of Bing search suggestions and web results (applies only for the actual user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f /reg:32
# Disable Web Search
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Turn off Cortana in the Start menu
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaEnabled" /t REG_DWORD /d "0" /f
# Disable Cortana's device history usage
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "DeviceHistoryEnabled" /t REG_DWORD /d "0" /f
# Disable Bing search and recent search suggestions (breaks search history)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# Disable Cortana's history display
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "HistoryViewEnabled" /t REG_DWORD /d "0" /f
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
# Turn off syncing of accessibility settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off syncing of browser settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off syncing of credentials
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" /v "Enabled" /t REG_DWORD /d "0" /f
# Speech, inking and typing (Windows and Cortana)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Turn off syncing of language preferences
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off syncing of personalization settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off syncing of other Windows settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Start Menu Phone Companion
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start" /v "RightCompanionToggledOpen" /t REG_DWORD /d "0" /f
# Do Not Show Recently Added Apps
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start" /v "ShowRecentList" /t REG_DWORD /d "0" /f
# Hide recent items in Start
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start" /v "ShowRecentSection" /t REG_DWORD /d "0" /f
# Disable Start Menu Phone Companion
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start\Companions\Microsoft.YourPhone_8wekyb3d8bbwe" /v "IsEnabled" /t REG_DWORD /d "0" /f
# Storage Sense - Disable
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy" /v "01" /t REG_DWORD /d "0" /f
# Disable Settings app account notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SystemSettings\AccountNotifications" /v "EnableAccountNotifications" /t REG_DWORD /d "0" /f
# Enable the alternative "Dark Theme"
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f /reg:32
# Turn on dark mode
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f
# Turn off transparency effects
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "EnableTransparency" /t REG_DWORD /d "0" /f
# Turn on dark mode
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "SystemUsesLightTheme" /t REG_DWORD /d "0" /f
# Disable the option of proposing to finalise the device setup
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement" /v "ScoobeSystemSettingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off suggestions to finish setting up Windows
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\UserProfileEngagement" /v "ScoobeSystemSettingEnabled" /t REG_DWORD /d "0" /f
# Disable and reset Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Windows Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Disable Automatic Windows Store Updates
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" /t REG_DWORD /d "2" /f
# Set visual effects for best performance
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\DWM" /v "EnableAeroPeek" /t REG_DWORD /d "0" /f
# Mark the user as not eligible for Bing Chat in Windows Copilot
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\Shell\Copilot\BingChat" /v "IsUserEligible" /t REG_DWORD /d "0" /f
# IsScreenSketchBannerExpanded
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\TabletPC\Snipping Tool" /v "IsScreenSketchBannerExpanded" /t REG_DWORD /d "0" /f
# Windows Error Reporting
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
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
# Disable auto-completion in address bar (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Microsoft Search in Bing suggestions in the Microsoft Edge address bar for the user
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f
# Disable AI-generated themes
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AIGenThemesEnabled" /t REG_DWORD /d "0" /f
# Disable the use of a web service in case of navigation errors (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from suggesting similar pages when a page cannot be found
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Disable the saving of form entries (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off address AutoFill in Microsoft Edge for the user
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f
# Disable the automatic filling in of credit card information (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off credit card AutoFill in Microsoft Edge
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f
# Disable Saving Credit Card Data
reg query "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f
# Block third-party cookies (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BlockThirdPartyCookies" /t REG_DWORD /d "1" /f /reg:32
# Disable the Microsoft Account Sign-In Button
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BrowserSignin" /t REG_DWORD /d "0" /f
# Disable built-in AI APIs for websites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BuiltInAIAPIsEnabled" /t REG_DWORD /d "0" /f
# Disable inline Compose feature
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ComposeInlineEnabled" /t REG_DWORD /d "0" /f
# Send "Do Not Track" requests (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Disable tracking in the web
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f
# Disable Copilot access to page context
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "CopilotPageContext" /t REG_DWORD /d "0" /f
# Disable prompts to make Edge the default browser
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# Disable default browser campaigns
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingsCampaignEnabled" /t REG_DWORD /d "0" /f
# Websites must ask the user whether the physical location of the user may be used (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f /reg:32
# Disable diagnostic data collection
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
# Disable shopping assistant; Disable shopping assistant in Microsoft Edge
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f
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
# Disable sending of information on usage behavior and program crashes to Microsoft (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable sending data about browser usage
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Hide Microsoft 365 Copilot chat icon
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "Microsoft365CopilotChatIconEnabled" /t REG_DWORD /d "0" /f
# Disable Enhanced Spell Checking
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MicrosoftEditorProofingEnabled" /t REG_DWORD /d "0" /f
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f /reg:32
# Turn off network prediction (page preloading) in Microsoft Edge
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f
# Disable Bing Chat on new tab page
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageBingChatEnabled" /t REG_DWORD /d "0" /f
# Disable content on new tab page
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageContentEnabled" /t REG_DWORD /d "0" /f
# Hide default top sites on new tab page
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageHideDefaultTopSites" /t REG_DWORD /d "1" /f
# Disable saving passwords for websites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PasswordManagerEnabled" /t REG_DWORD /d "0" /f
# Prohibit websites to check for available payment methods (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable check for saved payment methods by sites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f
# Do not send browsing history to Microsoft (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from using browsing data to personalize ads, search and news
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f
# Disable use of a web service for network connectivity testing (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f /reg:32
# Disable use of web service to resolve navigation errors
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Disable Edge bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchbarAllowed" /t REG_DWORD /d "0" /f
# Disable search suggestions (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable search and website suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Disable sending information to Microsoft about web sites visited on Microsoft Edge (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f /reg:32
# Disable sending info about websites visited
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
# Hide Adobe Acrobat subscription button
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowAcrobatSubscriptionButton" /t REG_DWORD /d "0" /f
# Hide Microsoft Rewards
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowMicrosoftRewards" /t REG_DWORD /d "0" /f
# Disable recommendations in settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Disable site safety services for more information about a visited website
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SiteSafetyServicesEnabled" /t REG_DWORD /d "0" /f
# Do not help protect me from malicious sites and downloads with SmartScreen Filter (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable SmartScreen Filter
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f
# Disable spotlight experiences and recommendations
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SpotlightExperiencesAndRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Disable startup boost
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f
# Disable synchronization of data with Microsoft synchronization services (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "0" /f /reg:32
# Disable cloud-based tab services
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TabServicesEnabled" /t REG_DWORD /d "0" /f
# Disable text prediction in forms
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TextPredictionEnabled" /t REG_DWORD /d "0" /f
# Disable the option to track the web browsing activities of users (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f /reg:32
# Disable typosquatting checker for site addresses
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TyposquattingCheckerEnabled" /t REG_DWORD /d "0" /f
# Disable the smiley in the toolbar for user feedback (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f /reg:32
# Disable user feedback in toolbar
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f
# Disable visual search
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "VisualSearchEnabled" /t REG_DWORD /d "0" /f
# Disable automatic sign-in from web to browser
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "WebToBrowserSignInEnabled" /t REG_DWORD /d "0" /f
# Disable Edge bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "WebWidgetAllowed" /t REG_DWORD /d "0" /f
# Turn off online speech recognition and input personalization
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
# Disable Internet Explorer geolocation
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Internet Explorer\Geolocation" /v "PolicyDisableGeolocation" /t REG_DWORD /d "1" /f
# Microsoft Windows Live Tile Data Collection
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Microsoft Edge Tab Preloading
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# Disable user participation in Office Customer Experience Improvement Program (CEIP)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\15.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
# Turn off logging in Microsoft Office 2013
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
# Turn off logging in Microsoft Office 2013
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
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
# Turn off OneDrive sign in in Microsoft Office 2016
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Common\General" /v "skydrivesigninoption" /t REG_DWORD /d "0" /f
# Disable OneDrive Personal
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\common\internet" /v "onlinestorage" /t REG_DWORD /d "1" /f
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
# Disable Signing Into Office
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\office\16.0\common\signin" /v "signinoptions" /t REG_DWORD /d "3" /f
# Turn off the Microsoft Office 2016 first run movie
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Firstrun" /v "disablemovie" /t REG_DWORD /d "1" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Lync" /v "disableautomaticsendtracing" /t REG_DWORD /d "1" /f
# Disable Support Diagnostics in OneNote
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\onenote\general" /v "disablesupportdiagnostics" /t REG_DWORD /d "1" /f
# Disable OneNote Text Prediction
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\onenote\options\editing" /v "textprediction" /t REG_DWORD /d "0" /f
# Hide file names in Microsoft Office 2016 telemetry logs
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
# Turn off Microsoft Office 2016 telemetry logging
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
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
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Office\16.0\Outlook\Preferences" /v "NewOutlookMigrationUserSetting" /t REG_DWORD /d "0" /f
# Disable Research and Translation Features in Visio
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\visio\application" /v "disablevisiornrpane" /t REG_DWORD /d "1" /f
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
# S0 Sleep Network Connectivity
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9" /v "ACSettingIndex" /t REG_DWORD /d "1" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# Microsoft Windows Spotlight
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "ConfigureWindowsSpotlight" /t REG_DWORD /d "2" /f
# Stop Windows from using diagnostic data for tailored experiences
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
# Turn off Windows Spotlight
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f
# Microsoft Windows Spotlight
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnActionCenter" /t REG_DWORD /d "1" /f
# Microsoft Windows Spotlight
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnSettings" /t REG_DWORD /d "1" /f
# Microsoft Windows Spotlight
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "IncludeEnterpriseSpotlight" /t REG_DWORD /d "0" /f
# Disable Cloud Notification (user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoCloudApplicationNotification" /t REG_DWORD /d "1" /f
# Turn off live tile push notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoTileApplicationNotification" /t REG_DWORD /d "1" /f
# Toast notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotification" /t REG_DWORD /d "1" /f
# Disable Windows Update Sharing
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization\Config" /v "DODownloadMode" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads the Delivery Optimization policy from HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization, so this key has no effect
# Disable app usage tracking
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\EdgeUI" /v "DisableMFUTracking" /t REG_DWORD /d "1" /f
# Disable recent apps
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\EdgeUI" /v "DisableRecentApps" /t REG_DWORD /d "1" /f
# Disable backtracking
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\EdgeUI" /v "TurnOffBackstack" /t REG_DWORD /d "1" /f
# Turn off the notification center
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /t REG_DWORD /d "1" /f
# Disable the retrieve of Bing search suggestions and web results (applies only for the actual user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f /reg:32
# Turn off search box suggestions in File Explorer and Windows search
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# Hide People from Taskbar
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "HidePeopleBar" /t REG_DWORD /d "1" /f
# Remove Meet Now Button
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f
# Hide Edge Tabs in Alt Tab
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "MultiTaskingAltTabFilter" /t REG_DWORD /d "4" /f
# Show file extensions, hidden files, and more
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "ShowRunAsDifferentUserInStart" /t REG_DWORD /d "1" /f
# Disable OneDrive
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Disable News and Interests
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
# Disable and Reset Cortana
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# Disable Web Search
reg query "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# Disable Windows Recall (for logged-in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f /reg:32
# Turn off Windows Recall and its AI data analysis for the user
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Disable Windows Recall (for logged-in user)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f /reg:32
# Disable Click To Do
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\WindowsAI" /v "DisableClickToDo" /t REG_DWORD /d "1" /f
# Disable Recall data providers
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableRecallDataProviders" /t REG_DWORD /d "1" /f /reg:32
# Turn off Windows Copilot
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f
# Disable Windows Copilot (for logged-in user)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f /reg:32
# Stop Windows Media Player from retrieving media information online
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventCDDVDMetadataRetrieval" /t REG_DWORD /d "1" /f
# Stop Windows Media Player from retrieving media information online
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventMusicFileMetadataRetrieval" /t REG_DWORD /d "1" /f
# Wacom Experience Program
reg add "HKEY_CURRENT_USER\SOFTWARE\Wacom\Analytics" /v "Analytics_On" /t REG_SZ /d "FALSE" /f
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
# Honour Fullscreen Exclusive Mode
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_DXGIHonorFSEWindowsCompatible" /t REG_DWORD /d "1" /f
# Disable Xbox Game Bar/Game DVR (game recording) for the logged-in user
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Xbox Game Bar and Game DVR recording
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "0" /f
# Disable Game DVR
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_FSEBehaviorMode" /t REG_DWORD /d "2" /f
# Honour Fullscreen Exclusive Mode
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_HonorUserFSEBehaviorMode" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{09A47860-11B0-4DA5-AFA5-26D86198A780}\InprocServer32" /ve /t REG_SZ /d "" /f
# Prevent Installing Microsoft Edge Chrome automatically
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f
# Disable insecure connections from .NET apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\.NETFramework\v2.0.50727" /v "SchUseStrongCrypto" /t REG_DWORD /d "1" /f
# Enable secure connections for legacy .NET apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\.NETFramework\v2.0.50727" /v "SystemDefaultTlsVersions" /t REG_DWORD /d "1" /f
# Disable insecure connections from .NET apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\.NETFramework\v4.0.30319" /v "SchUseStrongCrypto" /t REG_DWORD /d "1" /f
# Enable secure connections for legacy .NET apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\.NETFramework\v4.0.30319" /v "SystemDefaultTlsVersions" /t REG_DWORD /d "1" /f
# Network File System (NFS) - Enable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\ClientForNFS\CurrentVersion\Default" /v "AnonymousGID" /t REG_DWORD /d "0" /f
# Network File System (NFS) - Enable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\ClientForNFS\CurrentVersion\Default" /v "AnonymousUID" /t REG_DWORD /d "0" /f
# Disable the defragmentation of the boot files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Dfrg\BootOptimizeFunction" /v "Enable" /t REG_SZ /d "Y" /f /reg:64
# Show Detailed Data Usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\DusmSvc\Settings" /v "DisableSystemBucket" /t REG_DWORD /d "1" /f
# Block automatic "Microsoft Edge" installation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\EdgeUpdate" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f /reg:32
# Stop Windows Update from installing the new Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\EdgeUpdate" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f
# Stop sending Microsoft info about how you write
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Prevent OneDrive from generating network traffic before user sign-in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f /reg:32
# Stop OneDrive network traffic before a user signs in
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f
# Disable installation of PC Health Check
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PCHC" /v "PreviousUninstall" /t REG_DWORD /d "1" /f
# Disable Getting to know me
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Turn off Bluetooth advertising
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Bluetooth" /v "AllowAdvertising" /t REG_DWORD /d "0" /f
# Disable automatic completion of web addresses in address bar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Browser" /v "AllowAddressBarDropdown" /t REG_DWORD /d "0" /f
# Start Menu Recommendations
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Education" /v "IsEducationEnvironment" /t REG_DWORD /d "0" /f
# Start Menu Recommendations
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Start" /v "HideRecommendedSection" /t REG_DWORD /d "0" /f
# Disabling the execution of experiments with this system (by Microsoft)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" /t REG_DWORD /d "0" /f /reg:64
# Turn off experimentation by Microsoft on this PC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" /t REG_DWORD /d "0" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\ADMX_MicrosoftDefenderAntivirus" /v "SpynetReporting" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "AllowCloudProtection" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
# Turn off Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Experience\AllowCortana" /v "value" /t REG_DWORD /d "0" /f
# Disable Microsoft feature trials
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\System\AllowExperimentation" /v "value" /t REG_DWORD /d "0" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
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
# Stop Windows from connecting to Wi-Fi Sense hotspots on its own
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "value" /t REG_DWORD /d "0" /f
# Turn off Wi-Fi Sense hotspot sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "value" /t REG_DWORD /d "0" /f
# Windows Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# Windows Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# Disable download and updates of speech recognition and speech synthesis models
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Speech_OneCore\Preferences" /v "ModelDownloadAllowed" /t REG_DWORD /d "0" /f
# Disable "Hey Cortana" voice activation
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Speech_OneCore\Preferences" /v "VoiceActivationDefaultOn" /t REG_DWORD /d "0" /f
# Disable Customer Experience Improvement Program data uploads
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\SQMClient" /v "UploadDisableFlag" /t REG_DWORD /d "0" /f
# Turn off the Windows Customer Experience Improvement Program (CEIP)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Turn off Wi-Fi Sense, so Windows does not connect to suggested, shared or paid hotspots on its own
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# Windows Wi-Fi Sense Hotspot Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "WiFISenseAllowed" /t REG_DWORD /d "0" /f
# WifiSense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features" /v "WiFiSenseCredShared" /t REG_DWORD /d "0" /f
# WifiSense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features" /v "WiFiSenseOpen" /t REG_DWORD /d "0" /f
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
# Disable Defender Antivirus telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\CoreService" /v "DisableCoreService1DSTelemetry" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus remote experimentation and configurations
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\CoreService" /v "DisableCoreServiceECSIntegration" /t REG_DWORD /d "1" /f
# Disable Tamper Protection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Features" /v "TamperProtection" /t REG_DWORD /d "4" /f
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
# Turn off Windows Defender reporting to Microsoft Active Protection Service (SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: DisableWinTracking greys out Windows Defender collection and leaves it out of -silent, so the program never writes this line
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\UX Configuration" /v "AllowNonAdminFunctionality" /t REG_DWORD /d "0" /f
# Hide Windows Defender threat history from users who are not administrators
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\UX Configuration" /v "DisablePrivacyMode" /t REG_DWORD /d "1" /f
# Disable Microsoft Security Client Policy Configuration Tool
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\ConfigSecurityPolicy.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Neutralize Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MicrosoftEdge.exe" /v "Debugger" /t REG_SZ /d "%windir%\System32\taskkill.exe" /f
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
# Remove Windows Defender (Advanced)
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
# Disable Network Throttling
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "NetworkThrottlingIndex" /t REG_DWORD /d "4294967295" /f
# Optimize Multimedia CPU Priority
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d "10" /f
# Prioritize Games in the Scheduler
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d "6" /f
# Prioritize Games in the Scheduler
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f
# Prioritize Games in the Scheduler
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "SFIO Priority" /t REG_SZ /d "High" /f
# Disable Automatic Maintenance
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Schedule\Maintenance" /v "MaintenanceDisabled" /t REG_DWORD /d "1" /f /reg:32
# Disable location for this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f /reg:32
# Turn off location tracking
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# Disable location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f
# Disable System Restore
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "DisableConfig" /t "REG_DWORD /d "1" /f
# Disable System Restore
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "DisableSR" /t REG_DWORD /d "1" /f
# Restore Point - Create
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v "SystemRestorePointCreationFrequency" /t REG_DWORD /d "0" /f
# Mitigate Spectre Variant 2 and Meltdown in Hyper-V
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Virtualization" /v "MinVmVersionForCpuBasedMitigations" /t REG_SZ /d "1.0" /f
# Require Ctrl+Alt+Del to sign in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v "DisableCAD" /t REG_DWORD /d "0" /f
# Remove "Quicknote" menu item from the Info-Center
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ActionCenter\Quick Actions\All\SystemSettings_Launcher_QuickNote" /v "Type" /t REG_DWORD /d "0" /f /reg:64
# Disable Advertising ID to prevent apps from evaluating the ID in different apps (system-wide setting)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off the advertising ID
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable SmartScreen web content checking for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off Windows SmartScreen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:64
# No SmartScreen for Store Apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Enable SmartScreen warning dismissal for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Turn off system sounds
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Authentication\LogonUI\BootAnimation" /v "DisableStartupSound" /t REG_DWORD /d "1" /f
# Stop Windows apps from accessing motion data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\activity" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to diagnosis data on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from reading diagnostic information about other apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to the calendar on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to calendar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to physical movement
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\backgroundSpatialPerception" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing paired Bluetooth devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\bluetooth" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from syncing with unpaired Bluetooth devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\bluetoothSync" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to the file system on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the file system
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f
# To disable access to radio equipment on this machine
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from using cellular data
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to messages on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing messaging
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to contacts on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing contacts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to document libraries on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the Documents folder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to downloads folder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\downloadsFolder" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to contacts on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to email
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f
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
# Disable access to the microphone on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the microphone
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the music library
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to passkeys
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeys" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to the list of stored passkeys
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\passkeysEnumeration" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to phone calls on this machine
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from making phone calls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to the call list on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to call history
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to picture libraries on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the Pictures folder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# To disable access to radio equipment on this machine
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from controlling radios
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f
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
# Disable access to account information on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing account information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to tasks on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to tasks
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to the notifications on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to video libraries on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Stop Windows apps from accessing the Videos folder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable access to the camera on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable app access to camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to Wi-Fi information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wifiData" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to Wi-Fi Direct
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\wiFiDirect" /v "Value" /t REG_SZ /d "Deny" /f
# Disable installation of advertising apps and games (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Silent Installed Apps
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Disable Tips about Windows
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# Disable Start Menu App Suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Disable Windows Update Sharing
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "0" /f
# Disable Windows Update Sharing
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Settings" /v "DownloadMode" /t REG_DWORD /d "0" /f
# Razer Software Auto-Install - Disable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Installer" /v "DisableCoInstallers" /t REG_DWORD /d "1" /f
# Disable Windows Update hardware information collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "DeviceMetadataServiceURL" /t REG_SZ /d "http://127.0.0.1" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f /reg:64
# Stop Windows Update from collecting hardware information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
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
# Send only basic device data to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "DiagTrackAuthorization" /t REG_DWORD /d "7" /f /reg:32
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable Windows Update driver installation wizard
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DriverUpdateWizardWuSearchEnabled" /t REG_DWORD /d "0" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:64
# Stop Windows from installing drivers automatically
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Turn off system sounds
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\EditionOverrides" /v "UserSetting_DisableStartupSound" /t REG_DWORD /d "1" /f
# Disable SmartScreen "App Install Control" feature
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "AicEnabled" /t REG_SZ /d "Anywhere" /f
# Turn off Windows SmartScreen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f /reg:64
# Turn off Windows Defender features, such as SmartScreen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f
# Do Not Show Recently Opened Files
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackDocs" /t REG_DWORD /d "0" /f
# Do Not Show Recently Opened Applications
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
# Hide the hibernate option
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FlyoutMenuSettings" /v "ShowHibernateOption" /t REG_DWORD /d "0" /f
# Remove "Pictures" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{0ddd015d-b06c-45d5-8c4c-f59713854639}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove outdated "3D Objects" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{31C0DD25-9439-4F12-BF41-7FF4EDA38722}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Videos" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{35286a68-3c57-41a1-bbb1-0eae73d76c95}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Downloads" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{7d83ee9b-2244-4e70-b1f5-5393042af1e4}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Music" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{a0c69a99-21c8-4671-8703-7934162fcf1d}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Desktop" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{B4BFCC3A-DB2C-424C-B029-7FE99A87C641}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Documents" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{f42ee2d3-909f-4907-8871-4c22fc0bf756}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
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
# Disable Cortana voice support during Windows setup
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\OOBE" /v "DisableVoice" /t REG_DWORD /d "1" /f
# Disable saving of zone information in downloaded files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Attachments" /v "SaveZoneInformation" /t REG_DWORD /d "1" /f
# Disable notifications to antivirus programs for downloaded files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Attachments" /v "ScanWithAntiVirus" /t REG_DWORD /d "1" /f
# Disable Windows feedback collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Send only basic device data to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MaxTelemetryAllowed" /t REG_DWORD /d "0" /f /reg:32
# Microsoft Edge Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
# Disable OnlineTips in Settings
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "AllowOnlineTips" /t REG_DWORD /d "0" /f
# Disable the thumbnail cache for pictures ( 1 / 2 )
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Hide "Meet now" button on the taskbar (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f /reg:32
# Hide the Meet Now button on the taskbar for all users
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f
# Disable AutoPlay and AutoRun
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoAutorun" /t REG_DWORD /d "1" /f
# Disable AutoPlay and AutoRun
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoDriveTypeAutoRun" /t REG_DWORD /d "255" /f
# Disable the collection of information about running programs and opened files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoInstrumentation" /t REG_DWORD /d "1" /f /reg:32
# Stop Windows from looking up unknown file types online
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoInternetOpenWith" /t REG_DWORD /d "1" /f
# Disable "Order Prints" picture task
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoOnlinePrintsWizard" /t REG_DWORD /d "1" /f
# Enable camera on/off OSD notifications
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoPhysicalCameraLED" /t REG_DWORD /d "1" /f
# Disable "Publish to Web" option for files and folders
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoPublishingWizard" /t REG_DWORD /d "1" /f
# Disable history of recently opened documents
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsHistory" /t REG_DWORD /d "1" /f
# Disable the thumbnail cache for pictures ( 1 / 2 )
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Disable provider list downloads for wizards
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoWebServices" /t REG_DWORD /d "1" /f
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
# Disable animation when logging on to the system for the first time
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableFirstLogonAnimation" /t REG_DWORD /d "0" /f /reg:32
# Disable Microsoft Accounts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoConnectedUser" /t REG_DWORD /d "3" /f
# Show detailed status messages at startup / shutdown / restart
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "VerboseStatus" /t REG_DWORD /d "1" /f /reg:32
# Show detailed status messages at sign-in and shutdown
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "VerboseStatus" /t REG_DWORD /d "1" /f
# Stop sending inking and typing data to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\TextInput" /v "AllowLinguisticDataCollection" /t REG_DWORD /d "0" /f
# Stop Windows from using diagnostic data for tailored experiences
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
# Disable reserved storage for updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "MiscPolicyInfo" /t REG_DWORD /d "2" /f
# Disable reserved storage for updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "PassedPolicy" /t REG_DWORD /d "0" /f
# Turn off reserved storage for updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" /v "ShippedWithReserves" /t REG_DWORD /d "0" /f
# Turn off Bing search in Windows search and Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# Disable Web Search
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Disable Cortana in start menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaEnabled" /t REG_DWORD /d "0" /f
# Disable Cortana in ambient mode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaInAmbientMode" /t REG_DWORD /d "0" /f
# Remove "Edit with Paint" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{2430F218-B743-4FD6-97BF-5C76541B4AE9}" /t REG_SZ /d "Edit with Paint" /f
# Remove "Edit with Clipchamp" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{8AB635F8-9A67-4698-AB99-784AD929F3B4}" /t REG_SZ /d "Edit with Clipchamp" /f
# Remove "Edit with Photos" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{BFE0E2A4-C70C-4AD7-AC3D-10D1ECEBB5B4}" /t REG_SZ /d "Edit with Photos" /f
# Remove "Edit with Notepad" From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{CA6CC9F1-867A-481E-951E-A28C5E4F01EA}" /t REG_SZ /d "Edit with Notepad" /f
# Remove "Ask Copilot” From Context Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{CB3B0003-8088-4EDE-8769-8B354AB2FF8C}" /t REG_SZ /d "Ask Copilot" /f
# Minimize DISM "Reset Base" update data
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\SideBySide\Configuration" /v "DisableResetbase" /t REG_DWORD /d "0" /f
# Disable opening apps through other devices (via Bluetooth)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "BluetoothPolicy" /t REG_DWORD /d "0" /f /reg:64
# Disable opening apps through other devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f /reg:64
# Turn off automatic Microsoft Store app updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" /t REG_DWORD /d "2" /f
# Disable Windows Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update" /v "AUOptions" /t REG_DWORD /d "1" /f
# Disable Windows Update hardware information collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-DeviceSetupManager/Admin" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Defender ETW provider (Windows Event Logs)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Windows Defender/Operational" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Defender ETW provider (Windows Event Logs)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-Windows Defender/WHC" /v "Enabled" /t REG_DWORD /d "0" /f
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
# Turn off Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# Disable Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f /reg:32
# Disable error reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Disable error reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "LoggingDisabled" /t REG_DWORD /d "1" /f
# Disable error reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultConsent" /t REG_DWORD /d "1" /f
# Disable error reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Remove "Windows Insider Program" from Settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsSelfHost\UI\Visibility" /v "HideInsiderPage" /t REG_DWORD /d "1" /f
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
# Delay / postpone upgrades (new features) for "several months"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f /reg:64
# Defer Windows Upgrades
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable Windows Update driver downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f
# Keep Update Pause Available
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "FlightSettingsMaxPauseDays" /t REG_DWORD /d "36500" /f
# Do Not Install Updates Early
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "IsContinuousInnovationOptedIn" /t REG_DWORD /d "0" /f
# Maximize update pause duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "PauseFeatureUpdatesEndTime" /t REG_SZ /d "2963-01-17T00:00:00Z" /f
# Maximize update pause duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "PauseQualityUpdatesEndTime" /t REG_SZ /d "2963-01-17T00:00:00Z" /f
# Maximize update pause duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "PauseUpdatesExpiryTime" /t REG_SZ /d "2963-01-17T00:00:00Z" /f
# Disable automatic restart, the user is instead asked to plan a restart
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f /reg:64
# Turn off Nvidia telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID44231" /t REG_DWORD /d "0" /f
# Turn off Nvidia telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID64640" /t REG_DWORD /d "0" /f
# Turn off Nvidia telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID66610" /t REG_DWORD /d "0" /f
# Turn off Nvidia telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\NvControlPanel2\Client" /v "OptInOrOutPreference" /t REG_DWORD /d "0" /f
# Telemetry of third-party apps (Template)
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)GetIpmForTrial" /t REG_SZ /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: PowerShell reads (Cfg) here as a command, so the program's script fails on this line instead of writing the value
# Telemetry of third-party apps (Template)
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdater" /t REG_SZ /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: PowerShell reads (Cfg) here as a command, so the program's script fails on this line instead of writing the value
# Telemetry of third-party apps (Template)
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdaterIpm" /t REG_SZ /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: PowerShell reads (Cfg) here as a command, so the program's script fails on this line instead of writing the value
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockDown" /v "cSharePoint" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bAdobeSendPluginToggle" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeDocumentServices" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleAdobeSign" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bTogglePrefSync" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bToggleWebConnectors" /t REG_SZ /d "1" /f
# Disable storing sensitive data in Acrobat Reader DC
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Adobe\Acrobat Reader\DC\FeatureLockdown\cServices" /v "bUpdater" /t REG_SZ /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveAIChatEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveNewsDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveP3AEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveRewardsDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveStatsPingEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveTalkDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveVPNDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveWalletDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "SafeBrowsingExtendedReportingEnabled" /t REG_DWORD /d "0" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "TorDisabled" /t REG_DWORD /d "1" /f
# Brave Browser - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave" /v "UrlKeyedAnonymizedDataCollectionEnabled" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Firefox\LockPref" /v "toolkit.telemetry.enabled" /t REG_SZ /d "false" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Firefox reads its policies from SOFTWARE\Policies\Mozilla\Firefox, never from SOFTWARE\Policies\Firefox\LockPref, so this value does nothing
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
# Google Chrome: Default Browser Check
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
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
# LibreOffice Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\LibreOffice\org.openoffice.Office.Common\Misc\CollectUsageInformation" /v "Value" /t REG_SZ /d "false" /f
# Turn off Windows Defender Application Guard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\AppHVSI" /v "AllowAppHVSI_ProviderSet" /t REG_DWORD /d "0" /f
# Disable auditing events in Defender Application Guard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\AppHVSI" /v "AuditApplicationGuard" /t REG_DWORD /d "0" /f
# Turn off Online Assist
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Assistance\Client\1.0" /v "NoOnlineAssist" /t REG_DWORD /d "1" /f
# Turn off biometrics, such as fingerprint sign in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Biometrics" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Turn off Windows Hello biometrics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Biometrics" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable biometric logon
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Biometrics\Credential Provider" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable/block Windows 11 widgets
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f /reg:32
# Turn off news and interests (widgets) on the taskbar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# Disable Widgets Board
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "DisableWidgetsBoard" /t REG_DWORD /d "1" /f
# Disable Widgets on Lock Screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "DisableWidgetsOnLockScreen" /t REG_DWORD /d "1" /f
# Disable auto-completion in address bar (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Microsoft Search in Bing suggestions in the Microsoft Edge address bar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f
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
# Disable the saving of form entries (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off address AutoFill in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f
# Disable the automatic filling in of credit card information (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from saving credit card data
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f
# Prevent Edge running in background
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Disable Edge Bing ads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BingAdsSuppression" /t REG_DWORD /d "0" /f
# Block third-party cookies (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BlockThirdPartyCookies" /t REG_DWORD /d "1" /f /reg:32
# Block Edge third party cookies
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BlockThirdPartyCookies" /t REG_DWORD /d "1" /f
# Turn off signing in to Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "BrowserSignin" /t REG_DWORD /d "0" /f
# Turn off built-in AI APIs for websites in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BuiltInAIAPIsEnabled" /t REG_DWORD /d "0" /f
# Turn off AI writing assistance in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ComposeInlineEnabled" /t REG_DWORD /d "0" /f
# Send "Do Not Track" requests (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Send Do Not Track requests from Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f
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
# Disable outdated Edge Discover button
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeDiscoverEnabled" /t REG_DWORD /d "0" /f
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
# Disable Edge help while shopping (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off the shopping assistant in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f
# Enable Online OCSP/CRL Checks
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EnableOnlineRevocationChecks" /t REG_DWORD /d "1" /f
# Disable Edge experimentation and remote configuration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ExperimentationAndConfigurationServiceControl" /t REG_DWORD /d "0" /f
# Disable Edge Family Safety settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "FamilySafetySettingsEnabled" /t REG_DWORD /d "0" /f
# Disable Edge Gamer Mode
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "GamerModeEnabled" /t REG_DWORD /d "0" /f
# Turn off the local generative AI model in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "GenAILocalFoundationalModelSettings" /t REG_DWORD /d "1" /f
# Hide "Welcome Page" (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f /reg:32
# Hide the Microsoft Edge first run experience
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f
# Disable Edge sidebar as well as the Bing button
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "HubsSidebarEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off the sidebar in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "HubsSidebarEnabled" /t REG_DWORD /d "0" /f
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
# Turn off metrics reporting in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Disable sending of information on usage behavior and program crashes to Microsoft (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Hide the Microsoft 365 Copilot chat icon in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "Microsoft365CopilotChatIconEnabled" /t REG_DWORD /d "0" /f
# Turn off Microsoft Edge Insider promotions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MicrosoftEdgeInsiderPromotionEnabled" /t REG_DWORD /d "0" /f
# Turn off Microsoft Editor spell checking in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MicrosoftEditorProofingEnabled" /t REG_DWORD /d "0" /f
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f /reg:32
# Disable preload of pages for faster browsing and searching
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f
# Disable outdated Edge SmartScreen library update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewSmartScreenLibraryEnabled" /t REG_DWORD /d "0" /f
# Hide App Launcher on Microsoft Edge New Tab Page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageAppLauncherEnabled" /t REG_DWORD /d "0" /f
# Hide Copilot on the Microsoft Edge new tab page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageBingChatEnabled" /t REG_DWORD /d "0" /f
# Turn off Microsoft News content on the Microsoft Edge new tab page
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "NewTabPageContentEnabled" /t REG_DWORD /d "0" /f
# Hide quick links on the Microsoft Edge new tab page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageQuickLinksEnabled" /t REG_DWORD /d "0" /f
# Disable saving passwords for websites
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PasswordManagerEnabled" /t REG_DWORD /d "0" /f
# Prohibit websites to check for available payment methods (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop websites from checking for saved payment methods in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f
# Do not send browsing history to Microsoft (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from using browsing data to personalize ads, search and news
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f
# Disable Customize Sidebar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizeTopSitesInCustomizeSidebarEnabled" /t REG_DWORD /d "0" /f
# Enable Edge SmartScreen warning dismissal
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PreventSmartScreenPromptOverride" /t REG_DWORD /d "0" /f
# Enable Edge SmartScreen warning dismissal for files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PreventSmartScreenPromptOverrideForFiles" /t REG_DWORD /d "0" /f
# Disable Edge promotional pages
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PromotionalTabsEnabled" /t REG_DWORD /d "0" /f
# Disable Edge "Find on Page" data collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "RelatedMatchesCloudServiceEnabled" /t REG_DWORD /d "0" /f
# Disable use of a web service for network connectivity testing (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f /reg:32
# Stop Microsoft Edge from using a web service to resolve navigation errors
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Disable Scareware Blocker Protection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ScarewareBlockerProtectionEnabled" /t REG_DWORD /d "0" /f
# Turn off the Microsoft Edge search bar on the desktop
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchbarAllowed" /t REG_DWORD /d "0" /f
# Disable Edge Search bar on desktop
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchbarIsEnabledOnStartup" /t REG_DWORD /d "0" /f
# Disable search suggestions (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off search and site suggestions in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Stop Microsoft Edge from sending site information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
# Disable sending information to Microsoft about web sites visited on Microsoft Edge (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f /reg:32
# Hide the Adobe Acrobat subscription button in the Microsoft Edge PDF viewer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowAcrobatSubscriptionButton" /t REG_DWORD /d "0" /f
# Disable Thumbnail Images for Browsing History
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowHistoryThumbnails" /t REG_DWORD /d "0" /f
# Hide Microsoft Rewards in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowMicrosoftRewards" /t REG_DWORD /d "0" /f
# Turn off recommendations and feature notifications in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Disable Edge sign-in prompt on new tab page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SignInCtaOnNtpEnabled" /t REG_DWORD /d "0" /f
# Turn off site safety services in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SiteSafetyServicesEnabled" /t REG_DWORD /d "0" /f
# Disable Edge SmartScreen DNS requests
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenDnsRequestsEnabled" /t REG_DWORD /d "0" /f
# Do not help protect me from malicious sites and downloads with SmartScreen Filter (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off SmartScreen in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f
# Disable Edge SmartScreen checks on downloads from trusted sources
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenForTrustedDownloadsEnabled" /t REG_DWORD /d "0" /f
# Disable Edge SmartScreen for potentially unwanted apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenPuaEnabled" /t REG_DWORD /d "0" /f
# Disable Speech Recognition
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SpeechRecognitionEnabled" /t REG_DWORD /d "0" /f
# Turn off Spotlight recommendations in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "SpotlightExperiencesAndRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Disable Edge Copilot and Hubs Sidebar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "StandaloneHubsSidebarEnabled" /t REG_DWORD /d "0" /f
# Disable automatic start of the Edge browser (2 / 2)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Startup Boost in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f
# Turn off tab services in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TabServicesEnabled" /t REG_DWORD /d "0" /f
# Turn off text prediction in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TextPredictionEnabled" /t REG_DWORD /d "0" /f
# Disable the option to track the web browsing activities of users (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f /reg:32
# Enable Edge tracking prevention
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f
# Turn off typo protection for site addresses in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TyposquattingCheckerEnabled" /t REG_DWORD /d "0" /f
# Disable the smiley in the toolbar for user feedback (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f /reg:32
# Turn off user feedback in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f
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
# Block the Copilot extension in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge\ExtensionInstallBlocklist" /v "1" /t REG_SZ /d "ofefcgjbeghpigppfmkologfjadafddi" /f
# Disable Edge automatic update checks
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "AutoUpdateCheckPeriodMinutes" /t REG_DWORD /d "0" /f
# Microsoft Edge - Debloat
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "CreateDesktopShortcutDefault" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "InstallDefault" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{0D50BFEC-CD6A-4F9A-964C-C7416E3ACB10}" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{2CD8A007-E189-409D-A2C8-9AF4EF3C72AA}" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{56EB18F8-B008-4CBD-B6D2-8C97FE7E9062}" /t REG_DWORD /d "0" /f
# Disable automatic installation of Edge across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{65C35B14-6C1D-4122-AC46-7148CC9D6497}" /t REG_DWORD /d "0" /f
# Disable automatic installation of WebView and WebView2
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}" /t REG_DWORD /d "0" /f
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
# Turn off Find My Device
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\FindMyDevice" /v "AllowFindMyDevice" /t REG_DWORD /d "0" /f
# Disable Advanced Gaming Services
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Games" /v "AllowAdvancedGamingServices" /t REG_DWORD /d "0" /f
# Turn off input personalization and online speech recognition
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
# Enforce system-wide policy blocking personalization of speech recognition, handwriting, and typing input
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f /reg:32
# Stop Windows from collecting handwriting (ink) to learn from
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Turn off automatic learning from handwriting and other input
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# Deny Microsoft services to provide advanced suggestions when text is typed into the address bar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer" /v "AllowServicePoweredQSA" /t REG_DWORD /d "0" /f /reg:32
# Disable Enhanced AddressBar Suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer" /v "AllowServicePoweredQSA" /t REG_DWORD /d "0" /f
# Disable Compatibility View
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Internet Explorer\BrowserEmulation" /v "DisableSiteListEditing" /t REG_DWORD /d "1" /f
# Disable Sync of Feeds ^& Slices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds" /v "BackgroundSyncStatus" /t REG_DWORD /d "0" /f
# Turn off FlipAhead Prediction
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\FlipAhead" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable browser geolocation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Geolocation" /v "PolicyDisableGeolocation" /t REG_DWORD /d "1" /f /reg:32
# Turn off Browser Geolocation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Geolocation" /v "PolicyDisableGeolocation" /t REG_DWORD /d "1" /f
# Disable checks on Internet Explorer software updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Infodelivery\Restrictions" /v "NoUpdateCheck" /t REG_DWORD /d "1" /f /reg:32
# Disable First Run Wizard
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Internet Explorer\Main" /v "DisableFirstRunCustomize" /t REG_DWORD /d "1" /f
# Do not help protect me from malicious sites and downloads with SmartScreen Filter
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f /reg:32
# Disable SmartScreen for IE
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Internet Explorer\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# Disable Internet Explorer InPrivate logging
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Safety\PrivacIE" /v "DisableLogging" /t REG_DWORD /d "1" /f
# Turn off the Internet Explorer Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Internet Explorer\SQM" /v "DisableCustomerImprovementProgram" /t REG_DWORD /d "0" /f
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Site Suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f
# Keep New Tabs Empty
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Internet Explorer\TabbedBrowsing" /v "NewTabPageShow" /t REG_DWORD /d "0" /f
# Turn off the Windows Messenger Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Messenger\Client" /v "CEIP" /t REG_DWORD /d "2" /f
# Disable Defender Antivirus service high-priority startup
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Microsoft Antimalware" /v "AllowFastServiceStartup" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus service always-on state
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Microsoft Antimalware" /v "ServiceKeepAlive" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus cloud-based notifications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Microsoft Antimalware\Signature Updates" /v "SignatureDisableNotification" /t REG_DWORD /d "0" /f
# Disable Books Library Updating
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "AllowConfigurationUpdateForBooksLibrary" /t REG_DWORD /d "0" /f
# Turn off Edge (Legacy) Books telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# Don't Update Compatibility Lists
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\BrowserEmulation" /v "MSCompatibilityMode" /t REG_DWORD /d "0" /f
# Set Blank Start Page
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\Internet Settings" /v "ProvisionedHomePages" /t REG_SZ /d "<about:blank>" /f
# Disable automatic start of the Edge browser (1 / 2)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f /reg:32
# Disable Microsoft Edge launch in the background
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f
# Send Do Not Track requests from Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# No Password Auto Complete
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "FormSuggest Passwords" /t REG_SZ /d "no" /f
# Disable First Start Page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventFirstRunPage" /t REG_DWORD /d "1" /f
# Disable Edge (Legacy) Live Tile data collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# No Form Auto Complete
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "Use FormSuggest" /t REG_SZ /d "no" /f
# Turn off SmartScreen in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# Enable Edge (Legacy) SmartScreen warning dismissal
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\PhishingFilter" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Turn off search suggestions in the Edge (Legacy) address bar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Keep New Tabs Empty
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\ServiceUI" /v "AllowWebContentOnNewTabPage" /t REG_DWORD /d "0" /f
# Disable AddressBar (drop down) Suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\ServiceUI" /v "ShowOneBox" /t REG_DWORD /d "0" /f
# Stop Microsoft Edge (Legacy) from preloading the start and new tab pages
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# Disable automatic loading of the "Start and New Tab" page via Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f /reg:32
# Stop Windows Update from offering the Malicious Software Removal Tool
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontOfferThroughWUAU" /t REG_DWORD /d "1" /f
# MRT - Disable the transmission of potentially determined malicious software
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f /reg:32
# Stop the Malicious Software Removal Tool from reporting infections to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f
# Disable AI Training
reg add "HKEY_LOCAL_MACHINE\software\policies\microsoft\office\16.0\common\ai" /v "disabletraining" /t REG_DWORD /d "1" /f
# Do not Report Errors
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\PCHealth\ErrorReporting" /v "DoReport" /t REG_DWORD /d "0" /f
# Turn off Push To Install service
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PushToInstall" /v "DisablePushToInstall" /t REG_DWORD /d "1" /f /reg:32
# Disable Push To Install
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PushToInstall" /v "DisablePushToInstall" /t REG_DWORD /d "1" /f
# Stop Search Companion from downloading content updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SearchCompanion" /v "DisableContentFileUpdates" /t REG_DWORD /d "1" /f
# Turn off automatic speech model updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Speech" /v "AllowSpeechModelUpdate" /t REG_DWORD /d "0" /f
# Disable Certificate Auto Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SystemCertificates\AuthRoot" /v "DisableRootAutoUpdate" /t REG_DWORD /d "1" /f
# Disable outdated Snipping Tool
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\TabletPC" /v "DisableSnippingTool" /t REG_DWORD /d "1" /f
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
# Disable NTP Client
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\TimeProviders\NtpClient" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable OneDrive everywhere
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows" /v  "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus service high-priority startup
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "AllowFastServiceStartup" /t REG_DWORD /d "0" /f
# Turn off Windows Defender Antivirus
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiVirus" /t REG_DWORD /d "1" /f
# Disable routine remediation
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "DisableRoutinelyTakingAction" /t REG_DWORD /d "1" /f
# Disable Potentially Unwanted Application (PUA) protection
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "PUAProtection" /t REG_DWORD /d "0" /f
# Disable randomizing scheduled task times
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "RandomizeScheduleTaskTimes" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus service always-on state
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender" /v "ServiceKeepAlive" /t REG_DWORD /d "0" /f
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
# Remove "Windows Security" system tray icon
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Systray" /v "HideSystray" /t REG_DWORD /d "1" /f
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
# Disable Potentially Unwanted Application (PUA) protection
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\MpEngine" /v "MpEnablePus" /t REG_DWORD /d "0" /f
# Disable protocol recognition
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\NIS" /v "DisableProtocolRecognition" /t REG_DWORD /d "1" /f
# Disable definition retirement
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\NIS\Consumers\IPS" /v "DisableSignatureRetirement" /t REG_DWORD /d "1" /f
# Minimize rate of detection events
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\NIS\Consumers\IPS" /v "ThrottleDetectionEventsRate" /t REG_DWORD /d "10000000" /f
# Disable Windows Defender Cloud Protection
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Policy Manager" /v "AllowCloudProtection" /t REG_DWORD /d "0" /f
# Enable automatically purging items from quarantine folder
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Quarantine" /v "PurgeItemsAfterDelay" /t REG_DWORD /d "1" /f
# Disable behavior monitoring
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableBehaviorMonitoring" /t REG_DWORD /d "1" /f
# Disable Information Protection Control (IPC)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableInformationProtectionControl" /t REG_DWORD /d "1" /f
# Disable intrusion prevention system (IPS)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableIntrusionPreventionSystem" /t REG_DWORD /d "1" /f
# Disable scanning of all downloaded files and attachments
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableIOAVProtection" /t REG_DWORD /d "1" /f
# Disable file and program activity monitoring
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableOnAccessProtection" /t REG_DWORD /d "1" /f
# Disable sending raw write notifications to behavior monitoring
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRawWriteNotification" /t REG_DWORD /d "1" /f
# Turn off Windows Defender real-time monitoring
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d "1" /f
# Disable real-time protection process scanning
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableScanOnRealtimeEnable" /t REG_DWORD /d "1" /f
# Disable scanning files larger than 1 KB (minimum possible)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "IOAVMaxSize" /t REG_DWORD /d "1" /f
# Disable bidirectional scan for incoming and outgoing file and program activities
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "RealTimeScanDirection" /t REG_DWORD /d "1" /f
# Disable running scheduled auto-remediation
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Remediation" /v "Scan_ScheduleDay" /t REG_DWORD /d "8" /f
# Turn off non-critical Windows Security notifications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Reporting" /v "DisableEnhancedNotifications" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus Watson event reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Reporting" /v "DisableGenericRePorts" /t REG_DWORD /d "1" /f
# Minimize Windows software trace preprocessor (WPP Software Tracing)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Reporting" /v "WppTracingLevel" /t REG_DWORD /d "1" /f
# Minimize scanning depth of archive files
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "ArchiveMaxDepth" /t REG_DWORD /d "0" /f
# Minimize file size for scanning archive files
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "ArchiveMaxSize" /t REG_DWORD /d "1" /f
# Minimize CPU usage during scans
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "AvgCPULoadFactor" /t REG_DWORD /d "1" /f
# Disable signature verification before scanning
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "CheckForSignaturesBeforeRunningScan" /t REG_DWORD /d "0" /f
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
# Disable scan heuristics
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableHeuristics" /t REG_DWORD /d "1" /f
# Disable scanning packed executables
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisablePackedExeScanning" /t REG_DWORD /d "1" /f
# Disable scanning removable drives
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Scan" /v "DisableRemovableDriveScanning" /t REG_DWORD /d "1" /f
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
# Disable Defender Antivirus real-time security intelligence updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "RealtimeSignatureDelivery" /t REG_DWORD /d "0" /f
# Disable automatic checks for security intelligence (signature) updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "ScheduleDay" /t REG_DWORD /d "8" /f
# Disable Defender Antivirus cloud-based notifications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "SignatureDisableNotification" /t REG_DWORD /d "0" /f
# Disable catch-up security intelligence (signature) updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "SignatureUpdateCatchupInterval" /t REG_DWORD /d "0" /f
# Minimize checks for security intelligence (signature) updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "SignatureUpdateInterval" /t REG_DWORD /d "24" /f
# Disable startup check for latest virus and spyware security intelligence (signature)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Signature Updates" /v "UpdateOnStartUp" /t REG_DWORD /d "1" /f
# Disable SmartScreen "App Install Control" feature
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\SmartScreen" /v "ConfigureAppInstall" /t REG_SZ /d "Anywhere" /f
# Turn off SmartScreen App Install Control
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\SmartScreen" /v "ConfigureAppInstallControlEnabled" /t REG_DWORD /d "0" /f
# Disable Defender Antivirus "Block at First Sight" feature
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\SpyNet" /v "DisableBlockAtFirstSeen" /t REG_DWORD /d "1" /f
# Remove Windows Defender (Advanced)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus cloud protection reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "LocalSettingOverrideSpynetReporting" /t REG_DWORD /d "0" /f
# Turn off Windows Defender reporting to Microsoft Active Protection Service (SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\SpyNet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# Windows Defender - Disable sending of information about potentially identified safety problems
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f /reg:32
# Windows Defender - Disable the transmission of examples of malicious software
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f /reg:32
# Stop Windows Defender from sending file samples to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f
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
# Disable Defender Antivirus push notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\UX Configuration" /v "Notification_Suppress" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus reboot notifications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\UX Configuration" /v "SuppressRebootNotification" /t REG_DWORD /d "1" /f
# Disable Defender Antivirus interface
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\UX Configuration" /v "UILockdown" /t REG_DWORD /d "1" /f
# Disable controlled folder access
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Controlled Folder Access" /v "EnableControlledFolderAccess" /t REG_DWORD /d "0" /f
# Turn on Windows Defender Network Protection against dangerous websites
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\Network Protection" /v "EnableNetworkProtection" /t REG_DWORD /d "1" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 1 turns Network Protection on, so users and apps are still kept from dangerous websites, while 0 would turn it off
# Disable Mail App
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Mail" /v "ManualLaunchAllowed" /t REG_DWORD /d "0" /f
# Microsoft Windows License Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoAcquireGT" /t REG_DWORD /d "1" /f
# Turn off Windows license checking and its telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoGenTicket" /t REG_DWORD /d "1" /f
# Turn off smart multi-homed name resolution
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DisableSmartNameResolution" /t REG_DWORD /d "1" /f /reg:32
# Disable System Restore
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore" /v "DisableConfig" /t REG_DWORD /d "1" /f
# Disable System Restore
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore" /v "DisableSR" /t REG_DWORD /d "1" /f
# Disable Windows Remote Assistance feature
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowBasic" /t REG_DWORD /d "0" /f
# Disable remote assistance connections to this computer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "fAllowToGetHelp" /t REG_DWORD /d "0" /f
# RDP Unsigned File Warnings - Disable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client" /v "RedirectionWarningDialogVersion" /t REG_DWORD /d "1" /f
# Turn off the Windows advertising ID and personalized ads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f
# Disable Advertising ID to prevent apps from evaluating the ID in different apps (system-wide setting)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f /reg:32
# Disable the application telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Disable API Sampling
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableAPISamping" /t REG_DWORD /d "1" /f
# Disable Application Footprint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableApplicationFootprint" /t REG_DWORD /d "1" /f
# Disable Application Compatibility Engine
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppCompat" /v "DisableEngine" /t REG_DWORD /d "1" /f
# Disable Install Tracing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInstallTracing" /t REG_DWORD /d "1" /f
# Turn off the Program Compatibility Assistant
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisablePCA" /t REG_DWORD /d "1" /f
# Remove "Program Compatibility" tab from file properties (context menu)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppCompat" /v "DisablePropPage" /t REG_DWORD /d "1" /f
# Turn off the Windows Steps Recorder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f
# Disable Steps Recorder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f /reg:32
# Microsoft steps recorder for error reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f /reg:64
# Disable Compatibility Scan for Backed Up Applications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableWin32AppBackup" /t REG_DWORD /d "1" /f
# Stop Windows apps from accessing account information
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessAccountInfo" /t REG_DWORD /d "2" /f
# Disable app access to account information, name, and picture
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessAccountInfo_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to account information, name, and picture
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessAccountInfo_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to account information, name, and picture
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessAccountInfo_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from reading your movements in the background
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessBackgroundSpatialPerception" /t REG_DWORD /d "2" /f
# Disable app access to physical movement
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessBackgroundSpatialPerception_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to physical movement
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessBackgroundSpatialPerception_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to physical movement
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessBackgroundSpatialPerception_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing the calendar
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCalendar" /t REG_DWORD /d "2" /f
# Disable app access to calendar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCalendar_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to calendar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCalendar_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to calendar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCalendar_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing call history
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCallHistory" /t REG_DWORD /d "2" /f
# Disable app access to call history
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCallHistory_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to call history
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCallHistory_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to call history
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCallHistory_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing the camera
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCamera" /t REG_DWORD /d "2" /f
# Disable app access to camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCamera_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCamera_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCamera_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing contacts
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessContacts" /t REG_DWORD /d "2" /f
# Disable app access to your contacts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessContacts_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to your contacts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessContacts_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to your contacts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessContacts_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing email
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessEmail" /t REG_DWORD /d "2" /f
# Disable app access to email
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessEmail_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to email
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessEmail_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to email
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessEmail_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing an eye tracker
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGazeInput" /t REG_DWORD /d "2" /f
# Disable app access to eye tracking
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGazeInput_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to eye tracking
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGazeInput_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to eye tracking
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGazeInput_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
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
# Stop Windows apps from accessing location
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessLocation" /t REG_DWORD /d "2" /f
# Disable app access to location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessLocation_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessLocation_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessLocation_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing messaging
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMessaging" /t REG_DWORD /d "2" /f
# Disable app access to messaging (SMS / MMS)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMessaging_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to messaging (SMS / MMS)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMessaging_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to messaging (SMS / MMS)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMessaging_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing the microphone
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMicrophone" /t REG_DWORD /d "2" /f
# Disable app access to microphone (breaks Sound Recorder)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMicrophone_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to microphone (breaks Sound Recorder)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMicrophone_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to microphone (breaks Sound Recorder)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMicrophone_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing motion data
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMotion" /t REG_DWORD /d "2" /f
# Disable app access to motion activity
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMotion_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to motion activity
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMotion_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to motion activity
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMotion_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing notifications
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessNotifications" /t REG_DWORD /d "2" /f
# Disable app access to notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessNotifications_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessNotifications_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessNotifications_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from making phone calls
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessPhone" /t REG_DWORD /d "2" /f
# Disable app access to phone calls (breaks phone calls through Phone Link)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessPhone_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to phone calls (breaks phone calls through Phone Link)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessPhone_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to phone calls (breaks phone calls through Phone Link)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessPhone_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from controlling radios
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessRadios" /t REG_DWORD /d "2" /f
# Disable app access to radios
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessRadios_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to radios
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessRadios_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to radios
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessRadios_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop apps from using the Windows generative AI models
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessSystemAIModels" /t REG_DWORD /d "2" /f
# Stop Windows apps from accessing tasks
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTasks" /t REG_DWORD /d "2" /f
# Disable app access to tasks
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTasks_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to tasks
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTasks_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to tasks
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTasks_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from accessing trusted devices
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTrustedDevices" /t REG_DWORD /d "2" /f
# Disable app access to trusted devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTrustedDevices_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to trusted devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTrustedDevices_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to trusted devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTrustedDevices_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable access to voice activation on this machine
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice" /t REG_DWORD /d "2" /f /reg:32
# Turn off voice activation for apps
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice" /t REG_DWORD /d "2" /f
# Disable app access to voice activation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to voice activation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to voice activation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Turn off voice activation for apps while the system is locked
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoiceAboveLock" /t REG_DWORD /d "2" /f
# Disable app access to voice activation on locked system
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoiceAboveLock_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to voice activation on locked system
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoiceAboveLock_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to voice activation on locked system
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoiceAboveLock_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from reading diagnostic information about other apps
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsGetDiagnosticInfo" /t REG_DWORD /d "2" /f
# Disable app access to information about other apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsGetDiagnosticInfo_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to information about other apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsGetDiagnosticInfo_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to information about other apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsGetDiagnosticInfo_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Stop Windows apps from running in the background
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsRunInBackground" /t REG_DWORD /d "2" /f
# Disable app access to background activity (breaks Cortana, Search, live tiles, notifications)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsRunInBackground_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to background activity (breaks Cortana, Search, live tiles, notifications)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsRunInBackground_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to background activity (breaks Cortana, Search, live tiles, notifications)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsRunInBackground_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to non-coupled devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices" /t REG_DWORD /d "2" /f /reg:32
# Stop Windows apps from syncing with devices
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices" /t REG_DWORD /d "2" /f
# Disable app access to unpaired wireless devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices_ForceAllowTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to unpaired wireless devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices_ForceDenyTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Disable app access to unpaired wireless devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices_UserInControlOfTheseApps" /t REG_MULTI_SZ /d "\0" /f
# Restrict Bluetooth pairing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Bluetooth" /v "AllowBluetooth" /t REG_DWORD /d "0" /f
# Disable content that is optimised for the cloud
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableCloudOptimizedContent" /t REG_DWORD /d "1" /f /reg:32
# Disable Cloud Optimized Content
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableCloudOptimizedContent" /t REG_DWORD /d "1" /f
# Turn off cloud consumer account state content
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableConsumerAccountStateContent" /t REG_DWORD /d "1" /f /reg:32
# Turn off cloud consumer account state content
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableConsumerAccountStateContent" /t REG_DWORD /d "1" /f
# Turn off Windows tips
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableSoftLanding" /t REG_DWORD /d "1" /f
# Do not use diagnostic data for tailored experiences
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f /reg:32
# Disable Tailored Experiences
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
# Disable Third Party Suggestions
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d "1" /f
# Turn off Microsoft consumer experiences, such as tips and app suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# Disable Windows Spotlight (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f /reg:32
# Turn off Windows Spotlight
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f
# Disable wireless display (Miracast/WiDi)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Connect" /v "AllowProjectionToPC" /t REG_DWORD /d "0" /f
# Disable option of password display
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f /reg:32
# Hide the password reveal button
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f
# Disable SmartScreen web content checking for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# Windows update sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f /reg:64
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads the Delivery Optimization policy from HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization, so this key has no effect
# Disable Auto Suggest
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f
# Disable legacy WCM policy calls
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings" /v "CallLegacyWCMPolicies" /t REG_DWORD /d "0" /f
# Disable SSLv3 fallback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings" /v "EnableSSL3Fallback" /t REG_DWORD /d "0" /f
# Disable certificate error ignoring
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
# Disable Cloud Notification
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoCloudApplicationNotification" /t REG_DWORD /d "1" /f
# Disable app notifications (toast notifications) system-wide
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotification" /t REG_DWORD /d "1" /f /reg:32
# Disable commercial usage of collected data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowCommercialDataPipeline" /t REG_DWORD /d "0" /f
# Disable processing of Desktop Analytics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowDesktopAnalyticsProcessing" /t REG_DWORD /d "0" /f
# Keep the device name out of Windows telemetry data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowDeviceNameInTelemetry" /t REG_DWORD /d "0" /f
# Disable Update Compliance processing of diagnostics data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowUpdateComplianceProcessing" /t REG_DWORD /d "0" /f
# Disable diagnostics data processing for Business cloud
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowWUfBCloudProcessing" /t REG_DWORD /d "0" /f
# Turn off OneSettings downloads of cloud configuration
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DataCollection" /v "DisableOneSettingsDownloads" /t REG_DWORD /d "1" /f
# Disable Windows diagnostic data level notifications on first login or when changes are made
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DisableTelemetryOptInChangeNotification" /t REG_DWORD /d "1" /f /reg:32
# Turn off Windows feedback notifications and tips
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Disable feedback notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f /reg:32
# Limit collection of additional diagnostic logs
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitDiagnosticLogCollection" /t REG_DWORD /d "1" /f /reg:32
# Limit diagnostic log collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitDiagnosticLogCollection" /t REG_DWORD /d "1" /f
# Limit crash dump collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitDumpCollection" /t REG_DWORD /d "1" /f
# Windows Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitEnhancedDiagnosticDataWindowsAnalytics" /t REG_DWORD /d "0" /f
# Disable collection of Edge browsing data for Desktop Analytics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "MicrosoftEdgeDataOptIn" /t REG_DWORD /d "0" /f
# Disable Windows Update Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads the Delivery Optimization policy from HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization, so this key has no effect
# Disable System Guard startup verification
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "ConfigureSystemGuardLaunch" /t REG_DWORD /d "2" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "EnableVirtualizationBasedSecurity" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "HVCIMATRequired" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "HypervisorEnforcedCodeIntegrity" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard" /v "RequirePlatformSecurityFeatures" /t REG_DWORD /d "0" /f
# Disable Windows Update driver download server
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DriverSearching" /v "DriverServerSelection" /t REG_DWORD /d "1" /f
# Stop File Explorer from showing office.com files
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableGraphRecentItems" /t REG_DWORD /d "1" /f
# Disable Search "Auto Suggestions" in the File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f /reg:32
# Turn off Bing search suggestions in the Windows search box
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# Disable local search history (breaks recent suggestions)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableSearchHistory" /t REG_DWORD /d "1" /f
# Disable the thumbnail cache for pictures ( 1 / 2 )
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableThumbsDBOnNetworkFolders" /t REG_DWORD /d "1" /f /reg:32
# Hide "AI Actions" menu in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideAIActionsMenu" /t REG_DWORD /d "1" /f /reg:64
# Disable AI actions in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideAIActionsMenu" /t REG_DWORD /d "1" /f
# Hide recent items in Start
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideRecentlyAddedApps" /t REG_DWORD /d "1" /f
# Disable Website Recommendations in Recommended Section
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "HideRecommendedPersonalizedSites" /t REG_DWORD /d "1" /f
# Disable AutoPlay and AutoRun
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoAutoplayfornonVolume" /t REG_DWORD /d "1" /f
# Enable Data Execution Prevention (DEP)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoDataExecutionPrevention" /t REG_DWORD /d "0" /f
# No prompting if default shortcuts should be changed when a new app is installed
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoNewAppAlert" /t REG_DWORD /d "1" /f /reg:32
# Disable the "Look For An App In The Store" option
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoUseStoreOpenWith" /t REG_DWORD /d "1" /f
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Gwx" /v "DisableGwx" /t REG_DWORD /d "1" /f /reg:32
# Disable Handwriting Error Reports
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\HandwritingErrorReport" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f
# Disable handwriting recognition error reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f /reg:32
# Turn off handwriting error reports
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f
# Disable "Always install with elevated privileges" in Windows Installer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Installer" /v "AlwaysInstallElevated" /t REG_DWORD /d "0" /f
# Turn off Windows location services
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Global location features are enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f /reg:64
# Turn off Windows location services
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocationScripting" /t REG_DWORD /d "1" /f
# Turn off sensors and their telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableSensors" /t REG_DWORD /d "1" /f
# Sensors
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableSensors" /t REG_DWORD /d "1" /f /reg:64
# Turn off Windows location services
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableWindowsLocationProvider" /t REG_DWORD /d "1" /f
# Disable the Windows location provider system-wide via policy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableWindowsLocationProvider" /t REG_DWORD /d "1" /f /reg:32
# Prevent network traffic from merely opening the maps settings page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AllowUntriggeredNetworkTrafficOnSettingsPage" /t REG_DWORD /d "0" /f /reg:32
# Turn off unsolicited map downloads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AllowUntriggeredNetworkTrafficOnSettingsPage" /t REG_DWORD /d "0" /f
# Disable automatic download and update of map data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AutoDownloadAndUpdateMapData" /t REG_DWORD /d "0" /f /reg:32
# Turn off automatic map downloads and updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AutoDownloadAndUpdateMapData" /t REG_DWORD /d "0" /f
# Turn off cloud sync of text messages
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Messaging" /v "AllowMessageSync" /t REG_DWORD /d "0" /f
# Disable passive connectivity tests (breaks internet connection status)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator" /v "DisablePassivePolling" /t REG_DWORD /d "1" /f
# Turn off the internet tests of the Network Connectivity Status Indicator
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator" /v "NoActiveProbe" /t REG_DWORD /d "1" /f
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSync" /t REG_DWORD /d "1" /f /reg:32
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableFileSync" /t REG_DWORD /d "1" /f /reg:64
# Disable OneDrive usage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSync" /t REG_DWORD /d "1" /f
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableLibrariesDefaultSaveToOneDrive" /t REG_DWORD /d "1" /f /reg:64
# Microsoft OneDrive
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableMeteredNetworkFileSync" /t REG_DWORD /d "0" /f /reg:64
# Run Windows10Debloater (Community)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /v "OneDrive" /t REG_SZ /d "DisableFileSyncNGSC" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program writes a value named OneDrive holding the text DisableFileSyncNGSC, while the policy needs DisableFileSyncNGSC set to 1
# Prevent OneDrive from generating network traffic before user sign-in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f /reg:64
# Disable Privacy Settings Experience at Sign-in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OOBE" /v "DisablePrivacyExperience" /t REG_DWORD /d "1" /f /reg:32
# Set LockScreen Image
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "LockScreenImage" /t REG_SZ /d "C:\windows\web\screen\lockscreen.jpg" /f
# Enable LockScreen Image
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "LockScreenOverlaysDisabled" /t REG_DWORD /d "1" /f
# Disable the lock screen before login
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /t REG_DWORD /d "1" /f /reg:64
# Skip the lock screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /t REG_DWORD /d "1" /f
# Turn off the camera on the lock screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d "1" /f
# Turn off the camera on the lock screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d "1" /f /reg:64
# Disable receipt of Windows preview builds
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "AllowBuildPreview" /t REG_DWORD /d "0" /f
# Disable Microsoft feature trials
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "EnableConfigFlighting" /t REG_DWORD /d "0" /f
# Disable Microsoft feature trials
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "EnableExperimentation" /t REG_DWORD /d "0" /f
# Disable Registration
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Registration Wizard Control" /v "NoRegistration" /t REG_DWORD /d "1" /f
# Turn off the Microsoft Support Diagnostic Tool (MSDT)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\ScriptedDiagnosticsProvider\Policy" /v "DisableQueryRemoteServer" /t REG_DWORD /d "0" /f
# Disable "Application" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Disable "Application" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Disable "App Sync" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Disable "App Sync" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Disable "Credentials" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Disable "Credentials" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Disable "Desktop Theme" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Disable "Desktop Theme" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Disable "Personalization" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Disable "Personalization" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Disable syncing your settings in Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f /reg:32
# Turn off syncing of your settings
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Disable syncing your settings in Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f /reg:32
# Stop users from turning settings sync back on
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Disable "Start Layout" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Disable "Start Layout" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Disable all settings synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSyncOnPaidNetwork" /t REG_DWORD /d "1" /f
# Disable "Web Browser" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Disable "Web Browser" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Disable "Windows" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Disable "Windows" setting synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Disable backup of Windows settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "EnableWindowsBackup" /t REG_DWORD /d "0" /f
# Disable all settings synchronization
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "SyncPolicy" /t REG_DWORD /d "5" /f
# Do not Update Disk Health Model
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\StorageHealth" /v "AllowDiskHealthModelUpdates" /t REG_DWORD /d "0" /f
# Disable Storage Sense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\StorageSense" /v "AllowStorageSenseGlobal" /t REG_DWORD /d "0" /f
# Automatically close applications with no visible user interface during the shutdown
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowBlockingAppsAtShutdown" /t REG_DWORD /d "0" /f /reg:64
# Turn off Microsoft clipboard history
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowClipboardHistory" /t REG_DWORD /d "0" /f
# Disable clipboard history (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowClipboardHistory" /t REG_DWORD /d "0" /f /reg:32
# Disable clipboard synchronisation to other devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowCrossDeviceClipboard" /t REG_DWORD /d "0" /f /reg:32
# Turn off clipboard sync across devices
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "AllowCrossDeviceClipboard" /t REG_DWORD /d "0" /f
# Disable online tips
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowOnlineTips" /t REG_DWORD /d "0" /f
# Microsoft Clipboard Cloud Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "CloudClipboardAutomaticUpload" /t REG_DWORD /d "0" /f
# Logon Screen Acrylic Blur
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableAcrylicBackgroundOnLogon" /t REG_DWORD /d "0" /f
# Enable Data Execution Prevention (DEP)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableHHDEP" /t REG_DWORD /d "0" /f
# Disable lock screen app notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLockScreenAppNotifications" /t REG_DWORD /d "1" /f
# Disable App Uri Handlers
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "EnableAppUriHandlers" /t REG_DWORD /d "0" /f
# Turn off continuing experiences on other devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableCdp" /t REG_DWORD /d "0" /f
# Microsoft Clipboard Cloud Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableCloudClipboard" /t REG_DWORD /d "0" /f
# Don't Update Fonts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableFontProviders" /t REG_DWORD /d "0" /f
# Disable connecting the PC to mobile devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableMmx" /t REG_DWORD /d "0" /f
# Turn off Windows Defender SmartScreen
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\System" /v "EnableSmartScreen" /t REG_DWORD /d "0" /f
# Disable the "Stand By" state
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "HiberbootEnabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off publishing of user activities, part of Windows telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
# Disable the publishing of user activities
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f /reg:32
# Enable SmartScreen warning dismissal for apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "ShellSmartScreenLevel" /t REG_SZ /d "Warn" /f
# Turn off uploading of user activities
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f
# Disable the activity history (timeline)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f /reg:32
# Stop sharing handwriting data with Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
# Prevent the determined handwriting data from being passed on to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f /reg:32
# Handwriting data sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f /reg:64
# Disable Teredo Tunneling
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TCPIP\v6Transition" /v "Teredo_State" /t REG_SZ /d "Disabled" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Disabled turns off Teredo, the tunnel that carries IPv6 traffic over IPv4, which is a network setting rather than a privacy one
# Disable "Windows Connect Now" wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "DisableFlashConfigRegistrar" /t REG_DWORD /d "0" /f
# Disable "Windows Connect Now" wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "DisableInBand802DOT11Registrar" /t REG_DWORD /d "0" /f
# Disable "Windows Connect Now" wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "DisableUPnPRegistrar" /t REG_DWORD /d "0" /f
# Disable "Windows Connect Now" wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "DisableWPDRegistrar" /t REG_DWORD /d "0" /f
# Disable "Windows Connect Now" wizard
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars" /v "EnableRegistrars" /t REG_DWORD /d "0" /f
# Disable "Windows Connect Now" wizard
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WCN\UI" /v "DisableWcnUi" /t REG_DWORD /d "1" /f
# Turn off PerfTrack, the performance tracking tool
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}" /v "ScenarioExecutionEnabled" /t REG_DWORD /d "0" /f
# Deny Windows to automatically send memory dumps for OS-generated error reports
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "AutoApproveOSDumps" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f /reg:32
# Turn off Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Deny error reporting to send "additional data"
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f /reg:32
# Microsoft Windows 11 Feeds Diagnostics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# Turn off news and interests on the taskbar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
# Hide "News and interests" button on the taskbar (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f /reg:32
# Disable the Cloud as source for the search function and Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f /reg:32
# Turn off cloud search in Windows search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f
# Turn off Cortana above the lock screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortanaAboveLock" /t REG_DWORD /d "0" /f
# Disable indexing of encrypted items
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowIndexingEncryptedStoresOrItems" /t REG_DWORD /d "0" /f
# Stop Windows search and Cortana from using location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f
# Do not let Cortana use location services
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic language detection when indexing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AlwaysUseAutoLangDetection" /t REG_DWORD /d "0" /f
# Disable Bing in Windows Search
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Windows reads BingSearchEnabled from HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search, not from this policy key
# Share only anonymous data from Windows search (Search Privacy)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchPrivacy" /t REG_DWORD /d "3" /f
# Turn off web results in Windows search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f
# Do not search online and do not include web results
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f /reg:32
# Turn off web results in Windows search on metered connections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /t REG_DWORD /d "0" /f
# Disable Search Box Suggestions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f
# Turn off web search in Windows search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# Do not search online and do not include web results
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f /reg:32
# Turn off search highlights in Windows search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "EnableDynamicContentInWSB" /t REG_DWORD /d "0" /f
# Disable remote access to search index
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "PreventRemoteQueries" /t REG_DWORD /d "1" /f
# Disable iFilters and protocol handlers
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "PreventUnwantedAddIns" /t REG_SZ /d " " /f
# Disable Windows Recall (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f /reg:64
# Turn off Windows Recall
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f
# Turn off Windows Recall and its AI data analysis
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Disable Windows Recall (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f /reg:32
# Turn off Click to Do
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableClickToDo" /t REG_DWORD /d "1" /f
# Disable AI-powered assistant in Windows Settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableSettingsAgent" /t REG_DWORD /d "1" /f /reg:64
# Turn off the AI agent in Settings search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableSettingsAgent" /t REG_DWORD /d "1" /f
# Disable Recall
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Turn off Windows Copilot
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f
# Disable Windows Copilot (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f /reg:32
# Disable optional updates (including preview updates)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "AllowOptionalContent" /t REG_DWORD /d "0" /f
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
# Defer Windows feature upgrades
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferUpgrade" /t REG_DWORD /d "1" /f
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableOSUpgrade" /t REG_DWORD /d "1" /f /reg:32
# Disable safeguards for feature updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableWUfBSafeguards" /t REG_DWORD /d "1" /f
# DoNotConnectToWindowsUpdateInternetLocations
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DoNotConnectToWindowsUpdateInternetLocations" /t REG_DWORD /d "1" /f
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
# Disable optional updates (including preview updates)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetAllowOptionalContent" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetComplianceDeadlineForFU" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetComplianceDeadlineForQU" /t REG_DWORD /d "1" /f
# Keep Update Pause Available
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetDisablePauseUXAccess" /t REG_DWORD /d "0" /f
# Block major Windows updates
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WindowsUpdate" /v "TargetReleaseVersion" /t REG_DWORD /d "1" /f
# UpdateServiceUrlAlternate
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "UpdateServiceUrlAlternate" /t REG_SZ /d "\" \"" /f
# Do Not Restart Devices Automatically
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AlwaysAutoRebootAtScheduledTime" /t REG_DWORD /d "0" /f
# Disable basic authentication in WinRM
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WinRM\Client" /v "AllowBasic" /t REG_DWORD /d "0" /f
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
# No Windows Tips
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WindowsInkWorkspace" /v "AllowSuggestedAppsInWindowsInkWorkspace" /t REG_DWORD /d "0" /f
# Don't Auto Update Apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" /v "AutoDownload" /t REG_DWORD /d "2" /f
# Disable Store Apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" /v "DisableStoreApps" /t REG_DWORD /d "1" /f
# Turn off the Mozilla Firefox default browser agent
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableDefaultBrowserAgent" /t REG_DWORD /d "1" /f
# Mozilla Firefox: Studies
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableFirefoxStudies" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 0 leaves Firefox studies turned on, the opposite of what this rule and its own macOS and Linux twin ask for
# Turn off Mozilla Firefox telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Mozilla Firefox: Default Browser
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DontCheckDefaultBrowser" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 0 means Firefox still checks whether it is the default browser, the opposite of what this rule and its own macOS and Linux twin ask for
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
# TrendMicro Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\TrendMicro\UniClient\1700\UBM" /v "UBMEnable" /t REG_DWORD /d "0" /f
# Disable insecure connections from .NET apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\.NETFramework\v2.0.50727" /v "SchUseStrongCrypto" /t REG_DWORD /d "1" /f
# Enable secure connections for legacy .NET apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\.NETFramework\v2.0.50727" /v "SystemDefaultTlsVersions" /t REG_DWORD /d "1" /f
# Disable insecure connections from .NET apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\.NETFramework\v4.0.30319" /v "SchUseStrongCrypto" /t REG_DWORD /d "1" /f
# Enable secure connections for legacy .NET apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\.NETFramework\v4.0.30319" /v "SystemDefaultTlsVersions" /t REG_DWORD /d "1" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Turn off the Visual Studio Customer Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Disable participation in Visual Studio Customer Experience Improvement Program (VSCEIP)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\17.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Wifi Sense
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f /reg:64
# Turn off Advertising ID for Relevant Ads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Automatic driver update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:64
# Disable Automatic Driver Update
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f
# Disable SmartScreen checks for apps and files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f
# Remove "Pictures" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{0ddd015d-b06c-45d5-8c4c-f59713854639}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove outdated "3D Objects" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{31C0DD25-9439-4F12-BF41-7FF4EDA38722}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Videos" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{35286a68-3c57-41a1-bbb1-0eae73d76c95}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Downloads" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{7d83ee9b-2244-4e70-b1f5-5393042af1e4}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Music" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{a0c69a99-21c8-4671-8703-7934162fcf1d}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Desktop" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{B4BFCC3A-DB2C-424C-B029-7FE99A87C641}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Remove "Documents" folder from This PC in File Explorer
reg add "HKEY_LOCAL_MACHINE\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{f42ee2d3-909f-4907-8871-4c22fc0bf756}\PropertyBag" /v "ThisPCPolicy" /t REG_SZ /d "Hide" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" /v "DisableRoutinelyTakingAction" /t REG_DWORD /d "1" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d "1" /f
# Start Menu Previous Layout - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\FeatureManagement\Overrides\8\3036241548" /v "EnabledState" /t REG_DWORD /d "1" /f
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f /reg:32
# Turn off the DiagTrack AutoLogger as part of removing telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable location for this device
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f /reg:32
# Disable the Program Compatibility Assistant - reboot required to take effect
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\PcaSvc" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Speed Up Shutdown
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control" /v "WaitToKillServiceTimeout" /t REG_SZ /d "1000" /f
# Disable Automatic Device Encryption
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\BitLocker" /v "PreventDeviceEncryption" /t REG_DWORD /d "1" /f
# Disable Kernel Crash Dumps
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\CrashControl" /v "CrashDumpEnabled" /t REG_DWORD /d "0" /f
# Show details on the blue screen instead of the sad face
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\CrashControl" /v "DisableEmoticon" /t REG_DWORD /d "1" /f
# Show detailed error code in case of a Blue Screen
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\CrashControl" /v "DisplayParameters" /t REG_DWORD /d "1" /f /reg:32
# Show details on the blue screen instead of the sad face
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\CrashControl" /v "DisplayParameters" /t REG_DWORD /d "1" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "EnableVirtualizationBasedSecurity" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "Locked" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "Mandatory" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "NoLock" /t REG_DWORD /d "1" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "RequireMicrosoftSignedBootChain" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "RequirePlatformSecurityFeatures" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "Unlocked" /t REG_DWORD /d "1" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "HVCIMATRequired" /t REG_DWORD /d "0" /f
# Disable virtualization-based security (VBS)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "Locked" /t REG_DWORD /d "0" /f
# Disable System Guard startup verification
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\SystemGuard" /v "Enabled" /t REG_DWORD /d "0" /f
# Enable Long Paths
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\FileSystem" /v "LongPathsEnabled" /t REG_DWORD /d "1" /f
# Enable Hardware Accelerated GPU Scheduling
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d "2" /f
# Disable insecure "LM ^& NTLM" protocols
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /v "LmCompatibilityLevel" /t REG_DWORD /d "5" /f
# Disable storage of the LAN Manager password hashes
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /v "NoLMHash" /t REG_DWORD /d "1" /f
# Disable anonymous enumeration of shares
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\LSA" /v "restrictanonymous" /t REG_DWORD /d "1" /f
# Disable unauthorized user account discovery (anonymous SAM enumeration)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /v "restrictanonymoussam" /t REG_DWORD /d "1" /f
# Disable message "Windows cannot connect to all network drives".
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\NetworkProvider" /v "RestoreConnection" /t REG_DWORD /d "0" /f /reg:32
# Disable the "Hibernate" state
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Hibernation
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f
# S3 Sleep
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "PlatformAoAcOverride" /t REG_DWORD /d "0" /f
# Disable Power Throttling
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v "PowerThrottlingOff" /t REG_DWORD /d "1" /f
# Disable Windows Remote Assistance feature
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Remote Assistance" /v "fAllowFullControl" /t REG_DWORD /d "0" /f
# Turn off Remote Assistance connections to this computer
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Remote Assistance" /v "fAllowToGetHelp" /t REG_DWORD /d "0" /f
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
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\Triple DES 168" /v "Enabled" /t REG_DWORD /d "0" /f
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
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.0\Client" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "DTLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.0\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "DTLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.0\Server" /v "Enabled" /t REG_DWORD /d "0" /f
# Enable secure "DTLS 1.2" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.2\Client" /v "DisabledByDefault" /t REG_DWORD /d "0" /f
# Enable secure "DTLS 1.2" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.2\Client" /v "Enabled" /t REG_DWORD /d "1" /f
# Enable secure "DTLS 1.2" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.2\Server" /v "DisabledByDefault" /t REG_DWORD /d "0" /f
# Enable secure "DTLS 1.2" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\DTLS 1.2\Server" /v "Enabled" /t REG_DWORD /d "1" /f
# Disable insecure "SSL 2.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "SSL 2.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "SSL 2.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "SSL 2.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "SSL 3.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "SSL 3.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "SSL 3.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "SSL 3.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "TLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "TLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "TLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "TLS 1.0" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "TLS 1.1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "TLS 1.1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable insecure "TLS 1.1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server" /v "DisabledByDefault" /t REG_DWORD /d "1" /f
# Disable insecure "TLS 1.1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server" /v "Enabled" /t REG_DWORD /d "0" /f
# Enable secure "TLS 1.3" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Client" /v "DisabledByDefault" /t REG_DWORD /d "0" /f
# Enable secure "TLS 1.3" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Client" /v "Enabled" /t REG_DWORD /d "1" /f
# Enable secure "TLS 1.3" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Server" /v "DisabledByDefault" /t REG_DWORD /d "0" /f
# Enable secure "TLS 1.3" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.3\Server" /v "Enabled" /t REG_DWORD /d "1" /f
# Block apps hidden in the firmware of the PC (WPBT)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager" /v "DisableWpbtExecution" /t REG_DWORD /d "1" /f
# Registry Backup (Daily Task 12:30am) - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Configuration Manager" /v "BackupCount" /t REG_DWORD /d "2" /f
# Registry Backup (Daily Task 12:30am) - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Configuration Manager" /v "EnablePeriodicBackup" /t REG_DWORD /d "1" /f
# Enable Structured Exception Handling Overwrite Protection (SEHOP)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "DisableExceptionChainValidation" /t REG_DWORD /d "0" /f
# Delete virtual memory pagefile at shutdown
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "ClearPageFileAtShutdown" /t REG_DWORD /d "1" /f /reg:32
# Mitigate Spectre Variant 2 and Meltdown in host operating system
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "FeatureSettingsOverrideMask" /t REG_DWORD /d "3" /f
# Disable Hibernation
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v "HiberbootEnabled" /t REG_DWORD /d "0" /f
# Hibernation - Disable
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Session Manager\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryDeviceHealthEnabled" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryErrorDataEnabled" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryPerformanceEnabled" /t REG_DWORD /d "0" /f
# Disable remote connections to this computer
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Terminal Server" /v "fDenyTSConnections" /t REG_DWORD /d "1" /f
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f /reg:32
# Turn off the AutoLogger-Diagtrack-Listener telemetry logger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Defender boot logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger" /v "Start" /t REG_DWORD /d "0" /f
# Disable Windows Defender boot logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger" /v "Start" /t REG_DWORD /d "0" /f
# Delete Keylogger and Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\SQMLogger" /v "Start" /t REG_DWORD /d "0" /f
# Disable "Adobe Acrobat Update Service" service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AdobeARMservice" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Adobe Update Service" service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\adobeupdateservice" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Application Experience service (AeLookupSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AeLookupSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable GameDVR and Broadcast User Service (BcastDVRUserService)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BcastDVRUserService" /v "Start" /t REG_DWORD /d "4" /f
# Disable background clipboard data collection (`cbdhsvc`) (breaks clipboard history and sync)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\cbdhsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable background clipboard data collection (`cbdhsvc`) (breaks clipboard history and sync)
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "cbdhsvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Disable Connected Devices Platform Service (CDPSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CDPSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Connected Devices Platform User Service (CDPUserSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CDPUserSvc" /v "Start" /t REG_DWORD /d "4" /f
# Trim background services by setting them to manual or disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CscService" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Dropbox Update Service" services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dbupdate" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Dropbox Update Service" services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dbupdatem" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Data Collection Publishing Service (DcpSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DcpSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Microsoft Diagnostics Hub Standard Collector Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Diagnostic Execution Service (diagsvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Delivery Optimization service (DoSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DoSvc" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Disable Delivery Optimization service (breaks Windows Update ^& Store downloads)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DoSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Microsoft Edge update service (edgeupdate)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\edgeupdate" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Microsoft Edge update service (edgeupdatem)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\edgeupdatem" /v "Start" /t REG_DWORD /d "4" /f
# Delete Keylogger and Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ERSVC" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Google Update Service" services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\gupdate" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Google Update Service" services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\gupdatem" /v "Start" /t REG_DWORD /d "4" /f
# HP Touch Point Analytics
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HPTouchpointAnalyticsService" /v "Start" /t REG_DWORD /d "4" /f
# Disable hidden remote file access via administrative shares (breaks remote system management software)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters" /v "AutoShareWks" /t REG_DWORD /d "0" /f
# Disable anonymous access to named pipes and shares
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanManServer\Parameters" /v "restrictnullsessaccess" /t REG_DWORD /d "1" /f
# Disable insecure "SMBv1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters" /v "SMBv1" /t REG_DWORD /d "0" /f
# Disable insecure "SMBv1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lanmanworkstation" /v "DependOnService" /t REG_MULTI_SZ /d "bowser\0mrxsmb20\0nsi" /f
# Turn off location tracking and the Geolocation service (lfsvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off Windows location services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
# Disable location for this device
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f /reg:32
# Disable LicenseManager Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LicenseManager" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Logitech Gaming Registry Service"
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LogiRegistryService" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Data Loss Prevention (DLP) service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MDDlpSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Messaging Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MessagingService" /v "Start" /t REG_DWORD /d "4" /f
# Disable Messaging Service
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "MessagingService_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Disable insecure "SMBv1" protocol
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\mrxsmb10" /v "Start" /t REG_DWORD /d "4" /f
# Disable Secure Boot driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MsSecCore" /v "Start" /t REG_DWORD /d "4" /f
# Disable security event monitoring
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MsSecFlt" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Security WFP callout driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MsSecWfp" /v "Start" /t REG_DWORD /d "4" /f
# Disable Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ndu" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Network List Service (NLS)" service (breaks connectivity status, network identification, network connection icon, connectivity with some Microsoft apps)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\netprofm" /v "Start" /t REG_DWORD /d "4" /f
# Disable Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NetTcpPortSharing" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Network Location Awareness (NLA)" service (breaks auto-reconnect, connectivity status, network identification)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Internet polling to check online status
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f /reg:32
# Turn off the active Internet connectivity tests (NCSI)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f
# Disable passive connectivity tests (breaks internet connection status)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "PassivePollPeriod" /t REG_DWORD /d "0" /f
# Turn off Nvidia telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup" /v "SendTelemetryData" /t REG_DWORD /d "0" /f
# Turn off the Nvidia Telemetry Container service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NvTelemetryContainer" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Sync Host service (OneSyncSvc), part of the OneDrive and sync settings
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft OneDrive - Remove
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Sync Host
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "OneSyncSvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft OneDrive
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc_Session1" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: per user copies of OneSyncSvc are named OneSyncSvc_ plus a random suffix, so no service called OneSyncSvc_Session1 exists
# Disable the Program Compatibility Assistant - reboot required to take effect
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Disable "Program Compatibility Assistant Service" (`PcaSvc`)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc" /v "Start" /t REG_DWORD /d "4" /f
# Contact Data
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PimIndexMaintenanceSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Razer Game Scanner Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Razer Game Scanner Service" /v "Start" /t REG_DWORD /d "4" /f
# Disable Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteAccess" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Remote Registry service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteRegistry" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Retail Demo service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\retaildemo" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows Security Service (SecurityHealthService)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /v "Start" /t REG_DWORD /d "4" /f
# Disable NFC (Near Field Communication)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SEMgrSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# Turn off the Windows Defender Advanced Threat Protection service (Sense)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v "Start" /t REG_DWORD /d "4" /f
# Disable System Guard kernel monitoring
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SgrmAgent" /v "Start" /t REG_DWORD /d "4" /f
# Disable System Guard communication hub
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SgrmBroker" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Internet Connection Sharing service (SharedAccess)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SharedAccess" /v "Start" /t REG_DWORD /d "4" /f
# Delete Keylogger and Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SSDPSRV" /v "Start" /t REG_DWORD /d "4" /f
# OpenSSH Server - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ssh-agent" /v "Start" /t REG_DWORD /d "2" /f
# OpenSSH Server - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\sshd" /v "Start" /t REG_DWORD /d "2" /f
# Trim background services by setting them to manual or disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\StorSvc" /v "Start" /t REG_DWORD /d "3" /f
# Disable the Superfetch service!
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SysMain" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Intel Computing Improvement Program
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SystemUsageReportSvc_QUEENCREEK" /v "Start" /t REG_DWORD /d "4" /f
# Disable Services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TrkWks" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the User Data Storage service (UnistoreSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UnistoreSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable User Data Storage
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UnistoreSvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Delete Keylogger and Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UPNPHOST" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the User Data Access service (UserDataSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UserDataSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable User Data Access
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "UserDataSvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Visual Studio Standard Collector Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VSStandardCollectorService150" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows Biometric service (WbioSrvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WbioSrvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Defender Antivirus boot driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdBoot" /v "Start" /t REG_DWORD /d "4" /f
# Disable Defender Antivirus minifilter driver
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdFilter" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Microsoft Defender Antivirus Network Inspection System Driver" service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisDrv" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# Turn off the Windows Defender Antivirus Network Inspection service (WdNisSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\webthreatdefsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\webthreatdefusersvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable SmartScreen Enhanced Phishing Protection Web background services
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "webthreatdefusersvc_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Turn off Windows Error Reporting support (wercplsupport)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows Error Reporting Service (WerSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wersvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable WiFi Direct
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WFDSConMgrSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Defender
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# Turn off the Windows Defender Antivirus service (WinDefend)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "Start" /t REG_DWORD /d "4" /f
# Delete Keylogger and Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinHttpAutoProxySvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows Insider Service (wisvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wisvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows Media Player Network Sharing Service (WMPNetworkSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WMPNetworkSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Push Notifications
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WpnService" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows Push Notifications User Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WpnUserService" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Push Notifications
for /f "delims=" %%K in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /k /f "WpnUserService_" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows Security Center service (wscsvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wscsvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Windows Search service (WSearch)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Xbox Live Auth Manager service (XblAuthManager)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Xbox Live Game Save service (XblGameSave)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /v "Start" /t REG_DWORD /d "4" /f
# Turn off the Xbox Live Networking Service (XboxNetApiSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off automatic map updates
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Maps" /v "AutoUpdateEnabled" /t REG_DWORD /d "0" /f
# Num Lock on Startup
reg add "HKEY_USERS\.Default\Control Panel\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d "2" /f
# Stop sharing updates and apps with other computers (Delivery Optimization)
reg add "HKEY_USERS\S-1-5-20\Software\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Settings" /v "DownloadMode" /t REG_DWORD /d "0" /f

# Clear event logs in Event Viewer application
for /f "tokens=*" %%i in ('wevtutil.exe el') DO (echo Deleting event log: "%%i" & wevtutil.exe cl %1 "%%i")
# Clear event logs in Event Viewer application
wevtutil sl Microsoft-Windows-LiveId/Operational /ca:O:BAG:SYD:(A;;0x1;;;SY)(A;;0x5;;;BA)(A;;0x1;;;LA)
# Disable NET Core CLI telemetry
setx DOTNET_CLI_TELEMETRY_OPTOUT 1
# Remove the controversial `default0` user
net user defaultuser0 /delete 2>nul
# Remove Windows product key from registry
cscript.exe //nologo "%SYSTEMROOT%\System32\slmgr.vbs" /cpky
# Set NTP (time) server to `pool.ntp.org`
w32tm /config /syncfromflags:manual /manualpeerlist:"0.pool.ntp.org 1.pool.ntp.org 2.pool.ntp.org 3.pool.ntp.org"
# Set NTP (time) server to `pool.ntp.org`
w32tm /config /update
# Set NTP (time) server to `pool.ntp.org`
w32tm /resync
