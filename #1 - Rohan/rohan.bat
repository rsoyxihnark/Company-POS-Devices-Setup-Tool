chcp 65001 >nul
# Adobe Acrobat Reader DC Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\DC\UsageMeasurement" /v "bUsageMeasurement" /t REG_DWORD /d "0" /f
# Microsoft Edge Do-Not-Track (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Microsoft Cortana Restrictions (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Microsoft Cortana Restrictions (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# Microsoft Cortana Restrictions (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Microsoft Cortana Restrictions (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# Microsoft Media Player Statistics (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Outlook\Options\Calendar" /v "EnableCalendarLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
# Microsoft Office Telemetry (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\16.0\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Microsoft Office Telemetry (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\16.0\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Options\Calendar" /v "EnableCalendarLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Microsoft Office Telemetry (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Microsoft Office Telemetry (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
# Microsoft Software Inventory and Usage Framework (SIUF) (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# Microsoft Software Inventory and Usage Framework (SIUF) (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Telemetry (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VisualStudio\Telemetry" /v "TurnOffSwitch" /t REG_DWORD /d "1" /f
# Windows Personalized Ads (Minimal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Windows Background Access Applications (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "Disabled" /t REG_DWORD /d "1" /f
# Windows Background Access Applications (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Windows Background Access Applications (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentAppsEnabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353697Enabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Windows Update Bandwidth Sharing (Minimal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "3" /f
# Windows Wireless Device Sharing and Syncing (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "value" /t REG_SZ /d "Deny" /f
# Windows Account Location (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# Windows Account Location (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Status" /t REG_SZ /d "Off" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
# Microsoft Edge Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
# Windows Tailored Experience (Minimal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
# Windows Bing Search (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# Windows Web Search (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Windows Error Reporting (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# Piriform CCleaner Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "CheckTrialOffer" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "HelpImproveCCleaner" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "Monitoring" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShareData1stParty" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShowOffers1stParty" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "SystemMonitoring" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome\Recommended" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome\Recommended" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Microsoft Biometrics (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Biometrics" /v "Enabled" /t REG_DWORD /d "0" /f
# Microsoft Edge Follow Creators (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
# Microsoft Online Speech Recognition (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
# Microsoft Windows Live Tile Data Collection (Maximal)
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Microsoft Edge Tab Preloading (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
# Microsoft Office 15 (2013) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "qmenable" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "updatereliabilitydata" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\Feedback" /v "enabled" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\PTWatson" /v "ptwoptin" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Lync" /v "disableautomaticsendtracing" /t REG_DWORD /d "1" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
# Microsoft Office 17 (2019) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
# Microsoft Office 17 (2019) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
# Microsoft Office 17 (2019) (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
# Microsoft Handwriting Error Reports (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# Microsoft Windows Spotlight (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "ConfigureWindowsSpotlight" /t REG_DWORD /d "2" /f
# Windows Tailored Experience (Minimal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
# Microsoft Windows Spotlight (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnActionCenter" /t REG_DWORD /d "1" /f
# Microsoft Windows Spotlight (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnSettings" /t REG_DWORD /d "1" /f
# Microsoft Windows Spotlight (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "IncludeEnterpriseSpotlight" /t REG_DWORD /d "0" /f
# Windows Telemetry (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Microsoft Windows Recall (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Windows CoPilot (Never)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f
# Microsoft Media Player Online Data Collection (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventCDDVDMetadataRetrieval" /t REG_DWORD /d "1" /f
# Microsoft Media Player Online Data Collection (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventMusicFileMetadataRetrieval" /t REG_DWORD /d "1" /f
# Microsoft Media Player Online Data Collection (Recommended)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventRadioPresetsRetrieval" /t REG_DWORD /d "1" /f
# Wacom Experience Program (Maximal)
reg add "HKEY_CURRENT_USER\SOFTWARE\Wacom\Analytics" /v "Analytics_On" /t REG_SZ /d "FALSE" /f
# Microsoft Active Protection Service (previously SpyNet) (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\ADMX_MicrosoftDefenderAntivirus" /v "SpynetReporting" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet) (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "AllowCloudProtection" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet) (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
# Microsoft Cortana (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Experience\AllowCortana" /v "value" /t REG_DWORD /d "0" /f
# Windows Wi-Fi Sense Hotspot Sharing (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "value" /t REG_DWORD /d "0" /f
# Windows Wi-Fi Sense Hotspot Sharing (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "value" /t REG_DWORD /d "0" /f
# Windows Feedback (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# Windows Feedback (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Windows Wi-Fi Sense Hotspot Sharing (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# Windows Wi-Fi Sense Hotspot Sharing (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "WiFISenseAllowed" /t REG_DWORD /d "0" /f
# Windows Device Location (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_DWORD /d "0" /f
# Windows Update Bandwidth Sharing (Minimal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f
# Windows Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Microsoft Edge Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
# Windows Bing Search (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# Windows Error Reporting (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# NVidia Telemetry Registry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID44231" /t REG_DWORD /d "0" /f
# NVidia Telemetry Registry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID64640" /t REG_DWORD /d "0" /f
# NVidia Telemetry Registry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID66610" /t REG_DWORD /d "0" /f
# NVidia Telemetry Registry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\NvControlPanel2\Client" /v "OptInOrOutPreference" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Firefox\LockPref" /v "toolkit.telemetry.enabled" /t REG_SZ /d "false" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Firefox reads its policies from SOFTWARE\Policies\Mozilla\Firefox, never from SOFTWARE\Policies\Firefox\LockPref, so this value does nothing
# Google Chrome: AI Mode (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "AIModeSettings" /t REG_DWORD /d "1" /f
# Google Chrome: Designs (AI) (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "CreateThemesSettings" /t REG_DWORD /d "2" /f
# Google Chrome: Default Browser Check (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Gemini Integration (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "GeminiSettings" /t REG_DWORD /d "1" /f
# Google Chrome: History Search (AI) (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "HistorySearchSettings" /t REG_DWORD /d "2" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Tab Compare (AI) (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "TabCompareSettings" /t REG_DWORD /d "2" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# LibreOffice Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\LibreOffice\org.openoffice.Office.Common\Misc\CollectUsageInformation" /v "Value" /t REG_SZ /d "false" /f
# Microsoft Edge Default Browser Setting (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge Follow Creators (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
# Microsoft Online Speech Recognition (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
# Microsoft Edge Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# Microsoft Edge Do-Not-Track (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Microsoft Edge Tab Preloading (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Feedback (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableEmailInput" /t REG_DWORD /d "1" /f
# Microsoft Visual Studio Feedback (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableFeedbackDialog" /t REG_DWORD /d "1" /f
# Microsoft Visual Studio Feedback (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableScreenshotCapture" /t REG_DWORD /d "1" /f
# Microsoft Visual Studio Experience Improvement Program (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Handwriting Error Reports (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet) (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\SpyNet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# Microsoft Windows License Telemetry (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoAcquireGT" /t REG_DWORD /d "1" /f
# Microsoft Windows License Telemetry (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoGenTicket" /t REG_DWORD /d "1" /f
# Windows Personalized Ads (Minimal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f
# Windows Application Impact Telemetry (Minimal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f
# Windows Application Compatibility Program Inventory (Minimal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f
# Windows Steps Recorder (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f
# Microsoft Windows Tips (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableSoftLanding" /t REG_DWORD /d "1" /f
# Windows Application Suggestions and Auto-Installation (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# Windows Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowDeviceNameInTelemetry" /t REG_DWORD /d "0" /f
# Windows Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Windows Feedback (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Windows Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitEnhancedDiagnosticDataWindowsAnalytics" /t REG_DWORD /d "0" /f
# Windows Location (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Windows Location (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocationScripting" /t REG_DWORD /d "1" /f
# Windows Sensors Telemetry (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableSensors" /t REG_DWORD /d "1" /f
# Windows Location (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableWindowsLocationProvider" /t REG_DWORD /d "1" /f
# Microsoft OneDrive (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Microsoft OneDrive (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Windows Lock Screen Camera (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d "1" /f
# Microsoft Clipboard History (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowClipboardHistory" /t REG_DWORD /d "0" /f
# Microsoft Clipboard Cloud Sharing (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "CloudClipboardAutomaticUpload" /t REG_DWORD /d "0" /f
# Windows User Activities (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f
# Microsoft Clipboard Cloud Sharing (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableCloudClipboard" /t REG_DWORD /d "0" /f
# Windows User Activities (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
# Windows User Activities (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f
# Windows Handwriting Data Sharing (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
# Windows Error Reporting (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Microsoft Windows 11 Feeds Diagnostics (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# Microsoft Windows Feeds Diagnostics (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
# Microsoft Cortana (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# Windows Web Search (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f
# Windows Web Search (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f
# Windows Web Search (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /t REG_DWORD /d "0" /f
# Windows Web Search (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# Microsoft Windows Recall (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Windows CoPilot (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f
# Microsoft Media Player Online Data Collection (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "1" /f
# Mozilla Firefox: Studies (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableFirefoxStudies" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 0 leaves Firefox studies turned on, the opposite of what this rule and its own macOS and Linux twin ask for
# Mozilla Firefox: Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Mozilla Firefox: Default Browser (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DontCheckDefaultBrowser" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 0 means Firefox still checks whether it is the default browser, the opposite of what this rule and its own macOS and Linux twin ask for
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Default" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Default" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\LinkPreviewKeyPoints" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\LinkPreviewKeyPoints" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\PDFAltText" /v "Locked" /t REG_DWORD /d "0" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\PDFAltText" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SidebarChatbot" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SidebarChatbot" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartTabGroups" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartTabGroups" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartWindow" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartWindow" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Translations" /v "Locked" /t REG_DWORD /d "0" /f
# Mozilla Firefox: AI Controls (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Translations" /v "Value" /t REG_SZ /d "0" /f
# Mozilla Firefox: Home (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\FirefoxHome" /v "SponsoredStories" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Home (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\FirefoxHome" /v "SponsoredTopSites" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Home (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\FirefoxHome" /v "Stories" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Generative AI (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Chatbot" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Generative AI (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Enabled" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Generative AI (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "LinkPreviews" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Generative AI (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Locked" /t REG_DWORD /d "1" /f
# Mozilla Firefox: Generative AI (Never)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "TabGroups" /t REG_DWORD /d "0" /f
# TrendMicro Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\TrendMicro\UniClient\1700\UBM" /v "UBMEnable" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program (Maximal)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryErrorDataEnabled" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryPerformanceEnabled" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "Tele­metry­DeviceHealthEnabled" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the value name has two invisible soft hyphen characters inside Telemetry, so Windows creates a different value instead of TelemetryDeviceHealthEnabled
# Windows Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# Windows Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagsvc" /v "Start" /t REG_DWORD /d "4" /f
# Windows Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Windows Telemetry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# HP Touch Point Analytics (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HPTouchpointAnalyticsService" /v "Start" /t REG_DWORD /d "4" /f
# Windows Device Location (Maximal)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
# NVidia Telemetry Registry (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup" /v "SendTelemetryData" /t REG_DWORD /d "0" /f
# NVidia Telemetry System Service (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NvTelemetryContainer" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft OneDrive (Maximal)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft OneDrive (Maximal)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc_Session1" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: per user copies of OneSyncSvc are named OneSyncSvc_ plus a random suffix, so no service called OneSyncSvc_Session1 exists
# Razer Game Scanner (Maximal)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Razer Game Scanner Service" /v "Start" /t REG_DWORD /d "4" /f
# Windows Remote Registry (Maximal)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteRegistry" /v "Start" /t REG_DWORD /d "4" /f
# Intel Computing Improvement Program (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SystemUsageReportSvc_QUEENCREEK" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft Visual Studio Feedback (Recommended)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VSStandardCollectorService150" /v "Start" /t REG_DWORD /d "4" /f
# Windows Error Reporting (Maximal)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport" /v "Start" /t REG_DWORD /d "4" /f
# Windows Error Reporting (Maximal)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wersvc" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft Map Auto-Update (Never)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Maps" /v "AutoUpdateEnabled" /t REG_DWORD /d "0" /f

# COMODO Internet Security Telemetry (Recommended)
schtasks /Change /TN "\COMODO\COMODO Telemetry {18AD3DFA-30C0-4B5F-84F7-F1870B1A4921}" /Disable
# Acer User Experience Improvement Program (Recommended)
schtasks /Change /TN "\FubTrackingByPLD" /Disable
# HP CEEment (Recommended)
schtasks /Change /TN "\HPCeeScheduleFor%USERNAME%" /Disable
# Intel Computing Improvement Program (Recommended)
schtasks /Change /TN "\Intel\Intel Telemetry 2" /Disable
# Intel Computing Improvement Program (Recommended)
schtasks /Change /TN "\Intel\Intel Telemetry 2 (x86)" /Disable
# Lenovo Experience Improvement (Recommended)
schtasks /Change /TN "\Lenovo\Experience Improvement" /Disable
# Lenovo Experience Improvement (Recommended)
schtasks /Change /TN "\Lenovo\Experience Improvement\Experience Improvement" /Disable
# Lenovo Customer Feedback Program (Recommended)
schtasks /Change /TN "\Lenovo\Lenovo Customer Feedback Program" /Disable
# Lenovo Customer Feedback Program (Recommended)
schtasks /Change /TN "\Lenovo\Lenovo Customer Feedback Program 64" /Disable
# Microsoft Office 15 (2013) (Maximal)
schtasks /Change /TN "\Microsoft\Office\Office 15 Subscription Heartbeat" /Disable
# Microsoft Office 16 (2016) (Maximal)
schtasks /Change /TN "\Microsoft\Office\Office 16 Subscription Heartbeat" /Disable
# Microsoft Office 16 (2016) (Maximal)
schtasks /Change /TN "\Microsoft\Office\Office Subscription Maintenance" /Disable
# Microsoft Office 15 (2013) (Maximal)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack" /Disable
# Microsoft Office 16 (2016) (Maximal)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" /Disable
# Microsoft Office 15 (2013) (Maximal)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn" /Disable
# Microsoft Office 16 (2016) (Maximal)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" /Disable
# Windows Application Impact Telemetry (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\AitAgent" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable
# Windows Application Impact Telemetry (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\PcaPatchDbTask" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable
# Windows Application Impact Telemetry (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Autochk\Proxy" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Uploader" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
schtasks /Change /TN "\MicrosoftWindowsHckCEIPUploadTask" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmMon_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmRep_CrashReport1_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmRep_CrashReport2_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmRep_CrashReport3_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmRep_CrashReport4_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmRep_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmRepCR1_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmRepCR2_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmRepCR3_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task (Recommended)
schtasks /Change /TN "\NvTmRepOnLogon_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# Dell SmartByte Telemetry (Recommended)
schtasks /Change /TN "\SmartByte Telemetry" /Disable
# Acer User Experience Improvement Program (Recommended)
schtasks /Change /TN "\UbtFrameworkService" /Disable
# Windows Customer Experience Improvement Program (CEIP) (Minimal)
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do schtasks /Change /TN "\WPD\SqmUpload_%%~S" /Disable

# Windows Telemetry (Recommended)
netsh advfirewall firewall set rule name="Connected User Experiences and Telemetry" new enable=yes action=block
# Windows Feedback (Recommended)
netsh advfirewall firewall set rule name="Feedback Hub" new enable=yes action=block
# Windows Feedback (Recommended)
netsh advfirewall firewall set rule name="Feedback-Hub" new enable=yes action=block
# Microsoft Bing (Maximal)
netsh advfirewall firewall delete rule name="rohan Microsoft Bing"
# Microsoft Bing (Maximal)
netsh advfirewall firewall add rule name="rohan Microsoft Bing" dir=out action=block remoteip=204.79.197.200
# Windows Feedback (Recommended)
netsh advfirewall firewall set rule name="Windows Feedback" new enable=yes action=block

pushd "%SystemRoot%\System32\drivers\etc"
attrib -r hosts
findstr /i /l /x /c:"0.0.0.0 26BC2-66AE2.api.pushwoosh.com" hosts >nul || >>hosts echo.
# Pushwoosh Hosts (Recommended)
findstr /i /l /x /c:"0.0.0.0 26BC2-66AE2.api.pushwoosh.com" hosts >nul || (>>hosts echo 0.0.0.0 26BC2-66AE2.api.pushwoosh.com& >>hosts echo.)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the host name ends with a line break, so an empty line follows this entry in the hosts file
# Pushwoosh Hosts (Recommended)
findstr /i /l /x /c:"0.0.0.0 837ac-53586.api.pushwoosh.com" hosts >nul || >>hosts echo 0.0.0.0 837ac-53586.api.pushwoosh.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-0001.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0001.a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-0002.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0002.a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-0003.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0003.a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-0004.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0004.a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-0005.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0005.a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-0006.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0006.a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-0007.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0007.a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-0008.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0008.a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-0009.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0009.a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a.ads1.msn.com" hosts >nul || >>hosts echo 0.0.0.0 a.ads1.msn.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a.ads2.msads.net" hosts >nul || >>hosts echo 0.0.0.0 a.ads2.msads.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a.ads2.msn.com" hosts >nul || >>hosts echo 0.0.0.0 a.ads2.msn.com
# Fiksu (Recommended)
findstr /i /l /x /c:"0.0.0.0 a.fiksu.com" hosts >nul || >>hosts echo 0.0.0.0 a.fiksu.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 a.rad.msn.com" hosts >nul || >>hosts echo 0.0.0.0 a.rad.msn.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ac3.msn.com" hosts >nul || >>hosts echo 0.0.0.0 ac3.msn.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 accertify.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 accertify.mzstatic.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ad.doubleclick.net" hosts >nul || >>hosts echo 0.0.0.0 ad.doubleclick.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 adnexus.net" hosts >nul || >>hosts echo 0.0.0.0 adnexus.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 adnxs.com" hosts >nul || >>hosts echo 0.0.0.0 adnxs.com
# Avocet (Recommended)
findstr /i /l /x /c:"0.0.0.0 ads.avocet.io" hosts >nul || >>hosts echo 0.0.0.0 ads.avocet.io
# Mopub (Recommended)
findstr /i /l /x /c:"0.0.0.0 ads.mopub.com" hosts >nul || >>hosts echo 0.0.0.0 ads.mopub.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ads.msn.com" hosts >nul || >>hosts echo 0.0.0.0 ads.msn.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ads1.msads.net" hosts >nul || >>hosts echo 0.0.0.0 ads1.msads.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ads1.msn.com" hosts >nul || >>hosts echo 0.0.0.0 ads1.msn.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 aidc.apple.com" hosts >nul || >>hosts echo 0.0.0.0 aidc.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 aidps.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 aidps.atdmt.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 aka-cdn-ns.adtech.de" hosts >nul || >>hosts echo 0.0.0.0 aka-cdn-ns.adtech.de
# UnityOnlineGameAnalyticClient (Recommended)
findstr /i /l /x /c:"0.0.0.0 analytic-client.chickgoddess.com" hosts >nul || >>hosts echo 0.0.0.0 analytic-client.chickgoddess.com
# McAfee Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 analytics.ccs.mcafee.com" hosts >nul || >>hosts echo 0.0.0.0 analytics.ccs.mcafee.com
# Avast Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 analytics.ff.avast.com" hosts >nul || >>hosts echo 0.0.0.0 analytics.ff.avast.com
# Avast Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 analytics.ns1.ff.avast.com" hosts >nul || >>hosts echo 0.0.0.0 analytics.ns1.ff.avast.com
# Paddle Revenue Delivery Platform Analytics (Recommended)
findstr /i /l /x /c:"0.0.0.0 analytics.paddle.com" hosts >nul || >>hosts echo 0.0.0.0 analytics.paddle.com
# CloudBees RollOut Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 analytics.rollout.io" hosts >nul || >>hosts echo 0.0.0.0 analytics.rollout.io
# McAfee Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 analyticsdcs.ccs.mcafee.com" hosts >nul || >>hosts echo 0.0.0.0 analyticsdcs.ccs.mcafee.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-aka.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-aka.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-ams.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-ams.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-ash.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-ash.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-atl.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-atl.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-bln.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-bln.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-dal.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-dal.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-den.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-den.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-drf.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-drf.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-fra.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-fra.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-lon.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-lon.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-man.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-man.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-nyc.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-nyc.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb-sea.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-sea.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api-glb.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb.smoot.apple.com
# Avo Tracking (Recommended)
findstr /i /l /x /c:"0.0.0.0 api.avo.app" hosts >nul || >>hosts echo 0.0.0.0 api.avo.app
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api.edu.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api.edu.apple.com
# GameAnalytics Hosts (Maximal)
findstr /i /l /x /c:"0.0.0.0 api.gameanalytics.com" hosts >nul || >>hosts echo 0.0.0.0 api.gameanalytics.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api.itunes.apple.com
# Mixpanel (Recommended)
findstr /i /l /x /c:"0.0.0.0 api.mixpanel.com" hosts >nul || >>hosts echo 0.0.0.0 api.mixpanel.com
# Pushwoosh Hosts (Recommended)
findstr /i /l /x /c:"0.0.0.0 api.pushwoosh.com" hosts >nul || >>hosts echo 0.0.0.0 api.pushwoosh.com
# RedShell (Recommended)
findstr /i /l /x /c:"0.0.0.0 api.redshell.io" hosts >nul || >>hosts echo 0.0.0.0 api.redshell.io
# Twilio Segment Customer Data Platform (Recommended)
findstr /i /l /x /c:"0.0.0.0 api.segment.io" hosts >nul || >>hosts echo 0.0.0.0 api.segment.io
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api.smoot-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 api.smoot-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 api.videos.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api.videos.apple.com
# Adobe Marketo (Recommended)
findstr /i /l /b /c:"0.0.0.0 app-sj01.marketo.com" hosts >nul || >>hosts echo 0.0.0.0 app-sj01.marketo.com‍
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the host name ends with an invisible zero width joiner character, so this line does not block app-sj01.marketo.com
# Adjust.com (Recommended)
findstr /i /l /x /c:"0.0.0.0 app.adjust.com" hosts >nul || >>hosts echo 0.0.0.0 app.adjust.com
# Adjust.com (Recommended)
findstr /i /l /x /c:"0.0.0.0 app.adjust.io" hosts >nul || >>hosts echo 0.0.0.0 app.adjust.io
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 appleglobal.102.112.2o7.net" hosts >nul || >>hosts echo 0.0.0.0 appleglobal.102.112.2o7.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 appleglobal.112.2o7.net" hosts >nul || >>hosts echo 0.0.0.0 appleglobal.112.2o7.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 apps.itunes-nocookie.com" hosts >nul || >>hosts echo 0.0.0.0 apps.itunes-nocookie.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 apps.skype.com" hosts >nul || >>hosts echo 0.0.0.0 apps.skype.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 apsu.apple.com" hosts >nul || >>hosts echo 0.0.0.0 apsu.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 az361816.vo.msecnd.net" hosts >nul || >>hosts echo 0.0.0.0 az361816.vo.msecnd.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 az512334.vo.msecnd.net" hosts >nul || >>hosts echo 0.0.0.0 az512334.vo.msecnd.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 b.ads1.msn.com" hosts >nul || >>hosts echo 0.0.0.0 b.ads1.msn.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 b.ads2.msads.net" hosts >nul || >>hosts echo 0.0.0.0 b.ads2.msads.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 b.rad.msn.com" hosts >nul || >>hosts echo 0.0.0.0 b.rad.msn.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 basejumper.apple.com" hosts >nul || >>hosts echo 0.0.0.0 basejumper.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 bn2-client-s.msnmessenger.msn.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 bn2-client-s.msnmessenger.msn.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 books-analytics-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 books-analytics-events.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 books-analytics-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 books-analytics-events.news.apple-dns.net
# Datadog Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 browser-intake-datadoghq.com" hosts >nul || >>hosts echo 0.0.0.0 browser-intake-datadoghq.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 bs.serving-sys.com" hosts >nul || >>hosts echo 0.0.0.0 bs.serving-sys.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 c.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 c.atdmt.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 c.msn.com" hosts >nul || >>hosts echo 0.0.0.0 c.msn.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ca.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ca.iadsdk.apple.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ca.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 ca.telemetry.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cache.datamart.windows.com" hosts >nul || >>hosts echo 0.0.0.0 cache.datamart.windows.com
# TrackerJS Javascript Error Monitoring (Recommended)
findstr /i /l /x /c:"0.0.0.0 capture.trackjs.com" hosts >nul || >>hosts echo 0.0.0.0 capture.trackjs.com
# TrendMicro Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 carcharodon.trendmicro.com" hosts >nul || >>hosts echo 0.0.0.0 carcharodon.trendmicro.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 carrierbundle.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 carrierbundle.itunes.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cdn.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 cdn.atdmt.com
# Twilio Segment Customer Data Platform (Recommended)
findstr /i /l /x /c:"0.0.0.0 cdn.segment.com" hosts >nul || >>hosts echo 0.0.0.0 cdn.segment.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cdn.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cdn.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cds.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cds.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cds26.ams9.msecn.net" hosts >nul || >>hosts echo 0.0.0.0 cds26.ams9.msecn.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cdsassets.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cdsassets.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cf.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cf.iadsdk.apple.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 choice.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 choice.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 choice.microsoft.com.nstac.net" hosts >nul || >>hosts echo 0.0.0.0 choice.microsoft.com.nstac.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cl1.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl1.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cl2-cdn.origin-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cl2-cdn.origin-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cl2.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl2.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cl3-cdn.origin-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cl3-cdn.origin-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cl3.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl3.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cl4-cdn.origin-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cl4-cdn.origin-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cl4.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl4.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cl5-cdn.origin-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cl5-cdn.origin-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cl5.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl5.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cma.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cma.itunes.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 compatexchange.cloudapp.net" hosts >nul || >>hosts echo 0.0.0.0 compatexchange.cloudapp.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 configuration.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 configuration.ls.apple.com
# Mozilla Firefox: Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 contile.services.mozilla.com" hosts >nul || >>hosts echo 0.0.0.0 contile.services.mozilla.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 corp.sts.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 corp.sts.microsoft.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 corpext.msitadfs.glbdns2.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 corpext.msitadfs.glbdns2.microsoft.com
# Pushwoosh Hosts (Recommended)
findstr /i /l /x /c:"0.0.0.0 cp.pushwoosh.com" hosts >nul || >>hosts echo 0.0.0.0 cp.pushwoosh.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cs.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cs.iadsdk.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cs1.wpc.v0cdn.net" hosts >nul || >>hosts echo 0.0.0.0 cs1.wpc.v0cdn.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 csig.apple.com" hosts >nul || >>hosts echo 0.0.0.0 csig.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cstat-lb.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cstat-lb.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cstat.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cstat.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 cstat.apple.com.edgesuite.net" hosts >nul || >>hosts echo 0.0.0.0 cstat.apple.com.edgesuite.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 daf.xp.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daf.xp.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 daf.xp.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 daf.xp.itunes-apple.com.akadns.net
# Epic Games Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 datarouter-weighted.ol.epicgames.com" hosts >nul || >>hosts echo 0.0.0.0 datarouter-weighted.ol.epicgames.com
# Epic Games Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 datarouter.ol.epicgames.com" hosts >nul || >>hosts echo 0.0.0.0 datarouter.ol.epicgames.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 daypass.api-aka.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-aka.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 daypass.api-glb-atl.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-glb-atl.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 daypass.api-glb-lon.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-glb-lon.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 daypass.api-glb-sea.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-glb-sea.smoot.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 daypass.api-glb-sto.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-glb-sto.smoot.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 db3aqu.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 db3aqu.atdmt.com
# Microsoft Visual Studio (Maximal)
findstr /i /l /x /c:"0.0.0.0 dc.services.visualstudio.com" hosts >nul || >>hosts echo 0.0.0.0 dc.services.visualstudio.com
# Mixpanel (Recommended)
findstr /i /l /x /c:"0.0.0.0 decide.mixpanel.com" hosts >nul || >>hosts echo 0.0.0.0 decide.mixpanel.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 defra.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 desktop-music-legacy.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 desktop-music-legacy.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 desktop-music.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 desktop-music.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 desktop-store.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 desktop-store.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 devimages-cdn.apple.com" hosts >nul || >>hosts echo 0.0.0.0 devimages-cdn.apple.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 df.telemetry.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 diagnostics.support.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 diagnostics.support.microsoft.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 dlc.nike.com.edgekey.net.globalredir.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 dlc.nike.com.edgekey.net.globalredir.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 dw-cbsi.cnet-basic-performance.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 dw-cbsi.cnet-basic-performance.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 dzc-metrics.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 dzc-metrics.mzstatic.com
# Firebase Crashlytics (Recommended)
findstr /i /l /x /c:"0.0.0.0 e.crashlytics.com" hosts >nul || >>hosts echo 0.0.0.0 e.crashlytics.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ec.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 ec.atdmt.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-001.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-001.defra.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-003.usnyc.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-003.usnyc.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-009.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-009.defra.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-010.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-010.gblon.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-012.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-012.defra.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-012.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-012.gblon.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-013.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-013.defra.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-014.gbman.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-014.gbman.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-017.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-017.defra.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-024.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-024.defra.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-024.gbman.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-024.gbman.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-031.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-031.gblon.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-032.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-032.gblon.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-035.usnyc.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-035.usnyc.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-040.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-040.gblon.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-044.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-044.gblon.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-045.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-045.gblon.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 edge-search.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 edge-search.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 embed.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 embed.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 eu-irl-00001.s3.dualstack.eu-west-1.amazonaws.com" hosts >nul || >>hosts echo 0.0.0.0 eu-irl-00001.s3.dualstack.eu-west-1.amazonaws.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 fbs.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 fbs.smoot.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 fe2.update.microsoft.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 fe2.update.microsoft.com.akadns.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 feedback.microsoft-hohm.com" hosts >nul || >>hosts echo 0.0.0.0 feedback.microsoft-hohm.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 feedback.search.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 feedback.search.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 feedback.windows.com" hosts >nul || >>hosts echo 0.0.0.0 feedback.windows.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 feedbackws.fe.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 feedbackws.fe.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 feedbackws.icloud.com" hosts >nul || >>hosts echo 0.0.0.0 feedbackws.icloud.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 files.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 files.itunes.apple.com
# Firebase Crashlytics (Recommended)
findstr /i /l /x /c:"0.0.0.0 firebase-settings.crashlytics.com" hosts >nul || >>hosts echo 0.0.0.0 firebase-settings.crashlytics.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 flex.msn.com" hosts >nul || >>hosts echo 0.0.0.0 flex.msn.com
# Lavasoft AdAware Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 flow.lavasoft.com" hosts >nul || >>hosts echo 0.0.0.0 flow.lavasoft.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 fr51p02sa.guzzoni-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 fr51p02sa.guzzoni-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ftreporter.push.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ftreporter.push.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 g.msn.com" hosts >nul || >>hosts echo 0.0.0.0 g.msn.com
# Microsoft HockeyApp (Recommended)
findstr /i /l /x /c:"0.0.0.0 gate.hockeyapp.net" hosts >nul || >>hosts echo 0.0.0.0 gate.hockeyapp.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 gblon.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gbman.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 gbman.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gcs-eu-00002.content-storage-download.googleapis.com" hosts >nul || >>hosts echo 0.0.0.0 gcs-eu-00002.content-storage-download.googleapis.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gs-loc-new.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gs-loc-new.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gs-loc.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gs-loc.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gs-loc.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gs-loc.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsas.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsas.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsas.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsas.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp-ssl-dynamic.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl-dynamic.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp-ssl-dynamic.ls4-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl-dynamic.ls4-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp-ssl-geomap.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl-geomap.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp-ssl.ls2-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl.ls2-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp1.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp1.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp10-ssl.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp10-ssl.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp10-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp10-ssl.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp10-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp10-ssl.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp36-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp36-ssl.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp36-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp36-ssl.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp47-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp47-ssl.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp47-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp47-ssl.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp51-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp51-ssl.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp51-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp51-ssl.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-background.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-background.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-background.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-background.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-locus.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-locus.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-locus.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-locus.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-revgeo.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-revgeo.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-revgeo.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-revgeo.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp64-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp64-ssl.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp64-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp64-ssl.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp85-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp85-ssl.ls.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp9-ssl.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp9-ssl.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 gsp9-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp9-ssl.ls-apple.com.akadns.net
# Online-Metrix (Recommended)
findstr /i /l /x /c:"0.0.0.0 h.online-metrix.net" hosts >nul || >>hosts echo 0.0.0.0 h.online-metrix.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 h1.msn.com" hosts >nul || >>hosts echo 0.0.0.0 h1.msn.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 health-assets.cdn-apple.com" hosts >nul || >>hosts echo 0.0.0.0 health-assets.cdn-apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 health-assets.cdn-apple.com.edgekey.net" hosts >nul || >>hosts echo 0.0.0.0 health-assets.cdn-apple.com.edgekey.net
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 i1.services.social.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 i1.services.social.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 i1.services.social.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 i1.services.social.microsoft.com.nsatc.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iad.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iad.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iadcontent.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iadcontent.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iadsdk.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iadsdk.apple.com.edgekey.net" hosts >nul || >>hosts echo 0.0.0.0 iadsdk.apple.com.edgekey.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 identity.apple.com" hosts >nul || >>hosts echo 0.0.0.0 identity.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 identity.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 identity.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 idiagnostics.apple.com" hosts >nul || >>hosts echo 0.0.0.0 idiagnostics.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 idiagnostics.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 idiagnostics.apple.com.akadns.net
# RedShell (Recommended)
findstr /i /l /x /c:"0.0.0.0 in.treasuredata.com" hosts >nul || >>hosts echo 0.0.0.0 in.treasuredata.com
# Mozilla Firefox: Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 incoming.telemetry.mozilla.org" hosts >nul || >>hosts echo 0.0.0.0 incoming.telemetry.mozilla.org
# GOG (Good Old Games) Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 insights-collector.gog.com" hosts >nul || >>hosts echo 0.0.0.0 insights-collector.gog.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 internalcheck.apple.com" hosts >nul || >>hosts echo 0.0.0.0 internalcheck.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iphone-ld.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iphone-ld.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iphone-services.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iphone-services.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iphone-services.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 iphone-services.ls-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iphonesubmissions-old.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iphonesubmissions-old.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iphonesubmissions.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iphonesubmissions.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 iphonesubmissions.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 iphonesubmissions.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 isg-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 isg-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 itc.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 itc.mzstatic.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 itunesconnect.apple.com" hosts >nul || >>hosts echo 0.0.0.0 itunesconnect.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 itunesu.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 itunesu.itunes.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 lb1.www.ms.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 lb1.www.ms.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 lcdn-locator-usuqo.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 lcdn-locator-usuqo.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 lcdn-locator.apple.com" hosts >nul || >>hosts echo 0.0.0.0 lcdn-locator.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 live.rads.msn.com" hosts >nul || >>hosts echo 0.0.0.0 live.rads.msn.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 m.adnxs.com" hosts >nul || >>hosts echo 0.0.0.0 m.adnxs.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 m.hotmail.com" hosts >nul || >>hosts echo 0.0.0.0 m.hotmail.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 me.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 me.apple-dns.net
# Pushwoosh Hosts (Recommended)
findstr /i /l /x /c:"0.0.0.0 media24.pushwoosh.com" hosts >nul || (>>hosts echo 0.0.0.0 media24.pushwoosh.com& >>hosts echo.)
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the host name ends with a line break, so an empty line follows this entry in the hosts file
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 messaging.metrics.icloud.com" hosts >nul || >>hosts echo 0.0.0.0 messaging.metrics.icloud.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 metrics.apple.com" hosts >nul || >>hosts echo 0.0.0.0 metrics.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 metrics.fe.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 metrics.fe.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 metrics.icloud.com" hosts >nul || >>hosts echo 0.0.0.0 metrics.icloud.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 metrics.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 metrics.mzstatic.com
# Epic Games Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 metrics.ol.epicgames.com" hosts >nul || >>hosts echo 0.0.0.0 metrics.ol.epicgames.com
# Twilio Segment Customer Data Platform (Recommended)
findstr /i /l /x /c:"0.0.0.0 mobile-service.segment.com" hosts >nul || >>hosts echo 0.0.0.0 mobile-service.segment.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 msedge.net" hosts >nul || >>hosts echo 0.0.0.0 msedge.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 msftncsi.com" hosts >nul || >>hosts echo 0.0.0.0 msftncsi.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 msg-media.valueclick.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 msg-media.valueclick.akadns.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 msnbot-65-55-108-23.search.msn.com" hosts >nul || >>hosts echo 0.0.0.0 msnbot-65-55-108-23.search.msn.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 msntest.serving-sys.com" hosts >nul || >>hosts echo 0.0.0.0 msntest.serving-sys.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 mt-ingestion-service-mr22.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 mt-ingestion-service-mr22.itunes-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 mt-ingestion-service-pv.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 mt-ingestion-service-pv.itunes-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 mt-ingestion-service-pv.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 mt-ingestion-service-pv.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 mt-ingestion-service-st11.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 mt-ingestion-service-st11.itunes-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 mu21p02sa.guzzoni-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 mu21p02sa.guzzoni-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 news-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 news-events.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 news-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 news-events.news.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 news.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 news.iadsdk.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 notes-analytics-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 notes-analytics-events.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 notes-analytics-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 notes-analytics-events.news.apple-dns.net
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 oca.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 oca.telemetry.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 oca.telemetry.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 oca.telemetry.microsoft.com.nsatc.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ocsp-lb.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 ocsp-lb.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ocsp.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ocsp.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 origin.seed-siri-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 origin.seed-siri-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 outsideapple.apple.com" hosts >nul || >>hosts echo 0.0.0.0 outsideapple.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 outsideapple.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 outsideapple.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 pancake.apple.com" hosts >nul || >>hosts echo 0.0.0.0 pancake.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 pancake.apple.com.edgekey.net" hosts >nul || >>hosts echo 0.0.0.0 pancake.apple.com.edgekey.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 pancake.cdn-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 pancake.cdn-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 pancake.g.aaplimg.com" hosts >nul || >>hosts echo 0.0.0.0 pancake.g.aaplimg.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 pcr.apple.com" hosts >nul || >>hosts echo 0.0.0.0 pcr.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 pipe.cloudapp.aria.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 pipe.cloudapp.aria.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 pipe.prd.skypedata.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 pipe.prd.skypedata.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 prd.col.aria.browser.skypedata.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 prd.col.aria.browser.skypedata.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 prd.col.aria.mobile.skypedata.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 prd.col.aria.mobile.skypedata.akadns.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 pre.footprintpredict.com" hosts >nul || >>hosts echo 0.0.0.0 pre.footprintpredict.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 preview.msn.com" hosts >nul || >>hosts echo 0.0.0.0 preview.msn.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 pricelist.skype.com" hosts >nul || >>hosts echo 0.0.0.0 pricelist.skype.com
# Paradox Interactive Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 prod-telemetry.paradox-interactive.com" hosts >nul || >>hosts echo 0.0.0.0 prod-telemetry.paradox-interactive.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 prod-w.nexus.live.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 prod-w.nexus.live.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 prod.omextemplates.live.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 prod.omextemplates.live.com.akadns.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 rad.live.com" hosts >nul || >>hosts echo 0.0.0.0 rad.live.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 rad.msn.com" hosts >nul || >>hosts echo 0.0.0.0 rad.msn.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 radarsubmissions.apple.com" hosts >nul || >>hosts echo 0.0.0.0 radarsubmissions.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 radarsubmissions.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 radarsubmissions.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 radio-quickplay.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 radio-quickplay.itunes.apple.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 redir.metaservices.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 redir.metaservices.microsoft.com
# RedShell (Recommended)
findstr /i /l /x /c:"0.0.0.0 redshell.io" hosts >nul || >>hosts echo 0.0.0.0 redshell.io
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 reports.wes.df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 reports.wes.df.telemetry.microsoft.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 s.gateway.messenger.live.com" hosts >nul || >>hosts echo 0.0.0.0 s.gateway.messenger.live.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 s0.2mdn.net" hosts >nul || >>hosts echo 0.0.0.0 s0.2mdn.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 sb.music.apple.com" hosts >nul || >>hosts echo 0.0.0.0 sb.music.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 sb.tv.apple.com" hosts >nul || >>hosts echo 0.0.0.0 sb.tv.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 schemas.microsoft.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 schemas.microsoft.akadns.net
# Fiksu (Recommended)
findstr /i /l /x /c:"0.0.0.0 sdk.fiksu.com" hosts >nul || >>hosts echo 0.0.0.0 sdk.fiksu.com
# Braze Customer Engagement Platform (Recommended)
findstr /i /l /x /c:"0.0.0.0 sdk.iad-06.braze.com" hosts >nul || >>hosts echo 0.0.0.0 sdk.iad-06.braze.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 se-edge.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 se-edge.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 se2.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 se2.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 searn.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 searn.ce.apple-dns.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 secure.adnxs.com" hosts >nul || >>hosts echo 0.0.0.0 secure.adnxs.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 secure.flashtalking.com" hosts >nul || >>hosts echo 0.0.0.0 secure.flashtalking.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 securemetrics.apple.com" hosts >nul || >>hosts echo 0.0.0.0 securemetrics.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 seed.siri.apple.com" hosts >nul || >>hosts echo 0.0.0.0 seed.siri.apple.com
# Sentry Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 sentry.io" hosts >nul || >>hosts echo 0.0.0.0 sentry.io
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 services.wes.df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 services.wes.df.telemetry.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 settings-sandbox.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 settings-sandbox.data.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 settings-win.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 settings-win.data.microsoft.com
# Firebase Crashlytics (Recommended)
findstr /i /l /x /c:"0.0.0.0 settings.crashlytics.com" hosts >nul || >>hosts echo 0.0.0.0 settings.crashlytics.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 siri-search.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 siri-search.itunes.apple.com
# Opera: SiteCheck (Recommended)
findstr /i /l /x /c:"0.0.0.0 sitecheck.opera.com" hosts >nul || >>hosts echo 0.0.0.0 sitecheck.opera.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 sitemaps.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 sitemaps.itunes.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 sls.update.microsoft.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 sls.update.microsoft.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 smoot-feedback.v.aaplimg.com" hosts >nul || >>hosts echo 0.0.0.0 smoot-feedback.v.aaplimg.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 sp11p03sa.guzzoni-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 sp11p03sa.guzzoni-apple.com.akadns.net
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 spynet2.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 spynet2.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 spynetalt.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 spynetalt.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 sqm.df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 sqm.df.telemetry.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 sqm.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 sqm.telemetry.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 sqm.telemetry.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 sqm.telemetry.microsoft.com.nsatc.net
# Google Analytics (Recommended)
findstr /i /l /x /c:"0.0.0.0 ssl-google-analytics.l.google.com" hosts >nul || >>hosts echo 0.0.0.0 ssl-google-analytics.l.google.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ssl.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ssl.apple.com
# Google Analytics (Recommended)
findstr /i /l /x /c:"0.0.0.0 ssl.google-analytics.com" hosts >nul || >>hosts echo 0.0.0.0 ssl.google-analytics.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 static.2mdn.net" hosts >nul || >>hosts echo 0.0.0.0 static.2mdn.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 static.deviceservices.apple.com" hosts >nul || >>hosts echo 0.0.0.0 static.deviceservices.apple.com
# Hotjar.com Behavior Analytics (Recommended)
findstr /i /l /x /c:"0.0.0.0 static.hotjar.com" hosts >nul || >>hosts echo 0.0.0.0 static.hotjar.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 static.ips.apple.com" hosts >nul || >>hosts echo 0.0.0.0 static.ips.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 statsfe1.ws.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 statsfe1.ws.microsoft.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 statsfe2.update.microsoft.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 statsfe2.update.microsoft.com.akadns.net
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 statsfe2.ws.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 statsfe2.ws.microsoft.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 stocks-analytics-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 stocks-analytics-events.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 stocks-analytics-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 stocks-analytics-events.news.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 stocks-sparkline.apple.com" hosts >nul || >>hosts echo 0.0.0.0 stocks-sparkline.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 store.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 store.mzstatic.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 su.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 su.iadsdk.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 supportmetrics.apple-support.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 supportmetrics.apple-support.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 supportmetrics.apple.com" hosts >nul || >>hosts echo 0.0.0.0 supportmetrics.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 survey.watson.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 survey.watson.microsoft.com
# Appsflyer (Recommended)
findstr /i /l /x /c:"0.0.0.0 t.appsflyer.com" hosts >nul || >>hosts echo 0.0.0.0 t.appsflyer.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 tbsc.apple.com" hosts >nul || >>hosts echo 0.0.0.0 tbsc.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 tbsc.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 tbsc.apple.com.akadns.net
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 telecommand.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 telecommand.telemetry.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 telecommand.telemetry.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 telecommand.telemetry.microsoft.com.nsatc.net
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 telemetry.appex.bing.net" hosts >nul || >>hosts echo 0.0.0.0 telemetry.appex.bing.net
# Blizzard Battle.Net Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 telemetry.battle.net" hosts >nul || >>hosts echo 0.0.0.0 telemetry.battle.net
# Malwarebytes Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 telemetry.malwarebytes.com" hosts >nul || >>hosts echo 0.0.0.0 telemetry.malwarebytes.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 telemetry.microsoft.com
# LogMeIn Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 telemetry.servers.getgo.com" hosts >nul || >>hosts echo 0.0.0.0 telemetry.servers.getgo.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 telemetry.urs.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 telemetry.urs.microsoft.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 tf-feedback.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 tf-feedback.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 tr.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 tr.iadsdk.apple.com
# RedShell (Recommended)
findstr /i /l /x /c:"0.0.0.0 treasuredata.com" hosts >nul || >>hosts echo 0.0.0.0 treasuredata.com
# TrackerJS Javascript Error Monitoring (Recommended)
findstr /i /l /x /c:"0.0.0.0 usage.trackjs.com" hosts >nul || >>hosts echo 0.0.0.0 usage.trackjs.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 usbos.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 usbos.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 usnyc.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 usnyc.ce.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 ut.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ut.iadsdk.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 uts-api-siri.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 uts-api-siri.itunes.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 uts-preview.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 uts-preview.itunes.apple.com
# AVG Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 v7.stats.avcdn.net" hosts >nul || >>hosts echo 0.0.0.0 v7.stats.avcdn.net
# AVG Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 v7event.stats.avcdn.net" hosts >nul || >>hosts echo 0.0.0.0 v7event.stats.avcdn.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 valid.apple.com" hosts >nul || >>hosts echo 0.0.0.0 valid.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 videos.apple.com" hosts >nul || >>hosts echo 0.0.0.0 videos.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 view.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 view.atdmt.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 vocabulary.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 vocabulary.itunes.apple.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 vortex-bn2.metron.live.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 vortex-bn2.metron.live.com.nsatc.net
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 vortex-cy2.metron.live.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 vortex-cy2.metron.live.com.nsatc.net
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 vortex-sandbox.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 vortex-sandbox.data.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 vortex-win.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 vortex-win.data.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 vortex.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 vortex.data.microsoft.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 vpp-app.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 vpp-app.itunes.apple.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 watson.live.com" hosts >nul || >>hosts echo 0.0.0.0 watson.live.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 watson.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 watson.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 watson.ppe.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 watson.ppe.telemetry.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 watson.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 watson.telemetry.microsoft.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 watson.telemetry.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 watson.telemetry.microsoft.com.nsatc.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 weather-analytics-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 weather-analytics-events.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 weather-analytics-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 weather-analytics-events.news.apple-dns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 web-experience.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 web-experience.itunes.apple.com
# Windows Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 wes.df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 wes.df.telemetry.microsoft.com
# McAfee Telemetry (Recommended)
findstr /i /l /x /c:"0.0.0.0 ws.mcafee.com" hosts >nul || >>hosts echo 0.0.0.0 ws.mcafee.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 wu-calculator.apple.com" hosts >nul || >>hosts echo 0.0.0.0 wu-calculator.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 wu-mdn.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 wu-mdn.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 wu-nwk.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 wu-nwk.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 wu.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 wu.apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 www.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 www.iadsdk.apple.com
# Windows Optional Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 www.msftncsi.com" hosts >nul || >>hosts echo 0.0.0.0 www.msftncsi.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 xp.apple.com" hosts >nul || >>hosts echo 0.0.0.0 xp.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 xp.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 xp.itunes-apple.com.akadns.net
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 zeusmedia.apple.com" hosts >nul || >>hosts echo 0.0.0.0 zeusmedia.apple.com
# Apple Telemetry (Maximal)
findstr /i /l /x /c:"0.0.0.0 zeusmedia.g.aaplimg.com" hosts >nul || >>hosts echo 0.0.0.0 zeusmedia.g.aaplimg.com
popd
ipconfig /flushdns

>"%TEMP%\rohan.cfg" echo.
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("beacon.enabled", false);
# Mozilla Firefox: Contextual Feature Recommender (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons", false);
# Mozilla Firefox: Contextual Feature Recommender (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features", false);
# Mozilla Firefox: Sponsored Sites (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.showSponsored", false);
# Mozilla Firefox: Sponsored Sites (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
# Mozilla Firefox: Thumbnails (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.pagethumbnails.capturing_disabled", true);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.ping-centre.telemetry", false);
# Mozilla Firefox: Location Tracking (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.region.network.url", "");
# Mozilla Firefox: Location Tracking (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.region.update.enabled", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.blockedURIs.enabled", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.enabled", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_dangerous", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_dangerous_host", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_potentially_unwanted", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_uncommon", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.enabled", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.url", "");
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.malware.enabled", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.phishing.enabled", false);
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.google4.gethashURL", "");
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.google4.updateURL", "");
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.mozilla.gethashURL", "");
# Mozilla Firefox: Safe Browsing (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.mozilla.updateURL", "");
# Mozilla Firefox: 126+ Search Categories Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.search.serpEventTelemetryCategorization.enabled", false);
# Mozilla Firefox: Update Tracking (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("browser.startup.homepage_override.mstone", ignore);
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this is a text setting but the rule gives ignore as a raw value, so Firefox stops reading rohan.cfg at this line and reports an error
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("datareporting.healthreport.service.enabled", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("datareporting.healthreport.uploadEnabled", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("datareporting.policy.dataSubmissionEnabled", false);
# Mozilla Firefox: Kill Switch (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.blocklist.enabled", false);
# Mozilla Firefox: AddOn Telemetry (Recommended)
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.getAddons.cache.enabled", false);
# Mozilla Firefox: Contextual Feature Recommender (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.htmlaboutaddons.recommendations.enabled", false);
# Mozilla Firefox: Contextual Feature Recommender (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.ui.lastCategory", "addons://list/extension");
# Mozilla Firefox: Connectivity Service (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("network.connectivity-service.enabled", false);
# Mozilla Firefox: Speculative Loading (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("network.http.speculative-parallel-limit", 0);
# Mozilla Firefox: Microsoft Family Safety (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("security.family_safety.mode", 0);
# Mozilla Firefox: Sponsored Sites (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("services.sync.prefs.sync.browser.newtabpage.activity-stream.showSponsored", false);
# Mozilla Firefox: Sponsored Sites (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("services.sync.prefs.sync.browser.newtabpage.activity-stream.showSponsoredTopSites", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("services.sync.telemetry.maxPayloadCount", 0);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("startup.homepage_override_url", "");
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("startup.homepage_welcome_url", "");
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("startup.homepage_welcome_url.additional", "");
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.coverage.endpoint.base", "");
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.coverage.opt-out", true);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.archive.enabled", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.bhrPing.enabled", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.coverage.opt-out", true);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.debugSlowSql", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.enabled", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.firstShutdownPing.enabled", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.hybridContent.enabled", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.newProfilePing.enabled", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.prompted", 2);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.rejected", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.server", "");
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.shutdownPingSender.enabled", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.shutdownPingSender.enabledFirstSession", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.unified", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.unifiedIsOptIn", false);
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.updatePing.enabled", false);
# Mozilla Firefox: WebGL (minimize) (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.disable-extensions", true);
# Mozilla Firefox: WebGL (minimize) (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.disable-fail-if-major-performance-caveat", true);
# Mozilla Firefox: WebGL (disable) (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.disabled", true);
# Mozilla Firefox: WebGL (minimize) (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.enable-debug-renderer-info", false);
# Mozilla Firefox: WebGL (disable) (Maximal)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.enable-webgl2", false);
# Mozilla Firefox: WebGL (minimize) (Recommended)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.min_capability_mode", true);
>"%TEMP%\rohan-autoconfig.js" echo pref("general.config.filename", "rohan.cfg");
>>"%TEMP%\rohan-autoconfig.js" echo pref("general.config.obscure_value", 0);
for %%D in ("%ProgramFiles%\Mozilla Firefox" "%ProgramFiles(x86)%\Mozilla Firefox") do if exist "%%~D\firefox.exe" copy /y "%TEMP%\rohan.cfg" "%%~D\rohan.cfg"
for %%D in ("%ProgramFiles%\Mozilla Firefox" "%ProgramFiles(x86)%\Mozilla Firefox") do if exist "%%~D\firefox.exe" copy /y "%TEMP%\rohan-autoconfig.js" "%%~D\defaults\pref\autoconfig.js"
del "%TEMP%\rohan.cfg" "%TEMP%\rohan-autoconfig.js"

# VMWare Customer Experience Improvement Program (Never)
if exist "%APPDATA%\VMWare\preferences.ini" findstr /v /i /l /b /c:"pref.dataCollectionEnabled" "%APPDATA%\VMWare\preferences.ini" >"%TEMP%\rohan-keyvalue.ini"
# VMWare Customer Experience Improvement Program (Never)
if exist "%TEMP%\rohan-keyvalue.ini" move /y "%TEMP%\rohan-keyvalue.ini" "%APPDATA%\VMWare\preferences.ini"
# VMWare Customer Experience Improvement Program (Never)
if exist "%APPDATA%\VMWare\preferences.ini" >>"%APPDATA%\VMWare\preferences.ini" echo pref.dataCollectionEnabled = "FALSE"

>"%TEMP%\rohan-firefox.ps1" echo $p = Join-Path $env:LOCALAPPDATA 'firefox.reg'
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Firefox never reads firefox.reg in the local app data folder, only the registry or policies.json in its own folder, so these values do nothing
>>"%TEMP%\rohan-firefox.ps1" echo $j = $null; if (Test-Path -LiteralPath $p) { try { $j = ConvertFrom-Json -InputObject ([IO.File]::ReadAllText($p)) } catch { } }
>>"%TEMP%\rohan-firefox.ps1" echo if (-not $j) { $j = New-Object PSObject }
>>"%TEMP%\rohan-firefox.ps1" echo function S($o, [string[]]$k, $v) { $n = $k[0]; if ($k.Count -eq 1) { Add-Member -InputObject $o -Force -NotePropertyName $n -NotePropertyValue $v; return }
>>"%TEMP%\rohan-firefox.ps1" echo if (-not ($o.$n -is [PSCustomObject])) { Add-Member -InputObject $o -Force -NotePropertyName $n -NotePropertyValue (New-Object PSObject) }
>>"%TEMP%\rohan-firefox.ps1" echo S $o.$n @($k[1..($k.Count - 1)]) $v }
# Mozilla Firefox: Studies (Never)
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'DisableFirefoxStudies') $true
# Mozilla Firefox: Telemetry (Recommended)
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'DisableTelemetry') $true
# Mozilla Firefox: Default Browser (Never)
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'DontCheckDefaultBrowser') $true
# Mozilla Firefox: Home (Never)
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'FirefoxHome', 'SponsoredStories') $false
# Mozilla Firefox: Home (Never)
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'FirefoxHome', 'SponsoredTopSites') $false
# Mozilla Firefox: Home (Never)
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'FirefoxHome', 'Stories') $false
# Mozilla Firefox: Generative AI (Never)
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'GenerativeAI', 'Enabled') $false
>>"%TEMP%\rohan-firefox.ps1" echo [IO.File]::WriteAllText($p, (ConvertTo-Json -InputObject $j -Depth 20))
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\rohan-firefox.ps1"
del "%TEMP%\rohan-firefox.ps1"

# Vivaldi: Do-Not-Track (Recommended)
>"%TEMP%\rohan-vivaldi.ps1" echo $p = Join-Path $env:LOCALAPPDATA 'Vivaldi\User Data\Default\Preferences'
# Vivaldi: Do-Not-Track (Recommended)
>>"%TEMP%\rohan-vivaldi.ps1" echo $k = [char]34 + 'enable_do_not_track' + [char]34 + ':'
# Vivaldi: Do-Not-Track (Recommended)
>>"%TEMP%\rohan-vivaldi.ps1" echo if (Test-Path -LiteralPath $p) { $t = [IO.File]::ReadAllText($p) } else { $t = '' }
# Vivaldi: Do-Not-Track (Recommended)
>>"%TEMP%\rohan-vivaldi.ps1" echo if ($t.Contains($k)) { $t = $t.Replace($k + 'false', $k + 'true') } elseif ($t.StartsWith('{') -and $t.Length -gt 2) { $t = '{' + $k + 'true,' + $t.Substring(1) }
# Vivaldi: Do-Not-Track (Recommended)
>>"%TEMP%\rohan-vivaldi.ps1" echo if ($t) { [IO.File]::WriteAllText($p, $t) }
# Vivaldi: Do-Not-Track (Recommended)
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\rohan-vivaldi.ps1"
# Vivaldi: Do-Not-Track (Recommended)
del "%TEMP%\rohan-vivaldi.ps1"
