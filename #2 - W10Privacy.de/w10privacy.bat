chcp 65001 >nul
# Automatically close not responding applications during the shutdown (Green)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "AutoEndTasks" /t REG_DWORD /d "1" /f /reg:32
# Reduce vertical spacing of the icons on the desktop (Green)
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "IconVerticalSpacing" /t REG_SZ /d "-1150" /f /reg:32
# Do not let websites provide locally relevant content by accessing my language list (Green)
reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f /reg:32
# Remove OneDrive from the File Explorer sidebar in Windows 10 (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f /reg:64
# Disable clipboard history (for logged-in user) (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Clipboard" /v "EnableClipboardHistory" /t REG_DWORD /d "0" /f /reg:32
# Disable sending of information on writing behavior (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable speech recognition, hands-free and input (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f /reg:32
# Disable speech recognition, hands-free and input (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f /reg:32
# Disable autocomplete in the address bar (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\AutoComplete" /v "Append Completion" /t REG_SZ /d "no" /f /reg:32
# Disable saving passwords (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\IntelliForms" /v "AskUser" /t REG_DWORD /d "0" /f /reg:32
# Send "Do Not Track" requests (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Disable saving passwords (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "FormSuggest PW Ask" /t REG_SZ /d "no" /f /reg:32
# Hide Edge button in Internet Explorer (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "HideNewEdgeButton" /t REG_DWORD /d "1" /f /reg:32
# Disable saving passwords (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "Use FormSuggest" /t REG_SZ /d "no" /f /reg:32
# Disable autocomplete in the address bar (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\SearchScopes" /v "ShowSearchSuggestionsInAddressGlobal" /t REG_DWORD /d "0" /f /reg:32
# Disable transmission of personal information to Microsoft via Office (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f /reg:32
# Disable Office feedback ("Send a Smile") (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common\Feedback" /v "enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Office feedback ("Send a Smile") (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f /reg:32
# Disable Office diagnostic data transmission to Microsoft (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f /reg:32
# Prevents users from syncing files from consumer (Microsoft Account based) OneDrive (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\OneDrive" /v "DisablePersonalSync" /t REG_DWORD /d "1" /f /reg:32
# Disable speech recognition, hands-free and input (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f /reg:32
# Disable speech recognition, hands-free and input (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f /reg:32
# Disable asking for Feedback (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f /reg:32
# Disable asking for Feedback (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f /reg:32
# Deny apps access to voice activation (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationEnabled" /t REG_DWORD /d "0" /f /reg:32
# Deny apps access to voice activation (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationLastUsed" /t REG_DWORD /d "0" /f /reg:32
# Deny apps access to voice activation (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps" /v "AgentActivationOnLockScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not let apps access my name, picture and other account info (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AccountPicture" /v "AppsReadAccess" /t REG_DWORD /d "0" /f /reg:32
# Do not let apps use my advertising ID for experiences across apps (turning this off will reset your ID, setting for logged in users) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off SmartScreen Filter to check web content (URLs) that Windows Store apps use (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:32
# Deny apps to run in the background (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Twitter" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "9E2F88E3.Twitter" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Candy Crush" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "king.com.CandyCrushSodaSaga" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "3D Builder" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.3DBuilder" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Money" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.BingFinance" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "News" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.BingNews" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Sports" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.BingSports" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Weather" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.BingWeather" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Phone" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.CommsPhone" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Get Help" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.GetHelp" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "First steps" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Getstarted" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Skype-Video" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Messaging" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "3D Viewer" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Microsoft3DViewer" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Microsoft Edge" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftEdge" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Get Office" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftOfficeHub" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Microsoft Solitaire Collection" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftSolitaireCollection" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Microsoft Sticky Notes" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MicrosoftStickyNotes" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Paint 3D" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.MSPaint" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "OneNote" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Office.OneNote" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Sway" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Office.Sway" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Wireless credits" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.OneConnect" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Contacts" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.People" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Connect" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.PPIProjection" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Print 3D" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Print3D" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Screen Sketch" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.ScreenSketch" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Skype download" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.SkypeApp" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Photos" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Windows.Photos" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Windows Defender Security Center" (Yellow)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.Windows.SecHealthUI" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Alarm and clock" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsAlarms" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Calculator" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsCalculator" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Camera" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsCamera" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the apps "Mail" and "Calendar" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "microsoft.windowscommunicationsapps" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Feedback Hub" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsFeedbackHub" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Maps" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsMaps" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Companion phone" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsPhone" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Voice Recorder" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsSoundRecorder" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Deactivate the background functionality for the app "Store" (Yellow)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.WindowsStore" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Xbox" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.XboxApp" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Xbox Gaming Overlay" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.XboxGamingOverlay" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "YourPhone" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.YourPhone" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Groove music" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.ZuneMusic" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Movies and TV shows" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Microsoft.ZuneVideo" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Contact Support" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "Windows.ContactSupport" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Disable background functionality for the app "Settings" (Green)
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "windows.immersivecontrolpanel" /reg:32 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "DisabledByUser" /t REG_DWORD /d "1" /f /reg:32
# Deny the access to diagnosis data for apps (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps access my calendar (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my file system (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to the radio technology (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps read or send messages (text or MMS) (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps the access to my contacts (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my document libraries (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps access my emails (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps the use of the presence sensor (Yellow)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to localization (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps use my microphone (Yellow)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps permission to make phone calls (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps access my call list (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my picture libraries (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to the radio technology (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps the use of on-device AI models (Yellow)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps access my name, picture and other account info (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my tasks (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps the access to my notifications (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Deny apps access to my video libraries (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps use my camera (Yellow)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Disable rotating lock screen backgrounds (Windows Spotlight) for the logged-in user (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable rotating lock screen backgrounds (Windows Spotlight) for the logged-in user (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenOverlayEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable installation of advertising apps and games (for the logged on user) (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable hints for Windows use (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SoftLandingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not show app suggestions (advertising) in the Start menu (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable hints for Windows use (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable notifications in the system settings (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable notifications in the system settings (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338394Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable notifications in the system settings (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338396Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable timeline suggestions (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353698Enabled" /t REG_DWORD /d "0" /f /reg:32
# Do not show app suggestions (advertising) in the Start menu (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Deny the access to diagnosis data for apps (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2297E4E2-5DBE-466D-A12B-0F8286F0D9CA}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps use my microphone (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{2EEF81BE-33FA-4800-9670-1CD474972C3F}" /v "" /t REG_SZ /d "Deny" /f /reg:64
# Disable position detection for the signed in user (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f /reg:32
# Do not let apps use my camera (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "" /t REG_SZ /d "Deny" /f /reg:64
# Remove " - Shortcut" suffix from future shortcut file names (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "link" /t REG_BINARY /d "00000000" /f /reg:32
# Do not show frequently used folders in Quick access (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowFrequent" /t REG_DWORD /d "0" /f /reg:32
# Do not show frequently used files in Quick access (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowRecent" /t REG_DWORD /d "0" /f /reg:32
# Disable the thumbnail cache for pictures ( 2 / 2 ) (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Show hidden files, folders or drives in File Explorer (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d "1" /f /reg:32
# Show extensions for known file types in File Explorer (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f /reg:32
# Disable the creation of thumbnails for different file formats (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "IconsOnly" /t REG_DWORD /d "1" /f /reg:32
# File Explorer opens at "This PC" instead of "Quick Access" (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f /reg:32
# Disable the thumbnail cache for pictures ( 2 / 2 ) (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Hide the "Copilot" button on the taskbar (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowCopilotButton" /t REG_DWORD /d "0" /f /reg:32
# Show protected operating system files in File Explorer (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSuperHidden" /t REG_DWORD /d "1" /f /reg:32
# Disable advertising in Windows Explorer (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f /reg:32
# Hide "task view" button on the taskbar (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowTaskViewButton" /t REG_DWORD /d "0" /f /reg:32
# Deny Windows to trace app starts (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f /reg:32
# Hide "chat" button on the taskbar (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarMn" /t REG_DWORD /d "0" /f /reg:32
# Hide "contacts" button on the taskbar (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic path suggestion function in Windows Explorer (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f /reg:32
# Show a desktop icon for "Computer" (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel" /v "{20D04FE0-3AEA-1069-A2D8-08002B30309D}" /t REG_DWORD /d "0" /f /reg:32
# Show a desktop icon for "Network" (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel" /v "{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" /t REG_DWORD /d "0" /f /reg:32
# Remove " - Shortcut" suffix from future shortcut file names (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\NamingTemplates" /v "ShortcutNameTemplate" /t REG_SZ /d "\"%%s.lnk\"" /f /reg:32
# Disable Xbox Game Bar/Game DVR (game recording) for the logged-in user (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "0" /f /reg:32
# Hide "Meet now" button on the taskbar (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f /reg:32
# Disable the "Recent Documents" history list (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoRecentDocsHistory" /t REG_DWORD /d "1" /f /reg:32
# Deny Microsoft to use diagnosis data (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f /reg:32
# Deny apps to run in the background (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f /reg:32
# Disable the retrieve of Bing search suggestions and web results (applies only for the actual user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the retrieve of Bing search suggestions and web results (applies only for the actual user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f /reg:32
# Remove search option on the taskbar (searching by Windows key + Q still possible ) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d "0" /f /reg:32
# Disable cloud content search for the work or school account (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsAADCloudSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable storage of search input history (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDeviceSearchHistoryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable "Search Highlights" in the taskbar search box (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsDynamicSearchBoxEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable cloud content search for the Microsoft account (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\SearchSettings" /v "IsMSACloudSearchEnabled" /t REG_DWORD /d "0" /f /reg:32
# Enable the alternative "Dark Theme" (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f /reg:32
# Disable the option of proposing to finalise the device setup (Green)
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement" /v "ScoobeSystemSettingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable auto-completion in address bar (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the use of a web service in case of navigation errors (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the saving of form entries (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the automatic filling in of credit card information (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f /reg:32
# Block third-party cookies (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "BlockThirdPartyCookies" /t REG_DWORD /d "1" /f /reg:32
# Send "Do Not Track" requests (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Websites must ask the user whether the physical location of the user may be used (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f /reg:32
# Disable Edge 3P Telemetry (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "Edge3PSerpTelemetryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable "Follow creator" function (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Edge help while shopping (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f /reg:32
# Hide "Welcome Page" (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f /reg:32
# Disable display of suggestions from history, favourites and other data (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable sending of information on usage behavior and program crashes to Microsoft (for logged in user) (Red)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f /reg:32
# Prohibit websites to check for available payment methods (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not send browsing history to Microsoft (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable use of a web service for network connectivity testing (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f /reg:32
# Disable search suggestions (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable sending information to Microsoft about web sites visited on Microsoft Edge (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f /reg:32
# Do not help protect me from malicious sites and downloads with SmartScreen Filter (for logged in user) (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable synchronization of data with Microsoft synchronization services (for logged in user) (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the option to track the web browsing activities of users (for logged in user) (Red)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f /reg:32
# Disable the smiley in the toolbar for user feedback (for logged in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f /reg:32
# Disable the retrieve of Bing search suggestions and web results (applies only for the actual user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Recall (for logged-in user) (Green)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Recall (for logged-in user) (Green)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f /reg:32
# Disable Recall data providers (Yellow)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableRecallDataProviders" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Copilot (for logged-in user) (Green)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f /reg:32
# Disable Xbox Game Bar/Game DVR (game recording) for the logged-in user (Green)
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the defragmentation of the boot files (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Dfrg\BootOptimizeFunction" /v "Enable" /t REG_SZ /d "Y" /f /reg:64
# Block automatic "Microsoft Edge" installation (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\EdgeUpdate" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d "1" /f /reg:32
# Prevent OneDrive from generating network traffic before user sign-in (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f /reg:32
# Disabling the execution of experiments with this system (by Microsoft) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\System" /v "AllowExperimentation" /t REG_DWORD /d "0" /f /reg:64
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\current\device\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Do not connect to proposed public hotspots (Green)
# Do not connect to wireless networks shared by my contacts (Green)
# Disable chargeable Wi-Fi services (for Windows 10 v.10.0.10586 / November update 1511) (Green)
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S" /v "FeatureStates" /t REG_DWORD /d "316" /f /reg:64
# Do not share my networks with my Outlook.com contacts (Green)
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S\SocialNetworks\ABCH" /v "OptInStatus" /t REG_DWORD /d "0" /f /reg:64
# Do not share my networks with my Skype contacts (Green)
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S\SocialNetworks\ABCH-SKYPE" /v "OptInStatus" /t REG_DWORD /d "0" /f /reg:64
# Do not share my networks with my Facebook contacts (Green)
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\features\%%~S\SocialNetworks\FACEBOOK" /v "OptInStatus" /t REG_DWORD /d "0" /f /reg:64
# Windows Defender - No notifications about scans without detection (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender Security Center\Virus and threat protection" /v "SummaryNotificationDisabled" /t REG_DWORD /d "1" /f /reg:64
# Disable Automatic Maintenance (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Schedule\Maintenance" /v "MaintenanceDisabled" /t REG_DWORD /d "1" /f /reg:32
# Disable location for this device (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f /reg:32
# Remove "Quicknote" menu item from the Info-Center (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ActionCenter\Quick Actions\All\SystemSettings_Launcher_QuickNote" /v "Type" /t REG_DWORD /d "0" /f /reg:64
# Disable Advertising ID to prevent apps from evaluating the ID in different apps (system-wide setting) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Turn off Windows SmartScreen (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f /reg:64
# Disable access to diagnosis data on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the calendar on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the file system on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# To disable access to radio equipment on this machine (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\cellularData" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to messages on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to contacts on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to document libraries on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to contacts on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the presence sensor on this device (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanPresence" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the microphone on this device (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to phone calls on this machine (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the call list on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to picture libraries on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# To disable access to radio equipment on this machine (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to on-device AI models on this device (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to account information on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to tasks on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the notifications on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to video libraries on this device (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable access to the camera on this device (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f /reg:64
# Disable installation of advertising apps and games (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f /reg:32
# Updates and apps will no longer be distributed to other clients (disables the other two distribution options) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "0" /f /reg:64
# Distribute updates and apps only on the local network (disables the other two distribution options) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f /reg:64
# Bypass Delivery Optimization completely (disables the other two distribution options) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "100" /f /reg:64
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f /reg:64
# Send only basic device data to Microsoft (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "DiagTrackAuthorization" /t REG_DWORD /d "7" /f /reg:32
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:64
# Turn off Windows SmartScreen (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "SmartScreenEnabled" /t REG_SZ /d "Off" /f /reg:64
# Remove shortcut arrows from all shortcuts (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Shell Icons" /v "29" /t REG_SZ /d "%ProgramData%\Microsoft\Icons\Leeres_Icon.ico,0" /f /reg:64
# Remove shortcut arrows from all shortcuts (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Shell Icons" /v "29" /t REG_SZ /d "%SystemRoot%\system32\imageres.dll,-121" /f /reg:64
# Send only basic device data to Microsoft (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Send only basic device data to Microsoft (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MaxTelemetryAllowed" /t REG_DWORD /d "0" /f /reg:32
# Disable the thumbnail cache for pictures ( 1 / 2 ) (Green)
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "DisableThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Hide "Meet now" button on the taskbar (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f /reg:32
# Disable the collection of information about running programs and opened files (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoInstrumentation" /t REG_DWORD /d "1" /f /reg:32
# Disable the thumbnail cache for pictures ( 1 / 2 ) (Green)
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "NoThumbnailCache" /t REG_DWORD /d "1" /f /reg:32
# Disable "Cocreator" in Paint (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableCocreator" /t REG_DWORD /d "1" /f /reg:64
# Disable "Generative Fill" in Paint (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableGenerativeFill" /t REG_DWORD /d "1" /f /reg:64
# Disable "Image Creator" in Paint (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableImageCreator" /t REG_DWORD /d "1" /f /reg:64
# Disable animation when logging on to the system for the first time (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "EnableFirstLogonAnimation" /t REG_DWORD /d "0" /f /reg:32
# Show detailed status messages at startup / shutdown / restart (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "VerboseStatus" /t REG_DWORD /d "1" /f /reg:32
# Disable opening apps through other devices (via Bluetooth) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "BluetoothPolicy" /t REG_DWORD /d "0" /f /reg:64
# Disable opening apps through other devices (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SmartGlass" /v "UserAuthPolicy" /t REG_DWORD /d "0" /f /reg:64
# Disable updates for other Microsoft products on Windows Update (Red)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Services\7971f918-a847-4430-9279-4a52d1efe18d" /v "RegisteredWithAU" /f /reg:64
# Disable Windows Error Reporting (Green)
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f /reg:32
# Disable installation of the "DevHome" app (option only applies for new Windows logins) (Yellow)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\DevHomeUpdate" /f /reg:64
# Disable installation of the "Outlook (new)" app (option only applies for new Windows logins) (Yellow)
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate" /f /reg:64
# Delay / postpone upgrades (new features) for "several months" (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferUpgrade" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable automatic restart, the user is instead asked to plan a restart (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "UxOption" /t REG_DWORD /d "1" /f /reg:64
# Disable the biometric login (e.g. fingerprint) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Biometrics" /v "Enabled" /t REG_DWORD /d "0" /f /reg:64
# Disable/block Windows 11 widgets (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f /reg:32
# Disable auto-completion in address bar (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AddressBarMicrosoftSearchInBingProviderEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the use of a web service in case of navigation errors (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the saving of form entries (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillAddressEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the automatic filling in of credit card information (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "AutofillCreditCardEnabled" /t REG_DWORD /d "0" /f /reg:32
# Block third-party cookies (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "BlockThirdPartyCookies" /t REG_DWORD /d "1" /f /reg:32
# Send "Do Not Track" requests (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d "1" /f /reg:32
# Websites must ask the user whether the physical location of the user may be used (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f /reg:32
# Disable Edge 3P Telemetry (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "Edge3PSerpTelemetryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable "Follow creator" function (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable Edge help while shopping (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d "0" /f /reg:32
# Hide "Welcome Page" (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d "1" /f /reg:32
# Disable Edge sidebar as well as the Bing button (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "HubsSidebarEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable display of suggestions from history, favourites and other data (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable sending of information on usage behavior and program crashes to Microsoft (system-wide) (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "NetworkPredictionOptions" /t REG_DWORD /d "2" /f /reg:32
# Prohibit websites to check for available payment methods (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PaymentMethodQueryEnabled" /t REG_DWORD /d "0" /f /reg:32
# Do not send browsing history to Microsoft (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable use of a web service for network connectivity testing (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ResolveNavigationErrorsUseWebService" /t REG_DWORD /d "0" /f /reg:32
# Disable search suggestions (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SearchSuggestEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable sending information to Microsoft about web sites visited on Microsoft Edge (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f /reg:32
# Do not help protect me from malicious sites and downloads with SmartScreen Filter (system-wide) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic start of the Edge browser (2 / 2) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "StartupBoostEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable synchronization of data with Microsoft synchronization services (system-wide) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SyncDisabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the option to track the web browsing activities of users (system-wide) (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f /reg:32
# Disable the smiley in the toolbar for user feedback (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d "0" /f /reg:32
# Enforce system-wide policy blocking personalization of speech recognition, handwriting, and typing input (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f /reg:32
# Deny Microsoft services to provide advanced suggestions when text is typed into the address bar (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer" /v "AllowServicePoweredQSA" /t REG_DWORD /d "0" /f /reg:32
# Disable browser geolocation (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Geolocation" /v "PolicyDisableGeolocation" /t REG_DWORD /d "1" /f /reg:32
# Disable checks on Internet Explorer software updates (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Infodelivery\Restrictions" /v "NoUpdateCheck" /t REG_DWORD /d "1" /f /reg:32
# Do not help protect me from malicious sites and downloads with SmartScreen Filter (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f /reg:32
# Do not use page prediction to speed up browsing, improve reading, and make my overall experience better (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Internet Explorer\Suggested Sites" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic start of the Edge browser (1 / 2) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic loading of the "Start and New Tab" page via Edge (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f /reg:32
# MRT - Disable the transmission of potentially determined malicious software (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MRT" /v "DontReportInfectionInformation" /t REG_DWORD /d "1" /f /reg:32
# Turn off Push To Install service (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\PushToInstall" /v "DisablePushToInstall" /t REG_DWORD /d "1" /f /reg:32
# Disable the Windows Customer Experience Improvement program (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f /reg:32
# Windows Defender - Disable sending of information about potentially identified safety problems (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f /reg:32
# Windows Defender - Disable the transmission of examples of malicious software (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "2" /f /reg:32
# Turn off smart multi-homed name resolution (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v "DisableSmartNameResolution" /t REG_DWORD /d "1" /f /reg:32
# Disable Advertising ID to prevent apps from evaluating the ID in different apps (system-wide setting) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f /reg:32
# Disable the application telemetry (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f /reg:32
# Disable the application telemetry (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Disable the Inventory Collector (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f /reg:32
# Disable Steps Recorder (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f /reg:32
# Disable access to voice activation on this machine (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsActivateWithVoice" /t REG_DWORD /d "2" /f /reg:32
# Disable app access to non-coupled devices (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v "LetAppsSyncWithDevices" /t REG_DWORD /d "2" /f /reg:32
# Disable content that is optimised for the cloud (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableCloudOptimizedContent" /t REG_DWORD /d "1" /f /reg:32
# Turn off cloud consumer account state content (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableConsumerAccountStateContent" /t REG_DWORD /d "1" /f /reg:32
# Do not use diagnostic data for tailored experiences (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Spotlight (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f /reg:32
# Disable option of password display (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f /reg:32
# Disable app notifications (toast notifications) system-wide (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoToastApplicationNotification" /t REG_DWORD /d "1" /f /reg:32
# Disable the application telemetry (Green)
# Send only basic device data to Microsoft (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows diagnostic data level notifications on first login or when changes are made (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DisableTelemetryOptInChangeNotification" /t REG_DWORD /d "1" /f /reg:32
# Disable feedback notifications (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f /reg:32
# Limit collection of additional diagnostic logs (Yellow)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitDiagnosticLogCollection" /t REG_DWORD /d "1" /f /reg:32
# Disable device metadata retrieval from the Internet (Green)
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" /v "SearchOrderConfig" /t REG_DWORD /d "0" /f /reg:64
# Disable Search "Auto Suggestions" in the File Explorer (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d "1" /f /reg:32
# Disable the thumbnail cache for pictures ( 1 / 2 ) (Green)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Explorer" /v "DisableThumbsDBOnNetworkFolders" /t REG_DWORD /d "1" /f /reg:32
# Hide "AI Actions" menu in File Explorer (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideAIActionsMenu" /t REG_DWORD /d "1" /f /reg:64
# No prompting if default shortcuts should be changed when a new app is installed (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "NoNewAppAlert" /t REG_DWORD /d "1" /f /reg:32
# Disable Xbox Game Bar/Game DVR (game recording) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d "0" /f /reg:32
# Disable the Windows 10 update and the advertising for Windows 10 (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Gwx" /v "DisableGwx" /t REG_DWORD /d "1" /f /reg:32
# Disable handwriting recognition error reporting (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f /reg:32
# Disable the Windows location provider system-wide via policy (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableWindowsLocationProvider" /t REG_DWORD /d "1" /f /reg:32
# Prevent network traffic from merely opening the maps settings page (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AllowUntriggeredNetworkTrafficOnSettingsPage" /t REG_DWORD /d "0" /f /reg:32
# Disable automatic download and update of map data (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Maps" /v "AutoDownloadAndUpdateMapData" /t REG_DWORD /d "0" /f /reg:32
# Prevent the usage of OneDrive for file storage (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSync" /t REG_DWORD /d "1" /f /reg:32
# Prevent the usage of OneDrive for file storage (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableFileSync" /t REG_DWORD /d "1" /f /reg:64
# Prevent the usage of OneDrive for file storage (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f /reg:64
# Prevent the usage of OneDrive for file storage (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableLibrariesDefaultSaveToOneDrive" /t REG_DWORD /d "1" /f /reg:64
# Prevent the usage of OneDrive for file storage (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "DisableMeteredNetworkFileSync" /t REG_DWORD /d "0" /f /reg:64
# Prevent OneDrive from generating network traffic before user sign-in (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Onedrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f /reg:64
# Disable Privacy Settings Experience at Sign-in (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OOBE" /v "DisablePrivacyExperience" /t REG_DWORD /d "1" /f /reg:32
# Disable the lock screen before login (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /t REG_DWORD /d "1" /f /reg:64
# Do not allow the use of the built in camera in the lock screen (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d "1" /f /reg:64
# Disable syncing your settings in Windows 10 (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSync" /t REG_DWORD /d "2" /f /reg:32
# Disable syncing your settings in Windows 10 (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v "DisableSettingSyncUserOverride" /t REG_DWORD /d "1" /f /reg:32
# Automatically close applications with no visible user interface during the shutdown (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowBlockingAppsAtShutdown" /t REG_DWORD /d "0" /f /reg:64
# Disable clipboard history (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowClipboardHistory" /t REG_DWORD /d "0" /f /reg:32
# Disable clipboard synchronisation to other devices (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowCrossDeviceClipboard" /t REG_DWORD /d "0" /f /reg:32
# Disable the activity history (timeline) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f /reg:32
# Disable the "Stand By" state (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "HiberbootEnabled" /t REG_DWORD /d "0" /f /reg:32
# Disable the publishing of user activities (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f /reg:32
# Disable the activity history (timeline) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f /reg:32
# Prevent the determined handwriting data from being passed on to Microsoft (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f /reg:32
# Deny Windows to automatically send memory dumps for OS-generated error reports (Green)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "AutoApproveOSDumps" /t REG_DWORD /d "0" /f /reg:32
# Disable Windows Error Reporting (Green)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f /reg:32
# Deny error reporting to send "additional data" (Green)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f /reg:32
# Hide "News and interests" button on the taskbar (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f /reg:32
# Disable the Cloud as source for the search function and Cortana (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCloudSearch" /t REG_DWORD /d "0" /f /reg:32
# Do not let Microsoft collect and use information to give you suggestions, ideas, reminders, alerts and more (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f /reg:32
# Do not let Cortana use location services (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f /reg:32
# Do not search online and do not include web results (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f /reg:32
# Do not search online and do not include web results (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f /reg:32
# Disable Windows Recall (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f /reg:64
# Disable Windows Recall (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f /reg:32
# Disable AI-powered assistant in Windows Settings (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableSettingsAgent" /t REG_DWORD /d "1" /f /reg:64
# Disable Windows Copilot (system-wide) (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f /reg:32
# Disable the Windows 10 update and the advertising for Windows 10 (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableOSUpgrade" /t REG_DWORD /d "1" /f /reg:32
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:32
# Disable the automatic driver search on the internet (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ExcludeWUDriversInQualityUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable automatic restart, the user is instead asked to plan a restart (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoRebootWithLoggedOnUsers" /t REG_DWORD /d "1" /f /reg:64
# Disable the Windows Update feature! IS NOT RECOMMENDED! (Red)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f /reg:64
# Disable Internet access for the Windows Media Digital Rights Management (DRM) (Green)
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "1" /f /reg:32
# Disable AI features in Notepad (Green)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\WindowsNotepad" /v "DisableAIFeatures" /t REG_DWORD /d "1" /f /reg:64
# Disable the AutoLogger (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f /reg:32
# Disable the AutoLogger (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable location for this device (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f /reg:32
# Disable the Program Compatibility Assistant - reboot required to take effect (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\PcaSvc" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Show detailed error code in case of a Blue Screen (Green)
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\CrashControl" /v "DisplayParameters" /t REG_DWORD /d "1" /f /reg:32
# Disable message "Windows cannot connect to all network drives". (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\NetworkProvider" /v "RestoreConnection" /t REG_DWORD /d "0" /f /reg:32
# Disable the "Hibernate" state (Red)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power" /v "HibernateEnabled" /t REG_DWORD /d "0" /f /reg:32
# Delete virtual memory pagefile at shutdown (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "ClearPageFileAtShutdown" /t REG_DWORD /d "1" /f /reg:32
# Disable the AutoLogger (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d "0" /f /reg:32
# Disable the AutoLogger (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener\{DD17FA14-CDA6-7191-9B61-37A28F7A10DA}" /v "Enabled" /t REG_DWORD /d "0" /f /reg:32
# Disable GameDVR and Broadcast User Service (BcastDVRUserService) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BcastDVRUserService" /v "Start" /t REG_DWORD /d "4" /f
# Disable Connected Devices Platform Service (CDPSvc) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CDPSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Connected Devices Platform User Service (CDPUserSvc) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CDPUserSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Diagnostics Hub Standard Collector Service (diagnosticshub.standardcollector.service) (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# Disable Connected User Experiences and Telemetry (DiagTrack) (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Disable the WAP Push Message Routing Service (dmwappushservice) (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# Disable Delivery Optimization service (DoSvc) (Red)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DoSvc" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Disable Microsoft Edge update service (edgeupdate) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\edgeupdate" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Edge update service (edgeupdatem) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\edgeupdatem" /v "Start" /t REG_DWORD /d "4" /f
# Disable the Geolocation service (lfsvc) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable location for this device (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f /reg:32
# Disable Downloaded Maps Manager (MapsBroker) (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Internet polling to check online status (Red)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f /reg:32
# Disable the Program Compatibility Assistant - reboot required to take effect (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Disable the retail demo service (retaildemo) (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\retaildemo" /v "Start" /t REG_DWORD /d "4" /f
# Disable the Superfetch service! (Red)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SysMain" /v "Start" /t REG_DWORD /d "4" /f /reg:32
# Disable User Data Storage service (UnistoreSvc) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UnistoreSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable User Data Access service (UserDataSvc) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UserDataSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable the Windows Biometric service (WbioSrvc) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WbioSrvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Error Reporting Service (WerSvc) (Green)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Microsoft Account Sign-in Assistant (wlidsvc) (Red)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wlidsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable Windows Search (WSearch) (Yellow)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /v "Start" /t REG_DWORD /d "4" /f

# Disable the task"Office 15 Subscription Heartbeat" (Green)
schtasks /Change /TN "\Microsoft\Office\Office 15 Subscription Heartbeat" /Disable
# Disable the task "Office Automatic Updates" (Green)
schtasks /Change /TN "\Microsoft\Office\Office Automatic Updates" /Disable
# Disable the task "Office Automatic Updates 2.0" (Green)
schtasks /Change /TN "\Microsoft\Office\Office Automatic Updates 2.0" /Disable
# Disable the task "Office ClickToRun Service Monitor" (Green)
schtasks /Change /TN "\Microsoft\Office\Office ClickToRun Service Monitor" /Disable
# Disable the task "Office Feature Updates" (Green)
schtasks /Change /TN "\Microsoft\Office\Office Feature Updates" /Disable
# Disable the task "Office Feature Updates Logon" (Green)
schtasks /Change /TN "\Microsoft\Office\Office Feature Updates Logon" /Disable
# Disable the task "OfficeBackgroundTaskHandlerLogon" (Green)
schtasks /Change /TN "\Microsoft\Office\OfficeBackgroundTaskHandlerLogon" /Disable
# Disable the task "OfficeBackgroundTaskHandlerRegistration" (Green)
schtasks /Change /TN "\Microsoft\Office\OfficeBackgroundTaskHandlerRegistration" /Disable
# Disable the task "OfficeTelemetryAgentFallBack" (Green)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack" /Disable
# Disable the task "OfficeTelemetryAgentFallBack2016" (Green)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" /Disable
# Disable the task "OfficeTelemetryAgentLogOn" (Green)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn" /Disable
# Disable the task "OfficeTelemetryAgentLogOn2016" (Green)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" /Disable
# Disable the task "SmartScreenSpecific" (Yellow)
schtasks /Change /TN "\Microsoft\Windows\AppID\SmartScreenSpecific" /Disable
# Disable the task "AitAgent" (Green)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\AitAgent" /Disable
# Disable the task "Microsoft Compatibility Appraiser" (Green)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable
# Disable the task "Microsoft Compatibility Appraiser Exp" (Green)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser Exp" /Disable
# Disable the "PcaPatchDbTask" task (Green)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\PcaPatchDbTask" /Disable
# Disable the task "ProgramDataUpdater" (Red)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable
# Disable the "StartupAppTask" task (Yellow)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable
# Disable the "CleanupTemporaryState" task (Green)
schtasks /Change /TN "\Microsoft\Windows\ApplicationData\CleanupTemporaryState" /Disable
# Disable the "SmartScreenSpecific" task (Green)
schtasks /Change /TN "\Microsoft\Windows\AppxDeploymentClient\SmartScreenSpecific" /Disable
# Disable the task "Proxy" (Yellow)
schtasks /Change /TN "\Microsoft\Windows\Autochk\Proxy" /Disable
# Disable the "Uploader" task (Red)
schtasks /Change /TN "\Microsoft\Windows\Autochk\Uploader" /Disable
# Disable the task "BthSQM" (Green)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Disable
# Disable the task "Consolidator" (Yellow)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable
# Disable the task "KernelCeipTask" (Green)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Disable
# Disable the task "UsbCeip" (Green)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable
# Disable the task "Device" (Green)
schtasks /Change /TN "\Microsoft\Windows\Device Information\Device" /Disable
# Disable the task "Device User" (Green)
schtasks /Change /TN "\Microsoft\Windows\Device Information\Device User" /Disable
# Disable the "DmClient" task (Green)
schtasks /Change /TN "\Microsoft\Windows\Device Information\DmClient" /Disable
# Disable the "DmClientOnScenarioDownload" task (Red)
schtasks /Change /TN "\Microsoft\Windows\Device Information\DmClientOnScenarioDownload" /Disable
# Disable the task responsible for automatic maintenance (Green)
schtasks /Change /TN "\Microsoft\Windows\Diagnosis\Scheduled" /Disable
# Disable the "SilentCleanup" task (Yellow)
schtasks /Change /TN "\Microsoft\Windows\DiskCleanup\SilentCleanup" /Disable
# Disable the task "Microsoft-Windows-DiskDiagnosticDataCollector" (Green)
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable
# Disable the "Microsoft-Windows-DiskDiagnosticResolver" task (Red)
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticResolver" /Disable
# Disable the task "DmClient" (Green)
schtasks /Change /TN "\Microsoft\Windows\Feedback\Siuf\DmClient" /Disable
# Disable the task "DmClientOnScenarioDownload" (Green)
schtasks /Change /TN "\Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload" /Disable
# Disable the "Cellular" task (Green)
schtasks /Change /TN "\Microsoft\Windows\Location\Cellular" /Disable
# Disable the "Notifications" task (Red)
schtasks /Change /TN "\Microsoft\Windows\Location\Notifications" /Disable
# Disable the task "WinSAT" (Green)
schtasks /Change /TN "\Microsoft\Windows\Maintenance\WinSAT" /Disable
# Disable the "Scheduled" task (Yellow)
schtasks /Change /TN "\Microsoft\Windows\Maps\Scheduled" /Disable
# Disable the task "FamilySafetyMonitor" (Red)
schtasks /Change /TN "\Microsoft\Windows\Shell\FamilySafetyMonitor" /Disable
# Disable the task "FamilySafetyRefresh" (Green)
schtasks /Change /TN "\Microsoft\Windows\Shell\FamilySafetyRefresh" /Disable
# Disable the "FamilySafetyRefreshTask" task (Yellow)
schtasks /Change /TN "\Microsoft\Windows\Shell\FamilySafetyRefreshTask" /Disable
# Disable the task "Idle Sync Maintenance" (Green)
schtasks /Change /TN "\Microsoft\Windows\SkyDrive\Idle Sync Maintenance Task" /Disable
# Disable the task "Routine Maintenance" (Green)
schtasks /Change /TN "\Microsoft\Windows\SkyDrive\Routine Maintenance Task" /Disable
# Disable the task "Windows Defender Cache Maintenance" (Red)
schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance" /Disable
# Disable the task "Windows Defender Cleanup" (Red)
schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Cleanup" /Disable
# Disable the task "Windows Defender Scheduled Scan" (Red)
schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan" /Disable
# Disable the task "Windows Defender Verification" (Red)
schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Verification" /Disable
# Disable the task "QueueReporting" (Green)
schtasks /Change /TN "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /Disable
# Disable the "XblGameSaveTask" task (Green)
schtasks /Change /TN "\Microsoft\XblGameSave\XblGameSaveTask" /Disable
# Disable the "XblGameSaveTaskLogon" task (Green)
schtasks /Change /TN "\Microsoft\XblGameSave\XblGameSaveTaskLogon" /Disable
# Disable the task "MicrosoftEdgeUpdateTaskMachineCore" (Yellow)
taskkill /f /im MicrosoftEdgeUpdate.exe
# Disable the task "MicrosoftEdgeUpdateTaskMachineCore" (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'MicrosoftEdgeUpdateTaskMachineCore*' -TaskPath '\' | Disable-ScheduledTask"
# Disable the task "MicrosoftEdgeUpdateTaskMachineUA" (Yellow)
taskkill /f /im MicrosoftEdgeUpdate.exe
# Disable the task "MicrosoftEdgeUpdateTaskMachineUA" (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'MicrosoftEdgeUpdateTaskMachineUA*' -TaskPath '\' | Disable-ScheduledTask"
# Disable the "OneDrive Reporting Task" task (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'OneDrive Reporting Task*' -TaskPath '\' | Disable-ScheduledTask"
# Disable the "OneDrive Standalone Update Task" task (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'OneDrive Standalone Update Task*' -TaskPath '\' | Disable-ScheduledTask"
# Disable "OneDrive Startup Task" task (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName 'OneDrive Startup Task*' -TaskPath '\' | Disable-ScheduledTask"

# Disable outgoing traffic for the "Background Task Host" process (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-backgroundtaskhost-backgroundtaskhost.exe"
# Disable outgoing traffic for the "Background Task Host" process (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-backgroundtaskhost-backgroundtaskhost.exe" dir=out program="%SystemRoot%\System32\backgroundtaskhost.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Download Upload Host" process (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-backgroundtransferhost-backgroundtransferhost.exe"
# Disable outgoing traffic for the "Download Upload Host" process (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-backgroundtransferhost-backgroundtransferhost.exe" dir=out program="%SystemRoot%\System32\backgroundtransferhost.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "browser_broker" process (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-browser_broker-browser_broker.exe"
# Disable outgoing traffic for the "browser_broker" process (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-browser_broker-browser_broker.exe" dir=out program="%SystemRoot%\System32\browser_broker.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Microsoft Compatibility Telemetry" process (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-CompatTelRunner-CompatTelRunner.exe"
# Disable outgoing traffic for the "Microsoft Compatibility Telemetry" process (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-CompatTelRunner-CompatTelRunner.exe" dir=out program="%SystemRoot%\System32\CompatTelRunner.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Device Association Framework Provider Host" process (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-dashost-dashost.exe"
# Disable outgoing traffic for the "Device Association Framework Provider Host" process (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-dashost-dashost.exe" dir=out program="%SystemRoot%\System32\dashost.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "DeviceCensus" process (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-DeviceCensus-DeviceCensus.exe"
# Disable outgoing traffic for the "DeviceCensus" process (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-DeviceCensus-DeviceCensus.exe" dir=out program="%SystemRoot%\System32\DeviceCensus.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Feedback SIUFDeployment" process (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-dmclient-dmclient.exe"
# Disable outgoing traffic for the "Feedback SIUFDeployment" process (Green)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-dmclient-dmclient.exe" dir=out program="%SystemRoot%\System32\dmclient.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "AADBrokerPlugin" app (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.AAD.BrokerPlugin_-Microsoft.AAD.BrokerPlugin.exe"
# Disable outgoing traffic for the "AADBrokerPlugin" app (Yellow)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.AAD.BrokerPlugin_*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.AAD.BrokerPlugin_-Microsoft.AAD.BrokerPlugin.exe" dir=out program="%%~fD\Microsoft.AAD.BrokerPlugin.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "AppAccountsControl" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.AccountsControl_-AccountsControlHost.exe"
# Disable outgoing traffic for the "AppAccountsControl" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.AccountsControl_*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.AccountsControl_-AccountsControlHost.exe" dir=out program="%%~fD\AccountsControlHost.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "BioEnrollment" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.BioEnrollment_-BioEnrollmentHost.exe"
# Disable outgoing traffic for the "BioEnrollment" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.BioEnrollment_*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.BioEnrollment_-BioEnrollmentHost.exe" dir=out program="%%~fD\BioEnrollmentHost.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "LockApp" app (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.LockApp-LockApp.exe"
# Disable outgoing traffic for the "LockApp" app (Yellow)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.LockApp*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.LockApp-LockApp.exe" dir=out program="%%~fD\LockApp.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Edge" app (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.MicrosoftEdge_-MicrosoftEdgeCP.exe"
# Disable outgoing traffic for the "Edge" app (Red)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.MicrosoftEdge_*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.MicrosoftEdge_-MicrosoftEdgeCP.exe" dir=out program="%%~fD\MicrosoftEdgeCP.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "AssignedAccessLockApp" app (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.AssignedAccessLockApp-AssignedAccessLockApp.exe"
# Disable outgoing traffic for the "AssignedAccessLockApp" app (Yellow)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.AssignedAccessLockApp*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.AssignedAccessLockApp-AssignedAccessLockApp.exe" dir=out program="%%~fD\AssignedAccessLockApp.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "CallingShellApp" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.CallingShellApp-CallingShellApp.exe"
# Disable outgoing traffic for the "CallingShellApp" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.CallingShellApp*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.CallingShellApp-CallingShellApp.exe" dir=out program="%%~fD\CallingShellApp.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "CapturePicker" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.CapturePicker-CapturePicker.exe"
# Disable outgoing traffic for the "CapturePicker" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.CapturePicker*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.CapturePicker-CapturePicker.exe" dir=out program="%%~fD\CapturePicker.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "CloudExperienceHost" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.CloudExperienceHost-CloudExperienceHostBroker.exe"
# Disable outgoing traffic for the "CloudExperienceHost" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.CloudExperienceHost*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.CloudExperienceHost-CloudExperienceHostBroker.exe" dir=out program="%%~fD\CloudExperienceHostBroker.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the Windows Search and Cortana (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-microsoft.windows.cortana_-searchui.exe"
# Disable outgoing traffic for the Windows Search and Cortana (Yellow)
for /d %%D in ("%SystemRoot%\SystemApps\*microsoft.windows.cortana_*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-microsoft.windows.cortana_-searchui.exe" dir=out program="%%~fD\searchui.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "FilePicker" app (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.FilePicker-FilePicker.exe"
# Disable outgoing traffic for the "FilePicker" app (Red)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.FilePicker*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.FilePicker-FilePicker.exe" dir=out program="%%~fD\FilePicker.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "NarratorQuickStart" app (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.NarratorQuickStart-NarratorQuickStart.exe"
# Disable outgoing traffic for the "NarratorQuickStart" app (Yellow)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.NarratorQuickStart*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.NarratorQuickStart-NarratorQuickStart.exe" dir=out program="%%~fD\NarratorQuickStart.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "PeopleExperienceHost" (contacts bar) app (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.PeopleExperienceHost-PeopleExperienceHost.exe"
# Disable outgoing traffic for the "PeopleExperienceHost" (contacts bar) app (Yellow)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.PeopleExperienceHost*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.PeopleExperienceHost-PeopleExperienceHost.exe" dir=out program="%%~fD\PeopleExperienceHost.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "PinningConfirmationDialog" app (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.PinningConfirmationDialog-PinningConfirmationDialog.exe"
# Disable outgoing traffic for the "PinningConfirmationDialog" app (Red)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.PinningConfirmationDialog*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.PinningConfirmationDialog-PinningConfirmationDialog.exe" dir=out program="%%~fD\PinningConfirmationDialog.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "PrintDialog" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.PrintDialog-PrintDialog.exe"
# Disable outgoing traffic for the "PrintDialog" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.PrintDialog*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.PrintDialog-PrintDialog.exe" dir=out program="%%~fD\PrintDialog.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Windows Security" (SecHealthUI) app (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.SecHealthUI-SecHealthUI.exe"
# Disable outgoing traffic for the "Windows Security" (SecHealthUI) app (Red)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.SecHealthUI*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.SecHealthUI-SecHealthUI.exe" dir=out program="%%~fD\SecHealthUI.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "ShellExperienceHost" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.ShellExperienceHost-ShellExperienceHost.exe"
# Disable outgoing traffic for the "ShellExperienceHost" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.ShellExperienceHost*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.ShellExperienceHost-ShellExperienceHost.exe" dir=out program="%%~fD\ShellExperienceHost.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "StartMenuExperienceHost" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.Windows.StartMenuExperienceHost-StartMenuExperienceHost.exe"
# Disable outgoing traffic for the "StartMenuExperienceHost" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.Windows.StartMenuExperienceHost*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.Windows.StartMenuExperienceHost-StartMenuExperienceHost.exe" dir=out program="%%~fD\StartMenuExperienceHost.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "XboxGameCallableUI" app (XboxGameCallableUI.exe) (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.XboxGameCallableUI-XboxGameCallableUI.exe"
# Disable outgoing traffic for the "XboxGameCallableUI" app (XboxGameCallableUI.exe) (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.XboxGameCallableUI*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.XboxGameCallableUI-XboxGameCallableUI.exe" dir=out program="%%~fD\XboxGameCallableUI.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Xbox" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.XboxGameCallableUI_-XBox.TCUI.exe"
# Disable outgoing traffic for the "Xbox" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.XboxGameCallableUI_*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.XboxGameCallableUI_-XBox.TCUI.exe" dir=out program="%%~fD\XBox.TCUI.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "XboxIdentityProvider" app (XboxIdentityProvider.exe) (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.XboxIdentityProvider-XboxIdentityProvider.exe"
# Disable outgoing traffic for the "XboxIdentityProvider" app (XboxIdentityProvider.exe) (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.XboxIdentityProvider*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.XboxIdentityProvider-XboxIdentityProvider.exe" dir=out program="%%~fD\XboxIdentityProvider.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "XboxIdentityProvider" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-Microsoft.XboxIdentityProvider_-XboxIdp.exe"
# Disable outgoing traffic for the "XboxIdentityProvider" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*Microsoft.XboxIdentityProvider_*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-Microsoft.XboxIdentityProvider_-XboxIdp.exe" dir=out program="%%~fD\XboxIdp.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Edge" app (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-MicrosoftEdgeCP-MicrosoftEdgeCP.exe"
# Disable outgoing traffic for the "Edge" app (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-MicrosoftEdgeCP-MicrosoftEdgeCP.exe" dir=out program="%SystemRoot%\System32\MicrosoftEdgeCP.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "MoUsoCoreWorker" process (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-MoUsoCoreWorker-MoUsoCoreWorker.exe"
# Disable outgoing traffic for the "MoUsoCoreWorker" process (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-MoUsoCoreWorker-MoUsoCoreWorker.exe" dir=out program="%SystemRoot%\System32\MoUsoCoreWorker.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "MalwareProtectionCommandLineUtility" process (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-mpcmdrun-mpcmdrun.exe"
# Disable outgoing traffic for the "MalwareProtectionCommandLineUtility" process (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-mpcmdrun-mpcmdrun.exe" dir=out program="C:\program files\windows defender\\mpcmdrun.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Windows-Tool for Removal of malicious software" (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-mrt-mrt.exe"
# Disable outgoing traffic for the "Windows-Tool for Removal of malicious software" (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-mrt-mrt.exe" dir=out program="%SystemRoot%\System32\mrt.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Feeds Synchronization" process (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-msfeedssync-msfeedssync.exe"
# Disable outgoing traffic for the "Feeds Synchronization" process (Green)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-msfeedssync-msfeedssync.exe" dir=out program="%SystemRoot%\System32\msfeedssync.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "ParentalControls" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-ParentalControls_-WpcUapApp.exe"
# Disable outgoing traffic for the "ParentalControls" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*ParentalControls_*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-ParentalControls_-WpcUapApp.exe" dir=out program="%%~fD\WpcUapApp.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "RuntimeBroker" process (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-runtimebroker-runtimebroker.exe"
# Disable outgoing traffic for the "RuntimeBroker" process (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-runtimebroker-runtimebroker.exe" dir=out program="%SystemRoot%\System32\runtimebroker.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Host Process for Setting Synchronization" (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-settingsynchost-settingsynchost.exe"
# Disable outgoing traffic for the "Host Process for Setting Synchronization" (Green)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-settingsynchost-settingsynchost.exe" dir=out program="%SystemRoot%\System32\settingsynchost.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "SIH Client" process (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-SIHClient-SIHClient.exe"
# Disable outgoing traffic for the "SIH Client" process (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-SIHClient-SIHClient.exe" dir=out program="%SystemRoot%\System32\SIHClient.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Windows Activation Client" process (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-slui-slui.exe"
# Disable outgoing traffic for the "Windows Activation Client" process (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-slui-slui.exe" dir=out program="%SystemRoot%\System32\slui.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "SmartScreen" process (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-smartscreen-smartscreen.exe"
# Disable outgoing traffic for the "SmartScreen" process (Green)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-smartscreen-smartscreen.exe" dir=out program="%SystemRoot%\System32\smartscreen.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Host process for Windows tasks" (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-taskhostw-taskhostw.exe"
# Disable outgoing traffic for the "Host process for Windows tasks" (Green)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-taskhostw-taskhostw.exe" dir=out program="%SystemRoot%\System32\taskhostw.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "WerFaultSecure" process (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-WerFaultSecure-WerFaultSecure.exe"
# Disable outgoing traffic for the "WerFaultSecure" process (Green)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-WerFaultSecure-WerFaultSecure.exe" dir=out program="%SystemRoot%\System32\WerFaultSecure.exe" action=block enable=yes profile=any
# Disable the outbound traffic of the Windows error reporting process (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-wermgr-wermgr.exe"
# Disable the outbound traffic of the Windows error reporting process (Green)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-wermgr-wermgr.exe" dir=out program="%SystemRoot%\System32\wermgr.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "Feedback Hub" app (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-WindowsFeedback_-FeedbackApp.Windows.exe"
# Disable outgoing traffic for the "Feedback Hub" app (Green)
for /d %%D in ("%SystemRoot%\SystemApps\*WindowsFeedback_*") do netsh advfirewall firewall add rule name="W10Privacy-Block-Application-WindowsFeedback_-FeedbackApp.Windows.exe" dir=out program="%%~fD\FeedbackApp.Windows.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "SQM-Konsolidator" process (Green)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-wsqmcons-wsqmcons.exe"
# Disable outgoing traffic for the "SQM-Konsolidator" process (Green)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-wsqmcons-wsqmcons.exe" dir=out program="%SystemRoot%\System32\wsqmcons.exe" action=block enable=yes profile=any
# Disable outgoing traffic for the "WWAHost" process (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Application-WWAHost-WWAHost.exe"
# Disable outgoing traffic for the "WWAHost" process (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Application-WWAHost-WWAHost.exe" dir=out program="%SystemRoot%\System32\WWAHost.exe" action=block enable=yes profile=any

# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1"
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.16.10.72,2.16.10.74,2.16.10.118,2.16.10.119,2.16.62.144,2.16.62.168,2.16.62.177,2.16.62.242,2.16.100.162,2.16.100.176 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.16.100.179,2.16.168.36,2.16.168.37,2.16.168.38,2.16.168.39,2.16.168.40,2.16.168.41,2.16.168.43,2.16.168.44,2.16.168.45 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.16.168.46,2.16.168.47,2.16.168.48,2.16.168.49,2.16.168.51,2.16.168.52,2.16.168.53,2.16.168.54,2.16.168.55,2.16.168.56 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.16.168.57,2.16.168.58,2.16.168.59,2.16.168.60,2.16.168.61,2.16.183.198,2.16.183.199,2.16.183.200,2.16.183.209,2.16.183.211 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.16.183.213,2.16.183.214,2.16.183.215,2.16.183.217,2.16.183.222,2.16.183.223,2.16.183.227,2.16.183.230,2.16.183.231,2.16.183.233 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.16.183.234,2.16.183.236,2.16.183.239,2.16.185.73,2.16.185.191,2.16.204.8,2.16.204.13,2.16.204.16,2.16.204.26,2.16.204.197 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.16.204.199,2.16.204.215,2.16.204.216,2.16.206.16,2.16.206.21,2.16.206.73,2.16.206.76,2.16.206.77,2.16.241.197,2.16.241.201 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.16.241.206,2.16.241.224,2.17.22.27,2.17.22.41,2.17.22.139,2.17.22.144,2.17.22.146,2.17.22.152,2.17.22.160,2.17.22.161 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.17.22.162,2.17.22.168,2.17.22.169,2.17.22.170,2.17.22.176,2.17.22.177,2.17.22.179,2.17.22.185,2.17.22.186,2.17.22.192 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.17.22.193,2.17.22.194,2.17.22.195,2.17.180.125,2.18.64.210,2.18.64.217,2.18.66.34,2.18.66.35,2.19.11.105,2.19.11.115 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.19.11.116,2.19.11.119,2.19.11.163,2.19.11.166,2.19.80.139,2.19.80.144,2.19.80.147,2.19.80.152,2.19.80.154,2.19.80.160 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.19.80.161,2.19.80.168,2.19.80.169,2.19.80.171,2.19.80.176,2.19.80.177,2.19.80.178,2.19.80.179,2.19.80.186,2.19.85.162 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.19.85.252,2.19.86.20,2.19.86.100,2.19.97.210,2.19.97.233,2.19.100.241,2.19.101.253,2.19.102.25,2.19.102.28,2.19.122.200 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.19.122.214,2.20.245.164,2.20.245.167,2.20.245.168,2.20.245.169,2.20.245.170,2.20.245.172,2.20.245.174,2.20.245.175,2.20.245.179 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.20.245.180,2.20.245.182,2.20.245.184,2.20.245.186,2.21.20.132,2.21.20.148,2.21.20.151,2.21.20.154,2.21.239.135,2.21.239.137 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.21.239.158,2.21.245.132,2.21.245.147,2.21.245.181,2.21.245.182,2.22.50.105,2.22.50.153,2.22.61.153,2.22.61.163,2.22.61.168 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.22.242.9,2.22.242.11,2.22.242.16,2.22.242.27,2.22.242.64,2.22.242.81,2.22.242.82,2.22.242.83,2.22.242.89,2.22.242.97 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.22.242.99,2.22.242.105,2.22.242.120,2.22.242.128,2.22.242.129,2.22.242.130,2.22.242.136,2.22.242.137,2.22.242.138,2.22.242.144 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.22.242.146,2.22.242.147,2.22.242.225,2.22.242.226,2.22.242.227,2.23.73.143,2.23.81.19,2.23.81.25,2.23.81.50,2.23.81.51 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=2.23.81.58,2.23.81.67,2.23.81.72,2.23.81.99,2.23.209.37,2.23.209.42,2.23.244.64,2.23.245.163,2.23.246.9,2.23.246.164 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=4.145.18.141,4.150.12.102,4.150.223.96,4.150.223.97,4.150.223.98,4.150.223.99,4.150.223.100,4.150.223.101,4.150.223.102,4.150.223.103 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=4.150.223.104,4.150.223.105,4.150.223.106,4.150.223.107,4.150.223.108,4.150.223.109,4.150.223.110,4.150.223.111,4.150.223.112,4.150.223.113 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=4.150.223.114,4.150.223.115,4.152.199.46,4.153.29.52,4.153.57.10,4.175.223.124,4.207.44.64,4.207.44.65,4.207.44.66,4.207.44.67 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=4.207.44.68,4.207.44.69,4.207.44.70,4.207.44.71,4.207.44.72,4.207.44.73,4.207.44.74,4.207.44.75,4.207.44.76,4.207.44.77 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=4.208.165.241,4.208.165.242,4.208.166.194,4.208.166.198,4.208.166.211,4.208.231.73,4.209.164.61,4.231.66.184,4.231.68.226,4.249.200.148 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=9.234.208.81,13.68.233.9,13.69.109.130,13.69.109.131,13.69.116.104,13.69.116.105,13.69.116.107,13.69.116.108,13.69.116.109,13.69.239.69 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=13.89.179.12,13.89.179.15,13.91.96.185,13.91.222.61,13.107.3.128,13.107.5.88,13.107.6.158,13.107.9.158,13.107.12.50,13.107.21.200 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=13.107.22.200,13.107.226.41,13.107.226.45,13.107.226.51,13.107.226.57,13.107.226.67,13.107.226.69,13.107.226.70,13.107.253.41,13.107.253.45 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=13.107.253.51,13.107.253.57,13.107.253.67,13.107.253.69,13.107.253.70,13.248.169.48,20.25.227.174,20.31.169.57,20.42.65.84,20.42.65.85 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.42.65.88,20.42.65.89,20.42.65.90,20.42.65.91,20.42.65.93,20.42.65.94,20.42.72.130,20.42.72.131,20.42.73.24,20.42.73.25 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.42.73.26,20.42.73.27,20.42.73.28,20.42.73.30,20.42.73.31,20.42.179.204,20.50.73.5,20.50.73.14,20.50.73.15,20.50.80.215 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.50.201.194,20.50.201.195,20.50.201.200,20.50.201.201,20.50.201.203,20.50.201.204,20.50.201.205,20.50.201.206,20.52.64.200,20.52.64.201 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.54.232.160,20.56.187.20,20.59.87.225,20.59.87.226,20.59.87.227,20.60.64.196,20.60.225.129,20.60.228.193,20.60.241.65,20.67.186.184 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.74.19.45,20.74.46.118,20.74.47.205,20.76.64.74,20.76.201.171,20.80.35.105,20.80.60.135,20.82.9.214,20.86.201.138,20.89.1.8 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.89.1.9,20.89.1.10,20.89.1.11,20.89.1.12,20.89.1.13,20.93.72.182,20.96.236.177,20.99.129.183,20.99.134.80,20.103.156.88 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.105.99.58,20.112.250.133,20.118.138.130,20.166.91.193,20.166.131.27,20.184.175.0,20.184.175.1,20.184.175.2,20.184.175.3,20.184.175.4 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.184.175.5,20.184.175.6,20.184.175.7,20.184.175.8,20.184.175.9,20.184.175.10,20.184.175.11,20.184.175.12,20.184.175.13,20.184.175.14 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.184.175.15,20.184.175.16,20.184.175.17,20.184.175.18,20.184.175.19,20.184.175.20,20.184.175.21,20.184.175.22,20.184.175.23,20.189.173.0 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=20.191.45.158,20.199.58.43,20.209.154.161,20.223.35.26,20.223.36.55,20.223.217.17,20.231.239.246,20.234.74.24,20.236.44.162,23.15.178.138 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.15.178.152,23.15.178.195,23.15.178.200,23.15.178.242,23.32.243.39,23.36.163.8,23.36.163.9,23.36.163.11,23.36.163.12,23.36.163.16 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.36.163.25,23.36.163.35,23.37.34.150,23.37.36.83,23.37.44.211,23.37.48.107,23.37.50.176,23.37.52.41,23.37.192.59,23.37.193.149 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.37.193.247,23.37.194.137,23.38.73.143,23.45.238.170,23.48.23.7,23.48.23.10,23.48.23.11,23.48.23.17,23.48.23.24,23.48.23.26 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.48.23.27,23.48.23.31,23.48.23.37,23.48.23.38,23.48.23.43,23.48.23.47,23.48.23.51,23.48.23.52,23.48.23.55,23.48.23.59 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.48.23.60,23.48.23.61,23.48.23.62,23.48.23.64,23.48.23.66,23.50.131.11,23.50.131.12,23.50.131.16,23.50.131.17,23.50.131.33 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.50.131.34,23.50.131.39,23.50.131.40,23.50.131.97,23.50.131.104,23.50.131.106,23.50.131.196,23.50.131.220,23.51.124.231,23.52.181.64 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.52.181.141,23.52.181.237,23.52.182.11,23.53.42.115,23.53.42.120,23.53.42.170,23.53.42.202,23.55.161.150,23.55.161.151,23.55.161.152 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.55.161.165,23.55.163.135,23.55.163.136,23.55.163.138,23.55.163.142,23.55.163.144,23.55.163.145,23.55.163.147,23.55.163.149,23.55.163.154 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.55.231.219,23.56.201.206,23.56.203.142,23.57.21.199,23.58.104.64,23.58.105.166,23.58.106.12,23.58.106.176,23.59.16.64,23.59.17.164 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.59.18.10,23.59.18.165,23.60.201.147,23.60.203.209,23.62.15.3,23.62.15.17,23.63.132.70,23.192.243.86,23.192.245.8,23.192.253.59 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 1/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-1" dir=out remoteip=23.193.116.131,23.193.116.179,23.193.116.227,23.193.116.234,23.194.190.133,23.194.190.141,23.194.190.143,23.194.190.158,23.194.190.161,23.194.190.165 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2"
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=23.197.124.186,23.197.139.235,23.197.142.186,23.199.214.10,23.199.215.203,23.200.24.83,23.200.24.90,23.200.24.95,23.200.24.110,23.200.24.131 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=23.200.24.152,23.200.24.153,23.200.24.170,23.201.241.226,23.207.210.80,23.207.210.81,23.207.210.92,23.207.210.93,23.207.210.132,23.207.210.134 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=23.207.210.136,23.207.210.152,23.207.210.157,23.210.123.101,23.212.210.180,23.213.161.18,23.213.161.116,23.213.161.132,23.213.161.146,23.213.161.149 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=23.215.51.136,23.215.51.171,23.219.138.64,23.219.139.163,34.110.129.54,34.149.55.122,34.160.176.124,40.74.98.196,40.74.98.197,40.74.98.198 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=40.74.98.199,40.77.226.181,40.77.226.250,40.79.141.152,40.79.141.153,40.79.141.154,40.79.141.155,40.79.150.120,40.79.150.121,40.79.150.122 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=40.79.150.123,40.79.163.154,40.79.163.155,40.79.167.9,40.79.167.10,40.79.197.34,40.90.23.153,40.90.23.154,40.90.23.206,40.90.23.208 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=40.90.23.222,40.90.23.247,40.90.137.120,40.90.137.122,40.90.137.124,40.90.137.125,40.90.137.126,40.90.137.127,40.99.148.82,40.99.148.98 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=40.99.148.114,40.99.149.98,40.99.149.130,40.99.149.146,40.99.149.162,40.99.149.178,40.99.149.210,40.99.150.2,40.99.150.18,40.99.150.34 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=40.99.150.50,40.99.150.66,40.99.150.82,40.99.150.98,40.99.150.114,40.99.155.226,40.99.155.242,40.99.157.2,40.99.157.18,40.99.157.34 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=40.99.157.50,40.99.204.2,40.99.204.18,40.99.204.34,40.99.204.50,40.99.204.66,40.99.204.82,40.99.204.98,40.99.204.114,40.99.204.130 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=40.99.204.146,40.99.204.162,40.99.204.178,40.99.204.194,40.99.204.210,40.99.204.226,40.99.204.242,40.99.205.2,40.99.205.18,40.99.205.34 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=40.99.205.50,40.99.214.34,40.99.222.178,40.118.171.167,48.209.6.48,48.209.109.33,48.209.109.37,48.209.109.54,48.209.109.57,48.209.109.58 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=48.209.133.15,48.209.138.168,48.209.138.176,48.209.138.189,48.209.144.71,48.209.162.134,48.209.164.47,48.209.180.244,48.211.71.196,48.211.71.198 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=48.211.71.201,48.211.71.204,48.211.73.55,51.11.192.48,51.11.192.49,51.11.192.50,51.11.192.51,51.104.15.252,51.104.15.253,51.105.71.136 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=51.105.71.137,51.107.129.108,51.107.193.8,51.116.246.104,51.116.246.105,51.116.246.106,51.116.253.168,51.116.253.169,51.116.253.170,51.132.193.104 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=51.132.193.105,51.137.3.145,51.143.111.7,52.97.135.98,52.97.176.34,52.97.179.194,52.97.183.194,52.97.188.66,52.97.189.66,52.97.189.98 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.97.190.2,52.97.190.34,52.97.200.130,52.97.200.146,52.97.200.162,52.97.200.178,52.97.201.66,52.97.201.82,52.97.201.98,52.97.201.114 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.97.229.210,52.97.250.194,52.97.250.210,52.97.250.226,52.97.250.242,52.98.152.162,52.98.152.178,52.98.152.194,52.98.152.242,52.98.171.226 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.98.171.242,52.98.175.2,52.98.175.18,52.98.178.210,52.98.178.226,52.98.178.242,52.98.179.34,52.98.179.50,52.98.179.66,52.98.179.82 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.98.179.98,52.98.179.114,52.98.179.130,52.98.179.146,52.98.179.162,52.98.179.178,52.98.179.194,52.98.179.210,52.98.179.226,52.98.179.242 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.98.228.50,52.98.229.82,52.98.229.98,52.98.229.114,52.98.229.130,52.98.229.146,52.98.229.162,52.98.229.178,52.98.231.242,52.98.232.2 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.98.232.18,52.98.232.34,52.98.232.50,52.98.239.98,52.98.239.114,52.98.239.130,52.98.239.146,52.98.239.162,52.98.239.178,52.98.239.194 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.98.240.2,52.98.240.18,52.98.240.34,52.98.240.50,52.98.240.66,52.98.240.82,52.98.240.98,52.98.240.114,52.98.240.130,52.98.240.146 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.98.241.162,52.98.241.178,52.98.241.194,52.98.242.242,52.98.243.2,52.98.243.18,52.98.243.34,52.98.243.50,52.98.252.66,52.98.252.82 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.98.252.98,52.98.252.114,52.98.252.130,52.98.252.226,52.98.252.242,52.98.253.2,52.98.253.18,52.98.253.34,52.98.253.50,52.98.253.66 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.98.253.82,52.98.253.98,52.98.253.146,52.98.253.162,52.98.253.178,52.110.0.0,52.110.0.1,52.110.0.7,52.110.0.11,52.110.0.14 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.0.26,52.110.0.28,52.110.0.29,52.110.0.33,52.110.0.38,52.110.0.47,52.110.0.49,52.110.0.50,52.110.0.51,52.110.0.57 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.0.60,52.110.0.62,52.110.0.63,52.110.0.67,52.110.0.70,52.110.0.72,52.110.0.75,52.110.0.76,52.110.0.81,52.110.0.84 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.0.86,52.110.0.88,52.110.0.97,52.110.0.106,52.110.0.107,52.110.0.108,52.110.0.114,52.110.0.116,52.110.0.117,52.110.0.119 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.0.120,52.110.0.122,52.110.0.139,52.110.0.144,52.110.0.145,52.110.1.6,52.110.1.52,52.110.1.61,52.110.1.79,52.110.1.172 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.1.177,52.110.1.190,52.110.1.212,52.110.15.193,52.110.15.195,52.110.15.203,52.110.15.204,52.110.15.206,52.110.15.210,52.110.15.211 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.17.0,52.110.17.1,52.110.17.2,52.110.17.3,52.110.17.4,52.110.17.5,52.110.17.6,52.110.17.7,52.110.17.8,52.110.17.9 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.17.10,52.110.17.11,52.110.17.12,52.110.17.13,52.110.17.14,52.110.17.15,52.110.17.16,52.110.17.17,52.110.17.18,52.110.17.19 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.17.20,52.110.17.21,52.110.17.22,52.110.17.23,52.110.17.24,52.110.17.25,52.110.17.26,52.110.17.27,52.110.17.28,52.110.17.29 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.17.30,52.110.17.31,52.110.17.32,52.110.17.33,52.110.17.34,52.110.17.35,52.110.17.36,52.110.17.37,52.110.17.38,52.110.17.39 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.17.40,52.110.17.41,52.110.17.42,52.110.17.43,52.110.17.44,52.110.17.45,52.110.17.46,52.110.17.47,52.110.17.48,52.110.17.49 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.17.50,52.110.17.51,52.110.17.52,52.110.17.53,52.110.17.54,52.110.17.55,52.110.17.56,52.110.17.57,52.110.17.58,52.110.17.59 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.17.60,52.110.17.61,52.110.17.62,52.110.17.63,52.110.17.64,52.110.17.65,52.110.17.66,52.110.17.67,52.110.17.68,52.110.17.69 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.17.70,52.110.17.71,52.110.17.72,52.110.17.73,52.110.17.74,52.110.17.75,52.110.20.0,52.110.20.1,52.110.20.2,52.110.20.3 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.20.4,52.110.20.5,52.110.20.6,52.110.20.7,52.110.20.64,52.110.20.65,52.110.20.66,52.110.20.67,52.110.20.68,52.110.20.69 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.20.70,52.110.20.71,52.110.20.72,52.110.20.73,52.110.20.74,52.110.20.75,52.110.20.76,52.110.20.77,52.110.20.78,52.110.20.79 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.20.80,52.110.20.81,52.110.20.82,52.110.20.83,52.110.20.84,52.110.20.85,52.110.20.86,52.110.20.87,52.110.20.88,52.110.20.89 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.110.20.90,52.110.20.91,52.110.20.92,52.110.20.93,52.110.20.94,52.123.128.14,52.123.129.14,52.123.224.64,52.123.224.65,52.123.224.66 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.123.224.67,52.123.224.68,52.123.224.69,52.123.224.70,52.123.224.71,52.123.224.72,52.123.224.73,52.123.224.74,52.123.224.75,52.123.224.128 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.123.224.129,52.123.224.130,52.123.224.131,52.123.224.132,52.123.224.133,52.123.224.134,52.123.224.135,52.123.240.0,52.123.240.4,52.123.240.5 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.123.240.9,52.123.240.11,52.123.240.12,52.123.240.18,52.123.240.23,52.123.240.37,52.123.240.38,52.123.240.41,52.123.240.47,52.123.240.49 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.123.240.50,52.123.240.56,52.123.240.63,52.123.240.64,52.123.240.66,52.123.240.72,52.123.240.74,52.123.240.77,52.123.240.81,52.123.240.83 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.123.240.84,52.123.240.85,52.123.240.86,52.123.240.90,52.123.240.95,52.123.240.97,52.123.240.106,52.123.240.107,52.123.240.108,52.123.240.109 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.123.240.110,52.123.240.116,52.123.240.135,52.123.240.144,52.123.240.155,52.123.240.156,52.123.240.164,52.123.243.2,52.123.243.3,52.123.243.10 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 2/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-2" dir=out remoteip=52.123.243.11,52.123.243.14,52.123.243.15,52.123.243.16,52.123.243.17,52.123.243.18,52.123.243.19,52.123.243.20,52.123.243.32,52.123.243.33 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3"
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.243.34,52.123.243.35,52.123.243.36,52.123.243.37,52.123.243.38,52.123.243.39,52.123.243.40,52.123.243.41,52.123.243.43,52.123.243.44 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.243.45,52.123.243.46,52.123.243.47,52.123.243.64,52.123.243.65,52.123.243.66,52.123.243.67,52.123.243.68,52.123.243.69,52.123.243.70 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.243.71,52.123.243.72,52.123.243.73,52.123.243.74,52.123.243.75,52.123.243.76,52.123.243.77,52.123.243.78,52.123.243.79,52.123.243.80 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.243.81,52.123.243.82,52.123.243.83,52.123.243.84,52.123.243.85,52.123.243.86,52.123.243.87,52.123.243.88,52.123.243.89,52.123.243.90 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.243.91,52.123.243.92,52.123.243.93,52.123.243.94,52.123.243.95,52.123.243.192,52.123.243.193,52.123.243.194,52.123.243.195,52.123.243.196 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.243.197,52.123.243.198,52.123.243.199,52.123.243.200,52.123.243.201,52.123.243.202,52.123.243.203,52.123.243.204,52.123.243.205,52.123.243.206 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.243.207,52.123.243.208,52.123.243.209,52.123.243.210,52.123.243.211,52.123.243.212,52.123.243.213,52.123.243.214,52.123.243.215,52.123.243.216 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.243.217,52.123.243.218,52.123.243.219,52.123.243.220,52.123.243.221,52.123.243.222,52.123.243.223,52.123.245.160,52.123.245.161,52.123.245.162 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.245.163,52.123.245.164,52.123.245.165,52.123.245.166,52.123.245.167,52.123.245.168,52.123.245.169,52.123.245.170,52.123.245.171,52.123.245.172 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.245.173,52.123.245.174,52.123.245.175,52.123.246.3,52.123.246.4,52.123.246.7,52.123.246.8,52.123.246.9,52.123.246.13,52.123.246.14 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.246.15,52.123.246.25,52.123.246.26,52.123.246.27,52.123.246.28,52.123.246.31,52.123.246.34,52.123.246.41,52.123.246.42,52.123.246.44 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.246.45,52.123.246.46,52.123.246.49,52.123.246.53,52.123.246.59,52.123.246.62,52.123.246.66,52.123.246.80,52.123.246.96,52.123.246.97 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.123.246.98,52.123.246.103,52.138.229.67,52.158.208.111,52.159.108.190,52.167.109.66,52.168.112.66,52.168.112.67,52.168.117.168,52.168.117.169 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.168.117.170,52.168.117.171,52.168.117.174,52.168.117.175,52.178.17.2,52.178.17.3,52.178.17.232,52.178.17.233,52.178.17.234,52.178.17.235 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=52.182.141.62,52.182.141.63,52.182.143.212,52.184.83.198,52.184.221.185,52.228.161.161,52.232.69.150,57.150.192.97,57.153.246.3,57.155.101.212 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=57.155.104.224,64.4.54.36,64.4.54.50,64.4.54.254,65.52.98.231,65.52.100.7,65.52.100.9,65.52.100.11,65.52.100.91,65.52.100.92 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=65.52.100.93,65.52.100.94,65.52.241.40,65.55.252.93,65.55.252.190,72.145.35.144,72.153.5.112,72.153.10.142,72.154.15.222,72.246.29.55 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=72.246.29.230,72.246.30.63,72.246.30.94,72.247.153.107,72.247.153.114,72.247.153.160,72.247.153.208,76.223.54.146,85.210.196.11,88.221.60.83 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=88.221.61.177,88.221.110.67,88.221.110.88,88.221.110.121,88.221.110.138,88.221.110.144,88.221.110.178,88.221.110.209,88.221.110.242,88.221.123.9 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=88.221.123.49,88.221.123.82,88.221.123.83,88.221.123.89,88.221.123.137,88.221.123.171,88.221.123.187,88.221.123.193,88.221.123.218,88.221.168.235 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=88.221.169.187,88.221.170.202,92.123.12.136,92.123.12.152,92.123.12.164,92.123.12.170,95.100.65.221,95.100.102.9,95.100.102.164,95.100.248.132 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=95.100.248.136,95.100.248.139,95.100.248.152,95.101.9.139,95.101.9.144,95.101.9.145,95.101.9.147,95.101.79.17,95.101.79.25,95.101.79.33 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=95.101.79.43,95.101.79.48,95.101.79.51,95.101.79.57,95.101.79.59,95.101.79.65,95.101.79.67,95.101.79.89,95.101.79.106,95.101.171.135 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=95.101.171.142,95.101.171.143,95.101.171.149,95.101.171.154,95.101.171.164,95.101.171.170,95.101.171.171,95.101.171.174,95.101.171.176,95.101.171.179 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=95.101.171.189,95.101.171.200,95.101.171.203,95.101.171.206,95.101.171.209,95.101.171.211,95.101.176.121,95.101.182.9,95.101.182.34,95.101.182.48 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=95.101.182.72,95.101.182.73,95.101.182.131,98.64.238.3,102.37.72.192,104.40.82.182,104.46.162.224,104.46.162.229,104.46.162.230,104.46.162.231 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=104.73.230.96,104.73.232.18,104.79.37.171,104.82.100.204,104.85.252.40,104.86.52.199,104.86.57.229,104.86.58.122,104.101.239.244,104.101.253.96 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=104.102.0.18,104.102.9.84,104.102.15.134,104.102.41.98,104.102.45.22,104.102.56.88,104.102.62.132,104.102.63.189,104.122.34.204,104.122.37.116 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=104.124.11.74,104.124.11.98,104.124.11.99,104.124.11.105,104.124.11.145,104.124.11.201,104.124.11.218,104.208.16.94,108.141.15.7,108.141.37.120 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=128.85.219.1,129.151.218.5,131.107.255.255,131.145.140.232,131.253.33.200,131.253.33.203,134.170.52.151,134.170.185.70,135.233.45.220,135.233.45.221 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=135.233.45.222,135.233.45.223,135.234.160.244,135.234.160.245,135.234.160.246,136.144.250.115,146.75.118.172,146.75.122.172,150.171.22.11,150.171.22.17 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=150.171.27.10,150.171.28.10,150.171.73.13,150.171.74.13,150.171.109.34,150.171.109.35,150.171.109.36,150.171.109.65,150.171.109.66,150.171.109.70 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=150.171.109.71,150.171.109.72,150.171.109.73,150.171.109.74,150.171.109.77,150.171.109.100,150.171.109.101,150.171.109.103,150.171.109.113,150.171.109.114 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=150.171.109.115,150.171.109.117,150.171.109.118,150.171.109.145,150.171.109.146,150.171.109.150,150.171.109.178,150.171.109.183,150.171.109.193,150.171.109.194 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=150.171.110.1,150.171.110.2,150.171.110.5,150.171.110.6,150.171.110.52,150.171.110.53,150.171.110.54,150.171.110.56,150.171.110.117,150.171.110.145 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=150.171.110.146,150.171.110.147,150.171.110.177,150.171.110.178,150.171.110.179,150.171.110.193,150.171.110.194,150.171.110.195,150.171.110.209,150.171.110.210 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=150.171.110.211,157.55.129.21,172.178.160.17,172.178.160.19,172.178.160.20,172.178.160.22,172.178.240.161,172.178.240.162,172.178.240.163,172.179.80.7 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=172.184.64.170,172.184.64.171,172.205.25.163,172.205.80.42,172.211.123.248,172.211.123.249,172.211.123.250,172.211.159.152,172.215.188.225,172.215.188.232 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=184.30.158.156,184.30.218.215,184.30.220.140,184.31.87.239,184.31.94.42,184.31.95.119,184.86.103.4,184.86.103.5,184.86.103.10,184.86.103.16 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=184.86.103.18,184.86.251.7,184.86.251.10,184.86.251.13,184.86.251.16,199.232.210.172,199.232.214.172,204.79.197.197,204.79.197.200,204.79.197.201 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=204.79.197.203,204.79.197.204,204.79.197.206,204.79.197.208,204.79.197.209,204.79.197.210,204.79.197.211,204.79.197.212,204.79.197.213,204.79.197.214 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (Block 3/3) (Red)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-3" dir=out remoteip=207.46.223.94,207.68.166.254 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall delete rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1"
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=2.19.86.100,2.19.102.25,2.23.245.163,4.150.223.96,4.150.223.97,4.150.223.98,4.150.223.99,4.150.223.100,4.150.223.101,4.150.223.102 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=4.150.223.103,4.150.223.104,4.150.223.105,4.150.223.106,4.150.223.107,4.150.223.108,4.150.223.109,4.150.223.110,4.150.223.111,4.150.223.112 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=4.150.223.113,4.150.223.114,4.150.223.115,4.153.29.52,4.175.223.124,4.207.44.64,4.207.44.65,4.207.44.66,4.207.44.67,4.207.44.68 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=4.207.44.69,4.207.44.70,4.207.44.71,4.207.44.72,4.207.44.73,4.207.44.74,4.207.44.75,4.207.44.76,4.207.44.77,4.209.164.61 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=4.231.66.184,4.231.68.226,4.247.188.233,13.69.109.130,13.69.109.131,13.69.116.104,13.69.116.105,13.69.116.107,13.69.116.108,13.69.116.109 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=13.69.239.69,13.89.179.12,13.89.179.15,20.42.65.84,20.42.65.85,20.42.65.88,20.42.65.89,20.42.65.90,20.42.65.91,20.42.65.93 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=20.42.65.94,20.42.72.130,20.42.72.131,20.42.73.24,20.42.73.25,20.42.73.26,20.42.73.27,20.42.73.28,20.42.73.30,20.42.73.31 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=20.42.179.204,20.50.73.5,20.50.73.14,20.50.73.15,20.50.80.215,20.50.201.194,20.50.201.195,20.50.201.200,20.50.201.201,20.50.201.203 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=20.50.201.204,20.50.201.205,20.50.201.206,20.52.64.200,20.52.64.201,20.56.187.20,20.60.225.129,20.60.228.193,20.60.241.65,20.76.201.171 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=20.82.9.214,20.89.1.8,20.89.1.9,20.89.1.10,20.89.1.11,20.89.1.12,20.89.1.13,20.93.72.182,20.118.138.130,20.140.95.0 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=20.140.134.64,20.140.134.65,20.140.137.180,20.140.137.181,20.140.137.182,20.140.200.208,20.184.175.0,20.184.175.1,20.184.175.2,20.184.175.3 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=20.184.175.4,20.184.175.5,20.184.175.6,20.184.175.7,20.184.175.8,20.184.175.9,20.184.175.10,20.184.175.11,20.184.175.12,20.184.175.13 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=20.184.175.14,20.184.175.15,20.184.175.16,20.184.175.17,20.184.175.18,20.184.175.19,20.184.175.20,20.184.175.21,20.184.175.22,20.184.175.23 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=20.189.173.0,20.189.173.22,20.191.45.158,20.209.154.161,23.52.181.64,23.58.105.166,23.219.139.163,40.69.111.209,40.69.111.210,40.74.98.196 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=40.74.98.197,40.74.98.198,40.74.98.199,40.77.226.250,40.79.141.152,40.79.141.153,40.79.141.154,40.79.141.155,40.79.150.120,40.79.150.121 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=40.79.150.122,40.79.150.123,40.79.163.154,40.79.163.155,40.79.167.9,40.79.167.10,40.79.197.34,40.118.171.167,48.209.6.48,48.209.133.15 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=48.209.138.168,48.209.138.189,48.209.144.71,48.209.162.134,48.209.164.47,48.209.180.244,51.11.192.48,51.11.192.49,51.11.192.50,51.11.192.51 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=51.104.15.252,51.104.15.253,51.105.71.136,51.105.71.137,51.107.193.9,51.116.246.104,51.116.246.105,51.116.246.106,51.116.253.168,51.116.253.169 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=51.116.253.170,51.132.193.104,51.132.193.105,51.137.3.145,51.143.111.7,52.138.229.67,52.158.208.111,52.167.109.66,52.168.112.66,52.168.112.67 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=52.168.117.168,52.168.117.169,52.168.117.170,52.168.117.171,52.168.117.174,52.168.117.175,52.178.17.2,52.178.17.3,52.178.17.232,52.178.17.233 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=52.178.17.234,52.178.17.235,52.178.17.236,52.182.141.62,52.182.141.63,52.182.143.212,52.184.221.185,52.228.161.161,52.245.128.76,52.245.128.77 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=52.245.128.78,52.245.128.79,52.245.136.44,52.245.136.45,52.245.136.46,52.245.136.47,57.150.192.97,57.153.246.3,57.155.101.212,64.4.54.254 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=65.52.100.7,65.52.100.9,65.52.100.11,65.52.100.91,65.52.100.92,65.52.100.93,65.52.100.94,65.55.252.93,72.145.35.144,72.147.149.16 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=72.153.5.112,72.153.10.142,72.154.15.222,72.246.30.63,85.210.193.152,85.210.196.11,88.221.170.202,98.64.238.3,104.46.162.224,104.46.162.229 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=104.46.162.230,104.46.162.231,104.208.16.94,108.141.15.7,108.141.37.120,128.85.219.1,134.170.52.151,134.170.185.70,135.233.45.220,135.233.45.221 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=135.233.45.222,135.233.45.223,135.234.160.244,135.234.160.245,135.234.160.246,157.55.129.21,172.178.240.161,172.178.240.162,172.178.240.163,172.205.25.163 enable=yes profile=any action=block
# IP address block for Microsoft telemetry (LIGHT) (Block 1/1) (Yellow)
netsh advfirewall firewall add rule name="W10Privacy-Block-Microsoft-IPs-used-for-telemetry-data-delivery-LIGHT-1" dir=out remoteip=172.205.80.42,172.211.159.152,172.215.188.225,172.215.188.232,207.46.223.94,207.68.166.254 enable=yes profile=any action=block

# Uninstall the "Clipchamp" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Clipchamp.Clipchamp*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "3D Builder" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.3DBuilder*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Cortana" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.549981C3F5F10*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "ApplicationCompatibilityEnhancements" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.ApplicationCompatibilityEnhancements*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Money" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.BingFinance*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Cooking and enjoyment" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.BingFoodAndDrink*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Health and Fitness" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.BingHealthAndFitness*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "News" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.BingNews*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Microsoft BingSearch" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.BingSearch*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Sports" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.BingSports*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Travel" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.BingTravel*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Weather" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.BingWeather*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Phone" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.CommsPhone*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "EdgeGameAssist" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Edge.GameAssist*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "GamingApp" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.GamingApp*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "GetHelp" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.GetHelp*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "First Steps" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Getstarted*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "HEIF Image Extensions" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.HEIFImageExtension*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "HEVC Video Extension Codec" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.HEVCVideoExtension*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Messaging" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Messaging*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Microsoft 3D Viewer" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Microsoft3DViewer*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Microsoft Edge Stable" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.MicrosoftEdge.Stable*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Get Office" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.MicrosoftOfficeHub*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Microsoft Solitaire Collection" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.MicrosoftSolitaireCollection*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Microsoft Sticky Notes" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.MicrosoftStickyNotes*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Mixed Reality Portal" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.MixedReality.Portal*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "MSPaint" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.MSPaint*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "OneNote" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Office.OneNote*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Sway" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Office.Sway*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "OneConnect" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.OneConnect*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Outlook (new)" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.OutlookForWindows*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Paint" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Paint*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall "Contacts" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.People*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "PowerAutomateDesktop" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.PowerAutomateDesktop*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Print3D" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Print3D*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Raw image enhancement" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.RawImageExtension*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Reader" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Reader*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "ScreenSketch" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.ScreenSketch*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Skype download" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.SkypeApp*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "StorePurchase" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.StorePurchaseApp*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "To Do" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Todos*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "VP9VideoExtensions" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.VP9VideoExtensions*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Wallet" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Wallet*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "WebMediaExtensions" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WebMediaExtensions*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "WebpImageExtension" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WebpImageExtension*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "DevHome" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Windows.DevHome*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Photos" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Windows.Photos*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "alarm and clock" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsAlarms*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Calculator" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsCalculator*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Camera" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsCamera*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Mail" and "Calendar" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*microsoft.windowscommunicationsapps*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Feedback Hub" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsFeedbackHub*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Maps" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsMaps*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Editor"/"Notepad" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsNotepad*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "companion phone" app!! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsPhone*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Reading List" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsReadingList*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Scan" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsScan*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Voice Recorder" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsSoundRecorder*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Windows Terminal" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.WindowsTerminal*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Xbox-TCUI" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.Xbox.TCUI*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Xbox" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.XboxApp*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "XboxGameOverlay" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.XboxGameOverlay*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "XboxGamingOverlay" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.XboxGamingOverlay*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "XboxIdentityProvider" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.XboxIdentityProvider*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "XboxSpeechToTextOverlay" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.XboxSpeechToTextOverlay*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "YourPhone" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.YourPhone*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Groove-Musik" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.ZuneMusic*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Movies and TV shows" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Microsoft.ZuneVideo*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Remote help" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*MicrosoftCorporationII.QuickAssist*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Client WebExperience" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*MicrosoftWindows.Client.WebExperience*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Microsoft CrossDevice" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*MicrosoftWindows.CrossDevice*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Microsoft Teams" app! (Red)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*MSTeams*' } | Select-Object -First 1 | ForEach-Object { dism.exe /Online /Remove-ProvisionedAppxPackage /PackageName:$($_.PackageName) }"
# Uninstall the "Twitter" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*9E2F88E3.Twitter*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Clipchamp" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Clipchamp.Clipchamp*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Candy Crush" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*king.com.CandyCrushSodaSaga*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "3D Builder" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.3DBuilder*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Cortana" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.549981C3F5F10*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "ApplicationCompatibilityEnhancements" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.ApplicationCompatibilityEnhancements*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Money"/"Finance" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.BingFinance*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Health and Fitness" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.BingHealthAndFitness*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall "Maps (Bing Maps)" (user app) (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.BingMaps*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "News" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.BingNews*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "BingSearch" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.BingSearch*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Sports" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.BingSports*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Travel" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.BingTravel*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Weather" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.BingWeather*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Phone" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.CommsPhone*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Microsoft Copilot" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Copilot*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "EdgeGameAssist" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Edge.GameAssist*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "GamingApp" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.GamingApp*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "GetHelp" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.GetHelp*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "First Steps" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Getstarted*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "HEIF Image Extensions" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.HEIFImageExtension*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall "Tips" (user app) (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.HelpAndTips*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "HEVC Video Extension Codec" app! (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.HEVCVideoExtension*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Skype-Video" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Messaging*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "3D Viewer" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Microsoft3DViewer*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Microsoft Edge Stable" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.MicrosoftEdge.Stable*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Get Office" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.MicrosoftOfficeHub*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Microsoft Solitaire Collection" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.MicrosoftSolitaireCollection*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Sticky Notes" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.MicrosoftStickyNotes*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Mixed Reality Portal" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.MixedReality.Portal*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Paint 3D" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.MSPaint*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "OneNote" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Office.OneNote*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Sway" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Office.Sway*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "WLAN and mobile phone credit" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.OneConnect*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Outlook (new)" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.OutlookForWindows*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Paint" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Paint*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall "Contacts" app! (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.People*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "PowerAutomateDesktop" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.PowerAutomateDesktop*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Print3D" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Print3D*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Raw image enhancement" app! (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.RawImageExtension*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Reader" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Reader*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "ScreenSketch" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.ScreenSketch*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Skype download" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.SkypeApp*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "StorePurchaseApp" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.StorePurchaseApp*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "To Do" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Todos*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "VP9VideoExtensions" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.VP9VideoExtensions*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Wallet" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Wallet*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "WebMediaExtensions" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WebMediaExtensions*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "WebpImageExtension" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WebpImageExtension*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "WidgetsPlatformRuntime" app! (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WidgetsPlatformRuntime*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Photos" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Windows.Photos*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "alarm and clock" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsAlarms*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Calculator" app! (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsCalculator*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Camera" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsCamera*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Mail" and "Calendar" app! (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*microsoft.windowscommunicationsapps*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Feedback Hub" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsFeedbackHub*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Maps" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsMaps*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Editor"/"Notepad" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsNotepad*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "companion phone" app!! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsPhone*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Scan" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsScan*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Voice Recorder" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsSoundRecorder*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall "Microsoft Store" (user app) (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsStore*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Windows Terminal" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.WindowsTerminal*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Xbox-TCUI" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.Xbox.TCUI*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Xbox" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.XboxApp*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "XboxGameOverlay" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.XboxGameOverlay*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "XboxGamingOverlay" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.XboxGamingOverlay*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "XboxIdentityProvider" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.XboxIdentityProvider*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall "Xbox (Live Games)" (user app) (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.XboxLIVEGames*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "XboxSpeechToTextOverlay" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.XboxSpeechToTextOverlay*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "YourPhone" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.YourPhone*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Groove-Musik" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.ZuneMusic*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Movies and TV shows" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*Microsoft.ZuneVideo*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Remote help" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*MicrosoftCorporationII.QuickAssist*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Teams" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*MicrosoftTeams*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Client WebExperience" app! (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*MicrosoftWindows.Client.WebExperience*' } | Select-Object -First 1 | Remove-AppxPackage"
# Uninstall the "Microsoft Teams" app! (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object { $_.Name -like '*MSTeams*' } | Select-Object -First 1 | Remove-AppxPackage"

# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { if ((Get-MpComputerStatus -ErrorAction Stop).AntivirusEnabled) { Add-MpPreference -ExclusionPath 'C:\Windows\System32\drivers\etc' } } catch { }"
pushd "C:\Windows\System32\drivers\etc"
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 0.0.0.0 # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 0.0.0.0 # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0001.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0001.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0001.dc-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0001.dc-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0002.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0002.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0003.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0003.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0003.dc-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0003.dc-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0004.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0004.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0005.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0005.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0006.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0006.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0007.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0007.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0008.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0008.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0009.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0009.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0010.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0010.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0011.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0011.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-0012.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-0012.a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a.ads1.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a.ads1.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a.ads2.msads.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a.ads2.msads.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a.ads2.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a.ads2.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 a.rad.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 a.rad.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 aad.cs.dds.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 aad.cs.dds.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ac3.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ac3.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ads.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ads.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ads1.msads.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ads1.msads.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ads1.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ads1.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 alpha.telemetry.microsft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 alpha.telemetry.microsft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 alpha.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 alpha.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 answers.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 answers.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 apac1.notify.windows.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 apac1.notify.windows.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 api.bing.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 api.bing.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 api.cortana.ai # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 api.cortana.ai # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 api.onedrive.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 api.onedrive.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 appex-rf.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 appex-rf.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 apps.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 apps.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 arc.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 arc.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 arc.msn.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 arc.msn.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ars.smartscreen.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ars.smartscreen.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 asimov-win.settings.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 asimov-win.settings.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 au-v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 au-v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 au-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 au-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 au.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 au.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 auth.gfx.ms # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 auth.gfx.ms # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 az361816.vo.msecnd.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 az361816.vo.msecnd.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 az512334.vo.msecnd.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 az512334.vo.msecnd.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 b.ads1.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 b.ads1.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 b.ads2.msads.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 b.ads2.msads.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 b.rad.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 b.rad.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 bingads.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 bingads.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 browser.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 browser.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 browser.pipe.aria.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 browser.pipe.aria.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 bubblewitch3mobile.king.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 bubblewitch3mobile.king.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 c-0001.dc-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 c-0001.dc-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 c.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 c.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 c1.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 c1.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 cache.datamart.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cache.datamart.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 candycrush.king.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 candycrush.king.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 candycrushsoda.king.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 candycrushsoda.king.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 cdn.content.prod.cms.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cdn.content.prod.cms.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 cdn.onenote.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cdn.onenote.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 cdpcs.access.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cdpcs.access.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 cds26.ams9.msecn.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cds26.ams9.msecn.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 ceuswatcab01.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ceuswatcab01.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 ceuswatcab02.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ceuswatcab02.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 checkappexec.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 checkappexec.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 choice.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 choice.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 choice.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 choice.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 client-office365-tas.msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 client-office365-tas.msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 client-s.gateway.messenger.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 client-s.gateway.messenger.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 client.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 client.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 clientconfig.passport.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 clientconfig.passport.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 co2.sls.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 co2.sls.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 co4.telecommand.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 co4.telecommand.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 co4.telecommand.telemetry.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 co4.telecommand.telemetry.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 compatexchange.cloudapp.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 compatexchange.cloudapp.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 compatexchange1.trafficmanager.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 compatexchange1.trafficmanager.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 config.edge.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 config.edge.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 config.teams.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 config.teams.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 continuum.dds.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 continuum.dds.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 corp.sts.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 corp.sts.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 corpext.msitadfs.glbdns2.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 corpext.msitadfs.glbdns2.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 cs1.wpc.v0cdn.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cs1.wpc.v0cdn.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 cs11.wpc.v0cdn.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cs11.wpc.v0cdn.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 cs1137.wpc.gammacdn.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cs1137.wpc.gammacdn.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 cy2.displaycatalog.md.mp.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cy2.displaycatalog.md.mp.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 cy2.licensing.md.mp.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cy2.licensing.md.mp.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 cy2.settings.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cy2.settings.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 cy2.vortex.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 cy2.vortex.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 db5-dspcdn.tlu.dl.delivery.mp.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 db5-dspcdn.tlu.dl.delivery.mp.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 db5-eap.settings-win.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 db5-eap.settings-win.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 db5.settings-win.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 db5.settings-win.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 db5.vortex.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 db5.vortex.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 db5.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 db5.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 db5p.wns.notify.windows.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 db5p.wns.notify.windows.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 db5p.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 db5p.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 dds.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 dds.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 de-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 de-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 de.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 de.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 diagnostics.support.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 diagnostics.support.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 displaycatalog.mp.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 displaycatalog.mp.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 dm3p.wns.notify.windows.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 dm3p.wns.notify.windows.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 dmd.metaservices.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 dmd.metaservices.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 dmd.metaservices.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 dmd.metaservices.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 dns.msftncsi.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 dns.msftncsi.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 e-0009.e-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 e-0009.e-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 e-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 e-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 eaus2watcab01.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 eaus2watcab01.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 eaus2watcab02.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 eaus2watcab02.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 eu-v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 eu-v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 eu-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 eu-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 eu.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 eu.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 eu.vortex.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 eu.vortex.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 europe.smartscreen-prod.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 europe.smartscreen-prod.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 events-sandbox.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 events-sandbox.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 evoke-windowsservices-tas.msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 evoke-windowsservices-tas.msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 fd.dds.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 fd.dds.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 feedback.microsoft-hohm.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 feedback.microsoft-hohm.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 feedback.search.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 feedback.search.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 feedback.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 feedback.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 finance.services.appex.bing.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 finance.services.appex.bing.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 flex.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 flex.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 flightingservicewus.cloudapp.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 flightingservicewus.cloudapp.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 foodanddrink.tile.appex.bing.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 foodanddrink.tile.appex.bing.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 fs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 fs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 g.bing.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 g.bing.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 g.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 g.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 g.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 g.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 g.msn.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 g.msn.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 geo.settings-win.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 geo.settings-win.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 geo.settings.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 geo.settings.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 geo.vortex.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 geo.vortex.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 global.sam.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 global.sam.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 go.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 go.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 h1.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 h1.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 h2.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 h2.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 hk2.settings.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 hk2.settings.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 hk2.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 hk2.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 i1.services.social.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 i1.services.social.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 i1.services.social.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 i1.services.social.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 iecvlist.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 iecvlist.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ieonlinews.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ieonlinews.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ieonlinews.trafficmanager.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ieonlinews.trafficmanager.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 inference.location.live.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 inference.location.live.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 insiderservice.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 insiderservice.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ip5.afdorigin-prod-am02.afdogw.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ip5.afdorigin-prod-am02.afdogw.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ipv4.login.msa.akadns6.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ipv4.login.msa.akadns6.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 iriscoremetadataprod.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 iriscoremetadataprod.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 jp-v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 jp-v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 jp-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 jp-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 lb1.www.ms.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 lb1.www.ms.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 live.rads.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 live.rads.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 location-inference-westus.cloudapp.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 location-inference-westus.cloudapp.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 m.hotmail.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 m.hotmail.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 mediaredirect.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 mediaredirect.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 mobile.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 mobile.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 mobile.pipe.aria.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 mobile.pipe.aria.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 modern.watson.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 modern.watson.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 modern.watson.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 modern.watson.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 msagfx.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 msagfx.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 msftncsi.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 msftncsi.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 msnbot-65-55-108-23.search.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 msnbot-65-55-108-23.search.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 nexus.officeapps.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 nexus.officeapps.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 nexusrules.officeapps.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 nexusrules.officeapps.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 oca.telemetry.microsft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 oca.telemetry.microsft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 oca.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 oca.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 oca.telemetry.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 oca.telemetry.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ocos-office365-s2s.msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ocos-office365-s2s.msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 officecdn.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 officecdn.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 officecdn.microsoft.com.edgesuite.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 officecdn.microsoft.com.edgesuite.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 officeclient.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 officeclient.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 oneclient.sfx.ms # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 oneclient.sfx.ms # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 onecollector.cloudapp.aria.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 onecollector.cloudapp.aria.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 onesettings-bn2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 onesettings-bn2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 onesettings-cy2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 onesettings-cy2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 onesettings-db5.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 onesettings-db5.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 onesettings-hk2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 onesettings-hk2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ow1.res.office365.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ow1.res.office365.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 pre.footprintpredict.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 pre.footprintpredict.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 preview.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 preview.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 pricelist.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 pricelist.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 prod.nexusrules.live.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 prod.nexusrules.live.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 query.prod.cms.rt.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 query.prod.cms.rt.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 rad.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 rad.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 rad.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 rad.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 redir.metaservices.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 redir.metaservices.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 register.cdpcs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 register.cdpcs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 reports.wes.df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 reports.wes.df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ris-prod-atm.trafficmanager.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ris-prod-atm.trafficmanager.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ris.api.iris.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ris.api.iris.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 s-0001.s-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 s-0001.s-msedge.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 s.gateway.messenger.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 s.gateway.messenger.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 s2s.config.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 s2s.config.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 schemas.microsoft.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 schemas.microsoft.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 self.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 self.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 service.weather.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 service.weather.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 services.wes.df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 services.wes.df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 settings-sandbox.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 settings-sandbox.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 settings-win-ppe.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 settings-win-ppe.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 settings-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 settings-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 settings.data.glbdns2.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 settings.data.glbdns2.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 settings.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 settings.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 sfdataservice.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 sfdataservice.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 sg2p.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 sg2p.wns.windows.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 share.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 share.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 spynet2.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 spynet2.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 spynetalt.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 spynetalt.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 spyneteurope.microsoft.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 spyneteurope.microsoft.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 sqm.df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 sqm.df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 sqm.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 sqm.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 sqm.telemetry.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 sqm.telemetry.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ssw.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ssw.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 statsfe1.ws.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 statsfe1.ws.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 statsfe2.update.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 statsfe2.update.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 statsfe2.ws.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 statsfe2.ws.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 survey.watson.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 survey.watson.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 t.checkappexec.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 t.checkappexec.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 t.urs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 t.urs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 tele.trafficmanager.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 tele.trafficmanager.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 telecommand.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 telecommand.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 telecommand.telemetry.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 telecommand.telemetry.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 telemetry.appex.bing.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 telemetry.appex.bing.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 telemetry.remoteapp.windowsazure.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 telemetry.remoteapp.windowsazure.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 telemetry.urs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 telemetry.urs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 tile-service.weather.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 tile-service.weather.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 tk2.plt.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 tk2.plt.msn.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 tsfe.trafficshaping.dsp.mp.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 tsfe.trafficshaping.dsp.mp.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 uhf.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 uhf.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 ui.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 ui.skype.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 uk-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 uk-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 uk.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 uk.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 umwatsonc.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 umwatsonc.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 urs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 urs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 urs.smartscreen.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 urs.smartscreen.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 us-v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 us-v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 us-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 us-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 us.configsvc1.live.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 us.configsvc1.live.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 us.vortex-win.data.microsft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 us.vortex-win.data.microsft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 us.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 us.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 us4-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 us4-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 us5-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 us5-v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 v10-win.vortex.data.microsft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v10-win.vortex.data.microsft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 v10-win.vortex.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v10-win.vortex.data.microsoft.com.akadns.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v10.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 v10.vortex-win.data.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v10.vortex-win.data.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 v10.vortex-win.data.microsft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v10.vortex-win.data.microsft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 v10.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v10.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 v10c.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v10c.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 v10c.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v10c.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v20.events.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 v20.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 v20.vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 vip5.afdorigin-prod-am02.afdogw.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vip5.afdorigin-prod-am02.afdogw.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 vortex-bn2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex-bn2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 vortex-cy2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex-cy2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 vortex-db5.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex-db5.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 vortex-hk2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex-hk2.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 vortex-sandbox.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex-sandbox.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 vortex-win-sandbox.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex-win-sandbox.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 vortex-win.data.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex-win.data.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex-win.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 vortex.data.glbdns2.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex.data.glbdns2.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 vortex.data.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex.data.metron.live.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 vortex.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 vortex.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 w.apprep.smartscreen.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 w.apprep.smartscreen.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 wallet.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wallet.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 watson.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 watson.live.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 watson.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 watson.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 watson.ppe.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 watson.ppe.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 watson.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 watson.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 watson.telemetry.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 watson.telemetry.microsoft.com.nsatc.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 wd-prod-cp-us-east-2-fe.eastus.cloudapp.azure.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wd-prod-cp-us-east-2-fe.eastus.cloudapp.azure.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 wdcp.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wdcp.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 wdcpalt.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wdcpalt.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 web.vortex.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 web.vortex.data.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 wes.df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wes.df.telemetry.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 weus2watcab01.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 weus2watcab01.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
# Block Microsoft telemetry domains via hosts file (LIGHT) (Yellow)
findstr /i /l /x /c:"0.0.0.0 weus2watcab02.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 weus2watcab02.blob.core.windows.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 wpc.v0cdn.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wpc.v0cdn.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 wscont.apps.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wscont.apps.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 wscont.apps.microsoft.com.edgesuite.net # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wscont.apps.microsoft.com.edgesuite.net # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 wscont1.apps.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wscont1.apps.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 wscont2.apps.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 wscont2.apps.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
# Block Microsoft telemetry domains via hosts file (Red)
findstr /i /l /x /c:"0.0.0.0 x.urs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!" hosts >nul || >>hosts echo 0.0.0.0 x.urs.microsoft.com # Entry added with W10Privacy (https://www.w10privacy.de)!
popd

# Create the "GodMode" on the desktop (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "New-Item -ItemType Directory -Force -Path (Join-Path ([Environment]::GetFolderPath('Desktop')) 'GodMode.{ED7BA470-8E54-465E-825C-99712043E01C}') | Out-Null"

# Hard-uninstall "Microsoft OneDrive" software (Red)
>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($p in @('OneDrive', 'OneDrive.Sync.Service', 'FileCoAuth', 'Microsoft.SharePoint')) { Get-Process -Name $p -ErrorAction SilentlyContinue ^| Stop-Process -Force }
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo try { $action = New-ScheduledTaskAction -Execute 'C:\Windows\System32\OneDriveSetup.exe' -Argument '/uninstall'; $principal = New-ScheduledTaskPrincipal -UserId $env:USERDOMAIN\$env:USERNAME -RunLevel Limited; Register-ScheduledTask -TaskName 'W10Privacy_OneDriveUninstall_Temp' -Action $action -Principal $principal -Force -ErrorAction Stop ^| Out-Null; Start-ScheduledTask -TaskName 'W10Privacy_OneDriveUninstall_Temp'; $waited = 0; while ((Get-ScheduledTask -TaskName 'W10Privacy_OneDriveUninstall_Temp' -ErrorAction SilentlyContinue).State -eq 'Running' -and $waited -lt 120) { Start-Sleep -Seconds 2; $waited += 2 } } catch { } finally { Unregister-ScheduledTask -TaskName 'W10Privacy_OneDriveUninstall_Temp' -Confirm:$false -ErrorAction SilentlyContinue }
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Start-Sleep -Seconds 2
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo function R($label) { $branches = @(
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('ClassesRoot', 'Registry32', 'Installer\Products', 'ProductName'),
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('LocalMachine', 'Registry32', 'SOFTWARE\Classes\Installer\Products', 'ProductName'),
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('CurrentUser', 'Registry32', 'Software\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\Microsoft\Windows\CurrentVersion\Installer\UserData', 'DisplayName'),
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo @('Users', 'Registry32', '.DEFAULT\Software\Microsoft\Installer\Products', 'ProductName'))
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($b in $branches) { $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey($b[0], $b[1]); $root = $base.OpenSubKey($b[2])
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo if (-not $root) { continue }; $hits = @()
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($n in $root.GetSubKeyNames()) { $k = $root.OpenSubKey($n); if ($k -and $k.GetValue($b[3]) -eq $label) { $hits += $n } }
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($n in $hits) { $base.DeleteSubKeyTree($b[2] + '\' + $n, $false) } } }
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo $local = Join-Path $env:LOCALAPPDATA 'Microsoft\OneDrive'
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo $folders = @($local, 'C:\Program Files (x86)\Microsoft OneDrive', 'C:\Program Files\Microsoft OneDrive')
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo for ($i = 1; $i -le 3; $i++) {
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Get-ChildItem -Path $local -Filter 'FileSyncShell*.dll' -Recurse -File -ErrorAction SilentlyContinue ^| ForEach-Object {
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Start-Process -FilePath 'regsvr32.exe' -ArgumentList ('/u /s ' + [char]34 + $_.FullName + [char]34) -Wait -WindowStyle Hidden }
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Get-Process -Name explorer -ErrorAction SilentlyContinue ^| Stop-Process -Force
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Wait-Process -Name explorer -Timeout 5 -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo foreach ($f in $folders) { if (Test-Path -LiteralPath $f) { Remove-Item -LiteralPath $f -Recurse -Force -ErrorAction SilentlyContinue } }
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo if (-not (Test-Path -LiteralPath $local)) { break }; if ($i -lt 3) { Start-Sleep -Seconds 2 } }
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Start-Process -FilePath (Join-Path $env:SystemRoot 'explorer.exe')
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo $lnk = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\OneDrive.lnk'
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo if (Test-Path -LiteralPath $lnk) { Remove-Item -LiteralPath $lnk -Force }
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Remove-ItemProperty -Path 'HKCU:\Environment' -Name 'OneDrive' -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo Remove-Item -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\OneDriveSetup.exe' -Recurse -Force -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software (Red)
>>"%TEMP%\w10privacy-OneDrive_006.ps1" echo R 'OneDrive'
# Hard-uninstall "Microsoft OneDrive" software (Red)
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\w10privacy-OneDrive_006.ps1"
# Hard-uninstall "Microsoft OneDrive" software (Red)
del "%TEMP%\w10privacy-OneDrive_006.ps1"

# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>"%TEMP%\w10privacy-OneDrive_007.ps1" echo foreach ($p in @('OneDrive', 'OneDrive.Sync.Service', 'FileCoAuth', 'Microsoft.SharePoint')) { Get-Process -Name $p -ErrorAction SilentlyContinue ^| Stop-Process -Force }
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Start-Process -FilePath 'C:\Windows\System32\OneDriveSetup.exe' -ArgumentList '/uninstall' -Wait -WindowStyle Hidden
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Start-Sleep -Seconds 2
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo $local = Join-Path $env:LOCALAPPDATA 'Microsoft\OneDrive'
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo for ($i = 1; $i -le 3; $i++) {
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Get-ChildItem -Path $local -Filter 'FileSyncShell*.dll' -Recurse -File -ErrorAction SilentlyContinue ^| ForEach-Object {
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Start-Process -FilePath 'regsvr32.exe' -ArgumentList ('/u /s ' + [char]34 + $_.FullName + [char]34) -Wait -WindowStyle Hidden }
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Get-Process -Name explorer -ErrorAction SilentlyContinue ^| Stop-Process -Force
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Wait-Process -Name explorer -Timeout 5 -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo if (Test-Path -LiteralPath $local) { Remove-Item -LiteralPath $local -Recurse -Force -ErrorAction SilentlyContinue }
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo if (-not (Test-Path -LiteralPath $local)) { break }; if ($i -lt 3) { Start-Sleep -Seconds 2 } }
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Start-Process -FilePath (Join-Path $env:SystemRoot 'explorer.exe')
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo $lnk = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\OneDrive.lnk'
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo if (Test-Path -LiteralPath $lnk) { Remove-Item -LiteralPath $lnk -Force }
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Remove-ItemProperty -Path 'HKCU:\Environment' -Name 'OneDrive' -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Remove-Item -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\OneDriveSetup.exe' -Recurse -Force -ErrorAction SilentlyContinue
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo $branch = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall'
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
>>"%TEMP%\w10privacy-OneDrive_007.ps1" echo Get-ChildItem -Path $branch -ErrorAction SilentlyContinue ^| Where-Object { $_.GetValue('DisplayName') -eq 'OneDrive' } ^| Remove-Item -Recurse -Force
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\w10privacy-OneDrive_007.ps1"
# Hard-uninstall "Microsoft OneDrive" software (user context) (Red)
del "%TEMP%\w10privacy-OneDrive_007.ps1"

# Remove shortcut arrows from all shortcuts (Green)
>"%TEMP%\Leeres_Icon.ico.b64" echo AAABAAEAEBAAAAEAIABoBAAAFgAAACgAAAAQAAAAIAAAAAEAIAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAD//wECAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf/+sQf//rEH//6xB//+sQf//
# Remove shortcut arrows from all shortcuts (Green)
>>"%TEMP%\Leeres_Icon.ico.b64" echo rEH//6xB//+sQf//rEH//6xB//+sQf//rEH//6xB//+sQf//rEH//6xB//+sQQ==
# Remove shortcut arrows from all shortcuts (Green)
certutil -f -decode "%TEMP%\Leeres_Icon.ico.b64" "%TEMP%\Leeres_Icon.ico" >nul
# Remove shortcut arrows from all shortcuts (Green)
del "%TEMP%\Leeres_Icon.ico.b64"
# Remove shortcut arrows from all shortcuts (Green)
powershell -NoProfile -ExecutionPolicy Bypass -Command "$dir = Join-Path $env:ALLUSERSPROFILE 'Microsoft\Icons'; New-Item -ItemType Directory -Force -Path $dir | Out-Null; Copy-Item -Path '%TEMP%\Leeres_Icon.ico' -Destination (Join-Path $dir 'Leeres_Icon.ico') -Force"
# Remove shortcut arrows from all shortcuts (Green)
del "%TEMP%\Leeres_Icon.ico"

# Uninstall "Microsoft Edge" software (Yellow)
>"%TEMP%\w10privacy-Edge_001.ps1" echo $name = 'Microsoft Edge'; $publisher = 'Microsoft Corporation'; $folder = 'C:\Program Files (x86)\Microsoft\Edge'
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo function U { $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey('LocalMachine', 'Registry32')
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $root = $base.OpenSubKey('SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'); if (-not $root) { return '' }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($n in $root.GetSubKeyNames()) { $k = $root.OpenSubKey($n); if (-not $k) { continue }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if ($k.GetValue('DisplayName') -eq $name -and $k.GetValue('Publisher') -eq $publisher) { return [string]$k.GetValue('UninstallString') } }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo return '' }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo function R($label) { $branches = @(
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('ClassesRoot', 'Registry32', 'Installer\Products', 'ProductName'),
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('LocalMachine', 'Registry32', 'SOFTWARE\Classes\Installer\Products', 'ProductName'),
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('CurrentUser', 'Registry32', 'Software\Microsoft\Windows\CurrentVersion\Uninstall', 'DisplayName'),
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('LocalMachine', 'Registry64', 'SOFTWARE\Microsoft\Windows\CurrentVersion\Installer\UserData', 'DisplayName'),
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo @('Users', 'Registry32', '.DEFAULT\Software\Microsoft\Installer\Products', 'ProductName'))
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($b in $branches) { $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey($b[0], $b[1]); $root = $base.OpenSubKey($b[2])
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if (-not $root) { continue }; $hits = @()
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($n in $root.GetSubKeyNames()) { $k = $root.OpenSubKey($n); if ($k -and $k.GetValue($b[3]) -eq $label) { $hits += $n } }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($n in $hits) { $base.DeleteSubKeyTree($b[2] + '\' + $n, $false) } } }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $u = U; $clean = $false
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if ($u -eq '') { $clean = Test-Path -LiteralPath $folder } else {
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if ($u -like '*/X{*') { if ($u -notlike '*/quiet*') { $u += ' /quiet /norestart' } } elseif ($u -notlike '*--force-uninstall*') { $u += ' --force-uninstall' }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo Start-Process -FilePath $env:ComSpec -ArgumentList ('/s /c ' + [char]34 + $u + [char]34) -Wait -WindowStyle Hidden; $clean = (U) -ne '' }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if ($clean) {
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($p in @('msedge', 'MicrosoftEdgeUpdate')) { Get-Process -Name $p -ErrorAction SilentlyContinue ^| Stop-Process -Force }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($s in @('MicrosoftEdgeElevationService', 'edgeupdate', 'edgeupdatem')) { sc.exe stop $s ^| Out-Null; $w = 0
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo while ($w -lt 10000) { $q = (sc.exe query $s) -join ' '; if ($q -notmatch 'RUNNING' -and $q -notmatch 'PENDING') { break }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo Start-Sleep -Milliseconds 500; $w += 500 }; sc.exe delete $s ^| Out-Null }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($d in @([Environment]::GetFolderPath('CommonDesktopDirectory'), [Environment]::GetFolderPath('Desktop'))) {
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $l = Join-Path $d 'Microsoft Edge.lnk'; if (Test-Path -LiteralPath $l) { Remove-Item -LiteralPath $l -Force } }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($t in @('MicrosoftEdgeUpdateTaskMachineCore*', 'MicrosoftEdgeUpdateTaskMachineUA*')) {
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo Get-ScheduledTask -TaskName $t -TaskPath '\' -ErrorAction SilentlyContinue ^| Unregister-ScheduledTask -Confirm:$false }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $exePath = 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe'; try { if (Test-Path $exePath) { $shell = New-Object -ComObject Shell.Application; $folder = $shell.Namespace((Split-Path $exePath)); $item = $folder.ParseName((Split-Path $exePath -Leaf)); if ($item) { foreach ($verb in $item.Verbs()) { $vname = $verb.Name -replace '^&',''; if ($vname -match 'taskbar' -or $vname -match 'Taskleiste') { $verb.DoIt(); 'UNPINNED'; break } } } } } catch { }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo $edge = 'C:\Program Files (x86)\Microsoft'
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo foreach ($f in @('Edge', 'EdgeCore', 'EdgeUpdate')) { $p = Join-Path $edge $f
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Recurse -Force -ErrorAction SilentlyContinue } }
# Uninstall "Microsoft Edge" software (Yellow)
>>"%TEMP%\w10privacy-Edge_001.ps1" echo R 'Microsoft Edge' }
# Uninstall "Microsoft Edge" software (Yellow)
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\w10privacy-Edge_001.ps1"
# Uninstall "Microsoft Edge" software (Yellow)
del "%TEMP%\w10privacy-Edge_001.ps1"
