chcp 65001 >nul
# Automatically close not responding applications during the shutdown
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "AutoEndTasks" /t REG_DWORD /d "1" /f /reg:32
# Reduce vertical spacing of the icons on the desktop
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "IconVerticalSpacing" /t REG_SZ /d "-1150" /f /reg:32
# Do not let websites provide locally relevant content by accessing my language list
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f /reg:32
# Remove OneDrive from the File Explorer sidebar in Windows 10
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f /reg:64
# Disable clipboard history (for logged-in user)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Clipboard" /v "EnableClipboardHistory" /t REG_DWORD /d "0" /f /reg:32
# Disable sending of information on writing behavior
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable speech recognition, hands-free and input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f /reg:32
# Disable speech recognition, hands-free and input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f /reg:32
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
# Disable autocomplete in the address bar
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes" /v "ShowSearchSuggestionsInAddressGlobal" /t REG_DWORD /d "0" /f /reg:32
# Disable transmission of personal information to Microsoft via Office
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f /reg:32
# Disable Office feedback ("Send a Smile")
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common\Feedback" /v "enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Office feedback ("Send a Smile")
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f /reg:32
# Disable Office diagnostic data transmission to Microsoft
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f /reg:32
# Prevents users from syncing files from consumer (Microsoft Account based) OneDrive
reg add "HKEY_CURRENT_USER\Software\Microsoft\OneDrive" /v "DisablePersonalSync" /t REG_DWORD /d "1" /f /reg:32
# Disable speech recognition, hands-free and input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f /reg:32
# Disable speech recognition, hands-free and input
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f /reg:32
# Disable asking for Feedback
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f /reg:32
# Disable asking for Feedback
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f /reg:32
# Deny apps access to voice activation
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationEnabled" /t REG_DWORD /d "0" /f /reg:32
# Deny apps access to voice activation
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationLastUsed" /t REG_DWORD /d "0" /f /reg:32
# Deny apps access to voice activation
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationOnLockScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not let apps access my name, picture and other account info
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AccountPicture" /v "AppsReadAccess" /t REG_DWORD /d "0" /f /reg:32
# Do not let apps use my advertising ID for experiences across apps (turning this off will reset your ID, setting for logged in users)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off SmartScreen Filter to check web content (URLs) that Windows Store apps use
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:32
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
# Deny the access to diagnosis data for apps
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps access my calendar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my file system
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to the radio technology
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps read or send messages (text or MMS)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps the access to my contacts
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my document libraries
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps access my emails
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps the use of the presence sensor
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to localization
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps use my microphone
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps permission to make phone calls
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps access my call list
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my picture libraries
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to the radio technology
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps the use of on-device AI models
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps access my name, picture and other account info
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my tasks
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps the access to my notifications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my video libraries
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps use my camera
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable rotating lock screen backgrounds (Windows Spotlight) for the logged-in user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable rotating lock screen backgrounds (Windows Spotlight) for the logged-in user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenOverlayEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable installation of advertising apps and games (for the logged on user)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable hints for Windows use
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SoftLandingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not show app suggestions (advertising) in the Start menu
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable hints for Windows use
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338394Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable notifications in the system settings
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338396Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable timeline suggestions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353698Enabled" /t REG_DWORD /d "0" /f /reg:32
# Do not show app suggestions (advertising) in the Start menu
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Deny the access to diagnosis data for apps
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps use my microphone
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "" /t REG_SZ /d "Deny" /f /reg:64
# Disable position detection for the signed in user
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps use my camera
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "" /t REG_SZ /d "Deny" /f /reg:64
# Remove " - Shortcut" suffix from future shortcut file names
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "link" /t REG_BINARY /d "00000000" /f /reg:32
# Do not show frequently used folders in Quick access
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowFrequent" /t REG_DWORD /d "0" /f /reg:32
# Do not show frequently used files in Quick access
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowRecent" /t REG_DWORD /d "0" /f /reg:32
# Disable the thumbnail cache for pictures ( 2 / 2 )
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Show hidden files, folders or drives in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d "1" /f /reg:32
# Show extensions for known file types in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f /reg:32
# Disable the creation of thumbnails for different file formats
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "IconsOnly" /t REG_DWORD /d "1" /f /reg:32
# File Explorer opens at "This PC" instead of "Quick Access"
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f /reg:32
# Disable the thumbnail cache for pictures ( 2 / 2 )
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Hide the "Copilot" button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowCopilotButton" /t REG_DWORD /d "0" /f /reg:32
# Show protected operating system files in File Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSuperHidden" /t REG_DWORD /d "1" /f /reg:32
# Disable advertising in Windows Explorer
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f /reg:32
# Hide "task view" button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowTaskViewButton" /t REG_DWORD /d "0" /f /reg:32
# Deny Windows to trace app starts
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f /reg:32
# Hide "chat" button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarMn" /t REG_DWORD /d "0" /f /reg:32
# Hide "contacts" button on the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic path suggestion function in Windows Explorer
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f /reg:32
# Show a desktop icon for "Computer"
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel" /v "{20D04FE0-3AEA-1069-A2D8-08002B30309D}" /t REG_DWORD /d "0" /f /reg:32
# Show a desktop icon for "Network"
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel" /v "{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" /t REG_DWORD /d "0" /f /reg:32
# Remove " - Shortcut" suffix from future shortcut file names
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\NamingTemplates" /v "ShortcutNameTemplate" /t REG_SZ /d "\"%%s.lnk\"" /f /reg:32
# Disable Xbox Game Bar/Game DVR (game recording) for the logged-in user
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "0" /f /reg:32
# Hide "Meet now" button on the taskbar (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f /reg:32
# Disable the "Recent Documents" history list
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsHistory" /t REG_DWORD /d "1" /f /reg:32
# Deny Microsoft to use diagnosis data
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f /reg:32
# Deny apps to run in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f /reg:32
# Disable the retrieve of Bing search suggestions and web results (applies only for the actual user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the retrieve of Bing search suggestions and web results (applies only for the actual user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f /reg:32
# Remove search option on the taskbar (searching by Windows key + Q still possible )
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d "0" /f /reg:32
# Disable cloud content search for the work or school account
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsAADCloudSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable storage of search input history
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDeviceSearchHistoryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable "Search Highlights" in the taskbar search box
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDynamicSearchBoxEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable cloud content search for the Microsoft account
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsMSACloudSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Enable the alternative "Dark Theme"
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f /reg:32
# Disable the option of proposing to finalise the device setup
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement" /v "ScoobeSystemSettingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable auto-completion in address bar (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the use of a web service in case of navigation errors (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the saving of form entries (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the automatic filling in of credit card information (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f /reg:32
# Block third-party cookies (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BlockThirdPartyCookies" /t REG_DWORD /d "1" /f /reg:32
# Send "Do Not Track" requests (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Websites must ask the user whether the physical location of the user may be used (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f /reg:32
# Disable Edge 3P Telemetry (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "Edge3PSerpTelemetryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable "Follow creator" function (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Edge help while shopping
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f /reg:32
# Hide "Welcome Page" (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f /reg:32
# Disable display of suggestions from history, favourites and other data
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable sending of information on usage behavior and program crashes to Microsoft (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f /reg:32
# Prohibit websites to check for available payment methods (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not send browsing history to Microsoft (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable use of a web service for network connectivity testing (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f /reg:32
# Disable search suggestions (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable sending information to Microsoft about web sites visited on Microsoft Edge (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f /reg:32
# Do not help protect me from malicious sites and downloads with SmartScreen Filter (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable synchronization of data with Microsoft synchronization services (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the option to track the web browsing activities of users (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f /reg:32
# Disable the smiley in the toolbar for user feedback (for logged in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f /reg:32
# Disable the retrieve of Bing search suggestions and web results (applies only for the actual user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Recall (for logged-in user)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Recall (for logged-in user)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f /reg:32
# Disable Recall data providers
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableRecallDataProviders" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Copilot (for logged-in user)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f /reg:32
# Disable Xbox Game Bar/Game DVR (game recording) for the logged-in user
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the defragmentation of the boot files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Dfrg\BootOptimizeFunction" /v "Enable" /t REG_SZ /d "Y" /f /reg:64
# Block automatic "Microsoft Edge" installation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\EdgeUpdate" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f /reg:32
# Prevent OneDrive from generating network traffic before user sign-in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f /reg:32
# Disabling the execution of experiments with this system (by Microsoft)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" /t REG_DWORD /d "0" /f /reg:64
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Do not connect to proposed public hotspots
# Do not connect to wireless networks shared by my contacts
# Disable chargeable Wi-Fi services (for Windows 10 v.10.0.10586 / November update 1511)
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S" /v "FeatureStates" /t REG_DWORD /d "316" /f /reg:64
# Do not share my networks with my Outlook.com contacts
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S\SocialNetworks\ABCH" /v "OptInStatus" /t REG_DWORD /d "0" /f /reg:64
# Do not share my networks with my Skype contacts
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S\SocialNetworks\ABCH-SKYPE" /v "OptInStatus" /t REG_DWORD /d "0" /f /reg:64
# Do not share my networks with my Facebook contacts
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S\SocialNetworks\FACEBOOK" /v "OptInStatus" /t REG_DWORD /d "0" /f /reg:64
# Windows Defender - No notifications about scans without detection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender Security Center\Virus and threat protection" /v "SummaryNotificationDisabled" /t REG_DWORD /d "1" /f /reg:64
# Disable Automatic Maintenance
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Schedule\Maintenance" /v "MaintenanceDisabled" /t REG_DWORD /d "1" /f /reg:32
# Disable location for this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f /reg:32
# Remove "Quicknote" menu item from the Info-Center
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ActionCenter\Quick Actions\All\SystemSettings_Launcher_QuickNote" /v "Type" /t REG_DWORD /d "0" /f /reg:64
# Disable Advertising ID to prevent apps from evaluating the ID in different apps (system-wide setting)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Windows SmartScreen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:64
# Disable access to diagnosis data on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the calendar on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the file system on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# To disable access to radio equipment on this machine
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to messages on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to contacts on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to document libraries on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to contacts on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the presence sensor on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the microphone on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to phone calls on this machine
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the call list on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to picture libraries on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# To disable access to radio equipment on this machine
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to on-device AI models on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to account information on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to tasks on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the notifications on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to video libraries on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the camera on this device
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable installation of advertising apps and games (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Updates and apps will no longer be distributed to other clients (disables the other two distribution options)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f /reg:64
# Distribute updates and apps only on the local network (disables the other two distribution options)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f /reg:64
# Bypass Delivery Optimization completely (disables the other two distribution options)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "100" /f /reg:64
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f /reg:64
# Send only basic device data to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "DiagTrackAuthorization" /t REG_DWORD /d "7" /f /reg:32
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:64
# Turn off Windows SmartScreen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f /reg:64
# Remove shortcut arrows from all shortcuts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Shell Icons" /v "29" /t REG_SZ /d "%ProgramData%\Microsoft\Icons\Leeres_Icon.ico,0" /f /reg:64
# Remove shortcut arrows from all shortcuts
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Shell Icons" /v "29" /t REG_SZ /d "%SystemRoot%\system32\imageres.dll,-121" /f /reg:64
# Send only basic device data to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Send only basic device data to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MaxTelemetryAllowed" /t REG_DWORD /d "0" /f /reg:32
# Disable the thumbnail cache for pictures ( 1 / 2 )
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Hide "Meet now" button on the taskbar (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f /reg:32
# Disable the collection of information about running programs and opened files
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoInstrumentation" /t REG_DWORD /d "1" /f /reg:32
# Disable the thumbnail cache for pictures ( 1 / 2 )
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Disable "Cocreator" in Paint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableCocreator" /t REG_DWORD /d "1" /f /reg:64
# Disable "Generative Fill" in Paint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableGenerativeFill" /t REG_DWORD /d "1" /f /reg:64
# Disable "Image Creator" in Paint
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableImageCreator" /t REG_DWORD /d "1" /f /reg:64
# Disable animation when logging on to the system for the first time
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableFirstLogonAnimation" /t REG_DWORD /d "0" /f /reg:32
# Show detailed status messages at startup / shutdown / restart
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "VerboseStatus" /t REG_DWORD /d "1" /f /reg:32
# Disable opening apps through other devices (via Bluetooth)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "BluetoothPolicy" /t REG_DWORD /d "0" /f /reg:64
# Disable opening apps through other devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f /reg:64
# Disable updates for other Microsoft products on Windows Update
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Services\7971f918-a847-4430-9279-4a52d1efe18d" /v "RegisteredWithAU" /f /reg:64
# Disable Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f /reg:32
# Disable installation of the "DevHome" app (option only applies for new Windows logins)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\DevHomeUpdate" /f /reg:64
# Disable installation of the "Outlook (new)" app (option only applies for new Windows logins)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate" /f /reg:64
# Delay / postpone upgrades (new features) for "several months"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable automatic restart, the user is instead asked to plan a restart
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f /reg:64
# Disable the biometric login (e.g. fingerprint)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Biometrics" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Disable/block Windows 11 widgets
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f /reg:32
# Disable auto-completion in address bar (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the use of a web service in case of navigation errors (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the saving of form entries (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the automatic filling in of credit card information (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f /reg:32
# Block third-party cookies (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BlockThirdPartyCookies" /t REG_DWORD /d "1" /f /reg:32
# Send "Do Not Track" requests (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Websites must ask the user whether the physical location of the user may be used (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f /reg:32
# Disable Edge 3P Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "Edge3PSerpTelemetryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable "Follow creator" function (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Edge help while shopping (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f /reg:32
# Hide "Welcome Page" (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f /reg:32
# Disable Edge sidebar as well as the Bing button
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "HubsSidebarEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable display of suggestions from history, favourites and other data (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable sending of information on usage behavior and program crashes to Microsoft (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f /reg:32
# Prohibit websites to check for available payment methods (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not send browsing history to Microsoft (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable use of a web service for network connectivity testing (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f /reg:32
# Disable search suggestions (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable sending information to Microsoft about web sites visited on Microsoft Edge (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f /reg:32
# Do not help protect me from malicious sites and downloads with SmartScreen Filter (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic start of the Edge browser (2 / 2)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable synchronization of data with Microsoft synchronization services (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the option to track the web browsing activities of users (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f /reg:32
# Disable the smiley in the toolbar for user feedback (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f /reg:32
# Enforce system-wide policy blocking personalization of speech recognition, handwriting, and typing input
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f /reg:32
# Deny Microsoft services to provide advanced suggestions when text is typed into the address bar
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer" /v "AllowServicePoweredQSA" /t REG_DWORD /d "0" /f /reg:32
# Disable browser geolocation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Geolocation" /v "PolicyDisableGeolocation" /t REG_DWORD /d "1" /f /reg:32
# Disable checks on Internet Explorer software updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Infodelivery\Restrictions" /v "NoUpdateCheck" /t REG_DWORD /d "1" /f /reg:32
# Do not help protect me from malicious sites and downloads with SmartScreen Filter
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f /reg:32
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic start of the Edge browser (1 / 2)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic loading of the "Start and New Tab" page via Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f /reg:32
# MRT - Disable the transmission of potentially determined malicious software
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f /reg:32
# Turn off Push To Install service
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PushToInstall" /v "DisablePushToInstall" /t REG_DWORD /d "1" /f /reg:32
# Disable the Windows Customer Experience Improvement program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f /reg:32
# Windows Defender - Disable sending of information about potentially identified safety problems
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f /reg:32
# Windows Defender - Disable the transmission of examples of malicious software
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f /reg:32
# Turn off smart multi-homed name resolution
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DisableSmartNameResolution" /t REG_DWORD /d "1" /f /reg:32
# Disable Advertising ID to prevent apps from evaluating the ID in different apps (system-wide setting)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f /reg:32
# Disable the application telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f /reg:32
# Disable the application telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Disable the Inventory Collector
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f /reg:32
# Disable Steps Recorder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f /reg:32
# Disable access to voice activation on this machine
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice" /t REG_DWORD /d "2" /f /reg:32
# Disable app access to non-coupled devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices" /t REG_DWORD /d "2" /f /reg:32
# Disable content that is optimised for the cloud
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableCloudOptimizedContent" /t REG_DWORD /d "1" /f /reg:32
# Turn off cloud consumer account state content
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableConsumerAccountStateContent" /t REG_DWORD /d "1" /f /reg:32
# Do not use diagnostic data for tailored experiences
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Spotlight (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f /reg:32
# Disable option of password display
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f /reg:32
# Disable app notifications (toast notifications) system-wide
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotification" /t REG_DWORD /d "1" /f /reg:32
# Disable the application telemetry
# Send only basic device data to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows diagnostic data level notifications on first login or when changes are made
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DisableTelemetryOptInChangeNotification" /t REG_DWORD /d "1" /f /reg:32
# Disable feedback notifications
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f /reg:32
# Limit collection of additional diagnostic logs
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitDiagnosticLogCollection" /t REG_DWORD /d "1" /f /reg:32
# Disable device metadata retrieval from the Internet
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:64
# Disable Search "Auto Suggestions" in the File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f /reg:32
# Disable the thumbnail cache for pictures ( 1 / 2 )
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableThumbsDBOnNetworkFolders" /t REG_DWORD /d "1" /f /reg:32
# Hide "AI Actions" menu in File Explorer
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideAIActionsMenu" /t REG_DWORD /d "1" /f /reg:64
# No prompting if default shortcuts should be changed when a new app is installed
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoNewAppAlert" /t REG_DWORD /d "1" /f /reg:32
# Disable Xbox Game Bar/Game DVR (game recording)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f /reg:32
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Gwx" /v "DisableGwx" /t REG_DWORD /d "1" /f /reg:32
# Disable handwriting recognition error reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f /reg:32
# Disable the Windows location provider system-wide via policy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableWindowsLocationProvider" /t REG_DWORD /d "1" /f /reg:32
# Prevent network traffic from merely opening the maps settings page
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AllowUntriggeredNetworkTrafficOnSettingsPage" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic download and update of map data
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AutoDownloadAndUpdateMapData" /t REG_DWORD /d "0" /f /reg:32
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSync" /t REG_DWORD /d "1" /f /reg:32
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableFileSync" /t REG_DWORD /d "1" /f /reg:64
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f /reg:64
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableLibrariesDefaultSaveToOneDrive" /t REG_DWORD /d "1" /f /reg:64
# Prevent the usage of OneDrive for file storage
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableMeteredNetworkFileSync" /t REG_DWORD /d "0" /f /reg:64
# Prevent OneDrive from generating network traffic before user sign-in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f /reg:64
# Disable Privacy Settings Experience at Sign-in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OOBE" /v "DisablePrivacyExperience" /t REG_DWORD /d "1" /f /reg:32
# Disable the lock screen before login
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /t REG_DWORD /d "1" /f /reg:64
# Do not allow the use of the built in camera in the lock screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d "1" /f /reg:64
# Disable syncing your settings in Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f /reg:32
# Disable syncing your settings in Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f /reg:32
# Automatically close applications with no visible user interface during the shutdown
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowBlockingAppsAtShutdown" /t REG_DWORD /d "0" /f /reg:64
# Disable clipboard history (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowClipboardHistory" /t REG_DWORD /d "0" /f /reg:32
# Disable clipboard synchronisation to other devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowCrossDeviceClipboard" /t REG_DWORD /d "0" /f /reg:32
# Disable the activity history (timeline)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f /reg:32
# Disable the "Stand By" state
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "HiberbootEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the publishing of user activities
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f /reg:32
# Disable the activity history (timeline)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f /reg:32
# Prevent the determined handwriting data from being passed on to Microsoft
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f /reg:32
# Deny Windows to automatically send memory dumps for OS-generated error reports
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "AutoApproveOSDumps" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f /reg:32
# Deny error reporting to send "additional data"
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f /reg:32
# Hide "News and interests" button on the taskbar (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f /reg:32
# Disable the Cloud as source for the search function and Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f /reg:32
# Do not let Microsoft collect and use information to give you suggestions, ideas, reminders, alerts and more
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f /reg:32
# Do not let Cortana use location services
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f /reg:32
# Do not search online and do not include web results
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f /reg:32
# Do not search online and do not include web results
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Recall (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f /reg:64
# Disable Windows Recall (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f /reg:32
# Disable AI-powered assistant in Windows Settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableSettingsAgent" /t REG_DWORD /d "1" /f /reg:64
# Disable Windows Copilot (system-wide)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f /reg:32
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableOSUpgrade" /t REG_DWORD /d "1" /f /reg:32
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:32
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable automatic restart, the user is instead asked to plan a restart
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d "1" /f /reg:64
# Disable the Windows Update feature! IS NOT RECOMMENDED!
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable Internet access for the Windows Media Digital Rights Management (DRM)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "1" /f /reg:32
# Disable AI features in Notepad
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\WindowsNotepad" /v "DisableAIFeatures" /t REG_DWORD /d "1" /f /reg:64
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f /reg:32
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable location for this device
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f /reg:32
# Disable the Program Compatibility Assistant - reboot required to take effect
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\PcaSvc" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Show detailed error code in case of a Blue Screen
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\CrashControl" /v "DisplayParameters" /t REG_DWORD /d "1" /f /reg:32
# Disable message "Windows cannot connect to all network drives".
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\NetworkProvider" /v "RestoreConnection" /t REG_DWORD /d "0" /f /reg:32
# Disable the "Hibernate" state
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f /reg:32
# Delete virtual memory pagefile at shutdown
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "ClearPageFileAtShutdown" /t REG_DWORD /d "1" /f /reg:32
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f /reg:32
# Disable the AutoLogger
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable GameDVR and Broadcast User Service (BcastDVRUserService)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BcastDVRUserService" /v "Start" /t REG_DWORD /d "4" /f
# Disable Connected Devices Platform Service (CDPSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CDPSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Connected Devices Platform User Service (CDPUserSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CDPUserSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Diagnostics Hub Standard Collector Service (diagnosticshub.standardcollector.service)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# Disable Connected User Experiences and Telemetry (DiagTrack)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Disable the WAP Push Message Routing Service (dmwappushservice)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# Disable Delivery Optimization service (DoSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DoSvc" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Disable Microsoft Edge update service (edgeupdate)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\edgeupdate" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Edge update service (edgeupdatem)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\edgeupdatem" /v "Start" /t REG_DWORD /d "4" /f
# Disable the Geolocation service (lfsvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable location for this device
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f /reg:32
# Disable Downloaded Maps Manager (MapsBroker)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Internet polling to check online status
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f /reg:32
# Disable the Program Compatibility Assistant - reboot required to take effect
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Disable the retail demo service (retaildemo)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\retaildemo" /v "Start" /t REG_DWORD /d "4" /f
# Disable the Superfetch service!
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SysMain" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Disable User Data Storage service (UnistoreSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UnistoreSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable User Data Access service (UserDataSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UserDataSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable the Windows Biometric service (WbioSrvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WbioSrvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Error Reporting Service (WerSvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Account Sign-in Assistant (wlidsvc)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wlidsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Search (WSearch)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /v "Start" /t REG_DWORD /d "4" /f

# Disable the task"Office 15 Subscription Heartbeat"
schtasks /Change /TN "\Microsoft\Office\Office 15 Subscription Heartbeat" /Disable
# Disable the task "Office Automatic Updates"
schtasks /Change /TN "\Microsoft\Office\Office Automatic Updates" /Disable
# Disable the task "Office Automatic Updates 2.0"
schtasks /Change /TN "\Microsoft\Office\Office Automatic Updates 2.0" /Disable
# Disable the task "Office ClickToRun Service Monitor"
schtasks /Change /TN "\Microsoft\Office\Office ClickToRun Service Monitor" /Disable
# Disable the task "Office Feature Updates"
schtasks /Change /TN "\Microsoft\Office\Office Feature Updates" /Disable
# Disable the task "Office Feature Updates Logon"
schtasks /Change /TN "\Microsoft\Office\Office Feature Updates Logon" /Disable
# Disable the task "OfficeBackgroundTaskHandlerLogon"
schtasks /Change /TN "\Microsoft\Office\OfficeBackgroundTaskHandlerLogon" /Disable
# Disable the task "OfficeBackgroundTaskHandlerRegistration"
schtasks /Change /TN "\Microsoft\Office\OfficeBackgroundTaskHandlerRegistration" /Disable
# Disable the task "OfficeTelemetryAgentFallBack"
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack" /Disable
# Disable the task "OfficeTelemetryAgentFallBack2016"
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" /Disable
# Disable the task "OfficeTelemetryAgentLogOn"
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn" /Disable
# Disable the task "OfficeTelemetryAgentLogOn2016"
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" /Disable
# Disable the task "SmartScreenSpecific"
schtasks /Change /TN "\Microsoft\Windows\AppID\SmartScreenSpecific" /Disable
# Disable the task "AitAgent"
schtasks /Change /TN "\Microsoft\Windows\Application Experience\AitAgent" /Disable
# Disable the task "Microsoft Compatibility Appraiser"
schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable
# Disable the task "Microsoft Compatibility Appraiser Exp"
schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser Exp" /Disable
# Disable the "PcaPatchDbTask" task
schtasks /Change /TN "\Microsoft\Windows\Application Experience\PcaPatchDbTask" /Disable
# Disable the task "ProgramDataUpdater"
schtasks /Change /TN "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable
# Disable the "StartupAppTask" task
schtasks /Change /TN "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable
# Disable the "CleanupTemporaryState" task
schtasks /Change /TN "\Microsoft\Windows\ApplicationData\CleanupTemporaryState" /Disable
# Disable the "SmartScreenSpecific" task
schtasks /Change /TN "\Microsoft\Windows\AppxDeploymentClient\SmartScreenSpecific" /Disable
# Disable the task "Proxy"
schtasks /Change /TN "\Microsoft\Windows\Autochk\Proxy" /Disable
# Disable the "Uploader" task
schtasks /Change /TN "\Microsoft\Windows\Autochk\Uploader" /Disable
# Disable the task "BthSQM"
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Disable
# Disable the task "Consolidator"
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable
# Disable the task "KernelCeipTask"
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Disable
# Disable the task "UsbCeip"
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable
# Disable the task "Device"
schtasks /Change /TN "\Microsoft\Windows\Device Information\Device" /Disable
# Disable the task "Device User"
schtasks /Change /TN "\Microsoft\Windows\Device Information\Device User" /Disable
# Disable the "DmClient" task
schtasks /Change /TN "\Microsoft\Windows\Device Information\DmClient" /Disable
# Disable the "DmClientOnScenarioDownload" task
schtasks /Change /TN "\Microsoft\Windows\Device Information\DmClientOnScenarioDownload" /Disable
# Disable the task responsible for automatic maintenance
schtasks /Change /TN "\Microsoft\Windows\Diagnosis\Scheduled" /Disable
# Disable the "SilentCleanup" task
schtasks /Change /TN "\Microsoft\Windows\DiskCleanup\SilentCleanup" /Disable
# Disable the task "Microsoft-Windows-DiskDiagnosticDataCollector"
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable
# Disable the "Microsoft-Windows-DiskDiagnosticResolver" task
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" /Disable
# Disable the task "DmClient"
schtasks /Change /TN "\Microsoft\Windows\Feedback\Siuf\DmClient" /Disable
# Disable the task "DmClientOnScenarioDownload"
schtasks /Change /TN "\Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload" /Disable
# Disable the "Cellular" task
schtasks /Change /TN "\Microsoft\Windows\Location\Cellular" /Disable
# Disable the "Notifications" task
schtasks /Change /TN "\Microsoft\Windows\Location\Notifications" /Disable
# Disable the task "WinSAT"
schtasks /Change /TN "\Microsoft\Windows\Maintenance\WinSAT" /Disable
# Disable the "Scheduled" task
schtasks /Change /TN "\Microsoft\Windows\Maps\Scheduled" /Disable
# Disable the task "FamilySafetyMonitor"
schtasks /Change /TN "\Microsoft\Windows\Shell\FamilySafetyMonitor" /Disable
# Disable the task "FamilySafetyRefresh"
schtasks /Change /TN "\Microsoft\Windows\Shell\FamilySafetyRefresh" /Disable
# Disable the "FamilySafetyRefreshTask" task
schtasks /Change /TN "\Microsoft\Windows\Shell\FamilySafetyRefreshTask" /Disable
# Disable the task "Idle Sync Maintenance"
schtasks /Change /TN "\Microsoft\Windows\SkyDrive\Idle Sync Maintenance Task" /Disable
# Disable the task "Routine Maintenance"
schtasks /Change /TN "\Microsoft\Windows\SkyDrive\Routine Maintenance Task" /Disable
# Disable the task "Windows Defender Cache Maintenance"
schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance" /Disable
# Disable the task "Windows Defender Cleanup"
schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Cleanup" /Disable
# Disable the task "Windows Defender Scheduled Scan"
schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan" /Disable
# Disable the task "Windows Defender Verification"
schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Verification" /Disable
# Disable the task "QueueReporting"
schtasks /Change /TN "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /Disable
# Disable the "XblGameSaveTask" task
schtasks /Change /TN "\Microsoft\XblGameSave\XblGameSaveTask" /Disable
# Disable the "XblGameSaveTaskLogon" task
schtasks /Change /TN "\Microsoft\XblGameSave\XblGameSaveTaskLogon" /Disable
# Disable the task "MicrosoftEdgeUpdateTaskMachineCore"
taskkill /f /im MicrosoftEdgeUpdate.exe
# Disable the task "MicrosoftEdgeUpdateTaskMachineCore"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'MicrosoftEdgeUpdateTaskMachineCore*' -TaskPath '\' | Disable-ScheduledTask"
# Disable the task "MicrosoftEdgeUpdateTaskMachineUA"
taskkill /f /im MicrosoftEdgeUpdate.exe
# Disable the task "MicrosoftEdgeUpdateTaskMachineUA"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'MicrosoftEdgeUpdateTaskMachineUA*' -TaskPath '\' | Disable-ScheduledTask"
# Disable the "OneDrive Reporting Task" task
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'OneDrive Reporting Task*' -TaskPath '\' | Disable-ScheduledTask"
# Disable the "OneDrive Standalone Update Task" task
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'OneDrive Standalone Update Task*' -TaskPath '\' | Disable-ScheduledTask"
# Disable "OneDrive Startup Task" task
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'OneDrive Startup Task*' -TaskPath '\' | Disable-ScheduledTask"

# Create the "GodMode" on the desktop
powershell -NoProfile -ExecutionPolicy Bypass -Command "New-Item -ItemType Directory -Force -Path (Join-Path ([Environment]::GetFolderPath('Desktop')) 'GodMode.{ED7BA470-8E54-465E-825C-99712043E01C}') | Out-Null"

# Hard-uninstall "Microsoft OneDrive" software
>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($p in @('OneDrive', 'OneDrive.Sync.Service', 'FileCoAuth', 'Microsoft.SharePoint')) { Get-Process -Name $p -ErrorAction SilentlyContinue ^| Stop-Process -Force }
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo try { $action = New-ScheduledTaskAction -Execute 'C:\Windows\System32\OneDriveSetup.exe' -Argument '/uninstall'; $principal = New-ScheduledTaskPrincipal -UserId $env:USERDOMAIN\$env:USERNAME -RunLevel Limited; Register-ScheduledTask -TaskName 'W10Privacy_OneDriveUninstall_Temp' -Action $action -Principal $principal -Force -ErrorAction Stop ^| Out-Null; Start-ScheduledTask -TaskName 'W10Privacy_OneDriveUninstall_Temp'; $waited = 0; while ((Get-ScheduledTask -TaskName 'W10Privacy_OneDriveUninstall_Temp' -ErrorAction SilentlyContinue).State -eq 'Running' -and $waited -lt 120) { Start-Sleep -Seconds 2; $waited += 2 } } catch { } finally { Unregister-ScheduledTask -TaskName 'W10Privacy_OneDriveUninstall_Temp' -Confirm:$false -ErrorAction SilentlyContinue }
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Start-Sleep -Seconds 2
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo function R($label) { $branches = @(
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('ClassesRoot', 'Registry32', 'Installer\Products', 'ProductName'),
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('LocalMachine', 'Registry32', 'SOFTWARE\Classes\Installer\Products', 'ProductName'),
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('CurrentUser', 'Registry32', 'Software\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\Microsoft\Windows\CurrentVersion\Installer\UserData', 'DisplayName'),
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('Users', 'Registry32', '.DEFAULT\Software\Microsoft\Installer\Products', 'ProductName'))
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($b in $branches) { $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey($b[0], $b[1]); $root = $base.OpenSubKey($b[2])
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo if (-not $root) { continue }; $hits = @()
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($n in $root.GetSubKeyNames()) { $k = $root.OpenSubKey($n); if ($k -and $k.GetValue($b[3]) -eq $label) { $hits += $n } }
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($n in $hits) { $base.DeleteSubKeyTree($b[2] + '\' + $n, $false) } } }
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo $local = Join-Path $env:LOCALAPPDATA 'Microsoft\OneDrive'
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo $folders = @($local, 'C:\Program Files (x86)\Microsoft OneDrive', 'C:\Program Files\Microsoft OneDrive')
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo for ($i = 1; $i -le 3; $i++) {
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Get-ChildItem -Path $local -Filter 'FileSyncShell*.dll' -Recurse -File -ErrorAction SilentlyContinue ^| ForEach-Object {
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Start-Process -FilePath 'regsvr32.exe' -ArgumentList ('/u /s ' + [char]34 + $_.FullName + [char]34) -Wait -WindowStyle Hidden }
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Get-Process -Name explorer -ErrorAction SilentlyContinue ^| Stop-Process -Force
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Wait-Process -Name explorer -Timeout 5 -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($f in $folders) { if (Test-Path -LiteralPath $f) { Remove-Item -LiteralPath $f -Recurse -Force -ErrorAction SilentlyContinue } }
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo if (-not (Test-Path -LiteralPath $local)) { break }; if ($i -lt 3) { Start-Sleep -Seconds 2 } }
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Start-Process -FilePath (Join-Path $env:SystemRoot 'explorer.exe')
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo $lnk = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\OneDrive.lnk'
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo if (Test-Path -LiteralPath $lnk) { Remove-Item -LiteralPath $lnk -Force }
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Remove-ItemProperty -Path 'HKCU:\Environment' -Name 'OneDrive' -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Remove-Item -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\OneDriveSetup.exe' -Recurse -Force -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo R 'OneDrive'
# Hard-uninstall "Microsoft OneDrive" software
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\w10privacy-OneDrive_006.ps1"
# Hard-uninstall "Microsoft OneDrive" software
del "%TEMP%\w10privacy-OneDrive_006.ps1"

# Hard-uninstall "Microsoft OneDrive" software (user context)
>"%TEMP%\w10privacy-OneDrive_007.ps1" echo foreach ($p in @('OneDrive', 'OneDrive.Sync.Service', 'FileCoAuth', 'Microsoft.SharePoint')) { Get-Process -Name $p -ErrorAction SilentlyContinue ^| Stop-Process -Force }
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Start-Process -FilePath 'C:\Windows\System32\OneDriveSetup.exe' -ArgumentList '/uninstall' -Wait -WindowStyle Hidden
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Start-Sleep -Seconds 2
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo $local = Join-Path $env:LOCALAPPDATA 'Microsoft\OneDrive'
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo for ($i = 1; $i -le 3; $i++) {
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Get-ChildItem -Path $local -Filter 'FileSyncShell*.dll' -Recurse -File -ErrorAction SilentlyContinue ^| ForEach-Object {
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Start-Process -FilePath 'regsvr32.exe' -ArgumentList ('/u /s ' + [char]34 + $_.FullName + [char]34) -Wait -WindowStyle Hidden }
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Get-Process -Name explorer -ErrorAction SilentlyContinue ^| Stop-Process -Force
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Wait-Process -Name explorer -Timeout 5 -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo if (Test-Path -LiteralPath $local) { Remove-Item -LiteralPath $local -Recurse -Force -ErrorAction SilentlyContinue }
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo if (-not (Test-Path -LiteralPath $local)) { break }; if ($i -lt 3) { Start-Sleep -Seconds 2 } }
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Start-Process -FilePath (Join-Path $env:SystemRoot 'explorer.exe')
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo $lnk = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\OneDrive.lnk'
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo if (Test-Path -LiteralPath $lnk) { Remove-Item -LiteralPath $lnk -Force }
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Remove-ItemProperty -Path 'HKCU:\Environment' -Name 'OneDrive' -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Remove-Item -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\OneDriveSetup.exe' -Recurse -Force -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo $branch = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall'
# Hard-uninstall "Microsoft OneDrive" software (user context)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Get-ChildItem -Path $branch -ErrorAction SilentlyContinue ^| Where-Object { $_.GetValue('DisplayName') -eq 'OneDrive' } ^| Remove-Item -Recurse -Force
# Hard-uninstall "Microsoft OneDrive" software (user context)
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\w10privacy-OneDrive_007.ps1"
# Hard-uninstall "Microsoft OneDrive" software (user context)
del "%TEMP%\w10privacy-OneDrive_007.ps1"

# Remove shortcut arrows from all shortcuts
>"%TEMP%\Leeres_Icon.ico.b64" echo AAABAAEAEBAAAAEAIABoBAAAFgAAACgAAAAQAAAAIAAAAAEAIAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAD//wECAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf/+sQf//rEH//6xB//+sQf//
# Remove shortcut arrows from all shortcuts
>>"%TEMP%\Leeres_Icon.ico.b64" echo rEH//6xB//+sQf//rEH//6xB//+sQf//rEH//6xB//+sQf//rEH//6xB//+sQQ==
# Remove shortcut arrows from all shortcuts
certutil -f -decode "%TEMP%\Leeres_Icon.ico.b64" "%TEMP%\Leeres_Icon.ico" >nul
# Remove shortcut arrows from all shortcuts
del "%TEMP%\Leeres_Icon.ico.b64"
# Remove shortcut arrows from all shortcuts
powershell -NoProfile -ExecutionPolicy Bypass -Command "$dir = Join-Path $env:ALLUSERSPROFILE 'Microsoft\Icons'; New-Item -ItemType Directory -Force -Path $dir | Out-Null; Copy-Item -Path '%TEMP%\Leeres_Icon.ico' -Destination (Join-Path $dir 'Leeres_Icon.ico') -Force"
# Remove shortcut arrows from all shortcuts
del "%TEMP%\Leeres_Icon.ico"

# Uninstall "Microsoft Edge" software
>"%TEMP%\w10privacy-Edge_001.ps1" echo $name = 'Microsoft Edge'; $publisher = 'Microsoft Corporation'; $folder = 'C:\Program Files (x86)\Microsoft\Edge'
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo function U { $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey('LocalMachine', 'Registry32')
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $root = $base.OpenSubKey('SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'); if (-not $root) { return '' }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($n in $root.GetSubKeyNames()) { $k = $root.OpenSubKey($n); if (-not $k) { continue }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if ($k.GetValue('DisplayName') -eq $name -and $k.GetValue('Publisher') -eq $publisher) { return [string]$k.GetValue('UninstallString') } }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo return '' }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo function R($label) { $branches = @(
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('ClassesRoot', 'Registry32', 'Installer\Products', 'ProductName'),
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('LocalMachine', 'Registry32', 'SOFTWARE\Classes\Installer\Products', 'ProductName'),
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('CurrentUser', 'Registry32', 'Software\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\Microsoft\Windows\CurrentVersion\Installer\UserData', 'DisplayName'),
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('Users', 'Registry32', '.DEFAULT\Software\Microsoft\Installer\Products', 'ProductName'))
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($b in $branches) { $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey($b[0], $b[1]); $root = $base.OpenSubKey($b[2])
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if (-not $root) { continue }; $hits = @()
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($n in $root.GetSubKeyNames()) { $k = $root.OpenSubKey($n); if ($k -and $k.GetValue($b[3]) -eq $label) { $hits += $n } }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($n in $hits) { $base.DeleteSubKeyTree($b[2] + '\' + $n, $false) } } }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $u = U; $clean = $false
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if ($u -eq '') { $clean = Test-Path -LiteralPath $folder } else {
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if ($u -like '*/X{*') { if ($u -notlike '*/quiet*') { $u += ' /quiet /norestart' } } elseif ($u -notlike '*--force-uninstall*') { $u += ' --force-uninstall' }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo Start-Process -FilePath $env:ComSpec -ArgumentList ('/s /c ' + [char]34 + $u + [char]34) -Wait -WindowStyle Hidden; $clean = (U) -ne '' }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if ($clean) {
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($p in @('msedge', 'MicrosoftEdgeUpdate')) { Get-Process -Name $p -ErrorAction SilentlyContinue ^| Stop-Process -Force }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($s in @('MicrosoftEdgeElevationService', 'edgeupdate', 'edgeupdatem')) { sc.exe stop $s ^| Out-Null; $w = 0
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo while ($w -lt 10000) { $q = (sc.exe query $s) -join ' '; if ($q -notmatch 'RUNNING' -and $q -notmatch 'PENDING') { break }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo Start-Sleep -Milliseconds 500; $w += 500 }; sc.exe delete $s ^| Out-Null }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($d in @([Environment]::GetFolderPath('CommonDesktopDirectory'), [Environment]::GetFolderPath('Desktop'))) {
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $l = Join-Path $d 'Microsoft Edge.lnk'; if (Test-Path -LiteralPath $l) { Remove-Item -LiteralPath $l -Force } }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($t in @('MicrosoftEdgeUpdateTaskMachineCore*', 'MicrosoftEdgeUpdateTaskMachineUA*')) {
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo Get-ScheduledTask -TaskName $t -TaskPath '\' -ErrorAction SilentlyContinue ^| Unregister-ScheduledTask -Confirm:$false }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $exePath = 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe'; try { if (Test-Path $exePath) { $shell = New-Object -ComObject Shell.Application; $folder = $shell.Namespace((Split-Path $exePath)); $item = $folder.ParseName((Split-Path $exePath -Leaf)); if ($item) { foreach ($verb in $item.Verbs()) { $vname = $verb.Name -replace '^&',''; if ($vname -match 'taskbar' -or $vname -match 'Taskleiste') { $verb.DoIt(); 'UNPINNED'; break } } } } } catch { }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $edge = 'C:\Program Files (x86)\Microsoft'
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($f in @('Edge', 'EdgeCore', 'EdgeUpdate')) { $p = Join-Path $edge $f
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Recurse -Force -ErrorAction SilentlyContinue } }
# Uninstall "Microsoft Edge" software
>>"%TEMP%\w10privacy-Edge_001.ps1" echo R 'Microsoft Edge' }
# Uninstall "Microsoft Edge" software
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\w10privacy-Edge_001.ps1"
# Uninstall "Microsoft Edge" software
del "%TEMP%\w10privacy-Edge_001.ps1"
