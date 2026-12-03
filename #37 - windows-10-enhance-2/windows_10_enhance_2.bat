chcp 65001 >nul
# Settings ^> Privacy ^> General ^> Let apps use advertising ID... =^> Off; Settings ^> Privacy ^> General ^> Let apps use my advertising ID... =^> Off
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /f
# Settings ^> Personalization ^> Lock screen ^> Background =^> Picture
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Lock Screen\Creative" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags" /v "UpgradeEligible" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Appraiser" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\TelemetryController" /f
# Settings ^> Privacy ^> General ^> Let apps use advertising ID... =^> Off; Settings ^> Privacy ^> General ^> Let apps use my advertising ID... =^> Off
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /f
# Disable pre-release features or settings =^> Disabled
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "EnableExperimentation" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\Diagtrack-Listener" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\SQMLogger" /f

# Onedrive =^> Uninstall
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy ^> Settings ^> View advanced settings ^> Send Do Not Track requests =^> On
reg add "HKEY_CLASSES_ROOT\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Microsoft Edge Legacy ^> Settings ^> View advanced settings ^> Show search and site suggestions... =^> Off
reg add "HKEY_CLASSES_ROOT\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy ^> Settings ^> View advanced settings ^> Have Cortana assist me... =^> Off
reg add "HKEY_CLASSES_ROOT\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\ServiceUI" /v "EnableCortana" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy ^> Settings ^> Open new tabs with =^> Top sites
reg add "HKEY_CLASSES_ROOT\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\ServiceUI" /v "NewTabPageDisplayOption" /t REG_DWORD /d "1" /f
# Onedrive =^> Uninstall
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}\ShellFolder" /v "Attributes" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> General ^> Let websites provide locally relevant content... =^> Off
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
# Settings ^> System ^> Clipboard ^> Automatic syncing =^> Never automatically sync text that I copy; Settings ^> System ^> Clipboard ^> Paste text on your other devices... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Clipboard" /v "CloudClipboardAutomaticUpload" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Clipboard ^> Save multiple items to the clipboard to use later... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Clipboard" /v "EnableClipboardHistory" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Clipboard ^> Automatic syncing =^> Never automatically sync text that I copy; Settings ^> System ^> Clipboard ^> Paste text on your other devices... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Clipboard" /v "EnableCloudClipboard" /t REG_DWORD /d "0" /f
# Settings ^> Gaming ^> TruePlay ^> TruePlay =^> Off
reg add "HKEY_CURRENT_USER\Software\Microsoft\Games" /v "EnableXBGM" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Diagnostics ^& feedback ^> Send inking and typing data to Microsoft... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Speech, inking, ^& typing ^> Turn off speech services and typing suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# Internet Explorer ^> Internet Options ^> Advanced ^> Security\Send Do Not Track requests to sites... =^> On
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Internet Explorer ^> Internet Options ^> Advanced ^> Browsing\Enable Suggested Sites =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f
# To turn off Messaging cloud sync
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Messaging" /v "CloudServiceSyncEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Ease of Access ^> Narrator ^> Help make Narrator better =^> Off; Settings ^> Ease of Access ^> Narrator ^> Send additional diagnostic and performance data... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Narrator\NoRoam" /v "DetailedFeedback" /t REG_DWORD /d "0" /f
# Settings ^> Ease of Access ^> Narrator ^> Get image descriptions, page titles, and popular links =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Narrator\NoRoam" /v "OnlineServicesEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Speech, inking, ^& typing ^> Turn off speech services and typing suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Diagnostics ^& feedback ^> Windows should ask for my feedback =^> Never
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Diagnostics ^& feedback ^> Windows should ask for my feedback =^> Never
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_QWORD /d "0" /f
# Settings ^> Privacy ^> Location ^> Location service =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> General ^> Let apps use advertising ID... =^> Off; Settings ^> Privacy ^> General ^> Let apps use my advertising ID... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Background apps ^> Let apps run in the background =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
# Settings ^> Devices ^> Bluetooth ^& other devices ^> Show notifications to connect using Swift Pair =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Bluetooth" /v "QuickPair" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Calendar ^> Allow apps to access your calendar =^> Off; Settings ^> Privacy ^> Calendar ^> Let apps access my calendar =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Messaging ^> Allow apps to read or send messages =^> Off; Settings ^> Privacy ^> Messaging ^> Let apps read or send messages (text or MMS) =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Contacts ^> Allow apps to access your contacts =^> Off; Settings ^> Privacy ^> Contacts ^> Let apps access my contacts =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Email ^> Allow apps to access your email =^> Off; Settings ^> Privacy ^> Email ^> Let apps access and send email =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Microphone ^> Allow apps to access your microphone =^> Off; Settings ^> Privacy ^> Microphone ^> Let apps use my microphone =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Call history ^> Allow apps to access your call history =^> Off; Settings ^> Privacy ^> Call history ^> Let apps access my call history =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Account info ^> Allow apps to access your account info =^> Off; Settings ^> Privacy ^> Account info ^> Let apps access my name, picture, and other account info =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Tasks =^> Off; Settings ^> Privacy ^> Tasks ^> Allow apps to access your tasks =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Camera ^> Allow apps to access your camera =^> Off; Settings ^> Privacy ^> Camera ^> Let apps use my camera hardware =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> System ^> Shared experiences ^> I can share or receive content from =^> My devices only; Settings ^> System ^> Shared experiences ^> I can share or receive from =^> My devices only
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "CdpSessionUserAuthzPolicy" /t REG_DWORD /d "1" /f
# Settings ^> System ^> Shared experiences ^> Let apps on other devices (including linked phones and tablets) open and message... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "CdpSessionUserAuthzPolicy" /t REG_DWORD /d "1" /f
# Settings ^> System ^> Shared experiences ^> Share content with a nearby device by using Bluetooth and Wi-Fi =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "CdpSessionUserAuthzPolicy" /t REG_DWORD /d "1" /f
# Settings ^> System ^> Shared experiences ^> I can share or receive content from =^> My devices only; Settings ^> System ^> Shared experiences ^> I can share or receive from =^> My devices only
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Let apps on other devices (including linked phones and tablets) open and message... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Share content with a nearby device by using Bluetooth and Wi-Fi =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "NearShareChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> I can share or receive content from =^> My devices only; Settings ^> System ^> Shared experiences ^> I can share or receive from =^> My devices only
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "RomeSdkChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Let apps on other devices (including linked phones and tablets) open and message... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "RomeSdkChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Share content with a nearby device by using Bluetooth and Wi-Fi =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CDP" /v "RomeSdkChannelUserAuthzPolicy" /t REG_DWORD /d "0" /f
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
# Settings ^> Personalization ^> Lock screen ^> Background =^> Picture
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Personalization ^> Lock screen ^> Get fun facts, tips, and more... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenOverlayEnabled" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Notifications ^& actions ^> Get tips, tricks, and suggestions... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SoftLandingEnabled" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Notifications ^& actions ^> Show me the Windows welcome experience... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-310093Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Personalization ^> Taskbar ^> Show My People app suggestions =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314563Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Personalization ^> Lock screen ^> Get fun facts, tips, and more... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Personalization ^> Start ^> Occasionally show suggestions in Start =^> Off; Settings ^> Personalization ^> Start ^> Show suggestions occasionally in Start =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Notifications ^& actions ^> Get tips, tricks, and suggestions... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> General ^> Show me suggested content in the Settings app =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> General ^> Show me suggested content in the Settings app =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353694Enabled" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Multitasking ^> Show suggestions occasionally in Timeline =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353698Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Personalization ^> Start ^> Occasionally show suggestions in Start =^> Off; Settings ^> Personalization ^> Start ^> Show suggestions occasionally in Start =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Other devices ^> Communicate with unpaired devices =^> Off; Settings ^> Privacy ^> Other devices ^> Let your apps automatically share and sync info with... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Messaging ^> Allow apps to read or send messages =^> Off; Settings ^> Privacy ^> Messaging ^> Let apps read or send messages (text or MMS) =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{21157C1F-2651-4CC1-90CA-1F28B02263F6}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> App diagnostics ^> Let apps access diagnostic information =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Microphone ^> Allow apps to access your microphone =^> Off; Settings ^> Privacy ^> Microphone ^> Let apps use my microphone =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Notifications ^> =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{52079E78-A92B-413F-B213-E8FE35712E72}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Contacts ^> Allow apps to access your contacts =^> Off; Settings ^> Privacy ^> Contacts ^> Let apps access my contacts =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{7D7E8402-7C54-4821-A34E-AEEFD62DED93}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Call history ^> Allow apps to access your call history =^> Off; Settings ^> Privacy ^> Call history ^> Let apps access my call history =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{8BC668CF-7728-45BD-93F8-CF2B3B41D7AB}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Email ^> Allow apps to access your email =^> Off; Settings ^> Privacy ^> Email ^> Let apps access and send email =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{9231CB4C-BF57-4AF3-8C55-FDA7BFCC04C5}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Messaging ^> Allow apps to read or send messages =^> Off; Settings ^> Privacy ^> Messaging ^> Let apps read or send messages (text or MMS) =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{992AFA70-6F47-4148-B3E9-3003349C1548}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Radios ^> Let apps control radios =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{A8804298-2D5F-42E3-9531-9C8C39EB29CE}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Location ^> Location service =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Account info ^> Allow apps to access your account info =^> Off; Settings ^> Privacy ^> Account info ^> Let apps access my name, picture, and other account info =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{C1D23ACC-752B-43E5-8448-8D0E519CD6D6}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Calendar ^> Allow apps to access your calendar =^> Off; Settings ^> Privacy ^> Calendar ^> Let apps access my calendar =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{D89823BA-7180-4B81-B50C-7E471E6121A3}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Tasks =^> Off; Settings ^> Privacy ^> Tasks ^> Allow apps to access your tasks =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E390DF20-07DF-446D-B962-F5C953062741}" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Camera ^> Allow apps to access your camera =^> Off; Settings ^> Privacy ^> Camera ^> Let apps use my camera hardware =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f
# File Explorer ^> Folder Options ^> View ^> Hide extensions for known file types =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f
# File Explorer ^> Folder Options ^> View ^> Hide protected operating system files (Recommended) =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSuperHidden" /t REG_DWORD /d "1" /f
# File Explorer ^> Folder Options ^> View ^> Show sync provider notifications =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> General ^> Let Windows track app launches... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
# Settings ^> Devices ^> Pen ^& Windows Ink ^> Show recommended app suggestions =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\PenWorkspace" /v "PenWorkspaceAppSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy related
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptIn" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Diagnostics ^& feedback ^> Let Microsoft offer you tailored experiences... =^> Off; Settings ^> Privacy ^> Diagnostics ^& feedback ^> Let Microsoft provide more tailored experiences... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Search ^> Permissions ^& History ^> Allow Windows Search to provide results from your work or school account. =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsAADCloudSearchEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Search ^> Permissions ^& History ^> To improve your search suggestions, let Windows Search store your search history... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDeviceSearchHistoryEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Search ^> Permissions ^& History ^> Allow Windows Search to provide results from your Microsoft account. =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsMSACloudSearchEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\AppSync" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\AppSync" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\DesktopTheme" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\DesktopTheme" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\PackageState" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\PackageState" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\StartLayout" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\StartLayout" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Language preferences =^> Off; Settings ^> Accounts ^> Sync your settings ^> Other Windows settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Passwords =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Accounts ^> Sync your settings ^> Sync settings =^> Off; Settings ^> Accounts ^> Sync your settings ^> Theme =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> I can share or receive content from =^> My devices only; Settings ^> System ^> Shared experiences ^> I can share or receive from =^> My devices only
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Let apps on other devices (including linked phones and tablets) open and message... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Shared experiences ^> Share content with a nearby device by using Bluetooth and Wi-Fi =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f
# Settings ^> System ^> Notifications ^& actions ^> Suggest ways I can finish setting up my device... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\UserProfileEngagement" /v "ScoobeSystemSettingEnabled" /t REG_DWORD /d "0" /f
# Turn off Help Experience Improvement Program =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Assistance\Client\1.0" /v "NoImplicitFeedback" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable Microsoft Search in Bing suggestions in the address bar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Ads setting for sites with intrusive ads =^> BlockAds
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AdsSettingForIntrusiveAdsSites" /t REG_DWORD /d "2" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Suggest similar pages when a webpage can't be found =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Suggest similar pages when a webpage can't be found =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Suggest similar sites when a website can't be found =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> System ^> Continue running background apps when Microsoft Edge is closed =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enables background updates to the list of available templates for Collections and other features that use templates =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundTemplateListUpdatesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Browser sign-in settings =^> Disable; Microsoft Edge ^> Profile ^> Sign in =^> Disabled; Microsoft Edge ^> Settings ^> Profiles ^> Sign in =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BrowserSignin" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Use built-in DNS client =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BuiltInDnsClientEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure Do Not Track =^> Enabled; Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Send "Do Not Track" requests =^> On
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure Online Text To Speech =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureOnlineTextToSpeech" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Set Microsoft Edge as default browser =^> Disabled; Microsoft Edge ^> Would you like to set Microsoft Edge as your default browser? Set as default =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Send required and optional diagnostic data about browser usage =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DiagnosticData" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Help improve Microsoft products by sending optional diagnostic data... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DiagnosticData" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Microsoft collects required diagnostic data... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DiagnosticData" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Shopping in Microsoft Edge Enabled =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Cast\Enable Google Cast =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EnableMediaRouter" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Control communication with the Experimentation and Configuration Service =^> ConfigurationsOnlyMode
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ExperimentationAndConfigurationServiceControl" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Control communication with the Experimentation and Configuration Service =^> RestrictedMode
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ExperimentationAndConfigurationServiceControl" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Force synchronization of browser data and do not show the sync consent prompt =^> Do not automatically start sync and show the sync consent
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ForceSync" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Allow Google Cast to connect to Cast devices on all IP addresses =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MediaRouterCastAllowAllIPs" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable usage and crash-related data reporting =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Startup, home page and new tab page\Hide the default top sites from the new tab page =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageHideDefaultTopSites" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> New tab page ^> Preload the new tab page for a faster experience =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure whether a user always has a default profile automatically signed in with their work or school account =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NonRemovableProfileEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Allow websites to query for available payment methods =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Allow sites to check if you have payment methods saved =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Allow personalization of ads, search and news by sending browsing history to Microsoft =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Improve your web experience by allowing Microsoft to use your browsing history... =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable Proactive Authentication =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ProactiveAuthEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable full-tab promotional content =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PromotionalTabsEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable resolution of navigation errors using a web service =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable resolution of navigation errors using a web service =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Use a web service to help resolve navigation errors =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable search suggestions =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable search suggestions =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Address bar and search ^> Show me search and site suggestions using my typed characters =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Send site information to improve Microsoft services =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Cast\Show the cast icon in the toolbar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowCastIconInToolbar" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Show Microsoft Rewards experiences =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowMicrosoftRewards" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Show Microsoft Office shortcut in favorites bar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ShowOfficeShortcutInFavoritesBar" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure Speech Recognition =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SpeechRecognitionEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Content settings\Choose whether users can receive customized background images and text, suggestions, notifications, and tips for Microsoft services =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SpotlightExperiencesAndRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> New tab ^> Page Settings ^> Advanced ^> New tab tips =^> Off; Microsoft Edge ^> New tab ^> Page Settings ^> Page layout Custom ^> Content =^> Content off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SpotlightExperiencesAndRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Performance\Enable startup boost =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Suppress the unsupported OS warning =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SuppressUnsupportedOSWarning" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Disable synchronization of data using Microsoft sync services =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Block tracking of users' web-browsing activity =^> Strict; Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Tracking prevention =^> Strict
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable Translate =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Allow user feedback =^> Disabled; Microsoft Edge ^> Help and feedback ^> Send feedback =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Appearance ^> Show feedback button =^> Off
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f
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
# Group Policy ^> User Configuration\Administrative Templates\Control Panel\Regional and Language Options\Handwriting personalization\Turn off automatic learning =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Control Panel\Regional and Language Options\Handwriting personalization\Turn off automatic learning =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Internet Explorer\Allow Microsoft services to provide enhanced suggestions as the user types in the Address Bar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer" /v "AllowServicePoweredQSA" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\RSS Feeds\Turn off background synchronization for feeds and Web Slices =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds" /v "BackgroundSyncStatus" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Internet Explorer\Internet Control Panel\Advanced Page\Turn off the flip ahead with page prediction feature =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\FlipAhead" /v "Enabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Internet Explorer\Turn off browser geolocation =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Geolocation" /v "PolicyDisableGeolocation" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Internet Explorer\Internet Control Panel\Advanced Page\Always send Do Not Track header =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Telemetry related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\SQM" /v "DisableCustomerImprovementProgram" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Internet Explorer\Turn on Suggested Sites =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f
# Telemetry related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Messenger\Client" /v "CEIP" /t REG_DWORD /d "2" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Microsoft Edge\Allow configuration updates for the Books Library =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "AllowConfigurationUpdateForBooksLibrary" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# Allow Microsoft Edge to pre-launch at Windows startup, when the system is idle, and each time Microsoft Edge is closed =^> Prevent pre-launching
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AlwaysEnableBooksLibrary" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Microsoft Edge\Configure Do Not Track =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Microsoft Edge Legacy related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Microsoft Edge\Configure search suggestions in Address bar =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Allow Microsoft Edge to start and load the Start and New Tab page at Windows startup and each time Microsoft Edge is closed =^> Prevent tab preloading
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Cloud Content\Configure Windows spotlight on lock screen =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "ConfigureWindowsSpotlight" /t REG_DWORD /d "2" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Cloud Content\Do not use diagnostic data for tailored experiences =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
# Windows Spotlight related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Cloud Content\Turn off all Windows spotlight features =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f
# Windows Spotlight related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnActionCenter" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Cloud Content\Turn off Windows Spotlight on Settings =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnSettings" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Cloud Content\Turn off the Windows Welcome Experience =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightWindowsWelcomeExperience" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Start Menu and Taskbar\Notifications\Turn Off notifications network usage =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoCloudApplicationNotification" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Data Collection and Preview Builds\Allow Telemetry =^> 0 - Security
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Turn off feature advertisement balloon notifications =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoBalloonFeatureAdvertisements" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Location and Sensors\Turn off location =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Turn off handwriting personalization data sharing =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "AutoApproveOSDumps" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassDataThrottling" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassNetworkCostThrottling" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassPowerThrottling" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultConsent" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Windows Media Player related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventCDDVDMetadataRetrieval" /t REG_DWORD /d "1" /f
# Windows Media Player related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventCodecDownload" /t REG_DWORD /d "1" /f
# Windows Media Player related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventMusicFileMetadataRetrieval" /t REG_DWORD /d "1" /f
# Windows Media Player related
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventRadioPresetsRetrieval" /t REG_DWORD /d "1" /f
# Settings ^> Privacy ^> Diagnostics ^& feedback ^> Send inking and typing data to Microsoft... =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Internet Explorer ^> Internet Options ^> Advanced ^> Security\Send Do Not Track requests to sites... =^> On
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\OneDrive\Prevent OneDrive from generating network traffic until the user signs in to OneDrive =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f
# Settings ^> Network ^& Internet ^> Wi-Fi ^> Connect to networks shared by my contacts =^> Off; Settings ^> Network ^& Internet ^> Wi-Fi ^> Connect to suggested open hotspots =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "value" /t REG_DWORD /d "0" /f
# Settings ^> Network ^& Internet ^> Wi-Fi ^> Find paid plans for suggested open hotspots near me =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "value" /t REG_DWORD /d "0" /f
# Settings ^> Network ^& Internet ^> Wi-Fi ^> Connect to networks shared by my contacts =^> Off; Settings ^> Network ^& Internet ^> Wi-Fi ^> Connect to suggested open hotspots =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "value" /t REG_DWORD /d "0" /f
# Settings ^> Network ^& Internet ^> Wi-Fi ^> Find paid plans for suggested open hotspots near me =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "value" /t REG_DWORD /d "0" /f
# Settings ^> Update ^& Security ^> Find my device ^> Find my device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Settings\FindMyDevice" /v "LocationSyncEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Speech\Allow Automatic Update of Speech Data =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Speech_OneCore\Preferences" /v "ModelDownloadAllowed" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\IE" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\IE" /v "SqmLoggerRunning" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\Reliability" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\Reliability" /v "SqmLoggerRunning" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\SQMClient\Windows" /v "DisableOptinExperience" /t REG_DWORD /d "1" /f
# Settings ^> Network ^& Internet ^> Wi-Fi ^> Connect to networks shared by my contacts =^> Off; Settings ^> Network ^& Internet ^> Wi-Fi ^> Connect to suggested open hotspots =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# Settings ^> Network ^& Internet ^> Wi-Fi ^> Find paid plans for suggested open hotspots near me =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Appraiser" /v "HaveUploadedForTarget" /t REG_DWORD /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /v "DontRetryOnError" /t REG_DWORD /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /v "IsCensusDisabled" /t REG_DWORD /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /v "TaskEnableRun" /t REG_DWORD /d "1" /f
# Settings ^> Accounts ^> Sign-in options ^> Use my sign-in info to automatically finish setting up my device... =^> Off
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon\UserARSO\%%~S" /v "OptOut" /t REG_DWORD /d "1" /f
# Settings ^> Privacy ^> General ^> Let apps use advertising ID... =^> Off; Settings ^> Privacy ^> General ^> Let apps use my advertising ID... =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Calendar ^> Calendar access for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Messaging ^> Messaging access for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Contacts ^> Contacts access for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Email ^> Email access for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Microphone ^> Microphone access for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Call history ^> Call history access for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Account info ^> Account info access for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Tasks ^> Tasks access for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Privacy ^> Camera ^> Camera access for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Settings ^> Update ^& Security ^> Windows Update ^> Advanced options ^> Delivery Optimization ^> Allow downloads from other PCs =^> On, PCs on my local network
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f
# Settings ^> Update ^& Security ^> Windows Update ^> Advanced options ^> Delivery Optimization ^> Allow downloads from other PCs =^> On, PCs on my local network
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Settings" /v "DownloadMode" /t REG_SZ /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "DiagTrackAuthorization" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Diagnostics ^& feedback ^> Choose how much data you send to Microsoft =^> Security; Settings ^> Privacy ^> Diagnostics ^& feedback ^> Select how much data you send to Microsoft =^> Security
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptIn" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Control Panel\Allow Online Tips =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "AllowOnlineTips" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Logon Options\Sign-in last interactive user automatically after a system-initiated restart =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "DisableAutomaticRestartSignOn" /t REG_DWORD /d "1" /f
# Local Security Policy ^> Local Policies\Security Options\Interactive logon: Display user information when the session is locked =^> User display name only
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "DontDisplayLockedUserId" /t REG_DWORD /d "2" /f
# Allow Microsoft accounts to be optional =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "MSAOptional" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Text Input\Improve inking and typing recognition =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\TextInput" /v "AllowLinguisticDataCollection" /t REG_DWORD /d "0" /f
# Settings ^> Privacy ^> Diagnostics ^& feedback ^> Let Microsoft offer you tailored experiences... =^> Off; Settings ^> Privacy ^> Diagnostics ^& feedback ^> Let Microsoft provide more tailored experiences... =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Update ^& Security ^> Windows Update ^> Advanced options ^> Choose the branch readiness level... =^> Semi-Annual Channel
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "BranchReadinessLevel" /t REG_DWORD /d "16" /f
# Settings ^> Update ^& Security ^> Windows Update ^> Advanced options ^> Choose the branch readiness level... =^> Semi-Annual Channel
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "InsiderProgramEnabled" /t REG_DWORD /d "0" /f
# Settings ^> Network ^& Internet ^> Wi-Fi ^> Let me use Online Sign-Up to get connected =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WlanSvc\AnqpCache" /v "OsuRegistrationStatus" /t REG_DWORD /d "0" /f
# Telemetry related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\AppV\CEIP" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable Microsoft Search in Bing suggestions in the address bar =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Ads setting for sites with intrusive ads =^> BlockAds
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AdsSettingForIntrusiveAdsSites" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Suggest similar pages when a webpage can't be found =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Suggest similar pages when a webpage can't be found =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Suggest similar sites when a website can't be found =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Continue running background apps after Microsoft Edge closes =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> System ^> Continue running background apps when Microsoft Edge is closed =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundModeEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enables background updates to the list of available templates for Collections and other features that use templates =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BackgroundTemplateListUpdatesEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Browser sign-in settings =^> Disable; Microsoft Edge ^> Profile ^> Sign in =^> Disabled; Microsoft Edge ^> Settings ^> Profiles ^> Sign in =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BrowserSignin" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Use built-in DNS client =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BuiltInDnsClientEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure Do Not Track =^> Enabled; Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Send "Do Not Track" requests =^> On
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure Online Text To Speech =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureOnlineTextToSpeech" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Set Microsoft Edge as default browser =^> Disabled; Microsoft Edge ^> Would you like to set Microsoft Edge as your default browser? Set as default =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Send required and optional diagnostic data about browser usage =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DiagnosticData" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Help improve Microsoft products by sending optional diagnostic data... =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DiagnosticData" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Microsoft collects required diagnostic data... =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DiagnosticData" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Shopping in Microsoft Edge Enabled =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Cast\Enable Google Cast =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EnableMediaRouter" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Control communication with the Experimentation and Configuration Service =^> ConfigurationsOnlyMode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ExperimentationAndConfigurationServiceControl" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Control communication with the Experimentation and Configuration Service =^> RestrictedMode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ExperimentationAndConfigurationServiceControl" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Force synchronization of browser data and do not show the sync consent prompt =^> Do not automatically start sync and show the sync consent
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ForceSync" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Allow Google Cast to connect to Cast devices on all IP addresses =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MediaRouterCastAllowAllIPs" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable usage and crash-related data reporting =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Startup, home page and new tab page\Hide the default top sites from the new tab page =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPageHideDefaultTopSites" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Startup, home page and new tab page\Enable preload of the new tab page for faster rendering =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> New tab page ^> Preload the new tab page for a faster experience =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NewTabPagePrerenderEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure whether a user always has a default profile automatically signed in with their work or school account =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NonRemovableProfileEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Allow websites to query for available payment methods =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Allow sites to check if you have payment methods saved =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Allow personalization of ads, search and news by sending browsing history to Microsoft =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Improve your web experience by allowing Microsoft to use your browsing history... =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable Proactive Authentication =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ProactiveAuthEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable full-tab promotional content =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PromotionalTabsEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable resolution of navigation errors using a web service =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable resolution of navigation errors using a web service =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Use a web service to help resolve navigation errors =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable search suggestions =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable search suggestions =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Address bar and search ^> Show me search and site suggestions using my typed characters =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Send site information to improve Microsoft services =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Cast\Show the cast icon in the toolbar =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowCastIconInToolbar" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Show Microsoft Rewards experiences =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowMicrosoftRewards" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Show Microsoft Office shortcut in favorites bar =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ShowOfficeShortcutInFavoritesBar" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure Speech Recognition =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SpeechRecognitionEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Content settings\Choose whether users can receive customized background images and text, suggestions, notifications, and tips for Microsoft services =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SpotlightExperiencesAndRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> New tab ^> Page Settings ^> Advanced ^> New tab tips =^> Off; Microsoft Edge ^> New tab ^> Page Settings ^> Page layout Custom ^> Content =^> Content off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SpotlightExperiencesAndRecommendationsEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Performance\Enable startup boost =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Suppress the unsupported OS warning =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SuppressUnsupportedOSWarning" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Disable synchronization of data using Microsoft sync services =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Block tracking of users' web-browsing activity =^> Strict; Microsoft Edge ^> Settings ^> Privacy, search, and services ^> Tracking prevention =^> Strict
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Enable Translate =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Allow user feedback =^> Disabled; Microsoft Edge ^> Help and feedback ^> Send feedback =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f
# Microsoft Edge ^> Settings ^> Appearance ^> Show feedback button =^> Off
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f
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
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Find My Device\Turn On/Off Find My Device =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\FindMyDevice" /v "AllowFindMyDevice" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Control Panel\Regional and Language Options\Allow input personalization =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Control Panel\Regional and Language Options\Allow users to enable online speech recognition services =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Control Panel\Regional and Language Options\Handwriting personalization\Turn off automatic learning =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Control Panel\Regional and Language Options\Handwriting personalization\Turn off automatic learning =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Internet Explorer\Allow Microsoft services to provide enhanced suggestions as the user types in the Address Bar =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer" /v "AllowServicePoweredQSA" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\RSS Feeds\Turn off background synchronization for feeds and Web Slices =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds" /v "BackgroundSyncStatus" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Internet Explorer\Internet Control Panel\Advanced Page\Turn off the flip ahead with page prediction feature =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\FlipAhead" /v "Enabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Internet Explorer\Turn off browser geolocation =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Geolocation" /v "PolicyDisableGeolocation" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Internet Explorer\Internet Control Panel\Advanced Page\Always send Do Not Track header =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Telemetry related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\SQM" /v "DisableCustomerImprovementProgram" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Internet Explorer\Turn on Suggested Sites =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f
# Telemetry related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Messenger\Client" /v "CEIP" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Microsoft Edge\Allow configuration updates for the Books Library =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "AllowConfigurationUpdateForBooksLibrary" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# Allow Microsoft Edge to pre-launch at Windows startup, when the system is idle, and each time Microsoft Edge is closed =^> Prevent pre-launching
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f
# Microsoft Edge Legacy related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AlwaysEnableBooksLibrary" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Microsoft Edge\Configure Do Not Track =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Microsoft Edge Legacy related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Microsoft Edge\Configure search suggestions in Address bar =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# Allow Microsoft Edge to start and load the Start and New Tab page at Windows startup and each time Microsoft Edge is closed =^> Prevent tab preloading
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# Turn off Malicious Software Removal Tool telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "AllOrNone" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "DoReport" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "IncludeKernelFaults" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "IncludeMicrosoftApps" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "IncludeShutdownErrs" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting" /v "IncludeWindowsApps" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting\DW" /v "DWNoFileCollection" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting\DW" /v "DWNoSecondLevelCollection" /t REG_DWORD /d "1" /f
# Telemetry related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Defender Antivirus\Security Intelligence Updates\Allow real-time security intelligence updates based on reports to Microsoft MAPS =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Signature Updates" /v "RealTimeSignatureDelivery" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Defender Antivirus\Security Intelligence Updates\Allow notifications to disable security intelligence based reports to Microsoft MAPS =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Signature Updates" /v "SignatureDisableNotification" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Defender Antivirus\MAPS\Configure the 'Block at First Sight' feature =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "DisableBlockAtFirstSeen" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Defender Antivirus\MAPS\Configure local setting override for reporting to Microsoft Active Protection Service (MAPS) =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "LocalSettingOverrideSpynetReporting" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Defender Antivirus\MAPS\Join Microsoft MAPS =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Defender Antivirus\MAPS\Send file samples when further analysis is required =^> Never Send
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Software Protection Platform\Turn off KMS Client Online AVS Validation =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoGenTicket" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\User Profiles\Turn off the advertising ID =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f
# Telemetry related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f
# Telemetry related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access account information =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessAccountInfo" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access user movements while running in the background =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessBackgroundSpatialPerception" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access the calendar =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCalendar" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access call history =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCallHistory" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access the camera =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessCamera" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access contacts =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessContacts" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access email =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessEmail" /t REG_DWORD /d "2" /f
# Let Windows apps access an eye tracker device =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessGazeInput" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access location =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessLocation" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access messaging =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMessaging" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access the microphone =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMicrophone" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access motion =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessMotion" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access notifications =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessNotifications" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps make phone calls =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessPhone" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps control radios =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessRadios" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access Tasks =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsAccessTasks" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps activate with voice =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps activate with voice while the system is locked =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoiceAboveLock" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps access diagnostic information about other apps =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsGetDiagnosticInfo" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps run in the background =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsRunInBackground" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps communicate with unpaired devices =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\App Privacy\Let Windows apps sync with devices =^> Force Deny
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Cloud Content\Do not show Windows tips =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableSoftLanding" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Cloud Content\Turn off Microsoft consumer experiences =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# Allow device name to be sent in Windows diagnostic data =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowDeviceNameInTelemetry" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Data Collection and Preview Builds\Allow Telemetry =^> 0 - Security
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Configure telemetry opt-in change notifications.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DisableTelemetryOptInChangeNotification" /t REG_DWORD /d "1" /f
# Configure telemetry opt-in setting user interface. =^> Disable telemetry opt-in Settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DisableTelemetryOptInSettingsUx" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Data Collection and Preview Builds\Do not show feedback notifications =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Limit Enhanced diagnostic data to the minimum required by Windows Analytics =^> Disable Windows Analytics collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitEnhancedDiagnosticDataWindowsAnalytics" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Delivery Optimization\Download Mode =^> LAN (1)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DODownloadMode" /t REG_DWORD /d "1" /f
# Select a method to restrict Peer Selection =^> Subnet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DORestrictPeerSelectionBy" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\Device Installation\Prevent device metadata retrieval from the Internet =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Settings" /v "DisableSendGenericDriverNotFoundToWER" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Settings" /v "DisableSendRequestAdditionalSoftwareToWER" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Location and Sensors\Turn off location =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Turn off Windows Location Provider =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableWindowsLocationProvider" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Maps\Turn off unsolicited network traffic on the Offline Maps settings page =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AllowUntriggeredNetworkTrafficOnSettingsPage" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Maps\Turn off Automatic Download and Update of Map Data =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AutoDownloadAndUpdateMapData" /t REG_DWORD /d "0" /f
# Allow Message Service Cloud Sync =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Messaging" /v "AllowMessageSync" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\OneDrive\Prevent the usage of OneDrive for file storage =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Control Panel\Personalization\Force a specific default lock screen image =^> Turn off fun facts, tips, tricks, and more on lock screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "LockScreenOverlaysDisabled" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Data Collection and Preview Builds\Toggle user control over Insider builds =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "AllowBuildPreview" /t REG_DWORD /d "0" /f
# Disable pre-release features or settings =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds" /v "EnableConfigFlighting" /t REG_DWORD /d "0" /f
# Microsoft Support Diagnostic Tool: Turn on MSDT interactive communication with support provider =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\ScriptedDiagnosticsProvider\Policy" /v "DisableQueryRemoteServer" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableApplicationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableAppSyncSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableCredentialsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableDesktopThemeSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisablePersonalizationSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableStartLayoutSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWebBrowserSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSync" /t REG_DWORD /d "2" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync app settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync Apps =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync browser settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync desktop personalization =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync other Windows settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync passwords =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync personalize =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Sync your settings\Do not sync start settings =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableWindowsSettingSyncUserOverride" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\OS Policies\Allow Clipboard History =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowClipboardHistory" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\OS Policies\Allow Clipboard synchronization across devices =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowCrossDeviceClipboard" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\Logon\Block user from showing account details on sign-in =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "BlockUserFromShowingAccountDetailsOnSignin" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\Group Policy\Continue experiences on this device =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableCdp" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\Group Policy\Phone-PC linking on this device =^> Disabled; Settings ^> Phone =^> Disable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableMmx" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\OS Policies\Allow publishing of User Activities =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\System\OS Policies\Allow upload of User Activities =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f
# Turn off handwriting personalization data sharing =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
# Enable/Disable PerfTrack =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}" /v "ScenarioExecutionEnabled" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "AutoApproveOSDumps" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassDataThrottling" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassNetworkCostThrottling" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "BypassPowerThrottling" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultConsent" /t REG_DWORD /d "0" /f
# Error Reporting related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Consent" /v "DefaultOverrideBehavior" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Search\Allow Cloud Search =^> Disable Cloud Search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Search\Allow Cortana =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Search\Allow search and Cortana to use location =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Search\Set what information is shared in Search =^> Anonymous info
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchPrivacy" /t REG_DWORD /d "3" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Search\Don't search the web or display web results in Search =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Search\Do not allow web search =^> Enabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Update\Windows Update for Business\Select when Preview Builds and Feature Updates are received =^> Semi-Annual Channel
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WindowsUpdate" /v "BranchReadinessLevel" /t REG_DWORD /d "16" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Update\Windows Update for Business\Select when Preview Builds and Feature Updates are received =^> Semi-Annual Channel
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdates" /t REG_DWORD /d "1" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Update\Windows Update for Business\Select when Preview Builds and Feature Updates are received =^> Semi-Annual Channel
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\WindowsUpdate" /v "DeferFeatureUpdatesPeriodinDays" /t REG_DWORD /d "90" /f
# Configure Automatic Updates =^> Notify for download and auto install
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /t REG_DWORD /d "2" /f
# Configure Automatic Updates =^> Notify for download and auto install
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Windows Components\Windows Ink Workspace\Allow suggested apps in Windows Ink Workspace =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace" /v "AllowSuggestedAppsInWindowsInkWorkspace" /t REG_DWORD /d "0" /f
# Windows Media Player related
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventLibrarySharing" /t REG_DWORD /d "1" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f
# Registry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\SQMLogger" /v "Start" /t REG_DWORD /d "0" /f
# Connected User Experiences and Telemetry =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# Connected User Experiences and Telemetry =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Settings ^> Privacy ^> Location ^> Location for this device =^> Off
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
# Windows Error Reporting Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /v "Start" /t REG_DWORD /d "4" /f
# Windows Insider Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wisvc" /v "Start" /t REG_DWORD /d "4" /f
# Windows Media Player Network Sharing Service =^> Disabled.
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WMPNetworkSvc" /v "Start" /t REG_DWORD /d "4" /f
# Xbox related =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\xbgm" /v "Start" /t REG_DWORD /d "4" /f
# Xbox related =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /v "Start" /t REG_DWORD /d "4" /f
# Xbox related =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /v "Start" /t REG_DWORD /d "4" /f
# Xbox related =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxGipSvc" /v "Start" /t REG_DWORD /d "4" /f
# Xbox related =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /v "Start" /t REG_DWORD /d "4" /f
# Settings ^> Apps ^> Offline maps ^> Automatically update maps =^> Off
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Maps" /v "AutoUpdateEnabled" /t REG_DWORD /d "0" /f
