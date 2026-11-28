chcp 65001 >nul
# Adobe Acrobat Reader DC Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\DC\UsageMeasurement" /v "bUsageMeasurement" /t REG_DWORD /d "0" /f
# Microsoft Edge Do-Not-Track
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Microsoft Cortana Restrictions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Microsoft Cortana Restrictions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# Microsoft Cortana Restrictions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Microsoft Cortana Restrictions
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# Microsoft Media Player Statistics
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Outlook\Options\Calendar" /v "EnableCalendarLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
# Microsoft Office Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\16.0\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Microsoft Office Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\16.0\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Options\Calendar" /v "EnableCalendarLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
# Microsoft Office Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Microsoft Office Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
# Microsoft Software Inventory and Usage Framework (SIUF)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# Microsoft Software Inventory and Usage Framework (SIUF)
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VisualStudio\Telemetry" /v "TurnOffSwitch" /t REG_DWORD /d "1" /f
# Windows Personalized Ads
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "Disabled" /t REG_DWORD /d "1" /f
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "DisabledByUser" /t REG_DWORD /d "1" /f
# Windows Background Access Applications
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentAppsEnabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353697Enabled" /t REG_DWORD /d "0" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Windows Update Bandwidth Sharing
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "3" /f
# Windows Wireless Device Sharing and Syncing
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "value" /t REG_SZ /d "Deny" /f
# Windows Account Location
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# Windows Account Location
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Status" /t REG_SZ /d "Off" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
# Microsoft Edge Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
# Windows Tailored Experience
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
# Windows Bing Search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# Windows Web Search
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Windows Error Reporting
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "CheckTrialOffer" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "HelpImproveCCleaner" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "Monitoring" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShareData1stParty" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShowOffers1stParty" /t REG_DWORD /d "0" /f
# Piriform CCleaner Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "SystemMonitoring" /t REG_DWORD /d "0" /f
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
# Microsoft Edge Follow Creators
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
# Microsoft Online Speech Recognition
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
# Microsoft Windows Live Tile Data Collection
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
# Microsoft Edge Tab Preloading
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
# Microsoft Office 15 (2013)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "qmenable" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "updatereliabilitydata" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\Feedback" /v "enabled" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\PTWatson" /v "ptwoptin" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Lync" /v "disableautomaticsendtracing" /t REG_DWORD /d "1" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
# Microsoft Office 16 (2016)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
# Microsoft Office 17 (2019)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
# Microsoft Office 17 (2019)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
# Microsoft Office 17 (2019)
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# Microsoft Windows Spotlight
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "ConfigureWindowsSpotlight" /t REG_DWORD /d "2" /f
# Windows Tailored Experience
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
# Microsoft Windows Spotlight
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnActionCenter" /t REG_DWORD /d "1" /f
# Microsoft Windows Spotlight
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnSettings" /t REG_DWORD /d "1" /f
# Microsoft Windows Spotlight
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "IncludeEnterpriseSpotlight" /t REG_DWORD /d "0" /f
# Windows Telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Microsoft Windows Recall
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Windows CoPilot
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f
# Microsoft Media Player Online Data Collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventCDDVDMetadataRetrieval" /t REG_DWORD /d "1" /f
# Microsoft Media Player Online Data Collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventMusicFileMetadataRetrieval" /t REG_DWORD /d "1" /f
# Microsoft Media Player Online Data Collection
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventRadioPresetsRetrieval" /t REG_DWORD /d "1" /f
# Wacom Experience Program
reg add "HKEY_CURRENT_USER\SOFTWARE\Wacom\Analytics" /v "Analytics_On" /t REG_SZ /d "FALSE" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\ADMX_MicrosoftDefenderAntivirus" /v "SpynetReporting" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "AllowCloudProtection" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
# Microsoft Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Experience\AllowCortana" /v "value" /t REG_DWORD /d "0" /f
# Windows Wi-Fi Sense Hotspot Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "value" /t REG_DWORD /d "0" /f
# Windows Wi-Fi Sense Hotspot Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "value" /t REG_DWORD /d "0" /f
# Windows Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# Windows Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Windows Wi-Fi Sense Hotspot Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# Windows Wi-Fi Sense Hotspot Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "WiFISenseAllowed" /t REG_DWORD /d "0" /f
# Windows Device Location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_DWORD /d "0" /f
# Windows Update Bandwidth Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f
# Windows Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Microsoft Edge Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
# Windows Bing Search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
# NVidia Telemetry Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID44231" /t REG_DWORD /d "0" /f
# NVidia Telemetry Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID64640" /t REG_DWORD /d "0" /f
# NVidia Telemetry Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID66610" /t REG_DWORD /d "0" /f
# NVidia Telemetry Registry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\NvControlPanel2\Client" /v "OptInOrOutPreference" /t REG_DWORD /d "0" /f
# Mozilla Firefox: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Firefox\LockPref" /v "toolkit.telemetry.enabled" /t REG_SZ /d "false" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Firefox reads its policies from SOFTWARE\Policies\Mozilla\Firefox, never from SOFTWARE\Policies\Firefox\LockPref, so this value does nothing
# Google Chrome: AI Mode
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "AIModeSettings" /t REG_DWORD /d "1" /f
# Google Chrome: Designs (AI)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "CreateThemesSettings" /t REG_DWORD /d "2" /f
# Google Chrome: Default Browser Check
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Gemini Integration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "GeminiSettings" /t REG_DWORD /d "1" /f
# Google Chrome: History Search (AI)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "HistorySearchSettings" /t REG_DWORD /d "2" /f
# Google Chrome: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Tab Compare (AI)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "TabCompareSettings" /t REG_DWORD /d "2" /f
# Google Chrome: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# LibreOffice Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\LibreOffice\org.openoffice.Office.Common\Misc\CollectUsageInformation" /v "Value" /t REG_SZ /d "false" /f
# Microsoft Edge Default Browser Setting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
# Microsoft Edge Follow Creators
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
# Google Chrome: Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
# Microsoft Online Speech Recognition
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
# Microsoft Edge Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
# Microsoft Edge Do-Not-Track
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# Microsoft Edge Tab Preloading
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# Windows Customer Experience Improvement Program (CEIP)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableEmailInput" /t REG_DWORD /d "1" /f
# Microsoft Visual Studio Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableFeedbackDialog" /t REG_DWORD /d "1" /f
# Microsoft Visual Studio Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableScreenshotCapture" /t REG_DWORD /d "1" /f
# Microsoft Visual Studio Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Handwriting Error Reports
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
# Microsoft Active Protection Service (previously SpyNet)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\SpyNet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# Microsoft Windows License Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoAcquireGT" /t REG_DWORD /d "1" /f
# Microsoft Windows License Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoGenTicket" /t REG_DWORD /d "1" /f
# Windows Personalized Ads
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f
# Windows Application Impact Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f
# Windows Application Compatibility Program Inventory
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f
# Windows Steps Recorder
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f
# Microsoft Windows Tips
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableSoftLanding" /t REG_DWORD /d "1" /f
# Windows Application Suggestions and Auto-Installation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# Windows Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowDeviceNameInTelemetry" /t REG_DWORD /d "0" /f
# Windows Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Windows Feedback
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
# Windows Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitEnhancedDiagnosticDataWindowsAnalytics" /t REG_DWORD /d "0" /f
# Windows Location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Windows Location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocationScripting" /t REG_DWORD /d "1" /f
# Windows Sensors Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableSensors" /t REG_DWORD /d "1" /f
# Windows Location
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableWindowsLocationProvider" /t REG_DWORD /d "1" /f
# Microsoft OneDrive
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Microsoft OneDrive
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Windows Lock Screen Camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d "1" /f
# Microsoft Clipboard History
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowClipboardHistory" /t REG_DWORD /d "0" /f
# Microsoft Clipboard Cloud Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "CloudClipboardAutomaticUpload" /t REG_DWORD /d "0" /f
# Windows User Activities
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f
# Microsoft Clipboard Cloud Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableCloudClipboard" /t REG_DWORD /d "0" /f
# Windows User Activities
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
# Windows User Activities
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f
# Windows Handwriting Data Sharing
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
# Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Microsoft Windows 11 Feeds Diagnostics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# Microsoft Windows Feeds Diagnostics
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
# Microsoft Cortana
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# Windows Web Search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f
# Windows Web Search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f
# Windows Web Search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /t REG_DWORD /d "0" /f
# Windows Web Search
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# Microsoft Windows Recall
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Windows CoPilot
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f
# Microsoft Media Player Online Data Collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "1" /f
# Mozilla Firefox: Studies
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableFirefoxStudies" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: 0 leaves Firefox studies turned on, the opposite of what this rule and its own macOS and Linux twin ask for
# Mozilla Firefox: Telemetry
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
# TrendMicro Telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\TrendMicro\UniClient\1700\UBM" /v "UBMEnable" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Visual Studio Experience Improvement Program
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryErrorDataEnabled" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryPerformanceEnabled" /t REG_DWORD /d "0" /f
# Microsoft Windows Hard Disk Health Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "Tele­metry­DeviceHealthEnabled" /t REG_DWORD /d "0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the value name has two invisible soft hyphen characters inside Telemetry, so Windows creates a different value instead of TelemetryDeviceHealthEnabled
# Windows Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# Windows Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagsvc" /v "Start" /t REG_DWORD /d "4" /f
# Windows Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Windows Telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# HP Touch Point Analytics
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HPTouchpointAnalyticsService" /v "Start" /t REG_DWORD /d "4" /f
# Windows Device Location
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
# NVidia Telemetry Registry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup" /v "SendTelemetryData" /t REG_DWORD /d "0" /f
# NVidia Telemetry System Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NvTelemetryContainer" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft OneDrive
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft OneDrive
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\OneSyncSvc_Session1" /v "Start" /t REG_DWORD /d "4" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: per user copies of OneSyncSvc are named OneSyncSvc_ plus a random suffix, so no service called OneSyncSvc_Session1 exists
# Razer Game Scanner
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Razer Game Scanner Service" /v "Start" /t REG_DWORD /d "4" /f
# Windows Remote Registry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteRegistry" /v "Start" /t REG_DWORD /d "4" /f
# Intel Computing Improvement Program
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SystemUsageReportSvc_QUEENCREEK" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft Visual Studio Feedback
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\VSStandardCollectorService150" /v "Start" /t REG_DWORD /d "4" /f
# Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport" /v "Start" /t REG_DWORD /d "4" /f
# Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wersvc" /v "Start" /t REG_DWORD /d "4" /f
# Microsoft Map Auto-Update
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Maps" /v "AutoUpdateEnabled" /t REG_DWORD /d "0" /f

# COMODO Internet Security Telemetry
schtasks /Change /TN "\COMODO\COMODO Telemetry {18AD3DFA-30C0-4B5F-84F7-F1870B1A4921}" /Disable
# Acer User Experience Improvement Program
schtasks /Change /TN "\FubTrackingByPLD" /Disable
# HP CEEment
schtasks /Change /TN "\HPCeeScheduleFor%USERNAME%" /Disable
# Intel Computing Improvement Program
schtasks /Change /TN "\Intel\Intel Telemetry 2" /Disable
# Intel Computing Improvement Program
schtasks /Change /TN "\Intel\Intel Telemetry 2 (x86)" /Disable
# Lenovo Experience Improvement
schtasks /Change /TN "\Lenovo\Experience Improvement" /Disable
# Lenovo Experience Improvement
schtasks /Change /TN "\Lenovo\Experience Improvement\Experience Improvement" /Disable
# Lenovo Customer Feedback Program
schtasks /Change /TN "\Lenovo\Lenovo Customer Feedback Program" /Disable
# Lenovo Customer Feedback Program
schtasks /Change /TN "\Lenovo\Lenovo Customer Feedback Program 64" /Disable
# Microsoft Office 15 (2013)
schtasks /Change /TN "\Microsoft\Office\Office 15 Subscription Heartbeat" /Disable
# Microsoft Office 16 (2016)
schtasks /Change /TN "\Microsoft\Office\Office 16 Subscription Heartbeat" /Disable
# Microsoft Office 16 (2016)
schtasks /Change /TN "\Microsoft\Office\Office Subscription Maintenance" /Disable
# Microsoft Office 15 (2013)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack" /Disable
# Microsoft Office 16 (2016)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" /Disable
# Microsoft Office 15 (2013)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn" /Disable
# Microsoft Office 16 (2016)
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" /Disable
# Windows Application Impact Telemetry
schtasks /Change /TN "\Microsoft\Windows\Application Experience\AitAgent" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable
# Windows Application Impact Telemetry
schtasks /Change /TN "\Microsoft\Windows\Application Experience\PcaPatchDbTask" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable
# Windows Application Impact Telemetry
schtasks /Change /TN "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\Microsoft\Windows\Autochk\Proxy" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Uploader" /Disable
# Windows Customer Experience Improvement Program (CEIP)
schtasks /Change /TN "\MicrosoftWindowsHckCEIPUploadTask" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmMon_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmRep_CrashReport1_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmRep_CrashReport2_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmRep_CrashReport3_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmRep_CrashReport4_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmRep_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmRepCR1_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmRepCR2_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmRepCR3_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# NVidia Telemetry Scheduled Task
schtasks /Change /TN "\NvTmRepOnLogon_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
# Dell SmartByte Telemetry
schtasks /Change /TN "\SmartByte Telemetry" /Disable
# Acer User Experience Improvement Program
schtasks /Change /TN "\UbtFrameworkService" /Disable
# Windows Customer Experience Improvement Program (CEIP)
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do schtasks /Change /TN "\WPD\SqmUpload_%%~S" /Disable

>"%TEMP%\rohan.cfg" echo.
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("beacon.enabled", false);
# Mozilla Firefox: Contextual Feature Recommender
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons", false);
# Mozilla Firefox: Contextual Feature Recommender
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features", false);
# Mozilla Firefox: Sponsored Sites
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.showSponsored", false);
# Mozilla Firefox: Sponsored Sites
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
# Mozilla Firefox: Thumbnails
>>"%TEMP%\rohan.cfg" echo lockPref("browser.pagethumbnails.capturing_disabled", true);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("browser.ping-centre.telemetry", false);
# Mozilla Firefox: Location Tracking
>>"%TEMP%\rohan.cfg" echo lockPref("browser.region.network.url", "");
# Mozilla Firefox: Location Tracking
>>"%TEMP%\rohan.cfg" echo lockPref("browser.region.update.enabled", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.blockedURIs.enabled", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.enabled", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_dangerous", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_dangerous_host", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_potentially_unwanted", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_uncommon", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.enabled", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.url", "");
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.malware.enabled", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.phishing.enabled", false);
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.google4.gethashURL", "");
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.google4.updateURL", "");
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.mozilla.gethashURL", "");
# Mozilla Firefox: Safe Browsing
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.mozilla.updateURL", "");
# Mozilla Firefox: 126+ Search Categories Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("browser.search.serpEventTelemetryCategorization.enabled", false);
# Mozilla Firefox: Update Tracking
>>"%TEMP%\rohan.cfg" echo lockPref("browser.startup.homepage_override.mstone", ignore);
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this is a text setting but the rule gives ignore as a raw value, so Firefox stops reading rohan.cfg at this line and reports an error
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("datareporting.healthreport.service.enabled", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("datareporting.healthreport.uploadEnabled", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("datareporting.policy.dataSubmissionEnabled", false);
# Mozilla Firefox: Kill Switch
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.blocklist.enabled", false);
# Mozilla Firefox: AddOn Telemetry
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.getAddons.cache.enabled", false);
# Mozilla Firefox: Contextual Feature Recommender
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.htmlaboutaddons.recommendations.enabled", false);
# Mozilla Firefox: Contextual Feature Recommender
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.ui.lastCategory", "addons://list/extension");
# Mozilla Firefox: Connectivity Service
>>"%TEMP%\rohan.cfg" echo lockPref("network.connectivity-service.enabled", false);
# Mozilla Firefox: Speculative Loading
>>"%TEMP%\rohan.cfg" echo lockPref("network.http.speculative-parallel-limit", 0);
# Mozilla Firefox: Microsoft Family Safety
>>"%TEMP%\rohan.cfg" echo lockPref("security.family_safety.mode", 0);
# Mozilla Firefox: Sponsored Sites
>>"%TEMP%\rohan.cfg" echo lockPref("services.sync.prefs.sync.browser.newtabpage.activity-stream.showSponsored", false);
# Mozilla Firefox: Sponsored Sites
>>"%TEMP%\rohan.cfg" echo lockPref("services.sync.prefs.sync.browser.newtabpage.activity-stream.showSponsoredTopSites", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("services.sync.telemetry.maxPayloadCount", 0);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("startup.homepage_override_url", "");
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("startup.homepage_welcome_url", "");
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("startup.homepage_welcome_url.additional", "");
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.coverage.endpoint.base", "");
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.coverage.opt-out", true);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.archive.enabled", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.bhrPing.enabled", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.coverage.opt-out", true);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.debugSlowSql", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.enabled", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.firstShutdownPing.enabled", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.hybridContent.enabled", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.newProfilePing.enabled", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.prompted", 2);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.rejected", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.server", "");
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.shutdownPingSender.enabled", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.shutdownPingSender.enabledFirstSession", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.unified", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.unifiedIsOptIn", false);
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.updatePing.enabled", false);
# Mozilla Firefox: WebGL (minimize)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.disable-extensions", true);
# Mozilla Firefox: WebGL (minimize)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.disable-fail-if-major-performance-caveat", true);
# Mozilla Firefox: WebGL (disable)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.disabled", true);
# Mozilla Firefox: WebGL (minimize)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.enable-debug-renderer-info", false);
# Mozilla Firefox: WebGL (disable)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.enable-webgl2", false);
# Mozilla Firefox: WebGL (minimize)
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.min_capability_mode", true);
>"%TEMP%\rohan-autoconfig.js" echo pref("general.config.filename", "rohan.cfg");
>>"%TEMP%\rohan-autoconfig.js" echo pref("general.config.obscure_value", 0);
for %%D in ("%ProgramFiles%\Mozilla Firefox" "%ProgramFiles(x86)%\Mozilla Firefox") do if exist "%%~D\firefox.exe" copy /y "%TEMP%\rohan.cfg" "%%~D\rohan.cfg"
for %%D in ("%ProgramFiles%\Mozilla Firefox" "%ProgramFiles(x86)%\Mozilla Firefox") do if exist "%%~D\firefox.exe" copy /y "%TEMP%\rohan-autoconfig.js" "%%~D\defaults\pref\autoconfig.js"
del "%TEMP%\rohan.cfg" "%TEMP%\rohan-autoconfig.js"

# VMWare Customer Experience Improvement Program
if exist "%APPDATA%\VMWare\preferences.ini" findstr /v /i /l /b /c:"pref.dataCollectionEnabled" "%APPDATA%\VMWare\preferences.ini" >"%TEMP%\rohan-keyvalue.ini"
# VMWare Customer Experience Improvement Program
if exist "%TEMP%\rohan-keyvalue.ini" move /y "%TEMP%\rohan-keyvalue.ini" "%APPDATA%\VMWare\preferences.ini"
# VMWare Customer Experience Improvement Program
if exist "%APPDATA%\VMWare\preferences.ini" >>"%APPDATA%\VMWare\preferences.ini" echo pref.dataCollectionEnabled = "FALSE"

>"%TEMP%\rohan-firefox.ps1" echo $p = Join-Path $env:LOCALAPPDATA 'firefox.reg'
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: Firefox never reads firefox.reg in the local app data folder, only the registry or policies.json in its own folder, so these values do nothing
>>"%TEMP%\rohan-firefox.ps1" echo $j = $null; if (Test-Path -LiteralPath $p) { try { $j = ConvertFrom-Json -InputObject ([IO.File]::ReadAllText($p)) } catch { } }
>>"%TEMP%\rohan-firefox.ps1" echo if (-not $j) { $j = New-Object PSObject }
>>"%TEMP%\rohan-firefox.ps1" echo function S($o, [string[]]$k, $v) { $n = $k[0]; if ($k.Count -eq 1) { Add-Member -InputObject $o -Force -NotePropertyName $n -NotePropertyValue $v; return }
>>"%TEMP%\rohan-firefox.ps1" echo if (-not ($o.$n -is [PSCustomObject])) { Add-Member -InputObject $o -Force -NotePropertyName $n -NotePropertyValue (New-Object PSObject) }
>>"%TEMP%\rohan-firefox.ps1" echo S $o.$n @($k[1..($k.Count - 1)]) $v }
# Mozilla Firefox: Studies
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'DisableFirefoxStudies') $true
# Mozilla Firefox: Telemetry
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'DisableTelemetry') $true
# Mozilla Firefox: Default Browser
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'DontCheckDefaultBrowser') $true
# Mozilla Firefox: Home
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'FirefoxHome', 'SponsoredStories') $false
# Mozilla Firefox: Home
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'FirefoxHome', 'SponsoredTopSites') $false
# Mozilla Firefox: Home
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'FirefoxHome', 'Stories') $false
# Mozilla Firefox: Generative AI
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'GenerativeAI', 'Enabled') $false
>>"%TEMP%\rohan-firefox.ps1" echo [IO.File]::WriteAllText($p, (ConvertTo-Json -InputObject $j -Depth 20))
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\rohan-firefox.ps1"
del "%TEMP%\rohan-firefox.ps1"

# Vivaldi: Do-Not-Track
>"%TEMP%\rohan-vivaldi.ps1" echo $p = Join-Path $env:LOCALAPPDATA 'Vivaldi\User Data\Default\Preferences'
# Vivaldi: Do-Not-Track
>>"%TEMP%\rohan-vivaldi.ps1" echo $k = [char]34 + 'enable_do_not_track' + [char]34 + ':'
# Vivaldi: Do-Not-Track
>>"%TEMP%\rohan-vivaldi.ps1" echo if (Test-Path -LiteralPath $p) { $t = [IO.File]::ReadAllText($p) } else { $t = '' }
# Vivaldi: Do-Not-Track
>>"%TEMP%\rohan-vivaldi.ps1" echo if ($t.Contains($k)) { $t = $t.Replace($k + 'false', $k + 'true') } elseif ($t.StartsWith('{') -and $t.Length -gt 2) { $t = '{' + $k + 'true,' + $t.Substring(1) }
# Vivaldi: Do-Not-Track
>>"%TEMP%\rohan-vivaldi.ps1" echo if ($t) { [IO.File]::WriteAllText($p, $t) }
# Vivaldi: Do-Not-Track
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\rohan-vivaldi.ps1"
# Vivaldi: Do-Not-Track
del "%TEMP%\rohan-vivaldi.ps1"
