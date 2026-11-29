chcp 65001 >nul
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\*\shell\runas" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\*\shell\TakeOwnership" /f
# enable-edge-pdf
reg delete "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# enable-edge-pdf
reg delete "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# enable-edge-pdf
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# enable-edge-pdf
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# enable-edge-pdf
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# enable-edge-pdf
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-MultiPrompt
reg delete "HKEY_CLASSES_ROOT\Directory\background\shell\00MenuMultiPrompt" /f
# remove-MultiPrompt
reg delete "HKEY_CLASSES_ROOT\Directory\ContextMenus\MenuMultiPrompt" /f
# remove-MultiPrompt
reg delete "HKEY_CLASSES_ROOT\Directory\shell\00MenuMultiPrompt" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\Directory\shell\runas" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\Directory\shell\TakeOwnership" /f
# remove-total-access
reg delete "HKEY_CLASSES_ROOT\dllfile\shell\runas" /f
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\46928bounde.EclipseManager_2.2.4.51_neutral__a5h4egax66k6y" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.MicrosoftOfficeHub_17.7909.7600.0_x64__8wekyb3d8bbwe" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.PPIProjection_10.0.15063.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.XboxGameCallableUI_1000.15063.0.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.XboxGameCallableUI_1000.16299.15.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.File\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\46928bounde.EclipseManager_2.2.4.51_neutral__a5h4egax66k6y" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\Microsoft.PPIProjection_10.0.15063.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\Microsoft.XboxGameCallableUI_1000.15063.0.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\Microsoft.XboxGameCallableUI_1000.16299.15.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.PreInstalledConfigTask\PackageId\Microsoft.MicrosoftOfficeHub_17.7909.7600.0_x64__8wekyb3d8bbwe" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\Microsoft.PPIProjection_10.0.15063.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\Microsoft.XboxGameCallableUI_1000.15063.0.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\Microsoft.XboxGameCallableUI_1000.16299.15.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-bloatware-regkeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.ShareTarget\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# disable-windows-defender
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "WindowsDefender" /f

# stop-edge-pdf
reg query "HKEY_CLASSES_ROOT\.pdf" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# stop-edge-pdf
reg query "HKEY_CLASSES_ROOT\.pdf" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# stop-edge-pdf
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# stop-edge-pdf
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# stop-edge-pdf
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# stop-edge-pdf
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# enable-edge-pdf
reg query "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /ve /t REG_SZ /d "AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# stop-edge-pdf
reg query "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /ve /t REG_SZ /d "AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# remove-onedrive
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# remove-onedrive
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\Control Panel\International\User Profile" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\Printers\Defaults" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Printers\Defaults" /v "NetID" /t REG_SZ /d "{00000000-0000-0000-0000-000000000000}" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\FlipAhead" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\FlipAhead" /v "FPEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\Main" /v "DoNotTrack" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\PhishingFilter" /v "EnabledV9" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\User\Default\SearchScopes" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppContainer\Storage\microsoft.microsoftedge_8wekyb3d8bbwe\MicrosoftEdge\User\Default\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Permissions\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# fix-privacy-settings
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "Disabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "FeatureManagementEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314559Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContentEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_" ^| findstr /v /i /l /e /c:"\LooselyCoupled"') do reg add "%%K" /v "InitialAppValue" /t REG_SZ /d "Unspecified" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# fix-privacy-settings
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_" ^| findstr /v /i /l /e /c:"\LooselyCoupled"') do reg add "%%K" /v "Type" /t REG_SZ /d "InterfaceClass" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# fix-privacy-settings
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_" ^| findstr /v /i /l /e /c:"\LooselyCoupled"') do reg add "%%K" /v "Value" /t REG_SZ /d "Deny" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "InitialAppValue" /t REG_SZ /d "Unspecified" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Type" /t REG_SZ /d "LooselyCoupled" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\LooselyCoupled" /v "Value" /t REG_SZ /d "Deny" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "BackupPolicy" /t REG_DWORD /d "60" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "DeviceMetadataUploaded" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "PriorLogons" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\AppSync" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\AppSync" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\DesktopTheme" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\DesktopTheme" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Language" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\PackageState" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\PackageState" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\StartLayout" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\StartLayout" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# fix-privacy-settings
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{09A47860-11B0-4DA5-AFA5-26D86198A780}\InprocServer32" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\{09A47860-11B0-4DA5-AFA5-26D86198A780}\InprocServer32" /ve /t REG_SZ /d "" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# fix-privacy-settings
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SpyNetReporting" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the script never takes ownership of this key before writing to it
# fix-privacy-settings
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Spynet" /v "SubmitSamplesConsent" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the script never takes ownership of this key before writing to it
# disable-edge-prelaunch; disable-prefetch-prelaunch
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v "AllowPrelaunch" /t REG_DWORD /d "0" /f
# disable-edge-prelaunch
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v "AllowTabPreloading" /t REG_DWORD /d "0" /f
# remove-default-apps
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# block-telemetry
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# optimize-windows-update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DODownloadMode" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-default-apps
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\WindowsStore" /v "AutoDownload" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender" /v "DisableRoutinelyTakingAction" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender\Real-Time Protection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows Defender\Real-Time Protection" /v "DisableRealtimeMonitoring" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# remove-onedrive
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\OneDrive" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# optimize-windows-update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /t REG_DWORD /d "2" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# optimize-windows-update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# optimize-windows-update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# optimize-windows-update
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallTime" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the key is never made and the value is only written where the key exists
# lower-ram-usage
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "67108864" /f
# disable-prefetch-prelaunch
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" /v "EnablePrefetcher" /t REG_DWORD /d "0" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\diagnosticshub.standardcollector.service" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\ndu" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NetTcpPortSharing" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteAccess" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\RemoteRegistry" /v "Start" /t REG_DWORD /d "4" /f
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SharedAccess" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TrkWks" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WbioSrvc" /v "Start" /t REG_DWORD /d "4" /f
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "AutorunsDisabled" /t REG_DWORD /d "3" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the script never takes ownership of this key before writing to it
# disable-windows-defender
reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v "Start" /t REG_DWORD /d "4" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the script gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: this collection leaves out the lib folder the W4RH4WK scripts import, so the script never takes ownership of this key before writing to it
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WMPNetworkSvc" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /v "Start" /t REG_DWORD /d "4" /f
# disable-services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /v "Start" /t REG_DWORD /d "4" /f

# ssd-tune
fsutil behavior set DisableLastAccess 1
# ssd-tune
fsutil behavior set EncryptPagingFile 0
