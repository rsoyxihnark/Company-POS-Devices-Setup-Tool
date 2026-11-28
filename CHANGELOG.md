# Changelog

## 1.4.0

- swisstool now recognises W10Privacy.de as client 2 and writes w10privacy.bat from the W10Privacy setup file.
- Every command swisstool writes now has the setting's own English name and category on the line above it.
- Client folders now carry the client's ID, so Rohan's files live in the #1 - Rohan folder.

## 1.3.1

- swisstool now turns off a client's services through the registry instead of with sc stop and sc config.
- swisstool now sorts every list it writes into a client's .reg and .bat files alphabetically.

## 1.3.0

- Added swisstool, which recognises a client's rule set file and writes that client's .reg and .bat files from it.
- Rohan is client 1 in swisstool, and everything made for Rohan now lives in the # Rohan folder.

## 1.2.2

- rohan.reg and rohan.bat now mark each place where the Spybot Anti-Beacon rule set has a mistake, and leave the value as it is.
- Fixed rohan.bat writing the Firefox setting browser.startup.homepage_override.mstone differently from the Spybot Anti-Beacon rule set.

## 1.2.1

- Fixed rohan.reg and rohan.bat not writing every Spybot Anti-Beacon value exactly as the rule set has it.

## 1.2.0

- Added rohan.bat, which applies every Spybot Anti-Beacon rule in one run: registry, services, tasks, firewall, hosts and browsers.

## 1.1.0

- Added rohan.reg, which applies every Spybot Anti-Beacon registry immunisation and browser setting in one import.

## 1.0.0

- Added the Spybot Anti-Beacon Group Policy templates (ADMX and ADML) for the Update, Hosts and Immunisation settings.
