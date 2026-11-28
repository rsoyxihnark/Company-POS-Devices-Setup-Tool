# Changelog

## 1.11.0

- Added PosCompliance-MERGED.bat, one script with every command the clients agree on, each written once.
- Added PosCompliance-Conflicts.bat, listing each value the clients set in different ways, with the program behind each.
- PosCompliance-MERGED.bat gives a command that several clients name differently one name that covers all of them.

## 1.10.0

- swisstool now recognises DWT as client 8 and writes dwt.bat from the DWT zip file.
- chemo.bat and debotnet.bat now write a command that several settings share once, with each setting's name above it.
- dws.bat again marks the plain mistake in the Disable Windows Update setting.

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
