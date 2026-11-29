chcp 65001 >nul
# Enable Edge PDF
reg delete "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Enable Edge PDF
reg delete "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Enable Edge PDF
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Enable Edge PDF
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Enable Edge PDF
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Enable Edge PDF
reg delete "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\46928bounde.EclipseManager_2.2.4.51_neutral__a5h4egax66k6y" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.MicrosoftOfficeHub_17.7909.7600.0_x64__8wekyb3d8bbwe" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.PPIProjection_10.0.15063.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.XboxGameCallableUI_1000.15063.0.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.BackgroundTasks\PackageId\Microsoft.XboxGameCallableUI_1000.16299.15.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.File\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\46928bounde.EclipseManager_2.2.4.51_neutral__a5h4egax66k6y" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\Microsoft.PPIProjection_10.0.15063.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\Microsoft.XboxGameCallableUI_1000.15063.0.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Launch\PackageId\Microsoft.XboxGameCallableUI_1000.16299.15.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.PreInstalledConfigTask\PackageId\Microsoft.MicrosoftOfficeHub_17.7909.7600.0_x64__8wekyb3d8bbwe" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\Microsoft.PPIProjection_10.0.15063.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\Microsoft.XboxGameCallableUI_1000.15063.0.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.Protocol\PackageId\Microsoft.XboxGameCallableUI_1000.16299.15.0_neutral_neutral_cw5n1h2txyewy" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# REMOVE BLOATWARE REGKEYS; Remove Bloatware RegKeys
reg delete "HKEY_CLASSES_ROOT\Extensions\ContractId\Windows.ShareTarget\PackageId\ActiproSoftwareLLC.562882FEEB491_2.6.18.18_neutral__24pqs290vpjk0" /f
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Remove Bloatware RegKeys script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Disable Last Used Files and Folders View
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3134ef9c-6b18-4996-ad04-ed5912e00eb5}" /f
# Disable Last Used Files and Folders View
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\HomeFolderDesktop\NameSpace\DelegateFolders\{3936E9E4-D92C-4EEE-A85A-BC16D5EA0819}" /f

# Stop Edge PDF
reg query "HKEY_CLASSES_ROOT\.pdf" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoOpenWith" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Edge PDF
reg query "HKEY_CLASSES_ROOT\.pdf" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Edge PDF
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoOpenWith" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Edge PDF
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithList" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Edge PDF
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoOpenWith" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Edge PDF
reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" >nul 2>&1 && (reg query "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" >nul 2>&1 || reg add "HKEY_CLASSES_ROOT\.pdf\OpenWithProgids" /v "NoStaticDefaultVerb" /t REG_SZ /d "" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type and no value here, so REG_SZ and an empty value were worked out for it
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Enable Edge PDF
reg query "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /ve /t REG_SZ /d "AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Enable Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# Stop Edge PDF
reg query "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" >nul 2>&1 && reg add "HKEY_CLASSES_ROOT\AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /ve /t REG_SZ /d "AppXd4nrz8ff68srnhf9t5a8sbjyar1cr723_" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the Stop Edge PDF script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here
# UNINSTALL ONEDRIVE; Uninstall OneDrive
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# UNINSTALL ONEDRIVE; Uninstall OneDrive
reg add "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# CORTANA; Disable Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# CORTANA; Enable Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# CORTANA; Disable Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# CORTANA; Enable Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# CORTANA; Disable Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# CORTANA; Enable Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# CORTANA; Disable Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# CORTANA; Enable Cortana
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES
reg add "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Set Explorers LaunchTo Computer
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# REVERT REGISTRY CHANGES
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Protect Privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People" /v "PeopleBand" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" /v "FirstRunSucceeded" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg query "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" >nul 2>&1 && reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Holographic" /v "FirstRunSucceeded" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DARK THEME
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DARK THEME
reg query "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" >nul 2>&1 && reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoTileApplicationNotification" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_CURRENT_USER\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoTileApplicationNotification" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots" /v "Value" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting" /v "Value" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config" /v "AutoConnectAllowedOEM" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# REVERT REGISTRY CHANGES
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" >nul 2>&1 || reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f
# Revert Changes; REVERT REGISTRY CHANGES
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# UNINSTALL ONEDRIVE
dir /b "%USERPROFILE%\OneDrive" 2>nul | findstr "^" >nul || (reg query "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" >nul 2>&1 || reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /v "OneDrive" /t REG_SZ /d "DisableFileSyncNGSC" /f)
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program writes a value named OneDrive holding the text DisableFileSyncNGSC, while the policy needs DisableFileSyncNGSC set to 1
# UNINSTALL ONEDRIVE
dir /b "%USERPROFILE%\OneDrive" 2>nul | findstr "^" >nul || reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\OneDrive" /v "OneDrive" /t REG_SZ /d "DisableFileSyncNGSC" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet
# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: the program writes a value named OneDrive holding the text DisableFileSyncNGSC, while the policy needs DisableFileSyncNGSC set to 1
# Revert Changes; REVERT REGISTRY CHANGES
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "DisableWebSearch" /t REG_DWORD /d "1" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# REVERT REGISTRY CHANGES
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" >nul 2>&1 || reg add "HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\MyComputer\NameSpace\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}" /f
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Policies\DataCollection" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
# Revert Changes; REVERT REGISTRY CHANGES
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "2" /f
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Revert Changes; REVERT REGISTRY CHANGES
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "2" /f
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d "4" /f
# DISABLE TELEMETRY / TASKS; Protect Privacy
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration" /v "Status" /t REG_DWORD /d "0" /f
# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: the program gives no type here, and PowerShell only writes REG_DWORD when the value does not exist yet
