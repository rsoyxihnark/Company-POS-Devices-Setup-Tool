chcp 65001 >nul
# Add End task to the taskbar
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" /v "TaskbarEndTask" /t REG_DWORD /d "1" /f
# Block apps hidden in your PC's firmware
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager" /v "DisableWpbtExecution" /t REG_DWORD /d "1" /f
# Bring back the full right-click menu
reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /v "" /t REG_SZ /d "" /f
# Combine taskbar buttons only when it's full
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarGlomLevel" /t REG_DWORD /d "1" /f
# Combine taskbar buttons only when it's full
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "MMTaskbarGlomLevel" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetComplianceDeadlineForQU" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineForQualityUpdates" /t REG_DWORD /d "30" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineGracePeriod" /t REG_DWORD /d "7" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineNoAutoRebootForQualityUpdates" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "SetComplianceDeadlineForFU" /t REG_DWORD /d "1" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineForFeatureUpdates" /t REG_DWORD /d "30" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineGracePeriodForFeatureUpdates" /t REG_DWORD /d "7" /f
# Delay restarts after updates
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "ConfigureDeadlineNoAutoRebootForFeatureUpdates" /t REG_DWORD /d "1" /f
# Don't lower other sounds during calls
reg add "HKEY_CURRENT_USER\Software\Microsoft\Multimedia\Audio" /v "UserDuckingPreference" /t REG_DWORD /d "3" /f
# Hide recent items in Start
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start" /v "ShowRecentSection" /t REG_DWORD /d "0" /f
# Hide recent items in Start
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackDocs" /t REG_DWORD /d "0" /f
# Hide recent items in Start
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "HideRecentlyAddedApps" /t REG_DWORD /d "1" /f
# Hide recent items in Start
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ShowOrHideMostUsedApps" /t REG_DWORD /d "2" /f
# Hide the search box and Task View
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d "0" /f
# Hide the search box and Task View
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowTaskViewButton" /t REG_DWORD /d "0" /f
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.BingNews' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.BingSearch' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.BingWeather' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.Copilot' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Clipchamp.Clipchamp' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.Getstarted' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.MicrosoftOfficeHub' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.MicrosoftSolitaireCollection' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.PowerAutomateDesktop' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.WindowsFeedbackHub' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'MicrosoftTeams' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'MSTeams' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.549981C3F5F10' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.Windows.DevHome' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.windowscommunicationsapps' } | Remove-AppxProvisionedPackage -Online"
# Keep removed apps from coming back
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq 'Microsoft.WindowsMaps' } | Remove-AppxProvisionedPackage -Online"
# Keep the hardware clock in UTC
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\TimeZoneInformation" /v "RealTimeIsUniversal" /t REG_DWORD /d "1" /f
# Lock after 15 minutes away
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "SCRNSAVE.EXE" /t REG_SZ /d "%SystemRoot%\system32\scrnsave.scr" /f
# Lock after 15 minutes away
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "ScreenSaveActive" /t REG_SZ /d "1" /f
# Lock after 15 minutes away
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "ScreenSaveTimeOut" /t REG_SZ /d "900" /f
# Lock after 15 minutes away
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v "ScreenSaverIsSecure" /t REG_SZ /d "1" /f
# Make your current network private
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetConnectionProfile | Where-Object { $_.NetworkCategory -eq 'Public' } | Set-NetConnectionProfile -NetworkCategory Private"
# Move taskbar icons to the left
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarAl" /t REG_DWORD /d "0" /f
# Remove Copilot and Windows AI
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSAIFabricSvc" /v "Start" /t REG_DWORD /d "4" /f
# Remove Copilot and Windows AI
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.Copilot')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove Copilot and Windows AI
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.MicrosoftOfficeHub')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove Copilot and Windows AI
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'MicrosoftWindows.Client.CoreAI')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove Copilot and Windows AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d "0" /f
# Remove Copilot and Windows AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d "1" /f
# Remove Copilot and Windows AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableClickToDo" /t REG_DWORD /d "1" /f
# Remove Copilot and Windows AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableSettingsAgent" /t REG_DWORD /d "1" /f
# Remove Copilot and Windows AI
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d "1" /f
# Remove Copilot and Windows AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableCocreator" /t REG_DWORD /d "1" /f
# Remove Copilot and Windows AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableGenerativeFill" /t REG_DWORD /d "1" /f
# Remove Copilot and Windows AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v "DisableImageCreator" /t REG_DWORD /d "1" /f
# Remove Copilot and Windows AI
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\WindowsNotepad" /v "DisableAIFeatures" /t REG_DWORD /d "1" /f
# Remove Home and Gallery
reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{f874310e-b6b7-47dc-bc84-b9e6b38f5903}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Remove Home and Gallery
reg add "HKEY_CURRENT_USER\Software\Classes\CLSID\{e88865ea-0e1c-4e20-9aa6-edcd0212c87c}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Remove Home and Gallery
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d "1" /f
# Remove OneDrive
taskkill /f /im "OneDrive.exe"
# Remove OneDrive
taskkill /f /im "FileCoAuth.exe"
# Remove OneDrive
if exist "%SystemRoot%\System32\OneDriveSetup.exe" "%SystemRoot%\System32\OneDriveSetup.exe" /uninstall
# Remove OneDrive
taskkill /f /im "OneDrive.exe"
# Remove OneDrive
taskkill /f /im "FileCoAuth.exe"
# Remove OneDrive
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v "DisableFileSyncNGSC" /t REG_DWORD /d "1" /f
# Remove OneDrive
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run" /v "OneDrive" /f
# Remove OneDrive
reg add "HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f
# Remove OneDrive
reg delete "HKEY_CLASSES_ROOT\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f
# Remove OneDrive
rd /s /q "%LOCALAPPDATA%\Microsoft\OneDrive"
# Remove OneDrive
rd /s /q "%ProgramData%\Microsoft OneDrive"
# Remove OneDrive
del /f /q "%APPDATA%\Microsoft\Windows\Start Menu\Programs\OneDrive.lnk"
# Remove OneDrive
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d = $env:OneDrive; if (-not $d) { $d = Join-Path $env:USERPROFILE 'OneDrive' }; if ((Test-Path $d) -and -not (Get-ChildItem -Force $d | Where-Object { $_.Name -ne 'desktop.ini' })) { Remove-Item -Recurse -Force $d; [Environment]::SetEnvironmentVariable('OneDrive', $null, 'User') }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.BingNews')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.BingSearch')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.BingWeather')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.Copilot')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Clipchamp.Clipchamp')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.Getstarted')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.MicrosoftOfficeHub')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.MicrosoftSolitaireCollection')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.PowerAutomateDesktop')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.WindowsFeedbackHub')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'MicrosoftTeams')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'MSTeams')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.549981C3F5F10')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.Windows.DevHome')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.windowscommunicationsapps')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove preinstalled apps
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.WindowsMaps')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove Widgets
taskkill /f /im "WidgetService.exe"
# Remove Widgets
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'Microsoft.WidgetsPlatformRuntime')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Remove Widgets
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($x in @(Get-AppxPackage -AllUsers -Name 'MicrosoftWindows.Client.WebExperience')) { if ($x.SignatureKind -eq 'System') { foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\' + $u.UserSecurityId.Sid + '\' + $x.PackageFullName) | Out-Null }; New-Item -Force -Path ('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\' + $x.PackageFamilyName) | Out-Null }; Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"
# Replace the Spotlight wallpaper
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\DesktopSpotlight\Settings" /v "EnabledState" /t REG_DWORD /d "0" /f
# Replace the Spotlight wallpaper
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers" /v "BackgroundType" /t REG_DWORD /d "0" /f
# Replace the Spotlight wallpaper
powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-Type -Name W -Namespace C -MemberDefinition '[DllImport(\"user32.dll\")] public static extern bool SystemParametersInfo(int a, int b, string c, int d);'; [C.W]::SystemParametersInfo(20, 0, (Join-Path $env:SystemRoot 'Web\Wallpaper\Windows\img0.jpg'), 3) | Out-Null"
# Require Ctrl+Alt+Del to sign in
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v "DisableCAD" /t REG_DWORD /d "0" /f
# Show all tray icons
for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\Control Panel\NotifyIconSettings" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "IsPromoted" /t REG_DWORD /d "1" /f
# Show file extensions, hidden files, and more
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideFileExt" /t REG_DWORD /d "0" /f
# Show file extensions, hidden files, and more
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d "1" /f
# Show file extensions, hidden files, and more
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\CabinetState" /v "FullPath" /t REG_DWORD /d "1" /f
# Show file extensions, hidden files, and more
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "HideDrivesWithNoMedia" /t REG_DWORD /d "0" /f
# Show file extensions, hidden files, and more
reg add "HKEY_CURRENT_USER\Software\Policies\Microsoft\Windows\Explorer" /v "ShowRunAsDifferentUserInStart" /t REG_DWORD /d "1" /f
# Skip the lock screen
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /t REG_DWORD /d "1" /f
# Stop devices from installing their own apps
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" /v "PreventDeviceMetadataFromNetwork" /t REG_DWORD /d "1" /f
# Stop Store apps running in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
# Stop Store apps running in the background
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f
# Trim background services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\CscService" /v "Start" /t REG_DWORD /d "4" /f
# Trim background services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Trim background services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\MapsBroker" /v "Start" /t REG_DWORD /d "3" /f
# Trim background services
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\StorSvc" /v "Start" /t REG_DWORD /d "3" /f
# Turn off animations
powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-Type -Name W -Namespace C -MemberDefinition '[DllImport(\"user32.dll\")] public static extern bool SystemParametersInfo(int a, int b, string c, int d);'; [C.W]::SystemParametersInfo(4163, 0, $null, 3) | Out-Null"
# Turn off animations
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "MinAnimate" /t REG_SZ /d "0" /f
# Turn off animations
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarAnimations" /t REG_DWORD /d "0" /f
# Turn off app recommendations
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f
# Turn off app recommendations
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
# Turn off app recommendations
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f
# Turn off app recommendations
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_IrisRecommendations" /t REG_DWORD /d "0" /f
# Turn off app recommendations
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Turn off app recommendations
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Turn off app recommendations
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
# Turn off hibernation
powercfg.exe /hibernate off
# Turn off hibernation
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FlyoutMenuSettings" /v "ShowHibernateOption" /t REG_DWORD /d "0" /f
# Turn off location tracking
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f
# Turn off location tracking
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "SensorPermissionState" /t REG_DWORD /d "0" /f
# Turn off location tracking
reg add "HKEY_LOCAL_MACHINE\SYSTEM\Maps" /v "AutoUpdateEnabled" /t REG_DWORD /d "0" /f
# Turn off location tracking
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lfsvc" /v "Start" /t REG_DWORD /d "4" /f
# Turn off lock screen tips
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenOverlayEnabled" /t REG_DWORD /d "0" /f
# Turn off lock screen tips
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
# Turn off mouse acceleration
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "0" /f
# Turn off mouse acceleration
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f
# Turn off mouse acceleration
reg add "HKEY_CURRENT_USER\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f
# Turn off Store results in search
if exist "%LOCALAPPDATA%\Packages\Microsoft.WindowsStore_8wekyb3d8bbwe\LocalState" if not exist "%LOCALAPPDATA%\Packages\Microsoft.WindowsStore_8wekyb3d8bbwe\LocalState\store.db" type nul >"%LOCALAPPDATA%\Packages\Microsoft.WindowsStore_8wekyb3d8bbwe\LocalState\store.db"
# Turn off Store results in search
if exist "%LOCALAPPDATA%\Packages\Microsoft.WindowsStore_8wekyb3d8bbwe\LocalState\store.db" icacls "%LOCALAPPDATA%\Packages\Microsoft.WindowsStore_8wekyb3d8bbwe\LocalState\store.db" /deny *S-1-1-0:F
# Turn off system sounds
reg add "HKEY_CURRENT_USER\AppEvents\Schemes" /ve /t REG_SZ /d ".None" /f
# Turn off system sounds
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem 'HKCU:\AppEvents\Schemes\Apps' | Get-ChildItem | ForEach-Object { $v = ''; $n = Join-Path $_.PSPath '.None'; if (Test-Path $n) { $v = [string](Get-Item $n).GetValue('') }; $c = Join-Path $_.PSPath '.Current'; if (-not (Test-Path $c)) { New-Item -Path $c -Force | Out-Null }; Set-Item -Path $c -Value $v }"
# Turn off system sounds
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Authentication\LogonUI\BootAnimation" /v "DisableStartupSound" /t REG_DWORD /d "1" /f
# Turn off system sounds
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\EditionOverrides" /v "UserSetting_DisableStartupSound" /t REG_DWORD /d "1" /f
# Turn off telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d "4" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy" /v "HasAccepted" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\Input\TIPC" /v "Enabled" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg add "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
# Turn off telemetry
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /f
# Turn off telemetry
setx POWERSHELL_TELEMETRY_OPTOUT "1" /M
# Turn off the Sticky Keys shortcut
powershell -NoProfile -ExecutionPolicy Bypass -Command "$k = 'HKCU:\Control Panel\Accessibility\StickyKeys'; $f = [int](Get-ItemProperty -Path $k).Flags; Set-ItemProperty -Path $k -Name Flags -Value ([string]($f -band -5))"
# Turn off transparency
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "EnableTransparency" /t REG_DWORD /d "0" /f
# Turn off web results in search
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d "0" /f
# Turn off web results in search
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "AllowSearchToUseLocation" /t REG_DWORD /d "0" /f
# Turn off web results in search
reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d "0" /f
# Unpin everything but File Explorer
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($i in (New-Object -ComObject Shell.Application).NameSpace('shell:AppsFolder').Items()) { if ($i.Path -ne 'Microsoft.Windows.Explorer') { foreach ($v in $i.Verbs()) { if ($v.Name.Replace('&','') -eq 'Unpin from taskbar') { $v.DoIt() } } } }"
# Unpin everything from Start
>"%ProgramData%\Chemo-StartPins.json" echo {"applyOnce":true,"pinnedList":[{}]}
# Unpin everything from Start
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ConfigureStartPins" /t REG_DWORD /d "1" /f
# Unpin everything from Start
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ConfigureStartPinsJSON" /t REG_EXPAND_SZ /d "{\"applyOnce\":true,\"pinnedList\":[{}]}" /f
# Unpin everything from Start
timeout /t 30 /nobreak >nul
# Unpin everything from Start
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ConfigureStartPins" /f
# Unpin everything from Start
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "ConfigureStartPinsJSON" /f
# Unpin everything from Start
del "%ProgramData%\Chemo-StartPins.json"
# Use a 24-hour clock
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "sShortTime" /t REG_SZ /d "HH:mm" /f
# Use a 24-hour clock
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "sTimeFormat" /t REG_SZ /d "HH:mm:ss" /f
# Use dark mode
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "SystemUsesLightTheme" /t REG_DWORD /d "0" /f
# Use dark mode
reg add "HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "AppsUseLightTheme" /t REG_DWORD /d "0" /f
# Use the High performance power plan
powercfg.exe /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
# Use the same view for every folder
reg delete "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags" /f
# Use the same view for every folder
reg delete "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\BagMRU" /f
# Use the same view for every folder
reg add "HKEY_CURRENT_USER\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags\AllFolders\Shell" /v "FolderType" /t REG_SZ /d "NotSpecified" /f
# Use year-month-day dates
reg add "HKEY_CURRENT_USER\Control Panel\International" /v "sShortDate" /t REG_SZ /d "yyyy-MM-dd" /f
