chcp 65001 >nul
# Every command below would overrule a value the Tier 2 script sets or is marked INSANITY, so this file stops here until each one is settled by hand
exit /b 1

# Setup Windows Explorer View
reg delete "HKEY_CLASSES_ROOT\CABFolder\CLSID" /f
# INSANITY : removes the ZIP and CAB folder support built into Windows, so compressed files no longer open in File Explorer
# Setup Windows Explorer View
reg delete "HKEY_CLASSES_ROOT\CompressedFolder\CLSID" /f
# INSANITY : removes the ZIP and CAB folder support built into Windows, so compressed files no longer open in File Explorer
# Setup Windows Explorer View
reg delete "HKEY_CLASSES_ROOT\SystemFileAssociations\.cab\CLSID" /f
# INSANITY : removes the ZIP and CAB folder support built into Windows, so compressed files no longer open in File Explorer
# Setup Windows Explorer View
reg delete "HKEY_CLASSES_ROOT\SystemFileAssociations\.zip\CLSID" /f
# INSANITY : removes the ZIP and CAB folder support built into Windows, so compressed files no longer open in File Explorer
# Override for default input method: use language list (default value)
reg delete "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "InputMethodOverride" /f
# Enable help lookup via F1 (default value)
reg delete "HKEY_CURRENT_USER\Software\Classes\Typelib\{8cec5860-07a1-11d9-b15e-000d56bfe6ee}" /f
# EnableF1HelpKey
reg delete "HKEY_CURRENT_USER\Software\Classes\TypeLib\{8cec5860-07a1-11d9-b15e-000d56bfe6ee}\1.0\0" /f
# Turn off the advertising ID
reg delete "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /f
# Reset the advertising ID
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Id" /f
# Remove the CloudStore key from the registry
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" /f
# View the Control Panel icons by category (default value); View the Control Panel icons by large icons; View the Control Panel icons by small icons
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "ForceClassicControlPanel" /f
# Turn off Storage Sense
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /f
# Hide Recommended section on Start; Show Recommended section on Start (default value)
reg delete "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "HideRecommendedSection" /f
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Microsoft.WaaSMedic" /f
# INSANITY : deletes the registration of the Windows Update repair service, so Windows Update cannot mend itself
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\Microsoft.WaaSMedic.1" /f
# INSANITY : deletes the registration of the Windows Update repair service, so Windows Update cannot mend itself
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\wscAPI.WSCDefaultProduct" /f
# INSANITY : deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\wscAPI.WSCProductList" /f
# INSANITY : deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all
# Disable "Windows Security" status reporting integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Classes\wscAPI.WSCProductList.1" /f
# INSANITY : deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\ClientTelemetry" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\TelemetryController" /f
# Clearing network profiles
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\NetworkList\Profiles" /f
# INSANITY : deletes every saved network, so known networks fall back to Public and their firewall and sharing settings stop applying
# Clearing managed network profiles
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\NetworkList\Signatures\Managed" /f
# INSANITY : deletes every saved network, so known networks fall back to Public and their firewall and sharing settings stop applying
# Clearing unmanaged network profiles
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\NetworkList\Signatures\Unmanaged" /f
# INSANITY : deletes every saved network, so known networks fall back to Public and their firewall and sharing settings stop applying
# Settings ^> Privacy ^> General ^> Let apps use advertising ID... =^> Off; Settings ^> Privacy ^> General ^> Let apps use my advertising ID... =^> Off
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /f
# Remove CameraRollLibrary
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\{2B20DF75-1EDA-4039-8097-38798227D5B7}" /f
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /f
# INSANITY : deletes every program set to start with Windows, such as the POS software, payment device tools and remote support agents
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnceEx" /f
# INSANITY : deletes every program set to start with Windows, such as the POS software, payment device tools and remote support agents
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunServices" /f
# INSANITY : deletes every program set to start with Windows, such as the POS software, payment device tools and remote support agents
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunServicesOnce" /f
# INSANITY : deletes every program set to start with Windows, such as the POS software, payment device tools and remote support agents
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.SecurityCenter.SecurityAppBroker" /f
# INSANITY : deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.SecurityCenter.WscBrokerManager" /f
# INSANITY : deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.SecurityCenter.WscCloudBackupProvider" /f
# INSANITY : deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.SecurityCenter.WscDataProtection" /f
# INSANITY : deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\ActivatableClassId\Windows.UI.Shell.SecurityAppManager" /f
# INSANITY : deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all
# Disable Windows Security service integrations
reg delete "HKEY_LOCAL_MACHINE\Software\Microsoft\WindowsRuntime\Server\wscsvc" /f
# INSANITY : stops the Windows Security service from ever starting, so the POS can no longer report its own security state
# REMOVED / DEPRECATED
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "TravelAssistanceEnabled" /f
# Post actions
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /f
# Use Category View for All Apps on Start (default value); Use Grid View for All Apps on Start; Use List View for All Apps on Start
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideCategoryView" /f
# Some Settings Are Managed Fix; Some Settings are Managed Fix
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoChangingLockScreen" /f
# Do not get updates for other apps and services together with Windows updates (default value); Get updates for other apps and services together with Windows updates
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AllowMUUpdateService" /f
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Run" /f
# INSANITY : deletes every program set to start with Windows, such as the POS software, payment device tools and remote support agents
# Clean autostart registry
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\RunOnce" /f
# INSANITY : deletes every program set to start with Windows, such as the POS software, payment device tools and remote support agents
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DefenderApiLogger" /f
# Disabling Services, Drivers and Integration Content for Removed Apps.
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\AutoLogger\DefenderAuditLogger" /f
# Disabling Windows Update...
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\UsoSvc" /f
# INSANITY : deletes a Windows Update service outright, so updates stop for good and cannot be turned back on
# Clearing app compat cache
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\AppCompatCache" /f
# INSANITY : wipes a record of what ran on or was plugged into the POS, which an investigation after an incident relies on
# Clearing USB flags
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\usbflags" /f
# INSANITY : wipes a record of what ran on or was plugged into the POS, which an investigation after an incident relies on
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\AutoLogger-Diagtrack-Listener" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\Diagtrack-Listener" /f
# Registry
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\AutoLogger\SQMLogger" /f
# Clearing USB history
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USBSTOR" /f
# INSANITY : wipes a record of what ran on or was plugged into the POS, which an investigation after an incident relies on
# Delete the Microsoft Diagnostics Hub Standard Collector Service
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /f
# Delete telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagsvc" /f
# Delete the DiagTrack telemetry service
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /f
# Delete the dmwappushservice telemetry service
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /f
# Delete the location and Maps services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc" /f
# Delete the location and Maps services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /f
# Delete telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PcaSvc" /f
# Turn off the Microsoft Store and delete its Push To Install service
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\PushToInstall" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteRegistry" /f
# Delete telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RetailDemo" /f
# Remove Windows Defender and the Windows Security app
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /f
# Delete the Windows Defender Advanced Threat Protection service (Sense)
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SessionEnv" /f
# Disable Windows Defender antivirus
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SgrmAgent" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SysMain" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TermService" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TrkWks" /f
# Remove telemetry and other unneeded services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UmRdpService" /f
# Delete the Windows Error Reporting services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wercplsupport" /f
# Delete the Windows Error Reporting services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc" /f
# Delete services
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WMPNetworkSvc" /f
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

# ShowShareMenu
reg add "HKEY_CLASSES_ROOT\*\shellex\ContextMenuHandlers\ModernSharing" /ve /t REG_SZ /d "{e2bf9676-5f8f-435c-97eb-11607a5bedf7}" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\*\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\Directory\Background\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\Directory\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# ShowGiveAccessToMenu
reg add "HKEY_CLASSES_ROOT\Drive\shellex\ContextMenuHandlers\Sharing" /ve /t REG_SZ /d "{f81e9010-6ea4-11ce-a7ff-00aa003ca9f6}" /f
# ShowIncludeInLibraryMenu
reg add "HKEY_CLASSES_ROOT\Folder\ShellEx\ContextMenuHandlers\Library Location" /ve /t REG_SZ /d "{3dad6c5d-2167-4cae-9914-f99e41c12cfa}" /f
# Adding privacy settings in registry...
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\"" /f
# Restore "Windows Photo Viewer"
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\command" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\rundll32.exe \"%%ProgramFiles%%\Windows Photo Viewer\PhotoViewer.dll\", ImageView_Fullscreen %%1" /f
# Restore Windows Photo Viewer
reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\image\shell\Image Preview\DropTarget" /v "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /t REG_SZ /d "" /f
# Num Lock on Startup
reg add "HKEY_CURRENT_USER\Control Panel\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d "2" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "Search Page" /t REG_SZ /d "http://www.google.com" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Internet Explorer\Main" /v "Start Page" /t REG_SZ /d "https://start.duckduckgo.com" /f
# Configure privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Internet Explorer\Main" /v "Start Page Redirect Cache" /t REG_SZ /d "http://www.google.com" /f
# Microsoft Outlook New Version
reg add "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Outlook\Options\General" /v "HideNewOutlookToggle" /t REG_DWORD /d "0" /f
# Turn off Microsoft Office telemetry
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\office\Common\ClientTelemetry" /v "DisableTelemetry" /t REG_DWORD /d "1" /f
# Disable OneDrive Network Traffic Pre User SignIn
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\OneDrive" /v "PreventNetworkTrafficPreUserSignIn" /t REG_DWORD /d "1" /f
# Enable SmartScreen warning dismissal for Store apps
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Stop Windows apps from running in the background
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
# Stop Windows apps from accessing the calendar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing contacts
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the Documents library
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to human interface devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanInterfaceDevice" /v "Value" /t REG_SZ /d "Deny" /f
# INSANITY : stops apps from reaching serial ports and HID devices, which can cut a POS app off from its payment terminal, scanner, printer or cash drawer
# Disable app access to music libraries
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to serial ports
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\serialCommunication" /v "Value" /t REG_SZ /d "Deny" /f
# INSANITY : stops apps from reaching serial ports and HID devices, which can cut a POS app off from its payment terminal, scanner, printer or cash drawer
# Disable app access to USB devices
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\usb" /v "Value" /t REG_SZ /d "Deny" /f
# INSANITY : stops apps from reaching USB devices, which can cut a POS app off from its scanner or printer
# Stop Windows apps from accessing account information
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the Videos library
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows apps from accessing the camera
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore" /v "Version" /t REG_DWORD /d "3" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.bluelightreduction.bluelightreductionstate\Current" /v "Data" /t REG_BINARY /d "02000000eebb9cc5dafdd301000000004342010000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.bluelightreduction.settings\Current" /v "Data" /t REG_BINARY /d "02000000028590f2339cd3010000000043420100ca140e1500ca1e0e0700ca3200ca3c0000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.calling.callfavorites\Current" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.calling.callhistory\Current" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.curatedtilecollection.rootcollection\Current" /v "Data" /t REG_BINARY /d "020000004e1369f3339cd30100000000434201000b0a02120e530074006100720074002e00540069006c0065004700720069006400001211530074006100720074002e00530075006700670065007300740069006f006e0073000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.messaging.settings\Current" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.notifications.quiethourssettings\Current" /v "Data" /t REG_BINARY /d "0200000016f9d75d3e9cd3010000000043420100c20a01d214284d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e0055006e00720065007300740072006900630074006500640000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.placeholdertilecollection\Current" /v "Data" /t REG_BINARY /d "02000000d6b219d13a9cd30100000000434201000d120a073050007e00410032003700380041004200300044002e004400690073006e00650079004d0061006700690063004b0069006e00670064006f006d0073005f0068003600610064006b0079003700670062006600360033006d002100410070007000123050007e00410032003700380041004200300044002e004400690073006e00650079004d0061006700690063004b0069006e00670064006f006d0073005f0068003600610064006b0079003700670062006600360033006d002100410070007000d20a154400690073006e006500790020004d00610067006900630020004b0069006e00670064006f006d007300d214072300310030003000450037004500d21e056c006900670068007400c62801d26e0c39004e0042004c00470047004800360042004e0047003300d278043000300031003000d28c2a410032003700380041004200300044002e004400690073006e00650079004d0061006700690063004b0069006e00670064006f006d0073005f0068003600610064006b0079003700670062006600360033006d00d09606cac812267b00460030003700300039003900350037002d0030003700310030002d0034003000450036002d0041004200350030002d003700410039004300320032003500310033003400370036007d0000ec2c0112010741006c006c004100700070007300002b50007e00410032003700380041004200300044002e004d0061007200630068006f00660045006d00700069007200650073005f0068003600610064006b0079003700670062006600360033006d002100410070007000122b50007e00410032003700380041004200300044002e004d0061007200630068006f00660045006d00700069007200650073005f0068003600610064006b0079003700670062006600360033006d002100410070007000d20a1e4d00610072006300680020006f006600200045006d00700069007200650073003a00200057006100720020006f00660020004c006f00720064007300d214072300300030003000300030003000d21e056c006900670068007400c62801d26e0c39004e0042004c00470047004800330033005a0044005600d278043000300031003000d28c25410032003700380041004200300044002e004d0061007200630068006f00660045006d00700069007200650073005f0068003600610064006b0079003700670062006600360033006d00d09606cac812267b00410032003500440034003300410044002d0044003500360031002d0034003300330038002d0042003600450032002d003500320033004100340041004600390044003700370036007d0000ec2c0112010741006c006c004100700070007300002c50007e004d006900630072006f0073006f00660074002e00420069006e0067004e006500770073005f003800770065006b007900620033006400380062006200770065002100410070007000650078004e00650077007300122c50007e004d006900630072006f0073006f00660074002e00420069006e0067004e006500770073005f003800770065006b007900620033006400380062006200770065002100410070007000650078004e00650077007300d20a084d0053004e0020004e00650077007300d214072300440031003300340033003800d21e056c006900670068007400c62801c24601d26e0c390057005a0044004e004300520046004800560046005700d278043000300031003000d28c204d006900630072006f0073006f00660074002e00420069006e0067004e006500770073005f003800770065006b00790062003300640038006200620077006500d09606cac812267b00310038003500460030004300310045002d0044003000300044002d0034004400420034002d0039004300380034002d003800340042003300410038003000440030003500350036007d0000ec2c0112010741006c006c004100700070007300002e50007e00530070006f007400690066007900410042002e00530070006f0074006900660079004d0075007300690063005f007a00700064006e0065006b00640072007a0072006500610030002100530070006f007400690066007900122e50007e00530070006f007400690066007900410042002e00530070006f0074006900660079004d0075007300690063005f007a00700064006e0065006b00640072007a0072006500610030002100530070006f007400690066007900d20a0d530070006f00740069006600790020004d007500730069006300d214072300310065006400370036003000d21e056c006900670068007400c62801d26e0c39004e0043004200430053005a0053004a00520053004200d278043000300031003000d28c24530070006f007400690066007900410042002e00530070006f0074006900660079004d0075007300690063005f007a00700064006e0065006b00640072007a007200650061003000d09606cac812267b00360033004200300041003900420031002d0030004400350030002d0034004200330046002d0042003800380033002d003700430031003000390031003300440045003900370043007d0000ec2c0112010741006c006c004100700070007300001f50007e00580049004e004700410047002e00580049004e0047005f0078007000660067003300660037006500390061006e00350032002100410070007000121f50007e00580049004e004700410047002e00580049004e0047005f0078007000660067003300660037006500390061006e00350032002100410070007000d20a04580049004e004700d214072300460046004600460046004600d21e056c006900670068007400c62801d26e0c390057005a0044004e00430052004400580042004b004300d278043000300031003000d28c19580049004e004700410047002e00580049004e0047005f0078007000660067003300660037006500390061006e0035003200d09606cac812267b00370041003500330041003500380042002d0044003800330031002d0034003400310030002d0038003300380046002d003800430046003900370046003900430036003900320030007d0000ec2c0112010741006c006c004100700070007300002d50007e006b0069006e0067002e0063006f006d002e0042007500620062006c00650057006900740063006800330053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000122d50007e006b0069006e0067002e0063006f006d002e0042007500620062006c00650057006900740063006800330053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000d20a1342007500620062006c0065002000570069007400630068002000330020005300610067006100d2140b7400720061006e00730070006100720065006e007400d21e056c006900670068007400c62801d26e0c3900500048004e004200370031004d004b00520034004a00d278043000300031003000d28c276b0069006e0067002e0063006f006d002e0042007500620062006c00650057006900740063006800330053006100670061005f006b006700710076006e0079006d00790066007600730033003200d09606cac812267b00420039003100420046004300340033002d0032003000310036002d0034003600380045002d0038003400300033002d004400320038004600460039004100410035004300350032007d0000ec2c0112010741006c006c004100700070007300002f50007e006b0069006e0067002e0063006f006d002e00430061006e00640079004300720075007300680053006f006400610053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000122f50007e006b0069006e0067002e0063006f006d002e00430061006e00640079004300720075007300680053006f006400610053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000d20a15430061006e0064007900200043007200750073006800200053006f006400610020005300610067006100d2140b7400720061006e00730070006100720065006e007400d21e056c006900670068007400c62801d26e0c39004e0042004c0047004700480031005a00520050005600d278043000300031003000d28c296b0069006e0067002e0063006f006d002e00430061006e00640079004300720075007300680053006f006400610053006100670061005f006b006700710076006e0079006d00790066007600730033003200d09606cac812267b00330044003100430046003300380042002d0046003200330035002d0034004600410036002d0041003400460031002d003000300039004400300043003600340037004500350038007d0000ec2c0112010741006c006c0041007000700073000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.platform.partitioning.activepartitions\Current" /v "Data" /t REG_BINARY /d "020000001038b95c3e9cd30100000000434201000d10120104267b00460031003300390030003400390045002d0035003900300038002d0034003900420043002d0039004200390038002d003100350046004200350045003800430039003000320045007d0000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.platform.partitioning.systempartitionindex\Current" /v "Data" /t REG_BINARY /d "02000000c3ac3acc439cd30100000000434201000d030a01020d120a01267b00460031003300390030003400390045002d0035003900300038002d0034003900420043002d0039004200390038002d003100350046004200350045003800430039003000320045007d004a094457696e646f77732e446174612e506c6174666f726d2e506172746974696f6e696e672e446576696365457870657269656e6365506172746974696f6e4d6574616461746126c1a8e4e5e587e7e9010110022a048014430300006c09012657696e646f77732e446174612e506c616365686f6c64657254696c65436f6c6c656374696f6e000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.signals.registrations\Current" /v "Data" /t REG_BINARY /d "02000000aa87774d5531d401000000004342010000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.unifiedtile.localstartglobalproperties\Current" /v "Data" /t REG_BINARY /d "020000005a7f50f3339cd301000000004342010000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.unifiedtile.localstartvolatiletilepropertiesmap\Current" /v "Data" /t REG_BINARY /d "020000000cfa8f423a9cd30100000000434201000d120a0c2850007e004d004900430052004f0053004f00460054002e0047004500540053005400410052005400450044005f003800570045004b005900420033004400380042004200570045002100410050005000c70a1ab76d3cc61eb8d5ed93bb86e7e901003550007e004d004900430052004f0053004f00460054002e004d004900430052004f0053004f004600540045004400470045005f003800570045004b0059004200330044003800420042005700450021004d004900430052004f0053004f00460054004500440047004500c70a036b9c3ac51404c61ee0b4be94a487e7e901003250007e004d004900430052004f0053004f00460054002e004d004900430052004f0053004f004600540053005400490043004b0059004e004f005400450053005f003800570045004b005900420033004400380042004200570045002100410050005000c70a6d4a163cc61eb8d5ed93bb86e7e901004750007e004d004900430052004f0053004f00460054002e00500045004f0050004c0045005f003800570045004b00590042003300440038004200420057004500210058003400430037004100330042003700440059003200310038003800590034003600440034005900410033003600320059003100390041004300350041003500380030003500450035005800c70a99252c3cc61eb8d5ed93bb86e7e901002f50007e004d004900430052004f0053004f00460054002e00570049004e0044004f0057005300430041004c00430055004c00410054004f0052005f003800570045004b005900420033004400380042004200570045002100410050005000c70a2d28d53bc61eb8d5ed93bb86e7e901003050007e004d004900430052004f0053004f00460054002e00570049004e0044004f005700530046004500450044004200410043004b004800550042005f003800570045004b005900420033004400380042004200570045002100410050005000c70aeddb573cc61eb8d5ed93bb86e7e901002950007e004d004900430052004f0053004f00460054002e00570049004e0044004f00570053004d004100500053005f003800570045004b005900420033004400380042004200570045002100410050005000c70ac200423cc61eb8d5ed93bb86e7e901001c57007e004d004900430052004f0053004f00460054002e00570049004e0044004f00570053002e004500580050004c004f00520045005200c70a347f223ac51404c61ed093e185de86e7e901003457007e007b00310041004300310034004500370037002d0030003200450037002d0034004500350044002d0042003700340034002d003200450042003100410045003500310039003800420037007d005c004d0053005000410049004e0054002e00450058004500c70a7db7983bc61eb8d5ed93bb86e7e901003457007e007b00310041004300310034004500370037002d0030003200450037002d0034004500350044002d0042003700340034002d003200450042003100410045003500310039003800420037007d005c004e004f00540045005000410044002e00450058004500c70abaa4613bc61eb8d5ed93bb86e7e901003957007e007b00310041004300310034004500370037002d0030003200450037002d0034004500350044002d0042003700340034002d003200450042003100410045003500310039003800420037007d005c0053004e0049005000500049004e00470054004f004f004c002e00450058004500c70ac181e83bc61eb8d5ed93bb86e7e901007057007e007b00370043003500410034003000450046002d0041003000460042002d0034004200460043002d0038003700340041002d004300300046003200450030004200390046004100380045007d005c00520041005a00450052005c00530059004e00410050005300450033005c00570050004600550049005c004600520041004d00450057004f0052004b005c00520041005a00450052002000530059004e00410050005300450020003300200048004f00530054005c00520041005a00450052002000530059004e004100500053004500200033002e00450058004500c70a333c9539c51402c61ea09bf1dbd786e7e9010000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.unifiedtile.startglobalproperties\Current" /v "Data" /t REG_BINARY /d "02000000ef9363f3339cd3010000000043420100cb320a01058691cc930524aaa30144c38401669ff79db187cbd1acd40100c23c0100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$0$windows.data.notifications.quietmoment\Current" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$1$windows.data.notifications.quietmoment\Current" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$2$windows.data.notifications.quietmoment\Current" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$3$windows.data.notifications.quietmoment\Current" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.curatedtilecollection.tilecollectioncontainer\Current" /v "Data" /t REG_BINARY /d "020000003d611be04a9cd30100000000434201000b0a05120e530074006100720074002e00540069006c0065004700720069006400001211530074006100720074002e00530075006700670065007300740069006f006e0073000012154c006f0063006b00530063007200650065006e00500069006e006e0065006400540069006c006500730000120947007200610076006500790061007200640000120a41006300740069007600690074006900650073000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.placeholdertilecollection\Current" /v "Data" /t REG_BINARY /d "02000000c8fbda88da21d40100000000434201000d120a073b50007e0034003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f00310073006400640037007900610077007600670036006e00650021004500610072005400720075006d00700065007400123b50007e0034003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f00310073006400640037007900610077007600670036006e00650021004500610072005400720075006d00700065007400d20a0a4500610072005400720075006d00700065007400d2140b7400720061006e00730070006100720065006e007400c62801d26e0c39004e0042004c0047004700480035003100360058005000d28c2e34003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f00310073006400640037007900610077007600670036006e006500cac812267b00350037004500460045003700450032002d0039003900320042002d0034003100320033002d0039003000390032002d003600310031003600330035004100370036003500330043007d0000ec2c0112010741006c006c004100700070007300003550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500123550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500cac812267b00300031003000430046004600310044002d0031004300330041002d0034003500330038002d0039003200300045002d003200340039004400430037004500430042003100300039007d0000ec2c0112010741006c006c004100700070007300002c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b007900620033006400380062006200770065002100410070007000122c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b007900620033006400380062006200770065002100410070007000d20a104d006900630072006f0073006f00660074002000500068006f0074006f007300d2140b7400720061006e00730070006100720065006e007400c62801d26e0c390057005a0044004e004300520046004a00420048003400d28c264d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b00790062003300640038006200620077006500cac812267b00350032003800430034003100460044002d0033004500460039002d0034003200410042002d0042004100360035002d004500450036004100310032004600380044003400460041007d0000ec2c0112010741006c006c004100700070007300003050007e004d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f003800770065006b007900620033006400380062006200770065002100410070007000123050007e004d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f003800770065006b007900620033006400380062006200770065002100410070007000d20a0c46006500650064006200610063006b002000480075006200d2140b7400720061006e00730070006100720065006e007400c62801d26e0c39004e0042004c0047004700480034005200330032004e00d28c2a4d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f003800770065006b00790062003300640038006200620077006500cac812267b00380036004400450045003400450031002d0046003700330030002d0034004500310039002d0041003900460045002d003900430043003000370031004400410033003700420034007d0000ec2c0112010741006c006c004100700070007300002a50007e004f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f003400330074006b00630036006e006d0079006b006d00620036002100410070007000122a50007e004f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f003400330074006b00630036006e006d0079006b006d00620036002100410070007000d20a1253007000650065006400740065007300740020006200790020004f006f006b006c006100d214072300300030003000300030003000c62801d26e0c39004e0042004c0047004700480034005a0031004a004300d28c244f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f003400330074006b00630036006e006d0079006b006d0062003600cac812267b00410041003900310043003500320044002d0032003600350035002d0034004100460034002d0041003800430037002d003600300038003200320031003700410034003200300041007d0000ec2c0112010741006c006c004100700070007300003a50007e0053006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f003200780063003600330078006e0033003000360064006e0077002100410070007000123a50007e0053006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f003200780063003600330078006e0033003000360064006e0077002100410070007000d20a1d53006f0075006e00640043006c006f0075006400200066006f0072002000570069006e0064006f00770073002000280042006500740061002900d2140b7400720061006e00730070006100720065006e007400c62801d26e0c39004e0056004a0042005400320039004200330036004c00d28c3453006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f003200780063003600330078006e0033003000360064006e007700cac812267b00460032003500340038004500420046002d0030003400440041002d0034004400380042002d0041004400430031002d004300440031003700370039003100420041004200330045007d0000ec2c0112010741006c006c004100700070007300002850007e00580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0034006e003200680070006d00780077007200760072003600700021004b006f0064006900122850007e00580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0034006e003200680070006d00780077007200760072003600700021004b006f0064006900d20a044b006f0064006900d2140b7400720061006e00730070006100720065006e007400d26e0c39004e0042004c0047004700480034005400380039003200d28c21580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0034006e003200680070006d007800770072007600720036007000cac812267b00350042003300300033003000320043002d0036004200440035002d0034004300450042002d0042004400320041002d004400350039004500360046004100410032004300390042007d0000ec2c0112010741006c006c0041007000700073000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.placeholdertilecollectionlocal\Current" /v "Data" /t REG_BINARY /d "02000000d2dadf948331d40100000000434201000d120a073b50007e0034003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f00310073006400640037007900610077007600670036006e00650021004500610072005400720075006d00700065007400123b34003000340035003900460069006c0065002d004e00650077002d00500072006f006a006500630074002e004500610072005400720075006d007000650074005f0031002e0035002e0032002e0030005f007800380036005f005f00310073006400640037007900610077007600670036006e006500d00a06d01e02d02802003550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500d00a06c21501002c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b00790062003300640038006200620077006500210041007000700012464d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f0032003000310038002e00310038003000320032002e00310035003800310030002e0031003000300030005f006e00650075007400720061006c005f007e005f003800770065006b00790062003300640038006200620077006500d00a06d01e02d02802003050007e004d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f003800770065006b00790062003300640038006200620077006500210041007000700012434d006900630072006f0073006f00660074002e00570069006e0064006f007700730046006500650064006200610063006b004800750062005f0032003000310038002e003400320035002e003600350037002e0030005f006e00650075007400720061006c005f007e005f003800770065006b00790062003300640038006200620077006500d00a06d01e02d02802002a50007e004f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f003400330074006b00630036006e006d0079006b006d0062003600210041007000700012374f006f006b006c0061002e00530070006500650064007400650073007400620079004f006f006b006c0061005f0031002e0035002e00380037002e0030005f006e00650075007400720061006c005f007e005f003400330074006b00630036006e006d0079006b006d0062003600d00a06d01e02d02802003a50007e0053006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f003200780063003600330078006e0033003000360064006e0077002100410070007000124753006f0075006e00640063006c006f00750064004c00740064002e0053006f0075006e00640043006c006f007500640066006f007200570069006e0064006f007700730042006500740061005f0031002e0031002e00330035002e0030005f006e00650075007400720061006c005f007e005f003200780063003600330078006e0033003000360064006e007700d00a06d01e02d02802002850007e00580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0034006e003200680070006d00780077007200760072003600700021004b006f0064006900123c580042004d00430046006f0075006e0064006100740069006f006e002e004b006f00640069005f0032003000310037002e0031003200310039002e0031003200340034002e0030005f006e00650075007400720061006c005f007e005f0034006e003200680070006d007800770072007600720036007000d00a06d028020000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.unifiedtile.curatedtilecollectionsmanagerdata\Current" /v "Data" /t REG_BINARY /d "02000000bba174883e9cd30100000000434201000d120a0224410073007300690067006e00650064004100630063006500730073002e0041006c006c006f0077006500640041006c006c004100700070004c0069007300740028002e002a0029001014d2140336002e003300d21e0531003700300032003500000e530074006100720074002e00540069006c00650047007200690064001014d2140336002e003300d21e05310037003000320035000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.unifiedtile.localstartglobalproperties\Current" /v "Data" /t REG_BINARY /d "020000005a7f50f3339cd301000000004342010000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$$windows.data.unifiedtile.startglobalproperties\Current" /v "Data" /t REG_BINARY /d "020000003cde7f7aa1dfd3010000000043420100c21401cb320a02058691cc930524aaa30144c38401669ff79db187cbd1acd4010005bcc9a8a401248cac034489850166a081bacbbdd7a8a4820100c23c01c24601c55a0100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$activities$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "0200000023aa31e04a9cd30100000000434201000a0a00ca3200cc831202267b00340044004600310030003100440038002d0036003300370033002d0034004500330033002d0041003700430041002d003700340035004500370036003700360030003800330038007d00267b00350031003900340034003400360032002d0033003900420046002d0034003100420039002d0038003200310041002d003100460033004500340037004500330044004300300034007d0000cd0a120a02267b00340044004600310030003100440038002d0036003300370033002d0034004500330033002d0041003700430041002d003700340035004500370036003700360030003800330038007d000a05d883c4ef0424f3c60144b39c0166a795d3f3e5ce9d843800d20a2c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b007900620033006400380062006200770065002100410070007000ca1400ca1e0000267b00350031003900340034003400360032002d0033003900420046002d0034003100420039002d0038003200310041002d003100460033004500340037004500330044004300300034007d000a05e288d18c0524bf7344b983016682b5fcf0f3e8b8ee0400d20a3550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500ca1400ca1e000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$graveyard$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "0200000033416fe6dae6d30100000000434201000a0a00ca3200cc831201267b00300041003100390039003200310042002d0039003800390033002d0034004500360043002d0041003500390039002d004100350032004100440041003100330046004200420034007d0000cd0a120a01267b00300041003100390039003200310042002d0039003800390033002d0034004500360043002d0041003500390039002d004100350032004100440041003100330046004200420034007d000a059ba4e6502493b10244ec9c0166a5b396d5a2fbc4fdb40100d20a2a57007e003a003a007b00360034003500460046003000340030002d0035003000380031002d0031003000310042002d0039004600300038002d003000300041004100300030003200460039003500340045007d00ca14100400ca1e1004300400c23201cdc8121202166700720061007600650079006100720064005f0063006f006c006c0065006300740069006f006e00490064000e530074006100720074002e00540069006c0065004700720069006400126700720061007600650079006100720064005f0070006100720065006e00740049006400267b00410036003500330037003900300042002d0043003600380031002d0034003700330030002d0039004400360037002d003100350043004400310034004600430038004200330034007d000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$lockscreenpinnedtiles$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "0200000097b0d3df4a9cd30100000000434201000a0a00ca32000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$start.suggestions$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "020000005c27bf5c3e9cd30100000000434201000a0a00d0140cca32000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$de${f139049e-5908-49bc-9b98-15fb5e8c902e}$start.tilegrid$windows.data.curatedtilecollection.tilecollection\Current" /v "Data" /t REG_BINARY /d "020000002af9d6859431d40100000000434201000a0a00d0140cd01e02d02802ca3200cb8c0a0312267b00410036003500330037003900300042002d0043003600380031002d0034003700330030002d0039004400360037002d003100350043004400310034004600430038004200330034007d000012267b00320031004300430031003900350035002d0033003200300042002d0034003900300038002d0039003900440046002d003500440041003800330037003700330046004400320045007d000012267b00410031004500440045003600440045002d0033003400410034002d0034003600360035002d0039003200340041002d003400360042003500310044004600340041003100440039007d0000cc8d1201267b00380046003800370033003100380037002d0044003500390043002d0034004200450044002d0041003700310032002d004400330046003800420039003800440041003400430036007d00e22c010100cd0a120a03267b00300045003100420044003900460033002d0039004100360042002d0034003500370030002d0039003000380039002d004100440032003800430035004200410030003400380044007d000a05f3b3ef7024ebb40244f08a01669093b6c5d2d8ae828d0100d20a2f50007e004d006900630072006f0073006f00660074002e00570069006e0064006f0077007300430061006c00630075006c00610074006f0072005f003800770065006b007900620033006400380062006200770065002100410070007000ca14100400ca1e1004300400c2320100267b00410033004200440044003100320043002d0033004100380039002d0034003900410043002d0039003800420038002d004400340046003000390042004200380039003600440045007d000a05aca2f79d0a24897544ac93016698f1d286bf93aecbde0100d20a3550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500ca1400ca1e1004300400c2320100267b00450037003000340036003000440037002d0045003700450046002d0034004500370033002d0042003900300036002d004100390037004100340030004500320031003700360033007d000a05d7c191b80e24efcf0344f39c0166b98da4d587c8f88b6300d20a2a50007e004d006900630072006f0073006f00660074002e00570069006e0064006f0077007300530074006f00720065005f003800770065006b007900620033006400380062006200770065002100410070007000ca14100800ca1e1004300400c2320100cd14120a02267b00380046003800370033003100380037002d0044003500390043002d0034004200450044002d0041003700310032002d004400330046003800420039003800440041003400430036007d000a0587e39cfc08249cab0344ed970166a7a5ccc69fb7a3d2c60100d20a0553007400610072007400ca1e00cc3d1203267b00300045003100420044003900460033002d0039004100360042002d0034003500370030002d0039003000380039002d004100440032003800430035004200410030003400380044007d00267b00410033004200440044003100320043002d0033004100380039002d0034003900410043002d0039003800420038002d004400340046003000390042004200380039003600440045007d00267b00450037003000340036003000440037002d0045003700450046002d0034004500370033002d0042003900300036002d004100390037004100340030004500320031003700360033007d00ca500000267b00410036003500330037003900300042002d0043003600380031002d0034003700330030002d0039004400360037002d003100350043004400310034004600430038004200330034007d000a058bf2cdb20a24818d0344b08e01669dcfd5e8cc82ffc53400ca1e300600cb3c0a0512267b00370046003100430032003700380030002d0039003400350042002d0034003600370039002d0038003200360042002d003100340033003400350043003100450030003200380044007d000012267b00370035003200350038003600370046002d0037003500410033002d0034003100390037002d0038004200350041002d003200450031003300350035003500430033003900350037007d000012267b00460033004100310036003100380045002d0046004500380039002d0034004400420041002d0041003100460045002d004600370038003400350043003900390037003100460039007d000012267b00330032003900360045004200340034002d0046003000360044002d0034004600410036002d0038004400440043002d003500460041003300320030003000450037003400360045007d000012267b00340032003000330034004200340039002d0034003400390043002d0034003600380030002d0041003300350037002d003200310037004300310043004400300037003400300033007d0000ca50000000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$microsoft.quiethoursprofile.alarmsonly$windows.data.notifications.quiethoursprofile\Current" /v "Data" /t REG_BINARY /d "0200000066bf4a32419cd3010000000043420100c20a01cd14060204000001000200030000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$microsoft.quiethoursprofile.priorityonly$windows.data.notifications.quiethoursprofile\Current" /v "Data" /t REG_BINARY /d "020000003adf4b32419cd3010000000043420100c20a01cd14060204000101010201030100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$microsoft.quiethoursprofile.unrestricted$windows.data.notifications.quiethoursprofile\Current" /v "Data" /t REG_BINARY /d "020000004fee71a33f9cd3010000000043420100c20a01cd14060204000101010201030100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$quietmoment0$windows.data.notifications.quietmoment\Current" /v "Data" /t REG_BINARY /d "02000000d690d85d3e9cd3010000000043420100c20a01d21e284d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e005000720069006f0072006900740079004f006e006c007900c22801d13280e0aa8a9930d13c80e0f6c5d50e00" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$quietmoment1$windows.data.notifications.quietmoment\Current" /v "Data" /t REG_BINARY /d "02000000b4acd95d3e9cd3010000000043420100c20a01c21401d21e264d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e0041006c00610072006d0073004f006e006c007900c2280100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$quietmoment2$windows.data.notifications.quietmoment\Current" /v "Data" /t REG_BINARY /d "020000002b92da5d3e9cd3010000000043420100c20a01c21401d21e264d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e0041006c00610072006d0073004f006e006c007900c2280100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$quietmoment3$windows.data.notifications.quietmoment\Current" /v "Data" /t REG_BINARY /d "02000000ca79db5d3e9cd3010000000043420100c20a01c21401d21e284d006900630072006f0073006f00660074002e005100750069006500740048006f00750072007300500072006f00660069006c0065002e005000720069006f0072006900740079004f006e006c007900c2280100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$start.suggestions$windows.data.curatedtilecollection.root\Current" /v "Data" /t REG_BINARY /d "02000000516669f3339cd30100000000434201000a00d0140cca320000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$start.tilegrid$windows.data.curatedtilecollection.root\Current" /v "Data" /t REG_BINARY /d "02000000641850f3339cd30100000000434201000a00d0140cd01e04d02804ca3200cb8c0a0312267b00410036003500330037003900300042002d0043003600380031002d0034003700330030002d0039004400360037002d003100350043004400310034004600430038004200330034007d000012267b00320031004300430031003900350035002d0033003200300042002d0034003900300038002d0039003900440046002d003500440041003800330037003700330046004400320045007d000012267b00410031004500440045003600440045002d0033003400410034002d0034003600360035002d0039003200340041002d003400360042003500310044004600340041003100440039007d0000e22c010100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${00d2d395-c38d-40fa-8d5f-2b38fe0160a6}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000604e989f389cd30100000000434201000a0595a7cb06248d870344fa8101668dbfadc1e3bf80b0a60100d20a2e50007e00530070006f007400690066007900410042002e00530070006f0074006900660079004d0075007300690063005f007a00700064006e0065006b00640072007a0072006500610030002100530070006f007400690066007900ca141004300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${074073a5-d94d-4dbc-94ce-8a0003a7e9ae}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000038cf4ff3339cd30100000000434201000a05a5e7813a24cdb20344bc9b0166949dab84b0e0e9f4ae0100d20a3750007e004d006900630072006f0073006f00660074002e005a0075006e00650056006900640065006f005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e005a0075006e00650056006900640065006f00ca14100400ca1e1002300200c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${082ccfa8-1b1a-4a54-9d79-2ddb997923f7}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000b9f24ff3339cd30100000000434201000a05a89fb341249a3644d49401669df3b5d99db3de91f70100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003400ca14300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${098bb8ad-fabb-4e4b-8bff-fa019a791f67}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000018de4ff3339cd30100000000434201000a05adf1ae4c24bbf50344cb9c01668bffeb8fa0b3de8f6700d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003200ca141004300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${0acd1b41-9dd8-4355-9db1-8e7c8a0f6b16}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000b7839a9f389cd30100000000434201000a05c1b6b45624d8bb0244d58601669de3bae4a7f1c3b51600d20a2950007e004d006900630072006f0073006f00660074002e00420069006e00670057006500610074006800650072005f003800770065006b007900620033006400380062006200770065002100410070007000ca14300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${0e1bd9f3-9a6b-4570-9089-ad28c5ba048d}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000049aa4ff3339cd30100000000434201000a05f3b3ef7024ebb40244f08a01669093b6c5d2d8ae828d0100d20a2f50007e004d006900630072006f0073006f00660074002e00570069006e0064006f0077007300430061006c00630075006c00610074006f0072005f003800770065006b007900620033006400380062006200770065002100410070007000ca141004300200ca1e1002300200c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${12b49a64-af83-4354-bd47-04c53db10133}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000004ec14ff3339cd30100000000434201000a05e4b4d295012483df0244d4860166bd8f91a8dca7ec803300d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003100ca14300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${14b5df5a-63f1-425b-bd3d-54dc7dee85c8}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000013e74ff3339cd30100000000434201000a05dabed7a50124f1c70144db840166bdfbd0e2ddcffbc2c80100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003300ca14300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${1e9ef872-ab41-4d6e-bc8e-a28b05de95cc}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000a1d24ff3339cd30100000000434201000a05f2f0fbf40124c1d60244ee9a0166bc9d8addd8c0f7cacc0100d20a3750007e004d006900630072006f0073006f00660074002e005a0075006e0065004d0075007300690063005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e005a0075006e0065004d007500730069006300ca14100600ca1e1002300200c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${21cc1955-320b-4908-99df-5da83773fd2e}$windows.data.curatedtilecollection.group\Current" /v "Data" /t REG_BINARY /d "02000000bfb0929f389cd30100000000434201000a05d5b2b08e02248b64448892016699bff7c2fae6dcfe2e00d20a0450006c0061007900ca1e100200cb3c0a0c12267b00410031004100370031004200420031002d0045003900320038002d0034004400440044002d0041004500310030002d004600330036003300380031004100350041004400330036007d000012267b00310045003900450046003800370032002d0041004200340031002d0034004400360045002d0042004300380045002d004100320038004200300035004400450039003500430043007d000012267b00300037003400300037003300410035002d0044003900340044002d0034004400420043002d0039003400430045002d003800410030003000300033004100370045003900410045007d000012267b00300045003100420044003900460033002d0039004100360042002d0034003500370030002d0039003000380039002d004100440032003800430035004200410030003400380044007d000012267b00430046004400360034003100430032002d0036003700440033002d0034004500420041002d0038004300460046002d003800460037003400350042004300300032003300350044007d000012267b00410046003900370037003600370039002d0035004200370043002d0034004300320043002d0042004100420033002d004100350041004100410033003300330036003600390031007d000012267b00370046004200340046003000460036002d0045003300390039002d0034004100340037002d0042003600450046002d003900440037003400320046004100460035003000360043007d000012267b00440042003700450035003100370039002d0046004300390031002d0034004600420046002d0041004400320037002d003700300041003400330038004600390036003400330035007d000012267b00320032003000450035004300380044002d0033004200380031002d0034003600390038002d0041003800450033002d004600360039003800460039003100320043003600300034007d000012267b00380033003200450032003900410046002d0041004400300046002d0034004300420031002d0042004600440031002d004600340046004600340034003200420035003800410030007d000012267b00430031003400360030004500310042002d0030003900360033002d0034003300310031002d0042003600370042002d003000330031004600390038003500340043004600370036007d000012267b00410044004200390045003100370046002d0031003100410033002d0034003000420030002d0041003400350032002d003300420039003700330046004400380037003500340033007d0000ca500000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${220e5c8d-3b81-4698-a8e3-f698f912c604}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000010e58b9f389cd30100000000434201000a058db9b9900224817744988d0166a8c7dbc799df84e30400d20a2d50007e006b0069006e0067002e0063006f006d002e0042007500620062006c00650057006900740063006800330053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000ca141004300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${24fe6c60-2e18-4b59-8cb4-54d1cb060b72}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000008dee4ff3339cd30100000000434201000a05e0d8f9a70224985c44d99601668ce9d28abdd9c1857200d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003300ca141008300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${3296eb44-f06d-4fa6-8ddc-5fa3200e746e}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000013cc4ff3339cd30100000000434201000a05c4d6db940324ede00344a69f01668db9ff9a8ac483ba6e00d20a4e50007e006d006900630072006f0073006f00660074002e00770069006e0064006f007700730063006f006d006d0075006e00690063006100740069006f006e00730061007000700073005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e00570069006e0064006f00770073004c006900760065002e004d00610069006c00ca14100400ca1e1008300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${42034b49-449c-4680-a357-217c1cd07403}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000008bc64ff3339cd30100000000434201000a05c9968d9004249c890144808d0166a3af85e1c783b4ba0300d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003600ca14300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${44c3482f-da74-41dd-b0ae-fbdd58e2405b}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000005fea4ff3339cd30100000000434201000a05af908da60424f4b40344dd830166b0ddeeef8dcbb8a05b00d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003200ca141004300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${4c1d0d36-3f4e-4770-8f06-6a8a6527658e}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000e00550f3339cd30100000000434201000a05b69af4e00424ce7e44f08e01668f8da8d3d8ecc9b28e0100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003400ca141004300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${5374dac1-5177-414e-b734-ea3b0d426ae4}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000d90250f3339cd30100000000434201000a05c1b5d39b0524f7a20144ce820166b7e9a8dfd3c190b5e40100d20a2650007e004d006900630072006f0073006f00660074002e0053006b007900700065004100700070005f006b007a0066003800710078006600330038007a006700350063002100410070007000ca141008300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${5fa92366-8942-4cd2-a6ea-af82e8c60359}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000112fa19f389cd30100000000434201000a05e6c6a4fd0524c2920244d2990166a6d5bf9588ddf1815900d20a1f50007e00580049004e004700410047002e00580049004e0047005f0078007000660067003300660037006500390061006e00350032002100410070007000ca14300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${6e950046-88b0-4244-8494-24fa6ed889ae}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000007cae4ff3339cd30100000000434201000a05c680d4f40624b0910244c484016684a992d1ef8df6c4ae0100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003600ca141008300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${7525867f-75a3-4197-8b5a-2e13555c3957}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000090a54ff3339cd30100000000434201000a05ff8c96a90724a3eb0144978301668bb5b999d18ad79c5700d20a4950007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f00660074004f00660066006900630065004800750062005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e004d006900630072006f0073006f00660074004f0066006600690063006500480075006200ca141004300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${7f1c2780-945b-4679-826b-14345c1e028d}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000000a04ff3339cd30100000000434201000a0580cff0f80724dba80244f98c016682d7d1a0c3cb87818d0100d20a3c50007e004d006900630072006f0073006f00660074002e004f00660066006900630065002e004f006e0065004e006f00740065005f003800770065006b0079006200330064003800620062007700650021006d006900630072006f0073006f00660074002e006f006e0065006e006f007400650069006d00ca141008300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${7fb4f0f6-e399-4a47-b6ef-9d742faf506c}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000c0e34ff3339cd30100000000434201000a05f6e1d3fd072499c70344c7940166b6dff7a4f7e5aba86c00d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003100ca14300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${832e29af-ad0f-4cb1-bfd1-f4ff442b58a0}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000037118e9f389cd30100000000434201000a05afd3b89908248fda0244b1990166bfa3d3ffcfe88aaca00100d20a3050007e00410032003700380041004200300044002e004400690073006e00650079004d0061006700690063004b0069006e00670064006f006d0073005f0068003600610064006b0079003700670062006600360033006d002100410070007000ca14300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a14b8ce7-76ee-4d95-95f6-420b42967310}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000e5c79e9f389cd30100000000434201000a05e799ae8a0a24eeed0144959b016695ed8bdaa0c8e5b91000d20a3350007e004d006900630072006f0073006f00660074002e004d0053005000610069006e0074005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e004d0053005000610069006e007400ca141008300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a1a71bb1-e928-4ddd-ae10-f36381a5ad36}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000016b84ff3339cd30100000000434201000a05b1b79c8d0a24a8d20344dd9b0166aea1cc9f96b0e9d63600d20a3350007e004d006900630072006f0073006f00660074002e00580062006f0078004100700070005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e00580062006f007800410070007000ca1400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a1ede6de-34a4-4665-924a-46b51df4a1d9}$windows.data.curatedtilecollection.group\Current" /v "Data" /t REG_BINARY /d "020000001834a19f389cd30100000000434201000a05decdb78f0a24a46944e58c0166929599aadb83fdd0d90100d20a074500780070006c006f0072006500ca1e300a00cb3c0a0812267b00450037003000340036003000440037002d0045003700450046002d0034004500370033002d0042003900300036002d004100390037004100340030004500320031003700360033007d000012267b00410033004200440044003100320043002d0033004100380039002d0034003900410043002d0039003800420038002d004400340046003000390042004200380039003600440045007d000012267b00350033003700340044004100430031002d0035003100370037002d0034003100340045002d0042003700330034002d004500410033004200300044003400320036004100450034007d000012267b00300030004400320044003300390035002d0043003300380044002d0034003000460041002d0038004400350046002d003200420033003800460045003000310036003000410036007d000012267b00300041004300440031004200340031002d0039004400440038002d0034003300350035002d0039004400420031002d003800450037004300380041003000460036004200310036007d000012267b00440044003200300039003700360043002d0036003900380046002d0034004500440038002d0041003900330043002d003000450046003800410045004600340034003800380037007d000012267b00410031003400420038004300450037002d0037003600450045002d0034004400390035002d0039003500460036002d003400320030004200340032003900360037003300310030007d000012267b00350046004100390032003300360036002d0038003900340032002d0034004300440032002d0041003600450041002d004100460038003200450038004300360030003300350039007d0000ca500000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a3bdd12c-3a89-49ac-98b8-d4f09bb896de}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000c8fe4ff3339cd30100000000434201000a05aca2f79d0a24897544ac93016698f1d286bf93aecbde0100d20a3550007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740045006400670065005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074004500640067006500ca14100800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${a653790b-c681-4730-9d67-15cd14fc8b34}$windows.data.curatedtilecollection.group\Current" /v "Data" /t REG_BINARY /d "02000000420a50f3339cd30100000000434201000a058bf2cdb20a24818d0344b08e01669dcfd5e8cc82ffc53400d20a06430072006500610074006500ca1e00cb3c0a0512267b00370046003100430032003700380030002d0039003400350042002d0034003600370039002d0038003200360042002d003100340033003400350043003100450030003200380044007d000012267b00370035003200350038003600370046002d0037003500410033002d0034003100390037002d0038004200350041002d003200450031003300350035003500430033003900350037007d000012267b00460033004100310036003100380045002d0046004500380039002d0034004400420041002d0041003100460045002d004600370038003400350043003900390037003100460039007d000012267b00330032003900360045004200340034002d0046003000360044002d0034004600410036002d0038004400440043002d003500460041003300320030003000450037003400360045007d000012267b00340032003000330034004200340039002d0034003400390043002d0034003600380030002d0041003300350037002d003200310037004300310043004400300037003400300033007d0000ca500000" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${adb9e17f-11a3-40b0-a452-3b973fd87543}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000d3ab929f389cd30100000000434201000a05ffc2e7ed0a24a32344b0810166a4a5edb9f987f6ba4300d20a3a50007e004d006900630072006f0073006f00660074002e004d006900630072006f0073006f006600740053006f006c0069007400610069007200650043006f006c006c0065006300740069006f006e005f003800770065006b007900620033006400380062006200770065002100410070007000ca141004300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${af977679-5b7c-4c2c-bab3-a5aaa3336691}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000002da4ff3339cd30100000000434201000a05f9ecddfc0a24fcb60144ac980166bae796d5baf48cb3910100d20a2950007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073004d006100700073005f003800770065006b007900620033006400380062006200770065002100410070007000ca141006300200ca1e1002300200c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${ba205f4a-1ce3-4d82-9f6b-ae71691752fc}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000009f84ff3339cd30100000000434201000a05cabe81d10b24e33944829b01669fd7b98d97ed85a9fc0100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00310021003500ca141008300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${ba96aecd-fc5b-49d5-be60-a4899c7f6888}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000031c94ff3339cd30100000000434201000a05cddddad40b24dbf80344d5930166bec191cdc8f39fb4880100d20a1454007e00440079006e0061006d00690063004c00610079006f007500740073003a00320021003500ca141004300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${c1460e1b-0963-4311-b67b-031f9854cf76}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000004f62909f389cd30100000000434201000a059b9c988a0c24e3124491860166b6f78df88193d5e77600d20a2f50007e006b0069006e0067002e0063006f006d002e00430061006e00640079004300720075007300680053006f006400610053006100670061005f006b006700710076006e0079006d007900660076007300330032002100410070007000ca141008300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${cfd641c2-67d3-4eba-8cff-8f745bc0235d}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000000d74ff3339cd30100000000434201000a05c283d9fe0c24d3cf0144ba9d01668cffbfa4b78bf0915d00d20a2c50007e004d006900630072006f0073006f00660074002e00570069006e0064006f00770073002e00500068006f0074006f0073005f003800770065006b007900620033006400380062006200770065002100410070007000ca14100800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${db7e5179-fc91-4fbf-ad27-70a438f96435}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "0200000009d9899f389cd30100000000434201000a05f9a2f9db0d2491f90344bf9f0166adcfc0a38aa7beb23500d20a2b50007e00410032003700380041004200300044002e004d0061007200630068006f00660045006d00700069007200650073005f0068003600610064006b0079003700670062006600360033006d002100410070007000ca141008300800ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${dd20976c-698f-4ed8-a93c-0ef8aef44887}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "020000001e8a9c9f389cd30100000000434201000a05ecae82e90d248fd30144d89d0166a9f9b8c0ef95bda4870100d20a2c50007e004d006900630072006f0073006f00660074002e00420069006e0067004e006500770073005f003800770065006b007900620033006400380062006200770065002100410070007000650078004e00650077007300ca141004300400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${e70460d7-e7ef-4e73-b906-a97a40e21763}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000f1fb4ff3339cd30100000000434201000a05d7c191b80e24efcf0344f39c0166b98da4d587c8f88b6300d20a2a50007e004d006900630072006f0073006f00660074002e00570069006e0064006f0077007300530074006f00720065005f003800770065006b007900620033006400380062006200770065002100410070007000ca1400ca1e1008300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Remove preinstalled apps except Photos, Calculator, Store
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\${f3a1618e-fe89-4dba-a1fe-f7845c9971f9}$windows.data.curatedtilecollection.tile\Current" /v "Data" /t REG_BINARY /d "02000000c0bd4ff3339cd30100000000434201000a058ec3859d0f2489fd0344ba9b0166a1fddfa7c8abe6b8f90100d20a5250007e006d006900630072006f0073006f00660074002e00770069006e0064006f007700730063006f006d006d0075006e00690063006100740069006f006e00730061007000700073005f003800770065006b0079006200330064003800620062007700650021004d006900630072006f0073006f00660074002e00570069006e0064006f00770073004c006900760065002e00430061006c0065006e00640061007200ca1400ca1e1004300400c2320100" /f
# INSANITY : writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu
# Hide Drive Letters
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "ShowDriveLettersFirst" /t REG_DWORD /d "2" /f
# Delay Taskbar pop-ups to 10 seconds
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ExtendedUIHoverTime" /t REG_DWORD /d "10000" /f
# Disable integrated Windows authentication
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v "EnableNegotiate" /t REG_DWORD /d "0" /f
# INSANITY : turns off Windows sign-in for websites and apps that use it, which in-house systems often rely on
# Turn off Security and Maintenance notifications
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "0" /f
# Reduce Diagnostic Data
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f
# Disabling Telemetry and Related Services
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" /v "1" /t REG_SZ /d "software_reporter_tool.exe" /f
# Deny starting regedit.exe
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DisableRegistryTools" /t REG_DWORD /d "1" /f
# INSANITY : blocks the Registry Editor for the user, so support staff cannot fix the POS by hand
# Disable Start Menu Phone Companion
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start\Companions\Microsoft.YourPhone_8wekyb3d8bbwe" /v "IsEnabled" /t REG_DWORD /d "0" /f
# Adding privacy respecting user defaults...
reg add "HKEY_CURRENT_USER\Software\Microsoft\WindowsMitigation" /v "UserPreference" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)GetIpmForTrial" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)QuickClean" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)QuickCleanIpm" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdater" /t REG_DWORD /d "0" /f
# Disable CCleaner data collection
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "(Cfg)SoftwareUpdaterIpm" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg add "HKEY_CURRENT_USER\Software\Piriform\CCleaner" /v "HomeScreen" /t REG_SZ /d "2" /f
# Disable Widgets
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure Online Text To Speech =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureOnlineTextToSpeech" /t REG_DWORD /d "0" /f
# Make websites ask before using your location in Microsoft Edge for the current user
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f
# Turn off Microsoft Edge address bar suggestions from browsing history and favorites
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f
# Set tracking prevention in Microsoft Edge to Strict
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TrackingPrevention" /t REG_DWORD /d "3" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Enable Translate =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable Translate =^> Disabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "1" /t REG_SZ /d "favorites" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "2" /t REG_SZ /d "settings" /f
# Group Policy ^> User Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "3" /t REG_SZ /d "passwords" /f
# Disable OneDrive Personal
reg add "HKEY_CURRENT_USER\software\policies\microsoft\office\16.0\common\internet" /v "onlinestorage" /t REG_DWORD /d "1" /f
# S0 Sleep Network Connectivity
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9" /v "ACSettingIndex" /t REG_DWORD /d "1" /f
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowSignedFiles" /t REG_DWORD /d "0" /f
# INSANITY : blocks every Remote Desktop (.rdp) file, so a POS that runs its till program as a RemoteApp cannot start it
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowUnsignedFiles" /t REG_DWORD /d "0" /f
# INSANITY : blocks every Remote Desktop (.rdp) file, so a POS that runs its till program as a RemoteApp cannot start it
# Group Policy ^> User Configuration\Administrative Templates\Windows Components\Location and Sensors\Turn off location =^> Enabled
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f
# Turn off Windows Error Reporting and stop it sending extra data or driver reports
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Disable Telemetry
reg add "HKEY_CURRENT_USER\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# lower-ram-usage
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "Win32_AutoGameModeDefaultProfile" /t REG_BINARY /d "01000100000000000000000000000000000000000000000000000000000000000000000000000000" /f
# lower-ram-usage
reg add "HKEY_CURRENT_USER\System\GameConfigStore" /v "Win32_GameModeRelatedProcesses" /t REG_BINARY /d "010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" /f
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\COMPONENTS\DerivedData\Components\amd64_microsoft-windows-c..lemetry.lib.cortana_31bf3856ad364e35_10.0.10240.16384_none_40ba2ec3d03bceb0" /v "f!dss-winrt-telemetry.js" /t REG_DWORD /d "0" /f
# INSANITY : writes into the Windows component store that updates are installed from, which can leave the POS unable to install updates
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\COMPONENTS\DerivedData\Components\amd64_microsoft-windows-c..lemetry.lib.cortana_31bf3856ad364e35_10.0.10240.16384_none_40ba2ec3d03bceb0" /v "f!proactive-telemetry-event_8ac43a41e5030538" /t REG_DWORD /d "0" /f
# INSANITY : writes into the Windows component store that updates are installed from, which can leave the POS unable to install updates
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\COMPONENTS\DerivedData\Components\amd64_microsoft-windows-c..lemetry.lib.cortana_31bf3856ad364e35_10.0.10240.16384_none_40ba2ec3d03bceb0" /v "f!proactive-telemetry-inter_58073761d33f144b" /t REG_DWORD /d "0" /f
# INSANITY : writes into the Windows component store that updates are installed from, which can leave the POS unable to install updates
# Remove Telemetry and Data Collection and Disable Cortana
reg add "HKEY_LOCAL_MACHINE\COMPONENTS\DerivedData\Components\amd64_microsoft-windows-c..lemetry.lib.cortana_31bf3856ad364e35_10.0.10240.16384_none_40ba2ec3d03bceb0" /v "f!proactive-telemetry.js" /t REG_DWORD /d "0" /f
# INSANITY : writes into the Windows component store that updates are installed from, which can leave the POS unable to install updates
# Disabling Windows AllowAutoUpdate
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\AllowAutoUpdate" /v "value" /t REG_DWORD /d "5" /f
# INSANITY : turns off automatic Windows updates, so the POS stops getting security fixes
# Disabling Windows AllowUpdateService
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\AllowUpdateService" /v "value" /t REG_DWORD /d "0" /f
# INSANITY : cuts the POS off from Windows Update, WSUS and the Store, so it never gets security fixes
# Maximize feature update duration (disables resuming updates from settings); Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\Pause" /v "value" /t REG_DWORD /d "1" /f
# INSANITY : pauses Windows Update, so the POS goes without security fixes
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\PauseFeatureUpdates" /v "value" /t REG_DWORD /d "1" /f
# INSANITY : pauses Windows Update, so the POS goes without security fixes
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\Update\PauseQualityUpdates" /v "value" /t REG_DWORD /d "1" /f
# INSANITY : pauses Windows Update, so the POS goes without security fixes
# Disable Defender Antivirus service automatic launch
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender" /v "ServiceStartStates" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\Accessibility" /v "Configuration" /t REG_SZ /d "2" /f
# Disable Edge update executable
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MicrosoftEdgeUpdate.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# INSANITY : stops Edge from ever updating, so the browser on the POS keeps every security hole it has
# Disable Defender Antivirus command-line utility
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MpCmdRun.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable "Windows Security Health Host" process
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SecurityHealthHost.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# INSANITY : stops the Windows Security service from ever starting, so the POS can no longer report its own security state
# Disable "Windows Security Service" service
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SecurityHealthService.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# INSANITY : stops the Windows Security service from ever starting, so the POS can no longer report its own security state
# Disable SmartScreen process
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\smartscreen.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# Disable automatically enabling Windows Update Medic Service
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\upfc.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# INSANITY : stops a Windows Update repair program from ever starting, so Windows Update cannot mend itself
# Disable "Windows Update Medic Service" (`WaaSMedicSvc`)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\WaaSMedicAgent.exe" /v "Debugger" /t REG_SZ /d "%SYSTEMROOT%\System32\taskkill.exe" /f
# INSANITY : stops a Windows Update repair program from ever starting, so Windows Update cannot mend itself
# Set Auto Logon
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v "AutoAdminLogon" /t REG_DWORD /d "1" /f
# INSANITY : signs in to Windows automatically, so anyone at the POS is let in without a password
# Require Ctrl+Alt+Del to sign in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v "DisableCAD" /t REG_DWORD /d "0" /f
# Enable SmartScreen warning dismissal for Store apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "PreventOverride" /t REG_DWORD /d "0" /f
# Stop Windows apps from accessing human interface devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\humanInterfaceDevice" /v "Value" /t REG_SZ /d "Deny" /f
# INSANITY : stops apps from reaching serial ports and HID devices, which can cut a POS app off from its payment terminal, scanner, printer or cash drawer
# Stop Windows apps from accessing the music library
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\musicLibrary" /v "Value" /t REG_SZ /d "Deny" /f
# Disable app access to serial ports
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\serialCommunication" /v "Value" /t REG_SZ /d "Deny" /f
# INSANITY : stops apps from reaching serial ports and HID devices, which can cut a POS app off from its payment terminal, scanner, printer or cash drawer
# Disable app access to USB devices
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\usb" /v "Value" /t REG_SZ /d "Deny" /f
# INSANITY : stops apps from reaching USB devices, which can cut a POS app off from its scanner or printer
# Stop Windows apps from accessing the camera
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Stop Windows Update from collecting hardware information
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# Disable the automatic driver search on the internet
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f
# Disable Windows Update driver installation wizard
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\DriverSearching" /v "DriverUpdateWizardWuSearchEnabled" /t REG_DWORD /d "0" /f
# Increasing the Icon Cache Size.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v "Max Cached Icons" /t REG_SZ /d "8192" /f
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
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Active Setup Temp Folders" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\RetailDemo Offline Content" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Windows10_Cleanup
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Defender" /v "StateFlags0001" /t REG_DWORD /d "2" /f
# Disable Windows Defender antivirus
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance" /v "Enabled" /t REG_DWORD /d "0" /f
# Don't show last logged-on user name.
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DontDisplayLastUserName" /t REG_DWORD /d "1" /f
# Disabling Windows Update...
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce" /v "DisableWUPostOOBE1" /t REG_SZ /d "reg add HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv /v Start /t REG_DWORD /d 4 /f" /f
# INSANITY : hides a command in a Run or RunOnce value, which runs at sign-in out of sight of every check
# Disabling Windows Update...
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce" /v "DisableWUPostOOBE2" /t REG_SZ /d "reg add HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\wuauserv /v Start /t REG_DWORD /d 4 /f" /f
# INSANITY : hides a command in a Run or RunOnce value, which runs at sign-in out of sight of every check
# Removing Give Access To, Share and Cast To Device from the Context Menu.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{7AD84985-87B4-4a16-BE58-8B72A5B390F7}" /t REG_SZ /d "Play to Menu" /f
# Disable Windows Update hardware information collection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WINEVT\Channels\Microsoft-Windows-DeviceSetupManager/Admin" /v "Enabled" /t REG_DWORD /d "0" /f
# Disable Windows Update driver installation wizard
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\DriverSearching" /v "DriverUpdateWizardWuSearchEnabled" /t REG_DWORD /d "0" /f
# Optimizing Taskbar Icons and Transparency.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\Dwm" /v "ForceEffectMode" /t REG_DWORD /d "1" /f
# Turn off Windows Error Reporting
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\Windows Error Reporting" /v "DontSendAdditionalData" /t REG_DWORD /d "1" /f
# Remove the Windows Insider Program page from Settings
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsSelfHost\UI\Visibility" /v "HideInsiderPage" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\PolicyState" /v "DeferFeatureUpdates" /t REG_DWORD /d "1" /f
# INSANITY : writes in Windows Update's own records that updates are deferred and paused, so they stay stopped and cannot be resumed from Settings
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\PolicyState" /v "DeferQualityUpdates" /t REG_DWORD /d "1" /f
# INSANITY : writes in Windows Update's own records that updates are deferred and paused, so they stay stopped and cannot be resumed from Settings
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\PolicyState" /v "FeatureUpdatesPaused" /t REG_DWORD /d "1" /f
# INSANITY : writes in Windows Update's own records that updates are deferred and paused, so they stay stopped and cannot be resumed from Settings
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\Settings" /v "PausedFeatureStatus" /t REG_DWORD /d "1" /f
# INSANITY : writes in Windows Update's own records that updates are deferred and paused, so they stay stopped and cannot be resumed from Settings
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UpdatePolicy\Settings" /v "PausedQualityStatus" /t REG_DWORD /d "1" /f
# INSANITY : writes in Windows Update's own records that updates are deferred and paused, so they stay stopped and cannot be resumed from Settings
# Maximize update pause duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "PauseFeatureUpdatesEndTime" /t REG_SZ /d "2963-01-17T00:00:00Z" /f
# INSANITY : pauses Windows Update for centuries, so the POS never gets security fixes
# Maximize update pause duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "PauseQualityUpdatesEndTime" /t REG_SZ /d "2963-01-17T00:00:00Z" /f
# INSANITY : pauses Windows Update for centuries, so the POS never gets security fixes
# Maximize update pause duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "PauseUpdatesExpiryTime" /t REG_SZ /d "2963-01-17T00:00:00Z" /f
# INSANITY : pauses Windows Update for centuries, so the POS never gets security fixes
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)QuickClean" /t REG_DWORD /d "0" /f
# Disabling Telemetry and Related Services
reg add "HKEY_LOCAL_MACHINE\Software\Piriform\CCleaner" /v "(Cfg)QuickCleanIpm" /t REG_DWORD /d "0" /f
# Privacy (optional) - Disable the camera.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Camera" /v "AllowCamera" /t REG_DWORD /d "0" /f
# Make websites ask before using your location in Microsoft Edge for all users
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultGeolocationSetting" /t REG_DWORD /d "3" /f
# Turn off address bar suggestions from local providers in Microsoft Edge
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "LocalProvidersEnabled" /t REG_DWORD /d "0" /f
# Disable Scareware Blocker Protection
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge" /v "ScarewareBlockerProtectionEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge - Default Settings (users can override)\Enable Translate =^> Disabled
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v "TranslateEnabled" /t REG_DWORD /d "0" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "1" /t REG_SZ /d "favorites" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "2" /t REG_SZ /d "settings" /f
# Group Policy ^> Computer Configuration\Administrative Templates\Microsoft Edge\Configure the list of types that are excluded from synchronization =^> favorites, settings, passwords, addressesAndMore, extensions, history, openTabs, collections
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled" /v "3" /t REG_SZ /d "passwords" /f
# Disable Edge automatic update checks
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "AutoUpdateCheckPeriodMinutes" /t REG_DWORD /d "0" /f
# INSANITY : keeps Edge from checking for or installing updates at any hour, so the browser on the POS keeps every security hole it has
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "UpdateDefault" /t REG_DWORD /d "0" /f
# INSANITY : stops Edge from ever updating, so the browser on the POS keeps every security hole it has
# Maximize Edge update suppression duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "UpdatesSuppressedDurationMin" /t REG_DWORD /d "1440" /f
# INSANITY : keeps Edge from checking for or installing updates at any hour, so the browser on the POS keeps every security hole it has
# Maximize Edge update suppression duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "UpdatesSuppressedStartHour" /t REG_DWORD /d "0" /f
# INSANITY : keeps Edge from checking for or installing updates at any hour, so the browser on the POS keeps every security hole it has
# Maximize Edge update suppression duration
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "UpdatesSuppressedStartMin" /t REG_DWORD /d "0" /f
# INSANITY : keeps Edge from checking for or installing updates at any hour, so the browser on the POS keeps every security hole it has
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{0D50BFEC-CD6A-4F9A-964C-C7416E3ACB10}" /t REG_DWORD /d "0" /f
# INSANITY : stops Edge from ever updating, so the browser on the POS keeps every security hole it has
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{2CD8A007-E189-409D-A2C8-9AF4EF3C72AA}" /t REG_DWORD /d "0" /f
# INSANITY : stops Edge from ever updating, so the browser on the POS keeps every security hole it has
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{56EB18F8-B008-4CBD-B6D2-8C97FE7E9062}" /t REG_DWORD /d "0" /f
# INSANITY : stops Edge from ever updating, so the browser on the POS keeps every security hole it has
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{65C35B14-6C1D-4122-AC46-7148CC9D6497}" /t REG_DWORD /d "0" /f
# INSANITY : stops Edge from ever updating, so the browser on the POS keeps every security hole it has
# Disable Edge WebView and WebView2 updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}" /t REG_DWORD /d "0" /f
# INSANITY : stops Edge from ever updating, so the browser on the POS keeps every security hole it has
# Disable Edge automatic updates across all channels
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{F3C4FE00-EFD5-403B-9569-398A20F1BA4A}" /t REG_DWORD /d "0" /f
# INSANITY : stops Edge from ever updating, so the browser on the POS keeps every security hole it has
# Set Blank Start Page
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\MicrosoftEdge\Internet Settings" /v "ProvisionedHomePages" /t REG_SZ /d "<about:blank>" /f
# Privacy - Change NTP server to pool.ntp.org
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\W32time\Parameters" /v "Type" /t REG_SZ /d "NTP" /f
# INSANITY : takes the clock off the domain and onto public time servers, so a POS in a domain can drift and fail to sign in
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowSignedFiles" /t REG_DWORD /d "0" /f
# INSANITY : blocks every Remote Desktop (.rdp) file, so a POS that runs its till program as a RemoteApp cannot start it
# Security - Disable and configure Windows Remote Desktop and Remote Desktop Services.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v "AllowUnsignedFiles" /t REG_DWORD /d "0" /f
# INSANITY : blocks every Remote Desktop (.rdp) file, so a POS that runs its till program as a RemoteApp cannot start it
# Disable Application Compatibility Engine
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\AppCompat" /v "DisableEngine" /t REG_DWORD /d "1" /f
# INSANITY : turns off the compatibility fixes Windows applies to older programs, which many POS programs and their drivers rely on
# Turn off AutoSuggest in address bars and the Run box
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Explorer\AutoComplete" /v "AutoSuggest" /t REG_SZ /d "no" /f
# Security - Disable Mobile Device Management (MDM) enrollment.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\MDM" /v "DisableRegistration" /t REG_DWORD /d "1" /f
# INSANITY : blocks the POS from enrolling in Intune or any other device management, so it cannot be managed remotely
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Gwx" /v "DisableGwx" /t REG_DWORD /d "1" /f
# Turn off passive connectivity tests, which breaks the internet connection status
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator" /v "DisablePassivePolling" /t REG_DWORD /d "1" /f
# Turn off linking this PC to a phone
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "EnableMmx" /t REG_DWORD /d "0" /f
# Disable the Windows 10 update and the advertising for Windows 10
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableOSUpgrade" /t REG_DWORD /d "1" /f
# Maximize feature update duration (disables resuming updates from settings); Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "Pause" /t REG_DWORD /d "1" /f
# INSANITY : pauses Windows Update, so the POS goes without security fixes
# Maximize update duration on older Windows versions
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "PauseDeferrals" /t REG_DWORD /d "1" /f
# INSANITY : pauses Windows Update, so the POS goes without security fixes
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "PauseFeatureUpdates" /t REG_DWORD /d "1" /f
# INSANITY : pauses Windows Update, so the POS goes without security fixes
# Maximize feature update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "PauseFeatureUpdatesPeriodInDays" /t REG_DWORD /d "365" /f
# INSANITY : pauses Windows Update, so the POS goes without security fixes
# Maximize quality update duration (disables resuming updates from settings)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "PauseQualityUpdates" /t REG_DWORD /d "1" /f
# INSANITY : pauses Windows Update, so the POS goes without security fixes
# General camera access
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v "Value" /t REG_SZ /d "Deny" /f
# Replace CMD with Powershell in Menu
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DontUsePowerShellOnWinX" /t REG_DWORD /d "0" /f
# Adding privacy settings in registry...
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\TimeZoneInformation" /v "TimeZoneKeyName" /t REG_SZ /d "Eastern Standard Time" /f
# INSANITY : sets one time zone for every POS wherever it stands, so receipts and records can carry the wrong time
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\EventLog-Security" /v "Start" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows event log that PCI DSS requires a POS to keep
# Disable logging
reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\WMI\Autologger\EventLog-System" /v "Start" /t REG_DWORD /d "0" /f
# INSANITY : turns off a Windows event log that PCI DSS requires a POS to keep
# Disabling Application Management
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppMgmt" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off Application Management, so programs deployed through Group Policy are no longer installed on the POS
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AssignedAccessManagerSvc" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off kiosk mode (Assigned Access), which POS devices often run in
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AudioEndpointBuilder" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off Windows audio, so the POS makes no sound at all
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ClipSVC" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off Store app licensing, so Store apps can stop opening
# Disabling Display Policy Service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DispBrokerDesktopSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling Distributed Transaction Coordinator
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MSDTC" /v "Start" /t REG_DWORD /d "4" /f
# Disable "Network List Service (NLS)" service (breaks connectivity status, network identification, network connection icon, connectivity with some Microsoft apps)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\netprofm" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off network awareness, so Windows and apps can lose track of the network and act as if there were no internet
# Disable "Network Location Awareness (NLA)" service (breaks auto-reconnect, connectivity status, network identification)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off network awareness, so Windows and apps can lose track of the network and act as if there were no internet
# Turn off the active Internet connectivity tests (NCSI)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d "0" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RasMan" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off the VPN service, so a POS that reaches head office over VPN loses that link
# Turn off the Radio Management service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RmSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disable task-scheduler service
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Schedule" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off Task Scheduler, which Windows Update, maintenance and many programs need in order to run
# OpenSSH Server - Enable
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\sshd" /v "Start" /t REG_DWORD /d "2" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Themes" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TokenBroker" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : breaks work and Microsoft account sign-in for apps such as Office, OneDrive and the Store
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WarpJITSvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wcncsvc" /v "Start" /t REG_DWORD /d "4" /f
# Disabling WLAN AutoConfig
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WlanSvc" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off Wi-Fi, so a POS on a wireless network loses its connection
# Disabling un-needed Services...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wsappx" /v "Start" /t REG_DWORD /d "4" /f
# INSANITY : turns off the service that installs and updates Store apps, which can break built-in apps and new user profiles
# Bypassing system requirements(on the setup image):
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Setup" /v "CmdLine" /t REG_SZ /d "X:\sources\setup.exe" /f
# INSANITY : sets a Windows Setup command meant for an installation image, so a POS that ever enters setup mode tries to start setup from a drive it does not have

# Disable ZIP functionality
regsvr32 /s /u zipfldr.dll
# INSANITY : removes the ZIP and CAB folder support built into Windows, so compressed files no longer open in File Explorer
# Use the pool.ntp.org time servers
w32tm /config /syncfromflags:manual /manualpeerlist:"0.pool.ntp.org 1.pool.ntp.org 2.pool.ntp.org 3.pool.ntp.org"
# INSANITY : takes the clock off the domain and onto public time servers, so a POS in a domain can drift and fail to sign in
