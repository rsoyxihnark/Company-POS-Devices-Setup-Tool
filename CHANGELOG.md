# Changelog

## 1.61.0

- chemo.bat is now written from Chemo 0.3.2.
- Skip the lock screen is no longer in chemo.bat, because Chemo 0.3.2 no longer has that setting.
- Turn off system sounds from Chemo now also turns off notification sounds.
- Turn off system sounds for notification sounds now reaches PosCompliance-MERGED.bat, T2-MERGED.bat and T2-ADDITIONALS.bat.
- Skip the lock screen in PosCompliance-Conflicts.bat is now set by 10 clients instead of 11, as Chemo 0.3.2 no longer sets it.

## 1.60.2

- swisstool now writes a misspelled key or value name exactly as the program has it, unless that address could never exist.
- A stray space at either end of a value name is now kept as the program has it.
- Disable Handwriting Error Reports from PrivateWin10 now writes the HandwritingErrorReport key as PrivateWin10 has it.
- Replace CMD with Powershell in Menu now writes DontUserPowerShellOnWinx as WinPurify has it.
- Disabling Windows Update... now writes DisbaleWUPostOOBE1 and DisbaleWUPostOOBE2 as tiny11builder has them.
- Disable System Restore now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Replace CMD with Powershell in Menu, Don't allow SpyNet and System Restore now go to T2-Conflicts.bat for their misspelled values.
- Disabling user activity uploading and No Auto updates now go to T2-Conflicts.bat for their misspelled values.
- Disable Handwriting Error Reports for the misspelled HandwritingErrorReport key now goes to T2-Conflicts.bat.
- Disable Chrome AI Features now reaches T2-ADDITIONALS.bat, because the Tier 2 script misspells GenAILocalFoundationalModelSettings for Chrome.

## 1.60.1

- A misspelled command of ours now goes to T2-Conflicts.bat exactly as it is, so it is decided by hand.
- Adding privacy respecting user defaults... for the misspelled HarvestContact value now goes to T2-Conflicts.bat.
- Adding privacy settings in registry... for the misspelled HibernteEnabled value now goes to T2-Conflicts.bat.
- Adding privacy settings in registry... for the misspelled PcaSvc\Start key now goes to T2-Conflicts.bat.
- fsvc, a misspelled service name, now goes to T2-Conflicts.bat.

## 1.60.0

- Every .bat file swisstool writes is now plain English text and no longer starts with chcp 65001 >nul.
- Letters outside English are now written as their English equivalents, such as a curly quote as a straight one.
- Remove "Ask Copilot" From Context Menu and Disable access to the browser's language list now use straight quotes.
- T2-ADDITIONALS.bat now keeps the setting name above a command whose key or value name is a GUID, a user SID or a number.
- Delete the dmwappushsvc telemetry service now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Delete Keylogger and Telemetry for the Diagnostics Tracking Service now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Microsoft OneDrive for the OneSyncSvc_Session1 service now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling un-needed Services... for the TapiSvr service now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.

## 1.59.0

- T2-ADDITIONALS.bat now holds the commands alone, without the setting name above each one, while T2-MERGED.bat keeps the setting names.
- Commands that only do nothing on Windows no longer carry an incorrection note or go to PosCompliance-Conflicts.bat for that reason alone.
- Adding privacy respecting user defaults... now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Adding privacy settings in registry... now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Delete Keylogger and Telemetry now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Delete pagefiles on shutdown now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Delete the dmwappushsvc telemetry service now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Device History now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disable Game DVR and Game Bar now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disable Location now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disable Remote Assistance Connections to This Computer now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disable suggested apps in Windows Ink Workspace now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disable Telemetry now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disable WiFi Sense now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disable window Aero Shake now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disable Windows Telemetry now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disable Windows Update Sharing now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disabling Telemetry and Related Services now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Disabling un-needed Services... now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Enable legacy balloon Notifications now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Fast access for OneDrive and Telemetry now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- FixSearchBar and Search Bar Fix now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- fsvc now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- lower-ram-usage now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Microsoft OneDrive now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Mozilla Firefox: Telemetry now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Remove preinstalled apps except Photos, Calculator, Store now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Security - Disable projecting (Connect) to the device, and require a pin for pairing. now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Turn off Bing in Windows search by policy now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- turn off smartscreen filter now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Use Windows Photo Viewer to open photo files now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- Windows update sharing now goes to PosCompliance-MERGED.bat instead of PosCompliance-Conflicts.bat.
- 34 commands that moved to PosCompliance-MERGED.bat now also reach T2-MERGED.bat and T2-ADDITIONALS.bat.
- lower-ram-usage now reaches T2-Conflicts.bat.
- Disable Telemetry for the dmwappushservice service under HKEY_CURRENT_USER now reaches T2-Conflicts.bat.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer add Advanced User Accounts or the classic Personalization panel to the Control Panel.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove Home from the File Explorer navigation pane.
- T2-MERGED.bat, T2-ADDITIONALS.bat and T2-Conflicts.bat no longer touch SmartScreen, the phishing filter or cookies.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear the Edge browsing history on exit.
- T2-MERGED.bat, T2-ADDITIONALS.bat and T2-Conflicts.bat no longer touch location settings.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer hide the password reveal button.
- T2-MERGED.bat, T2-ADDITIONALS.bat and T2-Conflicts.bat no longer turn off translation in Edge or Firefox.

## 1.58.0

- T2-MERGED.bat now opens with the Tier 2 script Absolutism_Script_v2026.12.06-POS.bat.
- 184 commands that Tier 2 script v2026.12.06 now gives itself are no longer repeated in T2-MERGED.bat and T2-ADDITIONALS.bat.
- Piriform CCleaner Telemetry now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disable CCleaner data collection now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.

## 1.57.2

- A command that touches a setting the Tier 2 script has commented out under another path now goes to T2-Conflicts.bat.
- Disable synchronization of data using Microsoft sync services now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.

## 1.57.1

- Clearing Visual Studio licenses now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disable WGA check at logon now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning off the Application Experience event logs now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning off Adobe updates now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Blocking every Edge Update install, WebView2 included, now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Start Menu Previous Layout - Enable now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning off the Windows Backup service now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Update Medic Service Plugins now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Resetting the WinHTTP proxy now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling automatic installation of Windows updates now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Securing system services now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Patching Web Proxy Auto Discovery now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Explorer/IE/LockScreen/StartMenu/PushNotification ads now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Checking Search privacy settings for the lock screen and web search now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling EDGE/Chrome browser notifications now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Shared Experience for cloud managed updates now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Wi-Fi Sense now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling CEIP, SQMClient, UEV, AppCompat agents now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Application Compatibility telemetry now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Unattended Settings - Error Reporting/CEIP now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Web Content Evaluation (SmartScreen) now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Cloud Consumer/Experience Features now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling P2P Windows Update sharing now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Checking diagnostic SettingsRequest agents now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling diagnostic tracking Tenants / Heartbeats now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling auto-Recommended-Updates install now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling remote Scripted Diagnostics Provider query now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Checking Error Reporting privacy settings now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Windows 11 Upgrade now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling Peernet now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling system telemetry now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Changing default telemetry proxy to localhost now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Fixing Bluetooth pairing now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Fixing LAN/network connectivity for the EapHost service now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Disabling TCP heuristics now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- netsh TCP and Teredo commands that two settings set differently now go to PosCompliance-Conflicts.bat instead of PosCompliance-MERGED.bat.
- Registering and unregistering the Windows Defender shellext.dll now go to PosCompliance-Conflicts.bat instead of PosCompliance-MERGED.bat.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer hold netsh or regsvr32 commands that two settings disagree on.
- donotspy11.bat now notes that its service and Remote Assistance settings under HKEY_CURRENT_USER have no effect.
- DoNotSpy11's service and Remote Assistance settings under HKEY_CURRENT_USER now go to PosCompliance-Conflicts.bat.
- The T2 files no longer hold DoNotSpy11's service and Remote Assistance settings under HKEY_CURRENT_USER.

## 1.57.0

- swisstool now recognises Blackbird as client 50 and writes blackbird.bat from its script.
- swisstool now leaves out ipconfig /release and ipconfig /renew, which change the computer's IP address.
- swisstool now leaves out every tskill command, which closes a running program.
- swisstool now leaves out attrib, which changes file attributes such as read-only.
- swisstool now also fixes handwritting to handwriting in a setting name.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Blackbird settings.
- T2-MERGED.bat, T2-ADDITIONALS.bat and T2-Conflicts.bat now follow the Blackbird settings in PosCompliance-MERGED.bat.

## 1.56.14

- Switching Outlook to the new Outlook now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Stopping apps from running in the background now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Stopping Windows apps from accessing email now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Hiding Edge tabs in Alt+Tab now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning off the location sensor now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Microsoft Handwriting Error Reports now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.

## 1.56.13

- Setting Google as the default search in Internet Explorer now goes to T2-Conflicts.bat instead of being left out of the T2 files.
- Setting the Internet Explorer search page to Google in T2-Conflicts.bat now carries a note saying it changes the web search engine.
- Creating the empty Office 10.0, Internet Explorer 7 and System policies keys now goes to T2-Conflicts.bat instead of being left out.
- Creating the empty DriverSearching, Firefox extensions and OneDrive policy keys now goes to T2-Conflicts.bat instead of being left out.
- Fast access for SkyDrive now goes to T2-Conflicts.bat instead of being left out of the T2 files.
- Changing when User Account Control notifies you about changes now goes to T2-Conflicts.bat instead of being left out.
- Clearing the Local Security Authority protection policy now goes to T2-Conflicts.bat instead of being left out of the T2 files.
- Clearing the policy that combines taskbar buttons now goes to T2-Conflicts.bat instead of being left out of the T2 files.
- Clearing the Task view button or window shake policies for all users now goes to T2-Conflicts.bat instead of being left out.
- Resetting how the Downloads folder groups files and folders now goes to T2-Conflicts.bat instead of being left out.
- Removing the 32-bit Internet Explorer SmartScreen Filter component now goes to T2-Conflicts.bat instead of being left out.
- Removing the Security and Maintenance desktop features now goes to T2-Conflicts.bat instead of being left out of the T2 files.

## 1.56.12

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer write commands that only create an empty registry key.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer apply Post actions, which add Sophia Script to the notification senders.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer set Google as the default search in Internet Explorer.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Windows Spotlight in Settings or hide the Windows Spotlight desktop icon.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off suggested content, tips about Windows or app suggestions in the Start menu.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear the policy that combines taskbar buttons.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear the taskbar position or Task view button policies for all users.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear the File Explorer ribbon or window shake policies for all users.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear the Local Security Authority protection policy.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change when User Account Control notifies you about changes to your computer.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer reset the Caps Lock key setting.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change how files and folders are grouped in the Downloads folder.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer hide Extract all from the Windows Installer (.msi) context menu.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer set Windows Console Host as the default terminal app.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear the DNS-over-HTTPS policies.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove the Security and Maintenance Control Panel applet or desktop features.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Security and Maintenance push notifications for all users.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove the SmartScreen or Internet Explorer SmartScreen Filter components.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Defender Application Guard remote configuration.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer hide sections, buttons or pages in Windows Security.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change or turn off Defender Antivirus scheduled scans, scan CPU usage or scan history.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change or turn off Defender security intelligence (signature) updates.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Defender Antivirus intrusion prevention, protocol recognition or auto-exclusions.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Defender Antivirus archive, email or network file scanning.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Microsoft Active Protection Service (MAPS) or sample submission.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Defender Antivirus cloud protection or behavior monitoring.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change how the Defender Antivirus service starts, including at boot and in Safe Mode.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn on the Defender Antivirus process sandbox.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Defender Antivirus interface, its settings or its notifications.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Defender Antivirus telemetry, tracing or its Windows event log.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer purge items from the Defender Antivirus quarantine folder automatically.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off SmartScreen Enhanced Phishing Protection or its notifications.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove the SmartScreen Enhanced Phishing Protection background services.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer set the SmartScreen App Install Control to allow apps from anywhere.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer let users dismiss Edge SmartScreen warnings for sites and files.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the outdated Internet Explorer SmartScreen in every security zone.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off insecure ciphers, hashes and protocols such as RC4, DES, MD5, SSL 3.0 and TLS 1.0.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn on the TLS 1.3 and DTLS 1.2 protocols.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer require strong Diffie-Hellman or RSA keys.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off insecure renegotiation.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off WDigest Negotiate.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer set Windows Update deadlines and grace periods for restarts.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop Windows Update forcing a restart while users are signed in.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer defer Windows feature upgrades or change the branch readiness level.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear the feature and quality update deferral periods.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop Windows Update downloading drivers.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop updates installing on shutdown or restart.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the automatic install of minor updates.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop Windows setup (OOBE) going online.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the multimedia scheduling priorities for audio, games, playback and other tasks.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the default USB and processor power settings.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer select which items Disk Cleanup removes.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer apply Disable Windows Effects.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove the Desktop, Documents, Downloads, Music, Pictures or Videos folder from This PC.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer add Open with Notepad, Copy To Folder or Move To Folder to the context menu.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove Edit with Notepad, Edit with Paint or Edit with Photos from the context menu.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove NVIDIA Control Panel or the compatibility item from the context menu.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove the Last Used Files and Folders View from File Explorer.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer reset File Explorer to use the same view for every folder.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer always show the .lnk extension on shortcuts.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer set the NoThumbnailCache policy that turns off the thumbnail cache.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Active Desktop.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer apply Fast access for SkyDrive.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Widgets Board, widgets on the lock screen or news and interests.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Dynamic Lighting.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Notification center.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the Edge policy that forces synchronization of browser data.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the legacy Microsoft Edge compatibility list or clear its browsing history on exit.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear deprecated Brave, Chrome and Edge policies.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer apply Prevent installation of New Outlook, which stops Windows Mail running.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the outdated Snipping Tool.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer point SQM telemetry at 127.0.0.1.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Messaging cloud sync.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the Windows Error Reporting consent.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off automatic language detection when indexing.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Windows startup sound.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer use the dark theme for apps.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer set RegDone or unregister licdll.dll and regwizc.dll.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the compatibility telemetry task or the upgrade eligibility setting.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off or delete the Help and Support, Troubleshooting and Windows Insider services.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Diagnostic Service Host or Diagnostic System Host services.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Wi-Fi Direct Services Connection Manager service.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the System Events Broker, tile data or WAP push services.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the mobile media serial number or WEP host services.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the AppModel and Audio event loggers.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Teredo or ISATAP tunnel adapters.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer flush the DNS cache.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the Windows Connect Now settings.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the prompt for a new network location.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer deny 32-bit apps general access to the microphone.

## 1.56.11

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Security and Maintenance push and taskbar notifications.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Defender Antivirus or Windows Security taskbar notifications.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Security and Maintenance Control Panel applet or desktop features.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the outdated Windows Defender Security Center interface.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove Scan with Defender from the context menu.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Defender Antivirus remote configuration, remote commands or WMI management.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Defender Shell Service or Defender Antivirus service communication with apps.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Defender Application Guard or Defender for Endpoint remote configuration.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off SmartScreen integrations, Enhanced Phishing Protection or the outdated Internet Explorer SmartScreen Filter.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove KeePassXC, MSN Messenger or ctfmon.exe from the startup programs.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear the taskbar position, File Explorer ribbon, Task view button or window shake policies.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear the policy that removes the Microsoft Store.

## 1.56.10

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer restore Windows Photo Viewer, open pictures with it or change its file associations.
- T2-Conflicts.bat no longer sets image preview to open in Windows Photo Viewer.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer apply Disable Windows Defender, which stops Microsoft Defender acting on threats and running scheduled scans.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Microsoft Defender network protection or potentially unwanted app (PUA) protection.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Tamper Protection.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Defender Antivirus telemetry or its remote experimentation and configurations.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Defender Antivirus Extended Cloud Check, aggressive cloud protection or Block at First Sight.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer hide Windows Defender threat history from users who are not administrators.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change whether search is shown on the taskbar.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Microsoft feature trials (experimentation).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer leave drivers out of Windows quality updates.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer maximize the feature and quality update duration or the update duration on older Windows versions.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Windows Update hardware information collection.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer deny apps access to the downloads folder.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer disable access to the camera, microphone, location info, radios or notifications.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer disable access to contacts, calendar, call history, email, messaging, tasks or account info.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer disable access to diagnostic data or sync with devices.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the thumbnail cache for all users.

## 1.56.9

- Turning off virtualization-based security (VBS) or System Guard startup verification now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning on System Guard Secure Launch now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Removing the Program Compatibility tab from file properties now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning off the compatibility scan for backed up applications now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning off wireless display (Miracast) now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning off the Windows Update driver download server or automatic driver installs now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning off the AutoLogger now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Creating the Microsoft Defender Policy Manager key now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Stopping Windows from restarting by itself after updates now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Turning off Smart Glass now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.
- Bringing back the old Windows clock and calendar now goes to T2-Conflicts.bat instead of T2-MERGED.bat and T2-ADDITIONALS.bat.

## 1.56.8

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the display scaling (DPI) settings.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop Paint, Photos and Settings running in the background.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer open Task Manager on the Startup tab.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the File Explorer Favorites privacy setting.
- T2-Conflicts.bat no longer sets the Internet Explorer start page to DuckDuckGo.
- T2-Conflicts.bat no longer changes the recommended troubleshooting preference (WindowsMitigation).

## 1.56.7

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Microsoft Edge sync, sign-in or saving passwords.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the Microsoft Edge work or school profile or Google Cast settings.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Windows Hello biometrics.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer defer Windows upgrades or turn off scheduled updates and automatic Microsoft Store updates.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop Windows from repairing itself from Windows Update.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Windows Update sharing (Delivery Optimization) or automatic driver updates.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer hide the number of unread mails on the sign-in screen.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the Storage Sense notification setting.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Shared experiences, Nearby sharing, Phone Link or the Start menu Phone Companion.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the location and location sensor settings.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off notifications, balloon tips or the suggestions shown in Settings.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer create the empty policy keys of Some Settings Are Managed Fix.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer bring back the Windows 7 taskbar clock and calendar.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer hide the Cortana button or change which mode Windows opens in when you sign in.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the thumbnail cache or the search assistant.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn on the File Explorer touch improvements.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer replace the Windows spotlight wallpaper or turn off the lock screen slideshow.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop apps using the microphone, camera, contacts, calendar or pictures.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop apps using passkeys, Wi-Fi information, Wi-Fi Direct or presence sensing.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop apps making phone calls or reading call history, tasks, notifications or account info.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop apps using the Windows generative AI models or custom sensors.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off SmartScreen for the current user.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Remote Desktop warnings for unsigned .rdp files.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off automatic updates of speech data.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Bluetooth advertising or Windows experimentation.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change how detailed the data usage view is.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer create empty .bmp, .gif, .ico, .jpeg, .jpg, .png and .tiff file type keys.

## 1.56.6

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer clear history lists for Cleaning Up Install Files and Cleaning Up the Image or Clear Adobe recent file history.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove Send to, Take ownership or New Compressed (zipped) Folder from the right-click menu.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove Install for .cab files.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove Windows Photo Viewer from Open with.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off all Windows Security or all Security and Maintenance notifications, or Microsoft Defender push notifications.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer delete the browser add-on entries of the Microsoft Defender AMSI provider.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer let Microsoft Defender real-time protection scan files in one direction only.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Microsoft Data Loss Prevention service (MDDlpSvc).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer undo a Tier 2 script setting, such as the notification area, taskbar search or active hours.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer reset the lock screen background settings.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer create a C:\W10-Backgrounds folder.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove Steam from the startup programs.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn on Recall snapshot saving.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer hide HomeGroup from the File Explorer navigation pane for 32-bit programs.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove the Customize tab from folder properties.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change the Windows Update setting IsConvergedUpdateStackEnabled.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer run System File Checker (sfc /scannow).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer remove the Windows product key from the registry.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop apps from taking screenshots or capturing the screen.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the WMI Performance Adapter (wmiApSrv) or Performance Counter DLL Host (PerfHost).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off toast notifications for every app.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer give anonymous NFS users the root user and group IDs.
- T2-Conflicts.bat no longer holds deletes that would wipe what the Tier 2 script sets, such as its services or advertising ID.
- A delete of a value the Tier 2 script sets under a related path, such as a policy key, now goes to T2-Conflicts.bat.
- Fixed PosCompliance-MERGED.bat and T2-ADDITIONALS.bat writing a command two or three times when its setting names were too long.
- Fixed the Windows-Optimize-Debloat setting Cleaning Up Install Files and Cleaning Up the Image being spelled Cleanining.

## 1.56.5

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer tell Microsoft Defender to take no action on the threats it finds.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Microsoft Defender real-time protection, behavior monitoring or script scanning.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer delete the Microsoft Defender AMSI provider or its minifilter driver setting.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Microsoft Security drivers MsSecCore, MsSecFlt and MsSecWfp.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop Microsoft Defender scanning downloads over 1 KB, archives or packed programs.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop Microsoft Defender from ever calling its security intelligence out of date.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Microsoft Defender event log.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer point the calculator at a Win32 Calculator (win32calc.exe) that is not installed.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Enterprise App Management Service (EntAppSvc).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer delete the Shared PC Account Manager service (shpamsvc).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer run every service in one shared host process (SvcHostSplitThresholdInKB).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer carry Disable automatic update of the root certificates.
- The Windows10Fixup command for the Telephony service now notes it names TapiSvr, a service Windows does not have, and goes to PosCompliance-Conflicts.bat.

## 1.56.4

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer add Reboot to Recovery to This PC.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Antimalware Scan Interface (AMSI) for the current user.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer delete the COM registrations of Windows Security and Security and Maintenance.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer delete the COM registrations of the Windows Update Medic Service (WaaSMedicSvc).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the passive connectivity tests that show the internet connection status.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Bluetooth, its services or Windows apps' access to Bluetooth devices.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off Windows Updates or stretch quality updates to their longest deferral.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop devices installing extra vendor software such as Razer apps automatically.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer change how negative amounts of money are shown (iNegCurr).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer hide every Settings page but Home.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer lower the attachment risk level.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer add Command line prompt, Take Ownership or Device Manager to the right-click menu.
- T2-MERGED.bat, T2-ADDITIONALS.bat and T2-Conflicts.bat no longer carry Some Settings Are Managed Fix.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Windows Push Notifications service.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off reserved storage for updates.

## 1.56.3

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer set the Windows Setup CmdLine meant for an installation image.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer write into the Windows component store (COMPONENTS).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer pause Windows Update or turn it off, such as with AllowUpdateService 0.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer keep Edge from checking for or installing updates.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer deny apps access to serial ports and HID devices.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Application Compatibility Engine.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer delete what Windows Security uses to report the security state of the POS.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer block every Remote Desktop (.rdp) file.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer block enrollment in Intune or other device management (MDM).
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the Application Management (AppMgmt) service.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer carry the ready-made Start menu, Night light and Focus assist data under CloudStore.

## 1.56.2

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer stop ten Windows Defender, Windows Security and System Guard programs from starting.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer delete Windows COM registrations under Interface, TypeLib and AppID.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the SHA-1 hash in SCHANNEL.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off JavaScript and ActiveX controls in the Internet zone.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer overwrite MitigationOptions with ResetSystemMitigations.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer turn off the defragsvc, camsvc and DevQueryBroker services.

## 1.56.1

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer carry the five NtpClient values of Privacy - Change NTP server to pool.ntp.org.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer run w32tm /config /update and w32tm /resync.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer defer feature updates by 365 days through PolicyManager.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer block automatic installation of Edge Dev.
- T2-MERGED.bat and T2-ADDITIONALS.bat no longer delete the Nla\Cache\Intranet key that Windows uses to recognise networks.

## 1.56.0

- T2-MERGED.bat and T2-ADDITIONALS.bat no longer carry commands that would cripple a POS, such as turning off Task Scheduler or audio.

## 1.55.4

- Fixed T2-MERGED.bat and T2-ADDITIONALS.bat keeping a command that sets a value against the Tier 2 script under another hive, such as HKEY_CURRENT_USER.
- Fixed T2-MERGED.bat and T2-ADDITIONALS.bat keeping a command that sets a value against the Tier 2 script in its policy key or the key that policy governs.
- Fixed T2-MERGED.bat and T2-ADDITIONALS.bat keeping a command that sets a value against the Tier 2 script in a policy's Recommended key.

## 1.55.3

- swisstool now writes every registry command without /reg:32 or /reg:64.
- A command a program runs with /reg:32 on a key Windows keeps apart for 32-bit programs is now written with WOW6432Node in its path.
- Fixed a client's .bat file and PosCompliance-MERGED.bat writing the same value twice when one command carried /reg:32 or /reg:64 and another did not.
- Fixed T2-ADDITIONALS.bat writing a value again that the Tier 2 script already sets, when our command named it with /reg:32 on a key Windows shares.

## 1.55.2

- swisstool now writes a change a program makes only on some Windows builds or editions plainly, without the reg query that reads the build or edition.
- A setting that sets a value differently on different Windows builds or editions now has each command marked, so it goes to PosCompliance-Conflicts.bat.
- The Windows build or edition mark on a command several settings share now names the setting it belongs to.
- swisstool now writes a loop that finds one service by its name as a plain command on that service's own key.
- swisstool now leaves out every other for /f loop, such as one over keys whose names differ from one computer to the next.
- PosCompliance-MERGED.bat, PosCompliance-Conflicts.bat, T2-MERGED.bat, T2-ADDITIONALS.bat and T2-Conflicts.bat no longer hold a reg query or a for /f loop.

## 1.55.1

- swisstool now writes registry commands as a plain reg add or reg delete, without a reg query checking for the key or value first.
- A reg query now stays in a client's .bat file only where it reads the Windows build or edition, or finds the keys a loop changes.
- Fixed PosCompliance-MERGED.bat and T2-ADDITIONALS.bat setting the same value twice when one program checked for it with reg query first.
- Fixed a reg query loop and a command that set a value differently under the same key both landing in PosCompliance-MERGED.bat.

## 1.55.0

- swisstool now writes T2-ADDITIONALS.bat with only the commands T2-MERGED.bat adds below the Tier 2 script.

## 1.54.0

- swisstool now recognises AntiTrack for Windows 10 as client 49 and writes antitrack_for_windows_10.bat from the program in its setup.
- swisstool now also fixes resert to reset and funcionality to functionality in a setting name.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the AntiTrack for Windows 10 settings.
- T2-MERGED.bat now follows the AntiTrack for Windows 10 settings in PosCompliance-MERGED.bat.

## 1.53.0

- swisstool now recognises Windows 10 Privacy Fixer as client 48 and writes windows_10_privacy_fixer.bat from its AutoIt script.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows 10 Privacy Fixer settings.
- T2-Conflicts.bat now follows the Windows 10 Privacy Fixer settings in PosCompliance-MERGED.bat.

## 1.52.0

- swisstool now recognises Remove Windows 10 Spying Features as client 47 and writes remove_windows_10_spying_features.bat from the program in its download.
- swisstool now also fixes Kelogger to Keylogger in a setting name.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Remove Windows 10 Spying Features settings.
- T2-Conflicts.bat now follows the Remove Windows 10 Spying Features settings in PosCompliance-MERGED.bat.

## 1.51.0

- swisstool now recognises WinPurify as client 46 and writes winpurify.bat from the program in its download.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the WinPurify settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the WinPurify settings in PosCompliance-MERGED.bat.

## 1.50.0

- swisstool now recognises Windows Privacy Tweaker as client 45 and writes windows_privacy_tweaker.bat from the program in its download.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows Privacy Tweaker settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the Windows Privacy Tweaker settings in PosCompliance-MERGED.bat.

## 1.49.0

- swisstool now recognises Abelssoft Win10PrivacyFix as client 44 and writes abelssoft_win10privacyfix.bat from the Win10PrivacyFix setup file.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Abelssoft Win10PrivacyFix settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the Abelssoft Win10PrivacyFix settings in PosCompliance-MERGED.bat.

## 1.48.0

- swisstool now recognises XP-AntiSpy as client 43 and writes xp_antispy.bat from the program in its English download.
- swisstool now also fixes Dont to Don't in a setting name.
- swisstool now also fixes authentification to authentication in a setting name.
- swisstool now also fixes Java Script to JavaScript in a setting name.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the XP-AntiSpy settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the XP-AntiSpy settings in PosCompliance-MERGED.bat.

## 1.47.0

- swisstool now recognises Debloat-Windows10 as client 42 and writes debloat_windows10.bat from its PowerShell script.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Debloat-Windows10 settings.
- T2-MERGED.bat now follows the Debloat-Windows10 settings in PosCompliance-MERGED.bat.

## 1.46.0

- swisstool now recognises CrapFixer as client 41 and writes crapfixer.bat from its Windows tweak database.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the CrapFixer settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the CrapFixer settings in PosCompliance-MERGED.bat.

## 1.45.1

- Client 1 Rohan is now called Spybot Anti-Beacon, and swisstool writes spybot_anti_beacon.bat for it instead of rohan.bat.
- The notes in PosCompliance-Conflicts.bat now name the Spybot Anti-Beacon rule set instead of the Rohan rule set.

## 1.45.0

- swisstool now recognises Windows10Privacy as client 40 and writes windows10privacy.bat from its Keep Minimal settings and its Tools tab.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows10Privacy settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the Windows10Privacy settings in PosCompliance-MERGED.bat.

## 1.44.0

- swisstool now recognises tiny11builder as client 39 and writes tiny11builder.bat from its app, tiny11maker.ps1 and tiny11Coremaker.ps1.
- swisstool now also fixes a misspelt Disable in a registry value name.
- swisstool now also fixes a misspelt word in a setting name.
- Fixed swisstool adding quotes inside a registry value that holds a reg command of its own.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the tiny11builder settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the tiny11builder settings in PosCompliance-MERGED.bat.

## 1.43.0

- swisstool now recognises Windows10Fixup as client 38 and writes windows10fixup.bat from its Fixup.ps1 script.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows10Fixup settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the Windows10Fixup settings in PosCompliance-MERGED.bat.

## 1.42.0

- swisstool now recognises windows-10-enhance-2 as client 37 and writes windows_10_enhance_2.bat from its PowerShell script.
- swisstool now also fixes a doubled space in a setting name.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the windows-10-enhance-2 settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the windows-10-enhance-2 settings in PosCompliance-MERGED.bat.

## 1.41.0

- swisstool now recognises windows-settings as client 36 and writes windows_settings.bat from its windows10.ps1 script and registry files.
- swisstool now also fixes Authenticacion to Authentication in a setting name.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the windows-settings settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the windows-settings settings in PosCompliance-MERGED.bat.

## 1.40.0

- swisstool now recognises Windows10-Privacy as client 35 and writes windows10_privacy.bat from its privacy and cleanup scripts.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows10-Privacy settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the Windows10-Privacy settings in PosCompliance-MERGED.bat.

## 1.39.0

- swisstool now recognises Windows-On-Reins as client 34 and writes windows_on_reins.bat from its wor.ps1 script.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows-On-Reins settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the Windows-On-Reins settings in PosCompliance-MERGED.bat.

## 1.38.0

- swisstool now recognises WindowsSpyBlocker as client 33 and writes windowsspyblocker.bat from its menus and settings.
- PosCompliance-Conflicts.bat now holds the WindowsSpyBlocker settings.

## 1.37.0

- swisstool now recognises BetterPrivacy as client 32 and writes betterprivacy.bat from its script and conf.json.
- swisstool now also fixes one drive to onedrive in a setting name.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the BetterPrivacy settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the BetterPrivacy settings in PosCompliance-MERGED.bat.

## 1.36.0

- swisstool now recognises WinSlap as client 31 and writes winslap.bat from its settings, scripts and start layout file.
- swisstool now also leaves out every winget command that installs or upgrades a program.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the WinSlap settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the WinSlap settings in PosCompliance-MERGED.bat.

## 1.35.0

- swisstool now recognises Windows10Tools as client 30 and writes windows10tools.bat from its scripts and registry files.
- swisstool now also leaves out every command that moves a file or folder.
- swisstool now also leaves out every command that creates a restore point.
- swisstool now also leaves out a del command that runs only when an if test passes.
- swisstool now reads which service a for loop deletes when its loop variable has one percent sign instead of two.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows10Tools settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the Windows10Tools settings in PosCompliance-MERGED.bat.

## 1.34.0

- swisstool now recognises Optimize-Offline as client 29 and writes optimize_offline.bat from its scripts and registry template.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Optimize-Offline settings.
- T2-MERGED.bat and T2-Conflicts.bat now follow the Optimize-Offline settings in PosCompliance-MERGED.bat.

## 1.33.0

- swisstool now recognises private-secure-windows as client 28 and writes private_secure_windows.bat from its group policies.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the private-secure-windows settings.
- T2-MERGED.bat and T2-Conflicts.bat now drop the commands that the private-secure-windows settings move to PosCompliance-Conflicts.bat.

## 1.32.0

- Tier2-Originals now holds the Tier 2 script exactly as the company sent it.
- swisstool now writes T2-MERGED.bat: the Tier 2 script unchanged, with every PosCompliance-MERGED.bat command that agrees with it below.
- swisstool now writes T2-Conflicts.bat with every PosCompliance-MERGED.bat command that would overrule the Tier 2 script.
- T2-Conflicts.bat stops as soon as it starts, so running it by mistake changes nothing.
- T2-MERGED.bat does not repeat a PosCompliance-MERGED.bat command the Tier 2 script already gives.
- T2-MERGED.bat leaves out every PosCompliance-MERGED.bat command that touches a setting the Tier 2 script has commented out.

## 1.31.0

- swisstool now recognises Windows-Optimize-Debloat as client 27 and writes windows_optimize_debloat.bat from its script and group policies.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows-Optimize-Debloat settings.

## 1.30.0

- swisstool now recognises the Windows 10 Privacy and Shit script from Pastebin as client 26 and writes windows_10_privacy_and_shit.bat.
- swisstool now also fixes Removeing to Removing in a setting name.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows 10 Privacy and Shit settings.

## 1.29.0

- swisstool now recognises the Sophia Script for Windows archive as client 25 and writes sophia_script_for_windows.bat from its ten editions.
- swisstool now writes a command again under a second comment line when all of its setting names do not fit on one.
- PosCompliance-Conflicts.bat now gets every auditpol command for an audit subcategory that settings set in different ways.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Sophia Script for Windows settings.

## 1.28.0

- swisstool now recognises the Windows 10 Privacy Guide web page as client 24 and writes windows_10_privacy_guide.bat from its commands.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows 10 Privacy Guide settings.

## 1.27.0

- swisstool now recognises Windows-10-batch-optimizer as client 23 and writes windows_10_batch_optimizer.bat from its Win10optimizer.bat.
- swisstool now fixes a stray space around a quoted service name.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows-10-batch-optimizer settings.

## 1.26.0

- swisstool now recognises Windows-10-Hardening as client 22 and writes windows_10_hardening.bat from its all.bat.
- windows_10_hardening.bat also holds the optional settings that Windows-10-Hardening ships turned off in all.bat.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows-10-Hardening settings.

## 1.25.0

- swisstool now recognises Win10-Initial-Setup-Script as client 21 and writes win10_initial_setup_script.bat from its Win10.psm1 functions.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Win10-Initial-Setup-Script settings.
- A change Win10-Initial-Setup-Script makes only on some Windows builds or editions now checks the build or edition before it runs.
- swisstool now keeps a setting that writes a value on some Windows builds or editions and removes it on others.
- PosCompliance-Conflicts.bat now holds the bcdedit, reagentc and fsutil commands that two settings run in different ways.
- PosCompliance-Conflicts.bat now holds a registry change to an environment variable together with every setx of that variable.

## 1.24.0

- swisstool now recognises Windows10Debloater as client 20 and writes windows10debloater.bat from its buttons and Individual Scripts.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows10Debloater settings.

## 1.23.0

- PosCompliance-Conflicts.bat now says how many clients set each value, such as (set by 3 clients), instead of naming them.
- PosCompliance-Conflicts.bat now calls the DiagTrack setting Turn off Connected User Experiences and Telemetry, the DiagTrack service.

## 1.22.0

- swisstool now recognises Debloat-Windows-10 as client 19 and writes debloat_windows_10.bat from its scripts.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Debloat-Windows-10 settings.
- Fixed swisstool naming WinUtil in its error about a windows10-debloat script with an unclosed bracket.

## 1.21.0

- swisstool now recognises windows10-debloat as client 18 and writes windows10_debloat.bat from its 2.3 scripts.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the windows10-debloat settings.
- Fixed chemo.bat also setting IsPromoted on the NotifyIconSettings key itself instead of only on each tray icon.

## 1.20.0

- swisstool now recognises Win10BloatRemover as client 17 and writes win10bloatremover.bat from its 5.0 source.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Win10BloatRemover settings.

## 1.19.2

- Fixed PosCompliance-MERGED.bat writing values marked as plainly wrong; they now wait in PosCompliance-Conflicts.bat.

## 1.19.1

- Fixed PosCompliance-MERGED.bat writing values whose type no program states or a note calls wrong; they now wait in PosCompliance-Conflicts.bat.
- chemo.bat, privatezilla.bat and rohan.bat now mark every value whose type or form the program does not give, so the owner can decide it.
- Fixed swisstool writing a service set to start delayed as a plain automatic start; it now stops with an error instead.
- Fixed swisstool being able to drop invisible characters or letter case from a value's data instead of writing it as the program has it.

## 1.19.0

- swisstool now recognises WinUtil as client 16 and writes winutil.bat from winutil.ps1.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the WinUtil settings.

## 1.18.0

- swisstool now recognises O&O ShutUp10 as client 15 and writes oo_shutup10.bat from OOSU10.exe.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the O&O ShutUp10 settings.

## 1.17.0

- swisstool now recognises Privatezilla as client 14 and writes privatezilla.bat from its settings and its scripts.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Privatezilla settings.

## 1.16.1

- chemo.bat no longer writes Turn off hibernation or Use the High performance power plan, which change power settings with powercfg.
- privacy_sexy.bat no longer runs dism or powercfg, and no longer turns the Volume Shadow Copy service off.
- PosCompliance-MERGED.bat no longer holds the dism, powercfg and Volume Shadow Copy service lines.

## 1.16.0

- swisstool now recognises Bloatynosy as client 13 and writes bloatynosy.bat from its WinRules.ini and its Gaming and Privacy packs.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Bloatynosy settings.

## 1.15.0

- swisstool now recognises privacy.sexy as client 12 and writes privacy_sexy.bat from its windows.yaml rule set.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the privacy.sexy settings.

## 1.14.1

- donotspy11.bat now marks the DenyAllGPState line in Disable OneDrive, which denies access to all removable storage.
- privatewin10.bat now marks the Disable Teredo Tunneling line as a network setting rather than a privacy one.

## 1.14.0

- swisstool now recognises DoNotSpy11 as client 11 and writes donotspy11.bat from the DoNotSpy11 setup file.
- ashampoo_antispy.bat now marks the DODownloadMode line that writes to a Delivery Optimization key Windows does not read.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the DoNotSpy11 settings.

## 1.13.0

- swisstool now recognises PrivateWin10 as client 10 and writes privatewin10.bat from the PrivateWin10 setup file.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the PrivateWin10 settings.

## 1.12.1

- PosCompliance-Conflicts.bat now stops as soon as it starts, so running it by mistake changes nothing.
- DWT is now called DisableWinTracking, and its file is now disablewintracking.bat in the #8 - DisableWinTracking folder.
- disablewintracking.bat now notes that DisableWinTracking greys out Windows Defender collection and never applies it.

## 1.12.0

- swisstool now recognises Windows 10 Dominator as client 9 and writes windows_10_dominator.bat from the Dominator10 zip file.
- PosCompliance-MERGED.bat and PosCompliance-Conflicts.bat now hold the Windows 10 Dominator settings.

## 1.11.1

- Every command in every .bat file now has a single comment line, holding the names of all the settings it serves.
- ashampoo_antispy.bat, dwt.bat and wpd.bat no longer write group or choice names such as Disable Feature #1, Delete or Custom switch.
- PosCompliance-Conflicts.bat now names the programs behind each value on the same line as its setting name.
- Fixed dws.bat writing HKEY_LOCALMACHINE instead of HKEY_LOCAL_MACHINE in its Windows Defender keys.
- Fixed dws.bat writing Thelemetry instead of Telemetry in the Delete Keylogger and Telemetry setting.
- Fixed ashampoo_antispy.bat writing Microsoft One Drive instead of Microsoft OneDrive.
- Fixed rohan.bat writing TelemetryDeviceHealthEnabled with two invisible characters inside it.
- Fixed dwt.bat writing doubled backslashes inside two service keys.

## 1.11.0

- Added PosCompliance-MERGED.bat, one script with every command the clients agree on, each written once.
- Added PosCompliance-Conflicts.bat, listing each value the clients set in different ways, with the program behind each.
- PosCompliance-MERGED.bat gives a command that several clients name differently one name that covers all of them.

## 1.10.0

- swisstool now recognises DWT as client 8 and writes dwt.bat from the DWT zip file.
- chemo.bat and debotnet.bat now write a command that several settings share once, with each setting's name above it.

## 1.9.5

- chemo.bat, debotnet.bat, dws.bat and w10privacy.bat now run every registry delete before any registry add.
- debotnet.bat now writes a command that a Debotnet setting repeats only once.
- debotnet.bat now writes the registry key in quotes in every service loop.
- ashampoo_antispy.bat, w10privacy.bat and wpd.bat now list the setting names above a shared command alphabetically.

## 1.9.4

- chemo.bat, debotnet.bat and dws.bat now list registry commands by full key path, HKEY_CURRENT_USER before HKEY_LOCAL_MACHINE.

## 1.9.3

- debotnet.bat and dws.bat now write every registry key and value name in quotes, such as /v "AITEnable".

## 1.9.2

- debotnet.bat and dws.bat now write every registry value in quotes, such as /d "0".
- chemo.bat, debotnet.bat and dws.bat now write registry hives by their full names, such as HKEY_LOCAL_MACHINE instead of HKLM.

## 1.9.1

- swisstool now deletes and stops a client's services through the registry instead of with sc delete and net stop.
- debotnet.bat and dws.bat now mark each service name in the client's rule set that no Windows service carries, and leave it as it is.
- dws.bat now writes a command that a DWS setting repeats only once.

## 1.9.0

- swisstool now recognises DWS as client 7 and writes dws.bat from the DWS zip file.

## 1.8.0

- swisstool now recognises Chemo as client 5 and writes chemo.bat from Chemo.exe.

## 1.7.0

- swisstool now recognises Debotnet as client 6 and writes debotnet.bat from the Debotnet package, without the Ninite apps scripts.

## 1.6.1

- ashampoo_antispy.bat now marks each place where the client's rule set has a plain mistake, and leaves the value as it is.

## 1.6.0

- swisstool now recognises Ashampoo AntiSpy as client 4 and writes ashampoo_antispy.bat from Ashampoo_AntiSpy.exe.

## 1.5.0

- swisstool now recognises WPD.app as client 3 and writes wpd.bat from the WPD zip file.

## 1.4.1

- swisstool's client scripts are now named by client number, such as # 1 Rohan.py.

## 1.4.0

- swisstool now recognises W10Privacy.de as client 2 and writes w10privacy.bat from the W10Privacy setup file.
- Every command swisstool writes now has the setting's own English name on the line above it.
- Client folders now carry the client's ID, so Rohan's files live in the #1 - Rohan folder.

## 1.3.1

- swisstool now turns off a client's services through the registry instead of with sc stop and sc config.
- swisstool now sorts every list it writes into a client's .bat file alphabetically.

## 1.3.0

- Added swisstool, which recognises a client's rule set file and writes that client's .bat file from it.
- Rohan is client 1 in swisstool, and everything made for Rohan now lives in the # Rohan folder.

## 1.2.2

- rohan.bat now marks each place where the Spybot Anti-Beacon rule set has a mistake, and leaves the value as it is.

## 1.2.1

- Fixed rohan.bat not writing every Spybot Anti-Beacon value exactly as the rule set has it.

## 1.2.0

- Added rohan.bat, which applies every Spybot Anti-Beacon rule in one run: registry and services.

## 1.0.0

- Added the Spybot Anti-Beacon Group Policy templates (ADMX and ADML) for the Update, Hosts and Immunisation settings.
