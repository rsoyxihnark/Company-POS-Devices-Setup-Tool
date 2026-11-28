chcp 65001 >nul
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender\SpyNet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Defender" /v "AllowCloudProtection" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\ADMX_MicrosoftDefenderAntivirus" /v "SpynetReporting" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Biometrics" /v "Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "AllowClipboardHistory" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableCloudClipboard" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "CloudClipboardAutomaticUpload" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Experience\AllowCortana" /v "value" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "HarvestContacts" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Maps" /v "AutoUpdateEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventCDDVDMetadataRetrieval" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventMusicFileMetadataRetrieval" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer" /v "PreventRadioPresetsRetrieval" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableLocation" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "AITEnable" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Status" /t REG_SZ /d "Off" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v "DisabledByGroupPolicy" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "Disabled" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "DisabledByUser" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v "CEIPEnable" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentAppsEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353697Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353697Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "DoNotShowFeedbackNotifications" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "EnableFeeds" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows" /v "HandwritingErrorReports" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoGenTicket" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform" /v "NoAcquireGT" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\MicrosoftEdge\Main" /v "PreventLiveTileDataCollection" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocationScripting" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableWindowsLocationProvider" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableSensors" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "ConfigureWindowsSpotlight" /t REG_DWORD /d "2" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "IncludeEnterpriseSpotlight" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnActionCenter" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnSettings" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisableUAR" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryPerformanceEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "TelemetryErrorDataEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\StorPort" /v "Tele­metry­DeviceHealthEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "LimitEnhancedDiagnosticDataWindowsAnalytics" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowDeviceNameInTelemetry" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableSoftLanding" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "value" /t REG_SZ /d "Deny" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" /v "SystemSettingsDownloadMode" /t REG_DWORD /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableActivityFeed" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWeb" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "ConnectedSearchUseWebOverMeteredConnections" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "value" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "value" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "WiFISenseAllowed" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\TrendMicro\UniClient\1700\UBM" /v "UBMEnable" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome\Recommended" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome\Recommended" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\BooksLibrary" /v "EnableExtendedBooksTelemetry" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "MicrosoftEdgeDataOptin" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Firefox\LockPref" /v "toolkit.telemetry.enabled" /t REG_SZ /d "false" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Outlook\Options\Calendar" /v "EnableCalendarLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\15.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\15.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Office\15.0\OSM" /v "EnableLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Office\15.0\OSM" /v "EnableUpload" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "sendcustomerdata" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "qmenable" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common" /v "updatereliabilitydata" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\PTWatson" /v "ptwoptin" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\Feedback" /v "enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Common\Feedback" /v "includescreenshot" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\16.0\Lync" /v "disableautomaticsendtracing" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Options\Mail" /v "EnableLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Word\Options" /v "EnableLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Outlook\Options\Calendar" /v "EnableCalendarLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Office\16.0\OSM" /v "EnableLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Office\16.0\OSM" /v "EnableUpload" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common" /v "QMEnable" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Office\16.0\Common\Feedback" /v "Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enablelogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enablefileobfuscation" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\office\17.0\osm" /v "enableupload" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\16.0\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\16.0\Common\ClientTelemetry" /v "VerboseLogging" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Adobe\Acrobat Reader\DC\UsageMeasurement" /v "bUsageMeasurement" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\14.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\15.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\VSCommon\16.0\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\SQM" /v "OptIn" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableFeedbackDialog" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableEmailInput" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback" /v "DisableScreenshotCapture" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\VisualStudio\Telemetry" /v "TurnOffSwitch" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "HelpImproveCCleaner" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShowOffers1stParty" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "PrefsPrivacyShareData1stParty" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "Monitoring" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "SystemMonitoring" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Piriform\CCleaner" /v "CheckTrialOffer" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\NvControlPanel2\Client" /v "OptInOrOutPreference" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID44231" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID64640" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID66610" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup" /v "SendTelemetryData" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Wacom\Analytics" /v "Analytics_On" /t REG_SZ /d "FALSE" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "CreateThemesSettings" /t REG_DWORD /d "2" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "GeminiSettings" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "HistorySearchSettings" /t REG_DWORD /d "2" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "AIModeSettings" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "TabCompareSettings" /t REG_DWORD /d "2" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome\Recommended" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome\Recommended" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome\Recommended" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Google\Chrome" /v "DeviceMetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "MetricsReportingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "SendSiteInfoToImproveServices" /t REG_DWORD /d "0" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeFollowEnabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DontCheckDefaultBrowser" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Default" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Default" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Translations" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Translations" /v "Locked" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\PDFAltText" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\PDFAltText" /v "Locked" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartTabGroups" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartTabGroups" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\LinkPreviewKeyPoints" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\LinkPreviewKeyPoints" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SidebarChatbot" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SidebarChatbot" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartWindow" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartWindow" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Chatbot" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "LinkPreviews" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "TabGroups" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\FirefoxHome" /v "SponsoredStories" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\FirefoxHome" /v "SponsoredTopSites" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\FirefoxHome" /v "Stories" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox" /v "DisableFirefoxStudies" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "GeminiSettings" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Google\Chrome" /v "AIModeSettings" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Default" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Default" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Translations" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\Translations" /v "Locked" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\PDFAltText" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\PDFAltText" /v "Locked" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartTabGroups" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartTabGroups" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\LinkPreviewKeyPoints" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\LinkPreviewKeyPoints" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SidebarChatbot" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SidebarChatbot" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartWindow" /v "Value" /t REG_SZ /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\AIControls\SmartWindow" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Enabled" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Chatbot" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "LinkPreviews" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "TabGroups" /t REG_DWORD /d "0" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Mozilla\Firefox\GenerativeAI" /v "Locked" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\LibreOffice\org.openoffice.Office.Common\Misc\CollectUsageInformation" /v "Value" /t REG_SZ /d "false" /f

sc stop "OneSyncSvc"
sc config "OneSyncSvc" start= disabled
sc stop "OneSyncSvc_Session1"
sc config "OneSyncSvc_Session1" start= disabled
sc stop "wersvc"
sc config "wersvc" start= disabled
sc stop "wercplsupport"
sc config "wercplsupport" start= disabled
sc stop "RemoteRegistry"
sc config "RemoteRegistry" start= disabled
sc stop "DiagTrack"
sc config "DiagTrack" start= disabled
sc stop "dmwappushservice"
sc config "dmwappushservice" start= disabled
sc stop "diagnosticshub.standardcollector.service"
sc config "diagnosticshub.standardcollector.service" start= disabled
sc stop "diagsvc"
sc config "diagsvc" start= disabled
sc stop "HPTouchpointAnalyticsService"
sc config "HPTouchpointAnalyticsService" start= disabled
sc stop "SystemUsageReportSvc_QUEENCREEK"
sc config "SystemUsageReportSvc_QUEENCREEK" start= disabled
sc stop "VSStandardCollectorService150"
sc config "VSStandardCollectorService150" start= disabled
sc stop "NvTelemetryContainer"
sc config "NvTelemetryContainer" start= disabled
sc stop "Razer Game Scanner Service"
sc config "Razer Game Scanner Service" start= disabled

schtasks /Change /TN "\Microsoft\Windows\Application Experience\AitAgent" /Disable
schtasks /Change /TN "\Microsoft\Windows\Application Experience\PcaPatchDbTask" /Disable
schtasks /Change /TN "\Microsoft\Windows\Application Experience\StartupAppTask" /Disable
schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable
schtasks /Change /TN "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable
schtasks /Change /TN "\Microsoft\Windows\Autochk\Proxy" /Disable
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\BthSQM" /Disable
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Disable
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable
for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do schtasks /Change /TN "\WPD\SqmUpload_%%~S" /Disable
schtasks /Change /TN "\Microsoft\Windows\DiskDiagnostic\Uploader" /Disable
schtasks /Change /TN "\MicrosoftWindowsHckCEIPUploadTask" /Disable
schtasks /Change /TN "\FubTrackingByPLD" /Disable
schtasks /Change /TN "\UbtFrameworkService" /Disable
schtasks /Change /TN "\SmartByte Telemetry" /Disable
schtasks /Change /TN "\HPCeeScheduleFor%USERNAME%" /Disable
schtasks /Change /TN "\Intel\Intel Telemetry 2 (x86)" /Disable
schtasks /Change /TN "\Intel\Intel Telemetry 2" /Disable
schtasks /Change /TN "\Lenovo\Lenovo Customer Feedback Program" /Disable
schtasks /Change /TN "\Lenovo\Lenovo Customer Feedback Program 64" /Disable
schtasks /Change /TN "\Lenovo\Experience Improvement\Experience Improvement" /Disable
schtasks /Change /TN "\Lenovo\Experience Improvement" /Disable
schtasks /Change /TN "\COMODO\COMODO Telemetry {18AD3DFA-30C0-4B5F-84F7-F1870B1A4921}" /Disable
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack" /Disable
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn" /Disable
schtasks /Change /TN "\Microsoft\Office\Office 15 Subscription Heartbeat" /Disable
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentFallBack2016" /Disable
schtasks /Change /TN "\Microsoft\Office\OfficeTelemetryAgentLogOn2016" /Disable
schtasks /Change /TN "\Microsoft\Office\Office Subscription Maintenance" /Disable
schtasks /Change /TN "\Microsoft\Office\Office 16 Subscription Heartbeat" /Disable
schtasks /Change /TN "\NvTmMon_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
schtasks /Change /TN "\NvTmRep_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
schtasks /Change /TN "\NvTmRepOnLogon_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
schtasks /Change /TN "\NvTmRepCR1_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
schtasks /Change /TN "\NvTmRepCR2_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
schtasks /Change /TN "\NvTmRepCR3_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
schtasks /Change /TN "\NvTmRep_CrashReport1_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
schtasks /Change /TN "\NvTmRep_CrashReport2_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
schtasks /Change /TN "\NvTmRep_CrashReport3_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable
schtasks /Change /TN "\NvTmRep_CrashReport4_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}" /Disable

netsh advfirewall firewall delete rule name="rohan Microsoft Bing"
netsh advfirewall firewall add rule name="rohan Microsoft Bing" dir=out action=block remoteip=204.79.197.200
netsh advfirewall firewall set rule name="Windows Feedback" new enable=yes action=block
netsh advfirewall firewall set rule name="Feedback-Hub" new enable=yes action=block
netsh advfirewall firewall set rule name="Feedback Hub" new enable=yes action=block
netsh advfirewall firewall set rule name="Connected User Experiences and Telemetry" new enable=yes action=block

pushd "%SystemRoot%\System32\drivers\etc"
attrib -r hosts
findstr /i /l /x /c:"0.0.0.0 appleglobal.102.112.2o7.net" hosts >nul || >>hosts echo.
findstr /i /l /x /c:"0.0.0.0 appleglobal.102.112.2o7.net" hosts >nul || >>hosts echo 0.0.0.0 appleglobal.102.112.2o7.net
findstr /i /l /x /c:"0.0.0.0 appleglobal.112.2o7.net" hosts >nul || >>hosts echo 0.0.0.0 appleglobal.112.2o7.net
findstr /i /l /x /c:"0.0.0.0 pancake.g.aaplimg.com" hosts >nul || >>hosts echo 0.0.0.0 pancake.g.aaplimg.com
findstr /i /l /x /c:"0.0.0.0 zeusmedia.g.aaplimg.com" hosts >nul || >>hosts echo 0.0.0.0 zeusmedia.g.aaplimg.com
findstr /i /l /x /c:"0.0.0.0 smoot-feedback.v.aaplimg.com" hosts >nul || >>hosts echo 0.0.0.0 smoot-feedback.v.aaplimg.com
findstr /i /l /x /c:"0.0.0.0 supportmetrics.apple-support.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 supportmetrics.apple-support.akadns.net
findstr /i /l /x /c:"0.0.0.0 pipe.cloudapp.aria.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 pipe.cloudapp.aria.akadns.net
findstr /i /l /x /c:"0.0.0.0 dw-cbsi.cnet-basic-performance.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 dw-cbsi.cnet-basic-performance.akadns.net
findstr /i /l /x /c:"0.0.0.0 cstat-lb.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cstat-lb.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsas.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsas.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 identity.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 identity.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 idiagnostics.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 idiagnostics.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 iphonesubmissions.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 iphonesubmissions.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 lcdn-locator-usuqo.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 lcdn-locator-usuqo.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 ocsp-lb.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 ocsp-lb.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 outsideapple.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 outsideapple.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 radarsubmissions.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 radarsubmissions.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 tbsc.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 tbsc.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 wu.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 wu.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 wu-mdn.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 wu-mdn.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 wu-nwk.apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 wu-nwk.apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 pancake.cdn-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 pancake.cdn-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 fr51p02sa.guzzoni-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 fr51p02sa.guzzoni-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 mu21p02sa.guzzoni-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 mu21p02sa.guzzoni-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 sp11p03sa.guzzoni-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 sp11p03sa.guzzoni-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 isg-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 isg-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 mt-ingestion-service-mr22.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 mt-ingestion-service-mr22.itunes-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 mt-ingestion-service-pv.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 mt-ingestion-service-pv.itunes-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 mt-ingestion-service-st11.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 mt-ingestion-service-st11.itunes-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 xp.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 xp.itunes-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 daf.xp.itunes-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 daf.xp.itunes-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 prod-w.nexus.live.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 prod-w.nexus.live.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 prod.omextemplates.live.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 prod.omextemplates.live.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gs-loc.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gs-loc.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gs-loc-new.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gs-loc-new.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp-ssl-dynamic.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl-dynamic.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp-ssl-geomap.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl-geomap.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp10-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp10-ssl.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp36-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp36-ssl.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp47-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp47-ssl.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp51-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp51-ssl.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-background.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-background.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-locus.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-locus.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-revgeo.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-revgeo.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp64-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp64-ssl.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp9-ssl.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp9-ssl.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 iphone-services.ls-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 iphone-services.ls-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp-ssl.ls2-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl.ls2-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 gsp-ssl-dynamic.ls4-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl-dynamic.ls4-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 bn2-client-s.msnmessenger.msn.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 bn2-client-s.msnmessenger.msn.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 cl2-cdn.origin-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cl2-cdn.origin-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 cl3-cdn.origin-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cl3-cdn.origin-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 cl4-cdn.origin-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cl4-cdn.origin-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 cl5-cdn.origin-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 cl5-cdn.origin-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 origin.seed-siri-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 origin.seed-siri-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 api.smoot-apple.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 api.smoot-apple.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 dlc.nike.com.edgekey.net.globalredir.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 dlc.nike.com.edgekey.net.globalredir.akadns.net
findstr /i /l /x /c:"0.0.0.0 prd.col.aria.browser.skypedata.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 prd.col.aria.browser.skypedata.akadns.net
findstr /i /l /x /c:"0.0.0.0 prd.col.aria.mobile.skypedata.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 prd.col.aria.mobile.skypedata.akadns.net
findstr /i /l /x /c:"0.0.0.0 pipe.prd.skypedata.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 pipe.prd.skypedata.akadns.net
findstr /i /l /x /c:"0.0.0.0 msg-media.valueclick.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 msg-media.valueclick.akadns.net
findstr /i /l /x /c:"0.0.0.0 eu-irl-00001.s3.dualstack.eu-west-1.amazonaws.com" hosts >nul || >>hosts echo 0.0.0.0 eu-irl-00001.s3.dualstack.eu-west-1.amazonaws.com
findstr /i /l /x /c:"0.0.0.0 aidc.apple.com" hosts >nul || >>hosts echo 0.0.0.0 aidc.apple.com
findstr /i /l /x /c:"0.0.0.0 apsu.apple.com" hosts >nul || >>hosts echo 0.0.0.0 apsu.apple.com
findstr /i /l /x /c:"0.0.0.0 basejumper.apple.com" hosts >nul || >>hosts echo 0.0.0.0 basejumper.apple.com
findstr /i /l /x /c:"0.0.0.0 books-analytics-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 books-analytics-events.apple.com
findstr /i /l /x /c:"0.0.0.0 cds.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cds.apple.com
findstr /i /l /x /c:"0.0.0.0 cdsassets.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cdsassets.apple.com
findstr /i /l /x /c:"0.0.0.0 cl1.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl1.apple.com
findstr /i /l /x /c:"0.0.0.0 cl2.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl2.apple.com
findstr /i /l /x /c:"0.0.0.0 cl3.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl3.apple.com
findstr /i /l /x /c:"0.0.0.0 cl4.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl4.apple.com
findstr /i /l /x /c:"0.0.0.0 cl5.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cl5.apple.com
findstr /i /l /x /c:"0.0.0.0 csig.apple.com" hosts >nul || >>hosts echo 0.0.0.0 csig.apple.com
findstr /i /l /x /c:"0.0.0.0 cstat.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cstat.apple.com
findstr /i /l /x /c:"0.0.0.0 static.deviceservices.apple.com" hosts >nul || >>hosts echo 0.0.0.0 static.deviceservices.apple.com
findstr /i /l /x /c:"0.0.0.0 devimages-cdn.apple.com" hosts >nul || >>hosts echo 0.0.0.0 devimages-cdn.apple.com
findstr /i /l /x /c:"0.0.0.0 api.edu.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api.edu.apple.com
findstr /i /l /x /c:"0.0.0.0 gs-loc.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gs-loc.apple.com
findstr /i /l /x /c:"0.0.0.0 gsas.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsas.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp1.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp1.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp10-ssl.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp10-ssl.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp9-ssl.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp9-ssl.apple.com
findstr /i /l /x /c:"0.0.0.0 iad.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iad.apple.com
findstr /i /l /x /c:"0.0.0.0 iadcontent.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iadcontent.apple.com
findstr /i /l /x /c:"0.0.0.0 iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iadsdk.apple.com
findstr /i /l /x /c:"0.0.0.0 ca.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ca.iadsdk.apple.com
findstr /i /l /x /c:"0.0.0.0 cf.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cf.iadsdk.apple.com
findstr /i /l /x /c:"0.0.0.0 cs.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cs.iadsdk.apple.com
findstr /i /l /x /c:"0.0.0.0 news.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 news.iadsdk.apple.com
findstr /i /l /x /c:"0.0.0.0 su.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 su.iadsdk.apple.com
findstr /i /l /x /c:"0.0.0.0 tr.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 tr.iadsdk.apple.com
findstr /i /l /x /c:"0.0.0.0 ut.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ut.iadsdk.apple.com
findstr /i /l /x /c:"0.0.0.0 www.iadsdk.apple.com" hosts >nul || >>hosts echo 0.0.0.0 www.iadsdk.apple.com
findstr /i /l /x /c:"0.0.0.0 identity.apple.com" hosts >nul || >>hosts echo 0.0.0.0 identity.apple.com
findstr /i /l /x /c:"0.0.0.0 idiagnostics.apple.com" hosts >nul || >>hosts echo 0.0.0.0 idiagnostics.apple.com
findstr /i /l /x /c:"0.0.0.0 internalcheck.apple.com" hosts >nul || >>hosts echo 0.0.0.0 internalcheck.apple.com
findstr /i /l /x /c:"0.0.0.0 iphone-ld.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iphone-ld.apple.com
findstr /i /l /x /c:"0.0.0.0 iphone-services.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iphone-services.apple.com
findstr /i /l /x /c:"0.0.0.0 iphonesubmissions.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iphonesubmissions.apple.com
findstr /i /l /x /c:"0.0.0.0 iphonesubmissions-old.apple.com" hosts >nul || >>hosts echo 0.0.0.0 iphonesubmissions-old.apple.com
findstr /i /l /x /c:"0.0.0.0 static.ips.apple.com" hosts >nul || >>hosts echo 0.0.0.0 static.ips.apple.com
findstr /i /l /x /c:"0.0.0.0 api.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 carrierbundle.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 carrierbundle.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 cma.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cma.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 desktop-music.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 desktop-music.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 desktop-music-legacy.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 desktop-music-legacy.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 desktop-store.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 desktop-store.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 edge-search.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 edge-search.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 embed.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 embed.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 files.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 files.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 itunesu.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 itunesu.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 mt-ingestion-service-pv.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 mt-ingestion-service-pv.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 radio-quickplay.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 radio-quickplay.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 se-edge.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 se-edge.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 se2.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 se2.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 siri-search.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 siri-search.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 sitemaps.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 sitemaps.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 tf-feedback.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 tf-feedback.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 uts-api-siri.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 uts-api-siri.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 uts-preview.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 uts-preview.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 vocabulary.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 vocabulary.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 vpp-app.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 vpp-app.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 web-experience.itunes.apple.com" hosts >nul || >>hosts echo 0.0.0.0 web-experience.itunes.apple.com
findstr /i /l /x /c:"0.0.0.0 itunesconnect.apple.com" hosts >nul || >>hosts echo 0.0.0.0 itunesconnect.apple.com
findstr /i /l /x /c:"0.0.0.0 lcdn-locator.apple.com" hosts >nul || >>hosts echo 0.0.0.0 lcdn-locator.apple.com
findstr /i /l /x /c:"0.0.0.0 configuration.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 configuration.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp-ssl.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp10-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp10-ssl.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp36-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp36-ssl.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp47-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp47-ssl.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp51-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp51-ssl.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-background.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-background.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-locus.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-locus.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp57-ssl-revgeo.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp57-ssl-revgeo.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp64-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp64-ssl.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 gsp85-ssl.ls.apple.com" hosts >nul || >>hosts echo 0.0.0.0 gsp85-ssl.ls.apple.com
findstr /i /l /x /c:"0.0.0.0 metrics.apple.com" hosts >nul || >>hosts echo 0.0.0.0 metrics.apple.com
findstr /i /l /x /c:"0.0.0.0 sb.music.apple.com" hosts >nul || >>hosts echo 0.0.0.0 sb.music.apple.com
findstr /i /l /x /c:"0.0.0.0 news-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 news-events.apple.com
findstr /i /l /x /c:"0.0.0.0 notes-analytics-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 notes-analytics-events.apple.com
findstr /i /l /x /c:"0.0.0.0 ocsp.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ocsp.apple.com
findstr /i /l /x /c:"0.0.0.0 outsideapple.apple.com" hosts >nul || >>hosts echo 0.0.0.0 outsideapple.apple.com
findstr /i /l /x /c:"0.0.0.0 pancake.apple.com" hosts >nul || >>hosts echo 0.0.0.0 pancake.apple.com
findstr /i /l /x /c:"0.0.0.0 pcr.apple.com" hosts >nul || >>hosts echo 0.0.0.0 pcr.apple.com
findstr /i /l /x /c:"0.0.0.0 ftreporter.push.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ftreporter.push.apple.com
findstr /i /l /x /c:"0.0.0.0 radarsubmissions.apple.com" hosts >nul || >>hosts echo 0.0.0.0 radarsubmissions.apple.com
findstr /i /l /x /c:"0.0.0.0 securemetrics.apple.com" hosts >nul || >>hosts echo 0.0.0.0 securemetrics.apple.com
findstr /i /l /x /c:"0.0.0.0 seed.siri.apple.com" hosts >nul || >>hosts echo 0.0.0.0 seed.siri.apple.com
findstr /i /l /x /c:"0.0.0.0 api.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-aka.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-aka.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 daypass.api-aka.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-aka.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-ams.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-ams.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-ash.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-ash.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-atl.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-atl.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 daypass.api-glb-atl.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-glb-atl.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-bln.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-bln.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-dal.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-dal.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-den.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-den.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-drf.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-drf.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-fra.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-fra.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-lon.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-lon.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 daypass.api-glb-lon.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-glb-lon.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-man.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-man.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-nyc.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-nyc.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 api-glb-sea.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api-glb-sea.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 daypass.api-glb-sea.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-glb-sea.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 daypass.api-glb-sto.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daypass.api-glb-sto.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 cdn.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 cdn.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 fbs.smoot.apple.com" hosts >nul || >>hosts echo 0.0.0.0 fbs.smoot.apple.com
findstr /i /l /x /c:"0.0.0.0 ssl.apple.com" hosts >nul || >>hosts echo 0.0.0.0 ssl.apple.com
findstr /i /l /x /c:"0.0.0.0 stocks-analytics-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 stocks-analytics-events.apple.com
findstr /i /l /x /c:"0.0.0.0 stocks-sparkline.apple.com" hosts >nul || >>hosts echo 0.0.0.0 stocks-sparkline.apple.com
findstr /i /l /x /c:"0.0.0.0 supportmetrics.apple.com" hosts >nul || >>hosts echo 0.0.0.0 supportmetrics.apple.com
findstr /i /l /x /c:"0.0.0.0 tbsc.apple.com" hosts >nul || >>hosts echo 0.0.0.0 tbsc.apple.com
findstr /i /l /x /c:"0.0.0.0 sb.tv.apple.com" hosts >nul || >>hosts echo 0.0.0.0 sb.tv.apple.com
findstr /i /l /x /c:"0.0.0.0 valid.apple.com" hosts >nul || >>hosts echo 0.0.0.0 valid.apple.com
findstr /i /l /x /c:"0.0.0.0 videos.apple.com" hosts >nul || >>hosts echo 0.0.0.0 videos.apple.com
findstr /i /l /x /c:"0.0.0.0 api.videos.apple.com" hosts >nul || >>hosts echo 0.0.0.0 api.videos.apple.com
findstr /i /l /x /c:"0.0.0.0 weather-analytics-events.apple.com" hosts >nul || >>hosts echo 0.0.0.0 weather-analytics-events.apple.com
findstr /i /l /x /c:"0.0.0.0 wu-calculator.apple.com" hosts >nul || >>hosts echo 0.0.0.0 wu-calculator.apple.com
findstr /i /l /x /c:"0.0.0.0 xp.apple.com" hosts >nul || >>hosts echo 0.0.0.0 xp.apple.com
findstr /i /l /x /c:"0.0.0.0 daf.xp.apple.com" hosts >nul || >>hosts echo 0.0.0.0 daf.xp.apple.com
findstr /i /l /x /c:"0.0.0.0 zeusmedia.apple.com" hosts >nul || >>hosts echo 0.0.0.0 zeusmedia.apple.com
findstr /i /l /x /c:"0.0.0.0 defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 defra.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-001.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-001.defra.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-009.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-009.defra.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-012.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-012.defra.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-013.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-013.defra.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-017.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-017.defra.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-024.defra.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-024.defra.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 gblon.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-010.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-010.gblon.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-012.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-012.gblon.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-031.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-031.gblon.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-032.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-032.gblon.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-040.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-040.gblon.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-044.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-044.gblon.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-045.gblon.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-045.gblon.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 gbman.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 gbman.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-014.gbman.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-014.gbman.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-024.gbman.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-024.gbman.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 searn.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 searn.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 usbos.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 usbos.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 usnyc.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 usnyc.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-003.usnyc.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-003.usnyc.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 edge-035.usnyc.ce.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 edge-035.usnyc.ce.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 feedbackws.fe.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 feedbackws.fe.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 metrics.fe.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 metrics.fe.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 me.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 me.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 books-analytics-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 books-analytics-events.news.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 news-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 news-events.news.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 notes-analytics-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 notes-analytics-events.news.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 stocks-analytics-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 stocks-analytics-events.news.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 weather-analytics-events.news.apple-dns.net" hosts >nul || >>hosts echo 0.0.0.0 weather-analytics-events.news.apple-dns.net
findstr /i /l /x /c:"0.0.0.0 health-assets.cdn-apple.com" hosts >nul || >>hosts echo 0.0.0.0 health-assets.cdn-apple.com
findstr /i /l /x /c:"0.0.0.0 iadsdk.apple.com.edgekey.net" hosts >nul || >>hosts echo 0.0.0.0 iadsdk.apple.com.edgekey.net
findstr /i /l /x /c:"0.0.0.0 pancake.apple.com.edgekey.net" hosts >nul || >>hosts echo 0.0.0.0 pancake.apple.com.edgekey.net
findstr /i /l /x /c:"0.0.0.0 health-assets.cdn-apple.com.edgekey.net" hosts >nul || >>hosts echo 0.0.0.0 health-assets.cdn-apple.com.edgekey.net
findstr /i /l /x /c:"0.0.0.0 cstat.apple.com.edgesuite.net" hosts >nul || >>hosts echo 0.0.0.0 cstat.apple.com.edgesuite.net
findstr /i /l /x /c:"0.0.0.0 gcs-eu-00002.content-storage-download.googleapis.com" hosts >nul || >>hosts echo 0.0.0.0 gcs-eu-00002.content-storage-download.googleapis.com
findstr /i /l /x /c:"0.0.0.0 feedbackws.icloud.com" hosts >nul || >>hosts echo 0.0.0.0 feedbackws.icloud.com
findstr /i /l /x /c:"0.0.0.0 metrics.icloud.com" hosts >nul || >>hosts echo 0.0.0.0 metrics.icloud.com
findstr /i /l /x /c:"0.0.0.0 messaging.metrics.icloud.com" hosts >nul || >>hosts echo 0.0.0.0 messaging.metrics.icloud.com
findstr /i /l /x /c:"0.0.0.0 apps.itunes-nocookie.com" hosts >nul || >>hosts echo 0.0.0.0 apps.itunes-nocookie.com
findstr /i /l /x /c:"0.0.0.0 accertify.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 accertify.mzstatic.com
findstr /i /l /x /c:"0.0.0.0 dzc-metrics.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 dzc-metrics.mzstatic.com
findstr /i /l /x /c:"0.0.0.0 itc.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 itc.mzstatic.com
findstr /i /l /x /c:"0.0.0.0 metrics.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 metrics.mzstatic.com
findstr /i /l /x /c:"0.0.0.0 store.mzstatic.com" hosts >nul || >>hosts echo 0.0.0.0 store.mzstatic.com
findstr /i /l /x /c:"0.0.0.0 choice.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 choice.microsoft.com
findstr /i /l /x /c:"0.0.0.0 choice.microsoft.com.nstac.net" hosts >nul || >>hosts echo 0.0.0.0 choice.microsoft.com.nstac.net
findstr /i /l /x /c:"0.0.0.0 df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 df.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 oca.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 oca.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 oca.telemetry.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 oca.telemetry.microsoft.com.nsatc.net
findstr /i /l /x /c:"0.0.0.0 redir.metaservices.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 redir.metaservices.microsoft.com
findstr /i /l /x /c:"0.0.0.0 reports.wes.df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 reports.wes.df.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 services.wes.df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 services.wes.df.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 settings-sandbox.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 settings-sandbox.data.microsoft.com
findstr /i /l /x /c:"0.0.0.0 settings-win.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 settings-win.data.microsoft.com
findstr /i /l /x /c:"0.0.0.0 sqm.df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 sqm.df.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 sqm.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 sqm.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 sqm.telemetry.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 sqm.telemetry.microsoft.com.nsatc.net
findstr /i /l /x /c:"0.0.0.0 telecommand.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 telecommand.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 telecommand.telemetry.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 telecommand.telemetry.microsoft.com.nsatc.net
findstr /i /l /x /c:"0.0.0.0 telemetry.appex.bing.net" hosts >nul || >>hosts echo 0.0.0.0 telemetry.appex.bing.net
findstr /i /l /x /c:"0.0.0.0 telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 telemetry.urs.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 telemetry.urs.microsoft.com
findstr /i /l /x /c:"0.0.0.0 vortex-sandbox.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 vortex-sandbox.data.microsoft.com
findstr /i /l /x /c:"0.0.0.0 vortex-win.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 vortex-win.data.microsoft.com
findstr /i /l /x /c:"0.0.0.0 vortex.data.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 vortex.data.microsoft.com
findstr /i /l /x /c:"0.0.0.0 watson.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 watson.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 watson.telemetry.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 watson.telemetry.microsoft.com.nsatc.net
findstr /i /l /x /c:"0.0.0.0 watson.ppe.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 watson.ppe.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 wes.df.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 wes.df.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 vortex-bn2.metron.live.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 vortex-bn2.metron.live.com.nsatc.net
findstr /i /l /x /c:"0.0.0.0 vortex-cy2.metron.live.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 vortex-cy2.metron.live.com.nsatc.net
findstr /i /l /x /c:"0.0.0.0 watson.live.com" hosts >nul || >>hosts echo 0.0.0.0 watson.live.com
findstr /i /l /x /c:"0.0.0.0 watson.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 watson.microsoft.com
findstr /i /l /x /c:"0.0.0.0 feedback.search.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 feedback.search.microsoft.com
findstr /i /l /x /c:"0.0.0.0 feedback.windows.com" hosts >nul || >>hosts echo 0.0.0.0 feedback.windows.com
findstr /i /l /x /c:"0.0.0.0 corp.sts.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 corp.sts.microsoft.com
findstr /i /l /x /c:"0.0.0.0 diagnostics.support.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 diagnostics.support.microsoft.com
findstr /i /l /x /c:"0.0.0.0 i1.services.social.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 i1.services.social.microsoft.com
findstr /i /l /x /c:"0.0.0.0 i1.services.social.microsoft.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 i1.services.social.microsoft.com.nsatc.net
findstr /i /l /x /c:"0.0.0.0 vortex-bn2.metron.live.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 vortex-bn2.metron.live.com.nsatc.net
findstr /i /l /x /c:"0.0.0.0 vortex-cy2.metron.live.com.nsatc.net" hosts >nul || >>hosts echo 0.0.0.0 vortex-cy2.metron.live.com.nsatc.net
findstr /i /l /x /c:"0.0.0.0 ca.telemetry.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 ca.telemetry.microsoft.com
findstr /i /l /x /c:"0.0.0.0 cache.datamart.windows.com" hosts >nul || >>hosts echo 0.0.0.0 cache.datamart.windows.com
findstr /i /l /x /c:"0.0.0.0 diagnostics.support.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 diagnostics.support.microsoft.com
findstr /i /l /x /c:"0.0.0.0 spynet2.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 spynet2.microsoft.com
findstr /i /l /x /c:"0.0.0.0 spynetalt.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 spynetalt.microsoft.com
findstr /i /l /x /c:"0.0.0.0 a.ads1.msn.com" hosts >nul || >>hosts echo 0.0.0.0 a.ads1.msn.com
findstr /i /l /x /c:"0.0.0.0 a.ads2.msads.net" hosts >nul || >>hosts echo 0.0.0.0 a.ads2.msads.net
findstr /i /l /x /c:"0.0.0.0 a.ads2.msn.com" hosts >nul || >>hosts echo 0.0.0.0 a.ads2.msn.com
findstr /i /l /x /c:"0.0.0.0 a.rad.msn.com" hosts >nul || >>hosts echo 0.0.0.0 a.rad.msn.com
findstr /i /l /x /c:"0.0.0.0 a-0001.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0001.a-msedge.net
findstr /i /l /x /c:"0.0.0.0 a-0002.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0002.a-msedge.net
findstr /i /l /x /c:"0.0.0.0 a-0003.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0003.a-msedge.net
findstr /i /l /x /c:"0.0.0.0 a-0004.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0004.a-msedge.net
findstr /i /l /x /c:"0.0.0.0 a-0005.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0005.a-msedge.net
findstr /i /l /x /c:"0.0.0.0 a-0006.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0006.a-msedge.net
findstr /i /l /x /c:"0.0.0.0 a-0007.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0007.a-msedge.net
findstr /i /l /x /c:"0.0.0.0 a-0008.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0008.a-msedge.net
findstr /i /l /x /c:"0.0.0.0 a-0009.a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-0009.a-msedge.net
findstr /i /l /x /c:"0.0.0.0 ac3.msn.com" hosts >nul || >>hosts echo 0.0.0.0 ac3.msn.com
findstr /i /l /x /c:"0.0.0.0 ad.doubleclick.net" hosts >nul || >>hosts echo 0.0.0.0 ad.doubleclick.net
findstr /i /l /x /c:"0.0.0.0 adnexus.net" hosts >nul || >>hosts echo 0.0.0.0 adnexus.net
findstr /i /l /x /c:"0.0.0.0 adnxs.com" hosts >nul || >>hosts echo 0.0.0.0 adnxs.com
findstr /i /l /x /c:"0.0.0.0 ads.msn.com" hosts >nul || >>hosts echo 0.0.0.0 ads.msn.com
findstr /i /l /x /c:"0.0.0.0 ads1.msads.net" hosts >nul || >>hosts echo 0.0.0.0 ads1.msads.net
findstr /i /l /x /c:"0.0.0.0 ads1.msn.com" hosts >nul || >>hosts echo 0.0.0.0 ads1.msn.com
findstr /i /l /x /c:"0.0.0.0 aidps.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 aidps.atdmt.com
findstr /i /l /x /c:"0.0.0.0 aka-cdn-ns.adtech.de" hosts >nul || >>hosts echo 0.0.0.0 aka-cdn-ns.adtech.de
findstr /i /l /x /c:"0.0.0.0 a-msedge.net" hosts >nul || >>hosts echo 0.0.0.0 a-msedge.net
findstr /i /l /x /c:"0.0.0.0 apps.skype.com" hosts >nul || >>hosts echo 0.0.0.0 apps.skype.com
findstr /i /l /x /c:"0.0.0.0 az361816.vo.msecnd.net" hosts >nul || >>hosts echo 0.0.0.0 az361816.vo.msecnd.net
findstr /i /l /x /c:"0.0.0.0 az512334.vo.msecnd.net" hosts >nul || >>hosts echo 0.0.0.0 az512334.vo.msecnd.net
findstr /i /l /x /c:"0.0.0.0 b.ads1.msn.com" hosts >nul || >>hosts echo 0.0.0.0 b.ads1.msn.com
findstr /i /l /x /c:"0.0.0.0 b.ads2.msads.net" hosts >nul || >>hosts echo 0.0.0.0 b.ads2.msads.net
findstr /i /l /x /c:"0.0.0.0 b.rad.msn.com" hosts >nul || >>hosts echo 0.0.0.0 b.rad.msn.com
findstr /i /l /x /c:"0.0.0.0 bs.serving-sys.com" hosts >nul || >>hosts echo 0.0.0.0 bs.serving-sys.com
findstr /i /l /x /c:"0.0.0.0 c.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 c.atdmt.com
findstr /i /l /x /c:"0.0.0.0 c.msn.com" hosts >nul || >>hosts echo 0.0.0.0 c.msn.com
findstr /i /l /x /c:"0.0.0.0 cdn.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 cdn.atdmt.com
findstr /i /l /x /c:"0.0.0.0 cds26.ams9.msecn.net" hosts >nul || >>hosts echo 0.0.0.0 cds26.ams9.msecn.net
findstr /i /l /x /c:"0.0.0.0 compatexchange.cloudapp.net" hosts >nul || >>hosts echo 0.0.0.0 compatexchange.cloudapp.net
findstr /i /l /x /c:"0.0.0.0 corpext.msitadfs.glbdns2.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 corpext.msitadfs.glbdns2.microsoft.com
findstr /i /l /x /c:"0.0.0.0 cs1.wpc.v0cdn.net" hosts >nul || >>hosts echo 0.0.0.0 cs1.wpc.v0cdn.net
findstr /i /l /x /c:"0.0.0.0 db3aqu.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 db3aqu.atdmt.com
findstr /i /l /x /c:"0.0.0.0 ec.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 ec.atdmt.com
findstr /i /l /x /c:"0.0.0.0 fe2.update.microsoft.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 fe2.update.microsoft.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 feedback.microsoft-hohm.com" hosts >nul || >>hosts echo 0.0.0.0 feedback.microsoft-hohm.com
findstr /i /l /x /c:"0.0.0.0 flex.msn.com" hosts >nul || >>hosts echo 0.0.0.0 flex.msn.com
findstr /i /l /x /c:"0.0.0.0 g.msn.com" hosts >nul || >>hosts echo 0.0.0.0 g.msn.com
findstr /i /l /x /c:"0.0.0.0 h1.msn.com" hosts >nul || >>hosts echo 0.0.0.0 h1.msn.com
findstr /i /l /x /c:"0.0.0.0 lb1.www.ms.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 lb1.www.ms.akadns.net
findstr /i /l /x /c:"0.0.0.0 live.rads.msn.com" hosts >nul || >>hosts echo 0.0.0.0 live.rads.msn.com
findstr /i /l /x /c:"0.0.0.0 m.adnxs.com" hosts >nul || >>hosts echo 0.0.0.0 m.adnxs.com
findstr /i /l /x /c:"0.0.0.0 m.hotmail.com" hosts >nul || >>hosts echo 0.0.0.0 m.hotmail.com
findstr /i /l /x /c:"0.0.0.0 msedge.net" hosts >nul || >>hosts echo 0.0.0.0 msedge.net
findstr /i /l /x /c:"0.0.0.0 msftncsi.com" hosts >nul || >>hosts echo 0.0.0.0 msftncsi.com
findstr /i /l /x /c:"0.0.0.0 msnbot-65-55-108-23.search.msn.com" hosts >nul || >>hosts echo 0.0.0.0 msnbot-65-55-108-23.search.msn.com
findstr /i /l /x /c:"0.0.0.0 msntest.serving-sys.com" hosts >nul || >>hosts echo 0.0.0.0 msntest.serving-sys.com
findstr /i /l /x /c:"0.0.0.0 pre.footprintpredict.com" hosts >nul || >>hosts echo 0.0.0.0 pre.footprintpredict.com
findstr /i /l /x /c:"0.0.0.0 preview.msn.com" hosts >nul || >>hosts echo 0.0.0.0 preview.msn.com
findstr /i /l /x /c:"0.0.0.0 pricelist.skype.com" hosts >nul || >>hosts echo 0.0.0.0 pricelist.skype.com
findstr /i /l /x /c:"0.0.0.0 rad.live.com" hosts >nul || >>hosts echo 0.0.0.0 rad.live.com
findstr /i /l /x /c:"0.0.0.0 rad.msn.com" hosts >nul || >>hosts echo 0.0.0.0 rad.msn.com
findstr /i /l /x /c:"0.0.0.0 s.gateway.messenger.live.com" hosts >nul || >>hosts echo 0.0.0.0 s.gateway.messenger.live.com
findstr /i /l /x /c:"0.0.0.0 s0.2mdn.net" hosts >nul || >>hosts echo 0.0.0.0 s0.2mdn.net
findstr /i /l /x /c:"0.0.0.0 schemas.microsoft.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 schemas.microsoft.akadns.net
findstr /i /l /x /c:"0.0.0.0 secure.adnxs.com" hosts >nul || >>hosts echo 0.0.0.0 secure.adnxs.com
findstr /i /l /x /c:"0.0.0.0 secure.flashtalking.com" hosts >nul || >>hosts echo 0.0.0.0 secure.flashtalking.com
findstr /i /l /x /c:"0.0.0.0 sls.update.microsoft.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 sls.update.microsoft.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 static.2mdn.net" hosts >nul || >>hosts echo 0.0.0.0 static.2mdn.net
findstr /i /l /x /c:"0.0.0.0 statsfe1.ws.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 statsfe1.ws.microsoft.com
findstr /i /l /x /c:"0.0.0.0 statsfe2.update.microsoft.com.akadns.net" hosts >nul || >>hosts echo 0.0.0.0 statsfe2.update.microsoft.com.akadns.net
findstr /i /l /x /c:"0.0.0.0 statsfe2.ws.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 statsfe2.ws.microsoft.com
findstr /i /l /x /c:"0.0.0.0 survey.watson.microsoft.com" hosts >nul || >>hosts echo 0.0.0.0 survey.watson.microsoft.com
findstr /i /l /x /c:"0.0.0.0 view.atdmt.com" hosts >nul || >>hosts echo 0.0.0.0 view.atdmt.com
findstr /i /l /x /c:"0.0.0.0 www.msftncsi.com" hosts >nul || >>hosts echo 0.0.0.0 www.msftncsi.com
findstr /i /l /x /c:"0.0.0.0 app.adjust.com" hosts >nul || >>hosts echo 0.0.0.0 app.adjust.com
findstr /i /l /x /c:"0.0.0.0 app.adjust.io" hosts >nul || >>hosts echo 0.0.0.0 app.adjust.io
findstr /i /l /b /c:"0.0.0.0 app-sj01.marketo.com" hosts >nul || >>hosts echo 0.0.0.0 app-sj01.marketo.com‍
findstr /i /l /x /c:"0.0.0.0 t.appsflyer.com" hosts >nul || >>hosts echo 0.0.0.0 t.appsflyer.com
findstr /i /l /x /c:"0.0.0.0 api.avo.app" hosts >nul || >>hosts echo 0.0.0.0 api.avo.app
findstr /i /l /x /c:"0.0.0.0 ads.avocet.io" hosts >nul || >>hosts echo 0.0.0.0 ads.avocet.io
findstr /i /l /x /c:"0.0.0.0 sdk.iad-06.braze.com" hosts >nul || >>hosts echo 0.0.0.0 sdk.iad-06.braze.com
findstr /i /l /x /c:"0.0.0.0 analytics.rollout.io" hosts >nul || >>hosts echo 0.0.0.0 analytics.rollout.io
findstr /i /l /x /c:"0.0.0.0 settings.crashlytics.com" hosts >nul || >>hosts echo 0.0.0.0 settings.crashlytics.com
findstr /i /l /x /c:"0.0.0.0 e.crashlytics.com" hosts >nul || >>hosts echo 0.0.0.0 e.crashlytics.com
findstr /i /l /x /c:"0.0.0.0 firebase-settings.crashlytics.com" hosts >nul || >>hosts echo 0.0.0.0 firebase-settings.crashlytics.com
findstr /i /l /x /c:"0.0.0.0 browser-intake-datadoghq.com" hosts >nul || >>hosts echo 0.0.0.0 browser-intake-datadoghq.com
findstr /i /l /x /c:"0.0.0.0 a.fiksu.com" hosts >nul || >>hosts echo 0.0.0.0 a.fiksu.com
findstr /i /l /x /c:"0.0.0.0 sdk.fiksu.com" hosts >nul || >>hosts echo 0.0.0.0 sdk.fiksu.com
findstr /i /l /x /c:"0.0.0.0 api.gameanalytics.com" hosts >nul || >>hosts echo 0.0.0.0 api.gameanalytics.com
findstr /i /l /x /c:"0.0.0.0 ssl.google-analytics.com" hosts >nul || >>hosts echo 0.0.0.0 ssl.google-analytics.com
findstr /i /l /x /c:"0.0.0.0 ssl-google-analytics.l.google.com" hosts >nul || >>hosts echo 0.0.0.0 ssl-google-analytics.l.google.com
findstr /i /l /x /c:"0.0.0.0 gate.hockeyapp.net" hosts >nul || >>hosts echo 0.0.0.0 gate.hockeyapp.net
findstr /i /l /x /c:"0.0.0.0 static.hotjar.com" hosts >nul || >>hosts echo 0.0.0.0 static.hotjar.com
findstr /i /l /x /c:"0.0.0.0 telemetry.servers.getgo.com" hosts >nul || >>hosts echo 0.0.0.0 telemetry.servers.getgo.com
findstr /i /l /x /c:"0.0.0.0 api.mixpanel.com" hosts >nul || >>hosts echo 0.0.0.0 api.mixpanel.com
findstr /i /l /x /c:"0.0.0.0 decide.mixpanel.com" hosts >nul || >>hosts echo 0.0.0.0 decide.mixpanel.com
findstr /i /l /x /c:"0.0.0.0 ads.mopub.com" hosts >nul || >>hosts echo 0.0.0.0 ads.mopub.com
findstr /i /l /x /c:"0.0.0.0 h.online-metrix.net" hosts >nul || >>hosts echo 0.0.0.0 h.online-metrix.net
findstr /i /l /x /c:"0.0.0.0 analytics.paddle.com" hosts >nul || >>hosts echo 0.0.0.0 analytics.paddle.com
findstr /i /l /x /c:"0.0.0.0 api.pushwoosh.com" hosts >nul || >>hosts echo 0.0.0.0 api.pushwoosh.com
findstr /i /l /x /c:"0.0.0.0 26BC2-66AE2.api.pushwoosh.com" hosts >nul || (>>hosts echo 0.0.0.0 26BC2-66AE2.api.pushwoosh.com& >>hosts echo.)
findstr /i /l /x /c:"0.0.0.0 837ac-53586.api.pushwoosh.com" hosts >nul || >>hosts echo 0.0.0.0 837ac-53586.api.pushwoosh.com
findstr /i /l /x /c:"0.0.0.0 cp.pushwoosh.com" hosts >nul || >>hosts echo 0.0.0.0 cp.pushwoosh.com
findstr /i /l /x /c:"0.0.0.0 media24.pushwoosh.com" hosts >nul || (>>hosts echo 0.0.0.0 media24.pushwoosh.com& >>hosts echo.)
findstr /i /l /x /c:"0.0.0.0 treasuredata.com" hosts >nul || >>hosts echo 0.0.0.0 treasuredata.com
findstr /i /l /x /c:"0.0.0.0 in.treasuredata.com" hosts >nul || >>hosts echo 0.0.0.0 in.treasuredata.com
findstr /i /l /x /c:"0.0.0.0 redshell.io" hosts >nul || >>hosts echo 0.0.0.0 redshell.io
findstr /i /l /x /c:"0.0.0.0 api.redshell.io" hosts >nul || >>hosts echo 0.0.0.0 api.redshell.io
findstr /i /l /x /c:"0.0.0.0 sentry.io" hosts >nul || >>hosts echo 0.0.0.0 sentry.io
findstr /i /l /x /c:"0.0.0.0 capture.trackjs.com" hosts >nul || >>hosts echo 0.0.0.0 capture.trackjs.com
findstr /i /l /x /c:"0.0.0.0 usage.trackjs.com" hosts >nul || >>hosts echo 0.0.0.0 usage.trackjs.com
findstr /i /l /x /c:"0.0.0.0 cdn.segment.com" hosts >nul || >>hosts echo 0.0.0.0 cdn.segment.com
findstr /i /l /x /c:"0.0.0.0 api.segment.io" hosts >nul || >>hosts echo 0.0.0.0 api.segment.io
findstr /i /l /x /c:"0.0.0.0 mobile-service.segment.com" hosts >nul || >>hosts echo 0.0.0.0 mobile-service.segment.com
findstr /i /l /x /c:"0.0.0.0 v7event.stats.avcdn.net" hosts >nul || >>hosts echo 0.0.0.0 v7event.stats.avcdn.net
findstr /i /l /x /c:"0.0.0.0 v7.stats.avcdn.net" hosts >nul || >>hosts echo 0.0.0.0 v7.stats.avcdn.net
findstr /i /l /x /c:"0.0.0.0 analytics.ff.avast.com" hosts >nul || >>hosts echo 0.0.0.0 analytics.ff.avast.com
findstr /i /l /x /c:"0.0.0.0 analytics.ns1.ff.avast.com" hosts >nul || >>hosts echo 0.0.0.0 analytics.ns1.ff.avast.com
findstr /i /l /x /c:"0.0.0.0 flow.lavasoft.com" hosts >nul || >>hosts echo 0.0.0.0 flow.lavasoft.com
findstr /i /l /x /c:"0.0.0.0 telemetry.malwarebytes.com" hosts >nul || >>hosts echo 0.0.0.0 telemetry.malwarebytes.com
findstr /i /l /x /c:"0.0.0.0 ws.mcafee.com" hosts >nul || >>hosts echo 0.0.0.0 ws.mcafee.com
findstr /i /l /x /c:"0.0.0.0 analytics.ccs.mcafee.com" hosts >nul || >>hosts echo 0.0.0.0 analytics.ccs.mcafee.com
findstr /i /l /x /c:"0.0.0.0 analyticsdcs.ccs.mcafee.com" hosts >nul || >>hosts echo 0.0.0.0 analyticsdcs.ccs.mcafee.com
findstr /i /l /x /c:"0.0.0.0 carcharodon.trendmicro.com" hosts >nul || >>hosts echo 0.0.0.0 carcharodon.trendmicro.com
findstr /i /l /x /c:"0.0.0.0 incoming.telemetry.mozilla.org" hosts >nul || >>hosts echo 0.0.0.0 incoming.telemetry.mozilla.org
findstr /i /l /x /c:"0.0.0.0 contile.services.mozilla.com" hosts >nul || >>hosts echo 0.0.0.0 contile.services.mozilla.com
findstr /i /l /x /c:"0.0.0.0 sitecheck.opera.com" hosts >nul || >>hosts echo 0.0.0.0 sitecheck.opera.com
findstr /i /l /x /c:"0.0.0.0 dc.services.visualstudio.com" hosts >nul || >>hosts echo 0.0.0.0 dc.services.visualstudio.com
findstr /i /l /x /c:"0.0.0.0 telemetry.battle.net" hosts >nul || >>hosts echo 0.0.0.0 telemetry.battle.net
findstr /i /l /x /c:"0.0.0.0 metrics.ol.epicgames.com" hosts >nul || >>hosts echo 0.0.0.0 metrics.ol.epicgames.com
findstr /i /l /x /c:"0.0.0.0 datarouter.ol.epicgames.com" hosts >nul || >>hosts echo 0.0.0.0 datarouter.ol.epicgames.com
findstr /i /l /x /c:"0.0.0.0 datarouter-weighted.ol.epicgames.com" hosts >nul || >>hosts echo 0.0.0.0 datarouter-weighted.ol.epicgames.com
findstr /i /l /x /c:"0.0.0.0 insights-collector.gog.com" hosts >nul || >>hosts echo 0.0.0.0 insights-collector.gog.com
findstr /i /l /x /c:"0.0.0.0 prod-telemetry.paradox-interactive.com" hosts >nul || >>hosts echo 0.0.0.0 prod-telemetry.paradox-interactive.com
findstr /i /l /x /c:"0.0.0.0 analytic-client.chickgoddess.com" hosts >nul || >>hosts echo 0.0.0.0 analytic-client.chickgoddess.com
popd
ipconfig /flushdns

>"%TEMP%\rohan.cfg" echo.
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.getAddons.cache.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.archive.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.rejected", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.unified", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.unifiedIsOptIn", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.hybridContent.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.bhrPing.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.firstShutdownPing.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.newProfilePing.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.updatePing.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.debugSlowSql", false);
>>"%TEMP%\rohan.cfg" echo lockPref("datareporting.policy.dataSubmissionEnabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("datareporting.healthreport.service.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("datareporting.healthreport.uploadEnabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("services.sync.telemetry.maxPayloadCount", 0);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.prompted", 2);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.server", "");
>>"%TEMP%\rohan.cfg" echo lockPref("beacon.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.getAddons.cache.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.coverage.opt-out", true);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.coverage.opt-out", true);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.coverage.endpoint.base", "");
>>"%TEMP%\rohan.cfg" echo lockPref("startup.homepage_welcome_url", "");
>>"%TEMP%\rohan.cfg" echo lockPref("startup.homepage_welcome_url.additional", "");
>>"%TEMP%\rohan.cfg" echo lockPref("startup.homepage_override_url", "");
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.shutdownPingSender.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("toolkit.telemetry.shutdownPingSender.enabledFirstSession", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.ping-centre.telemetry", false);
>>"%TEMP%\rohan.cfg" echo lockPref("network.connectivity-service.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features", false);
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.htmlaboutaddons.recommendations.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.ui.lastCategory", "addons://list/extension");
>>"%TEMP%\rohan.cfg" echo lockPref("extensions.blocklist.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.region.update.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.region.network.url", "");
>>"%TEMP%\rohan.cfg" echo lockPref("security.family_safety.mode", 0);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.phishing.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.malware.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.blockedURIs.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_dangerous", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_dangerous_host", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_potentially_unwanted", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.block_uncommon", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.downloads.remote.url", "");
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.google4.gethashURL", "");
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.google4.updateURL", "");
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.mozilla.gethashURL", "");
>>"%TEMP%\rohan.cfg" echo lockPref("browser.safebrowsing.provider.mozilla.updateURL", "");
>>"%TEMP%\rohan.cfg" echo lockPref("browser.search.serpEventTelemetryCategorization.enabled", false);
>>"%TEMP%\rohan.cfg" echo lockPref("network.http.speculative-parallel-limit", 0);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.newtabpage.activity-stream.showSponsored", false);
>>"%TEMP%\rohan.cfg" echo lockPref("services.sync.prefs.sync.browser.newtabpage.activity-stream.showSponsoredTopSites", false);
>>"%TEMP%\rohan.cfg" echo lockPref("services.sync.prefs.sync.browser.newtabpage.activity-stream.showSponsored", false);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.pagethumbnails.capturing_disabled", true);
>>"%TEMP%\rohan.cfg" echo lockPref("browser.startup.homepage_override.mstone", "ignore");
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.enable-debug-renderer-info", false);
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.disable-extensions", true);
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.min_capability_mode", true);
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.disable-fail-if-major-performance-caveat", true);
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.disabled", true);
>>"%TEMP%\rohan.cfg" echo lockPref("webgl.enable-webgl2", false);
>"%TEMP%\rohan-autoconfig.js" echo pref("general.config.filename", "rohan.cfg");
>>"%TEMP%\rohan-autoconfig.js" echo pref("general.config.obscure_value", 0);
for %%D in ("%ProgramFiles%\Mozilla Firefox" "%ProgramFiles(x86)%\Mozilla Firefox") do if exist "%%~D\firefox.exe" copy /y "%TEMP%\rohan.cfg" "%%~D\rohan.cfg"
for %%D in ("%ProgramFiles%\Mozilla Firefox" "%ProgramFiles(x86)%\Mozilla Firefox") do if exist "%%~D\firefox.exe" copy /y "%TEMP%\rohan-autoconfig.js" "%%~D\defaults\pref\autoconfig.js"
del "%TEMP%\rohan.cfg" "%TEMP%\rohan-autoconfig.js"

if exist "%APPDATA%\VMWare\preferences.ini" findstr /v /i /l /b /c:"pref.dataCollectionEnabled" "%APPDATA%\VMWare\preferences.ini" >"%TEMP%\rohan-keyvalue.ini"
if exist "%TEMP%\rohan-keyvalue.ini" move /y "%TEMP%\rohan-keyvalue.ini" "%APPDATA%\VMWare\preferences.ini"
if exist "%APPDATA%\VMWare\preferences.ini" >>"%APPDATA%\VMWare\preferences.ini" echo pref.dataCollectionEnabled = "FALSE"

>"%TEMP%\rohan-firefox.ps1" echo $p = Join-Path $env:LOCALAPPDATA 'firefox.reg'
>>"%TEMP%\rohan-firefox.ps1" echo $j = $null; if (Test-Path -LiteralPath $p) { try { $j = ConvertFrom-Json -InputObject ([IO.File]::ReadAllText($p)) } catch { } }
>>"%TEMP%\rohan-firefox.ps1" echo if (-not $j) { $j = New-Object PSObject }
>>"%TEMP%\rohan-firefox.ps1" echo function S($o, [string[]]$k, $v) { $n = $k[0]; if ($k.Count -eq 1) { Add-Member -InputObject $o -Force -NotePropertyName $n -NotePropertyValue $v; return }
>>"%TEMP%\rohan-firefox.ps1" echo if (-not ($o.$n -is [PSCustomObject])) { Add-Member -InputObject $o -Force -NotePropertyName $n -NotePropertyValue (New-Object PSObject) }
>>"%TEMP%\rohan-firefox.ps1" echo S $o.$n @($k[1..($k.Count - 1)]) $v }
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'DontCheckDefaultBrowser') $true
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'GenerativeAI', 'Enabled') $false
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'FirefoxHome', 'SponsoredStories') $false
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'FirefoxHome', 'SponsoredTopSites') $false
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'FirefoxHome', 'Stories') $false
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'DisableTelemetry') $true
>>"%TEMP%\rohan-firefox.ps1" echo S $j @('policies', 'DisableFirefoxStudies') $true
>>"%TEMP%\rohan-firefox.ps1" echo [IO.File]::WriteAllText($p, (ConvertTo-Json -InputObject $j -Depth 20))
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\rohan-firefox.ps1"
del "%TEMP%\rohan-firefox.ps1"

>"%TEMP%\rohan-vivaldi.ps1" echo $p = Join-Path $env:LOCALAPPDATA 'Vivaldi\User Data\Default\Preferences'
>>"%TEMP%\rohan-vivaldi.ps1" echo $k = [char]34 + 'enable_do_not_track' + [char]34 + ':'
>>"%TEMP%\rohan-vivaldi.ps1" echo if (Test-Path -LiteralPath $p) { $t = [IO.File]::ReadAllText($p) } else { $t = '' }
>>"%TEMP%\rohan-vivaldi.ps1" echo if ($t.Contains($k)) { $t = $t.Replace($k + 'false', $k + 'true') } elseif ($t.StartsWith('{') -and $t.Length -gt 2) { $t = '{' + $k + 'true,' + $t.Substring(1) }
>>"%TEMP%\rohan-vivaldi.ps1" echo if ($t) { [IO.File]::WriteAllText($p, $t) }
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\rohan-vivaldi.ps1"
del "%TEMP%\rohan-vivaldi.ps1"
>"%TEMP%\rohan-vivaldi.ps1" echo $p = Join-Path $env:LOCALAPPDATA 'Vivaldi\User Data\Default\Preferences'
>>"%TEMP%\rohan-vivaldi.ps1" echo $k = [char]34 + 'enable_do_not_track' + [char]34 + ':'
>>"%TEMP%\rohan-vivaldi.ps1" echo if (Test-Path -LiteralPath $p) { $t = [IO.File]::ReadAllText($p) } else { $t = '' }
>>"%TEMP%\rohan-vivaldi.ps1" echo if ($t.Contains($k)) { $t = $t.Replace($k + 'false', $k + 'true') } elseif ($t.StartsWith('{') -and $t.Length -gt 2) { $t = '{' + $k + 'true,' + $t.Substring(1) }
>>"%TEMP%\rohan-vivaldi.ps1" echo if ($t) { [IO.File]::WriteAllText($p, $t) }
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\rohan-vivaldi.ps1"
del "%TEMP%\rohan-vivaldi.ps1"
