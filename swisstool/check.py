import argparse
import io
import os
import re
import subprocess
import sys
import tempfile
import tokenize
import unicodedata

import merge
import swisstool
import tier2

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DASHES = (chr(0x2013), chr(0x2014))
EMAIL = re.compile(r"[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)+")
LESSON = "Valuable-Run-Lesson:"
LIMIT = 248
RULES = "CLAUDE.md"
VIEWED = 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\v" /v "v" /t REG_DWORD /d "1" /f'
BROKEN = [
    'netsh advfirewall firewall add rule name="x" dir=out action=block',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\SharedAccess\\Parameters\\FirewallPolicy\\FirewallRules" /v "x" /t REG_SZ /d "x" /f',
    'route -p ADD 1.2.3.4 MASK 255.255.255.255 0.0.0.0',
    'ipconfig /release',
    'ipconfig /renew6',
    'findstr /c:"0.0.0.0 x" "%SystemRoot%\\System32\\drivers\\etc\\hosts" >nul || >>"%SystemRoot%\\System32\\drivers\\etc\\hosts" echo 0.0.0.0 x',
    'Remove-AppxPackage -Package x',
    '"%SystemRoot%\\System32\\OneDriveSetup.exe" /uninstall',
    'taskkill /f /im "x.exe"',
    'tskill x /a',
    'rename C:\\x y',
    'move "C:\\x.exe" "%userprofile%\\desktop"',
    'schtasks /Change /TN "\\x" /Disable',
    'del /f /q "C:\\x"',
    'rd /s /q "C:\\x"',
    'for /f "usebackq delims=;" %%A in (`dir /b /A:-D *.*`) do If %%~zA LSS 100000 del "%%A"',
    'powershell -NoProfile -Command "x"',
    'copy /y "%TEMP%\\x" "C:\\x"',
    'certutil -f -decode a b',
    '>"%ProgramData%\\x.json" echo {}',
    'if not exist "C:\\x" type nul >"C:\\x"',
    'echo "" > "C:\\x"',
    'copy /y x "C:\\x"',
    'curl.exe -L -o "x.zip" "https://example.com/x.zip"',
    'winget install --silent --accept-package-agreements --accept-source-agreements --id x.x',
    'start "" "x.exe"',
    'vssadmin delete shadows /all /Quiet',
    'Wmic.exe /Namespace:\\\\root\\default Path SystemRestore Call CreateRestorePoint "x", 100, 12',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\VSS" /v "Start" /t REG_DWORD /d "4" /f',
    'dism /online /Set-ReservedStorageState /State:Disabled /NoRestart',
    'powercfg.exe /hibernate off',
    'icacls "C:\\x" /deny *S-1-1-0:F',
    'attrib +r +s "C:\\x" /S /D',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\Shell Icons" /v "29" /t REG_SZ /d "x.ico" /f',
    'sc delete x',
    'net stop x',
    'sc config x start= disabled',
    'sc.exe config x depend= a/b',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\WindowsFirewall\\DomainProfile" /v "EnableFirewall" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\MpsSvc" /v "Start" /t REG_DWORD /d "4" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows Defender Security Center\\Firewall and network protection" /v "UILockdown" /t REG_DWORD /d "1" /f',
    'rundll32 "%PROGRAMFILES%\\x\\NVI2.DLL",UninstallPackage x',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\EdgeUpdateDev" /v "AllowUninstall" /t REG_DWORD /d "1" /f',
    'reg add HKLM\\SOFTWARE\\x /v y /t REG_DWORD /d 0 /f',
    'for /f %%I in (\'reg query "HKEY_LOCAL_MACHINE\\SOFTWARE" /k /f "x"\') do (reg delete %%I /f)',
    'reg add "HKEY_LOCALMACHINE\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\\\x" /v "y" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "Tele' + chr(0xAD) + 'metry" /t REG_DWORD /d "0" /f',
    'reg query "HKEY_LOCAL_MACHINE\\SOFTWARE\\q" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\q" /v "q" /t REG_DWORD /d "4" /f',
    'reg query "HKEY_LOCAL_MACHINE\\SOFTWARE\\q" /reg:64 >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\q\\r" /f /reg:64',
    'reg query "HKEY_CURRENT_USER\\SOFTWARE\\q" /v "q" >nul 2>&1 || reg add "HKEY_CURRENT_USER\\SOFTWARE\\q" /v "q" /t REG_SZ /d "" /f',
    'reg query "HKEY_CURRENT_USER\\SOFTWARE\\q" >nul 2>&1 && (reg query "HKEY_CURRENT_USER\\SOFTWARE\\q" /v "q" >nul 2>&1 || reg add "HKEY_CURRENT_USER\\SOFTWARE\\q" /v "q" /t REG_SZ /d "" /f)',
    'reg query "HKEY_CURRENT_USER\\SOFTWARE\\q" /v "q" 2>nul | findstr /i /e /c:"REG_SZ    x" >nul && reg delete "HKEY_CURRENT_USER\\SOFTWARE\\q" /v "q" /f',
    'for /f "tokens=3" %%B in (\'reg query "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion" /v "CurrentBuild" 2^>nul ^| findstr "REG_SZ"\') do if %%B GEQ 17763 reg add "HKEY_CURRENT_USER\\SOFTWARE\\b" /v "b" /t REG_DWORD /d "1" /f',
    'reg query "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\ProductOptions" /v "ProductType" 2>nul | findstr /i /e /c:"REG_SZ    WinNT" >nul && reg add "HKEY_CURRENT_USER\\SOFTWARE\\e" /v "e" /t REG_DWORD /d "1" /f',
    'for /f "delims=" %%K in (\'reg query "HKEY_LOCAL_MACHINE\\SOFTWARE\\loop" /k /f "app" 2^>nul ^| findstr /b /i "HKEY_"\') do reg add "%%K" /v "Off" /t REG_DWORD /d "1" /f',
    'for /f "delims=" %%K in (\'reg query "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services" /k /f "WpnUserService_" 2^>nul ^| findstr /b /i "HKEY_"\') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f',
    'for /f "delims=" %%K in (\'reg query "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services" /k /f "x" 2^>nul ^| findstr /b /i "HKEY_" ^| findstr /v /i "y"\') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f',
    'for /f "delims=" %%K in (\'reg query "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services" /k /f "x" 2^>nul ^| findstr /b /i "HKEY_"\') do (reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f & reg add "%%K" /v "x" /t REG_DWORD /d "1" /f)',
    VIEWED + " /reg:32",
    VIEWED + " /reg:64",
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\v" /v "v" /t REG_DWORD /d "1" /f /reg:32',
]
AS_IS = [
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\HandwritingErrorReport" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v " y" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "y " /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "DisbaleWUPostOOBE1" /t REG_SZ /d "0" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "DontUserPowerShellOnWinx" /t REG_DWORD /d "0" /f',
]
NOT_READ = [
    "Windows reads X from HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Y, not from this policy key",
    "the key repeats Microsoft, so Windows never reads this value",
    "the service is named dmwappushservice, so no service called dmwappushsvc exists",
    "the SID in this key belongs to one user on the PC the program was written on, so no user on this PC has it",
    "Windows reads Start as a value of the PcaSvc key, which the program also sets, so this makes a subkey named Start",
]
READ = [
    "0 turns Do Not Track off in Microsoft Edge, so websites are never asked to stop tracking",
    "Windows keeps MouseSpeed as text (REG_SZ), and the program writes it as a number (REG_DWORD)",
    "this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here",
    "Windows reads AutoEndTasks as a REG_SZ, as the program also writes it",
]
MISORDERED = [
    ['reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f', 'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "y" /f'],
    ['reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f', 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f'],
    ['reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /f', 'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\x" /f'],
    ['reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f', 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f'],
]
SOUND = [
    'reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\x" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\x" /v "Start" /t REG_DWORD /d "4" /f',
]

UNDONE = ['reg add "HKEY_CURRENT_USER\\SOFTWARE\\u" /v "u" /t REG_DWORD /d "1" /f', 'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\u" /v "u" /f']
BUILT = "for /f \"tokens=3\" %%B in ('reg query \"HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\" /v \"CurrentBuild\" 2^>nul ^| findstr \"REG_SZ\"') do if %%B "
STATION = 'reg query "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\ProductOptions" /v "ProductType" 2>nul | findstr /i /e /c:"REG_SZ    WinNT" >nul '
SERVICE_LOOP = 'for /f "delims=" %%K in (\'reg query "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services" /k /f "@" 2^>nul ^| findstr /b /i "HKEY_"\') do reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f'
PLAIN = [
    (BUILT + "GEQ 17763 " + SOUND[1], SOUND[1]),
    (BUILT + "GEQ 10240 if %%B LSS 22000 " + SOUND[1], SOUND[1]),
    (STATION + "&& " + SOUND[1], SOUND[1]),
    (STATION + "|| (" + SOUND[1] + ")", SOUND[1]),
    (SERVICE_LOOP.replace("@", "CDPUserSvc"), 'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\CDPUserSvc" /v "Start" /t REG_DWORD /d "4" /f'),
    (VIEWED + " /reg:32", VIEWED),
    ('reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\v" /v "v" /t REG_DWORD /d "1" /f /reg:32', 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\v" /v "v" /t REG_DWORD /d "1" /f'),
    ('reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Policies\\v" /v "v" /t REG_DWORD /d "1" /f /reg:32', 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Policies\\v" /v "v" /t REG_DWORD /d "1" /f'),
    ('reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\v" /v "v" /t REG_DWORD /d "1" /f /reg:64', 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\v" /v "v" /t REG_DWORD /d "1" /f'),
    ('reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\v" /v "v" /t REG_DWORD /d "1" /f /reg:32', 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\WOW6432Node\\v" /v "v" /t REG_DWORD /d "1" /f'),
    ('reg delete "HKEY_CLASSES_ROOT\\CLSID\\{v}" /f /reg:32', 'reg delete "HKEY_CLASSES_ROOT\\WOW6432Node\\CLSID\\{v}" /f'),
    ('reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Wow6432Node\\v" /f /reg:32', 'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Wow6432Node\\v" /f'),
    ('reg add "HKEY_CURRENT_USER\\SOFTWARE\\v" /v "v" /t REG_SZ /d "a /reg:32" /f /reg:64', 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\v" /v "v" /t REG_SZ /d "a /reg:32" /f'),
    ('reg query "HKEY_LOCAL_MACHINE\\SOFTWARE\\q" >nul 2>&1 && reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\q" /v "q" /t REG_DWORD /d "4" /f', 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\q" /v "q" /t REG_DWORD /d "4" /f'),
    ('reg query "HKEY_CURRENT_USER\\SOFTWARE\\q" >nul 2>&1 && (reg query "HKEY_CURRENT_USER\\SOFTWARE\\q" /v "q" >nul 2>&1 || reg add "HKEY_CURRENT_USER\\SOFTWARE\\q" /v "q" /t REG_SZ /d "" /f)', 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\q" /v "q" /t REG_SZ /d "" /f'),
]


MERGE_KEY = 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "%s" /f'
MERGE_ROWS = [
    merge.Row("A", ["Turn x off"], MERGE_KEY % 0, []),
    merge.Row("B", ["Disable x"], MERGE_KEY % 0, []),
    merge.Row("C", ["No x"], MERGE_KEY % 1, []),
    merge.Row("A", ["Shared z"], 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\z" /v "z" /t REG_DWORD /d "1" /f', []),
    merge.Row("B", ["Shared z"], 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Z" /v "z" /t REG_DWORD /d "1" /f', []),
    merge.Row("A", ["Only w", "Also w"], 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\w" /v "w" /t REG_DWORD /d "1" /f', []),
    merge.Row("A", ["Typed t"], 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\tt" /v "t" /t REG_DWORD /d "1" /f', []),
    merge.Row("B", ["Typed t"], 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\tt" /v "t" /t REG_SZ /d "1" /f', []),
    merge.Row("A", ["Guessed g"], 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\gg" /v "g" /t REG_DWORD /d "1" /f', [swisstool.GUESS + "sample"]),
    merge.Row("B", ["Guessed g"], 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\gg" /v "g" /t REG_DWORD /d "1" /f', []),
    merge.Row("A", ["Noted n"], 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\nn" /v "n" /t REG_SZ /d "0" /f', [swisstool.NOTE + "A writes 0 here as text (REG_SZ)"]),
    merge.Row("A", ["Noted v"], 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\vv" /v "v" /t REG_DWORD /d "1" /f', [swisstool.NOTE + "1 turns this on, the opposite of the setting name"]),
]


def merging():
    problems = []
    try:
        files = merge.build(MERGE_ROWS, {("Disable x", "Turn x off"): "Switch x off"}, ["A", "B", "C"])
    except ValueError as error:
        return ["merge.py fails on its own sample: " + str(error)[:160]]
    merged, conflicts = files[merge.MERGED].decode("utf-8"), files[merge.CONFLICTS].decode("utf-8")
    if "\\x" in merged or (MERGE_KEY % 0) not in conflicts or (MERGE_KEY % 1) not in conflicts:
        problems.append("merge.py lets a command the programs disagree on into PosCompliance-MERGED.bat")
    if "# Switch x off (set by 2 clients)\r\n" not in conflicts or "# No x (set by 1 client)\r\n" not in conflicts:
        problems.append("merge.py does not write each conflicting value under its own merged name and how many clients set it")
    if merged.count("\\z\"") != 1 or "# Shared z\r\nreg add" not in merged:
        problems.append("merge.py does not write a command two programs share once, under one name")
    start = conflicts.split("\r\n")[:2]
    if len(start) < 2 or not start[0].startswith("# ") or start[1] != "exit /b 1":
        problems.append("merge.py does not stop PosCompliance-Conflicts.bat at its start, under one comment line saying why")
    for spot in ("\\tt\"", "\\gg\"", "\\nn\"", "\\vv\""):
        if spot in merged or spot not in conflicts:
            problems.append("merge.py lets a value into PosCompliance-MERGED.bat that settings write in two types, that has no type from its program or that carries a note: " + spot)
    if "\\tt\" /v \"t\" /t REG_DWORD" not in conflicts or "\\tt\" /v \"t\" /t REG_SZ" not in conflicts or conflicts.count("\\gg\"") != 1:
        problems.append("merge.py does not write every way a value is set into PosCompliance-Conflicts.bat")
    if "# Also w; Only w\r\n" not in merged:
        problems.append("merge.py does not keep the names one program gives a command as they are")
    for first, second in (("bcdedit /set {current} nx OptIn", "bcdedit /set {current} nx OptOut"), ("bcdedit /set {current} x y", "bcdedit /deletevalue {current} x"), ("reagentc /enable", "reagentc /disable"), ('auditpol /set /subcategory:"{X}" /success:enable /failure:enable', 'auditpol /set /subcategory:"{X}" /success:disable /failure:disable'), ("fsutil behavior set x 1", BUILT + "GEQ 1 fsutil behavior set x 2"), ("netsh int tcp set global rss=enabled", "netsh interface tcp set global rss=disabled"), ("netsh int teredo set state disabled", "netsh interface teredo set state type=default"), ('regsvr32 "C:\\x.dll" /s', "regsvr32 /s /u c:\\x.dll")):
        try:
            apart = merge.build([merge.Row("A", ["One"], first, []), merge.Row("B", ["Two"], second, [])], {}, ["A", "B"])
        except ValueError as error:
            problems.append("merge.py fails on a command sample: " + str(error)[:160])
            continue
        if first in apart[merge.MERGED].decode("utf-8") or second in apart[merge.MERGED].decode("utf-8"):
            problems.append("merge.py lets two commands that set the same thing in different ways into PosCompliance-MERGED.bat: " + first)
    lengthy = 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\l" /v "l" /t REG_DWORD /d "1" /f'
    long_names = ["a" * 150, "b" * 150]
    try:
        merge.build([merge.Row("A", long_names, lengthy, [])], {}, ["A"])
        problems.append("merge.py does not ask for a merged name when the names one program gives a command do not fit on one comment line")
    except ValueError:
        pass
    try:
        text = merge.build([merge.Row("A", long_names, lengthy, [])], {tuple(long_names): "Long l"}, ["A"])[merge.MERGED].decode("utf-8")
        if text.count(lengthy) != 1 or "# Long l\r\n" + lengthy not in text or any(len(line) > LIMIT for line in text.split("\r\n")):
            problems.append("merge.py does not write a command once, under one merged name, when its setting names do not fit on one comment line")
    except ValueError as error:
        problems.append("merge.py fails on a sample whose setting names do not fit on one line: " + str(error)[:160])
    if once(sample([lengthy, lengthy])) != [lengthy]:
        problems.append("check.py does not notice a command written twice in one file")
    unset = 'reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\Session Manager\\Environment" /v "E" /f'
    try:
        apart = merge.build([merge.Row("A", ["Set e"], 'setx E "1" /M', []), merge.Row("B", ["Unset e"], unset, [])], {}, ["A", "B"])
        if "setx E" in apart[merge.MERGED].decode("utf-8") or unset in apart[merge.MERGED].decode("utf-8"):
            problems.append("merge.py does not treat a registry change to an environment variable and a setx of it as the same value")
    except ValueError as error:
        problems.append("merge.py fails on an environment variable sample: " + str(error)[:160])
    loop = 'for /f "delims=" %%K in (\'reg query "HKEY_CURRENT_USER\\SOFTWARE\\g" /k /f "*" 2^>nul ^| findstr /b /i "HKEY_"@\') do reg add "%%K" /v "v" /t REG_SZ /d "Deny" /f'
    inner = 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\g\\%s" /v "v" /t REG_SZ /d "%s" /f'
    skip = ' ^| findstr /v /i /l /e /c:"\\Kept"'
    for found, other, apart in ((loop.replace("@", ""), inner % ("app", "Allow"), True), (loop.replace("@", ""), inner % ("app", "Deny"), False), (loop.replace("@", skip), inner % ("Kept", "Allow"), False)):
        try:
            text = merge.build([merge.Row("A", ["All"], found, []), merge.Row("B", ["One"], other, [])], {}, ["A", "B"])
        except ValueError as error:
            problems.append("merge.py fails on a loop sample: " + str(error)[:160])
            continue
        if (found in text[merge.CONFLICTS].decode("utf-8") and other in text[merge.CONFLICTS].decode("utf-8")) != apart:
            problems.append("merge.py %s a loop that sets a value under keys it finds and a command for one of them: %s" % ("lets through" if apart else "stops", other[-60:]))
    try:
        merge.build(MERGE_ROWS, {}, ["A", "B", "C"])
        problems.append("merge.py does not refuse a shared command that has no merged name")
    except ValueError:
        pass
    return problems



T2_KEY = 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\t" /v "%s" /t REG_DWORD /d "%s" /f'
TIER2_SCRIPT = [
    "# A note of their own above a command",
    T2_KEY % ("same", 1),
    T2_KEY % ("theirs", 1),
    "#" + T2_KEY % ("shut", 1),
    '#reg add "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Sy" /v "Sync" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\dmwappushservice" /v "Start" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\TapiSrv" /v "Start" /t REG_DWORD /d "3" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\gone" /f',
    'reg add "HKEY_USERS\\S-1-5-21-1-2-3-1001\\SOFTWARE\\t" /v "user" /t REG_DWORD /d "1" /f',
    'sc config "held" start= demand',
    "sc stop halt",
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\kept\\inner" /v "x" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\loop\\my.app" /v "Off" /t REG_DWORD /d "0" /f',
    "bcdedit -set TESTSIGNING OFF",
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_USERS\\.DEFAULT\\Control Panel\\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d "2147483650" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\typed" /v "t" /t REG_SZ /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Edge" /v "SpellcheckEnabled" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\p" /v "p" /t REG_DWORD /d "1" /f /reg:32',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\p" /v "q" /t REG_DWORD /d "1" /f /reg:32',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\d" /v "d" /t REG_DWORD /d "1" /f',
    "pause",
]
TIER2_KEPT = [
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\halt" /v "Start" /t REG_DWORD /d "4" /f',
    T2_KEY % ("new", 1),
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Other" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f',
    'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Dsh" /v "Other" /f',
    'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Windows\\DriverSearching\\Other" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Other" /v "Sync" /t REG_DWORD /d "1" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\FolderDescriptions\\{12D4C69E-24AD-4923-BE19-31321C43A767}" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Internet Settings\\Zones\\3" /v "1806" /t REG_DWORD /d "0" /f',
]
TIER2_OPAQUE = TIER2_KEPT[-2:]
TIER2_ELSEWHERE = [
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Sy\\Recommended" /v "Sync" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Sy" /v "Sync" /t REG_DWORD /d "0" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Sy" /f',
]
TIER2_AGAINST = [
    T2_KEY % ("theirs", 0),
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\gone\\deep" /v "x" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\t" /v "user" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\held" /v "Start" /t REG_DWORD /d "4" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\kept" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\p" /v "p" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_CURRENT_USER\\Control Panel\\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d "2" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\typed" /v "t" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\DriverSearching" /v "DontSearchWindowsUpdate" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Edge\\Recommended" /v "SpellcheckEnabled" /t REG_DWORD /d "0" /f',
    'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Dsh" /v "AllowNewsAndInterests" /f',
    'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Windows\\DriverSearching" /f',
    'reg delete "HKEY_CURRENT_USER\\Control Panel\\Keyboard" /va /f',
]
TIER2_MISSPELLED = [
    'reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\dmwappushsvc" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\TapiSvr" /v "Start" /t REG_DWORD /d "3" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\Session Manager\\Power" /v "HibernteEnabled" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\System" /v "UploadUserActivities " /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\HandwritingErrorReport" /v "PreventHandwritingErrorReports" /t REG_DWORD /d "1" /f',
]
TIER2_INSANE = [
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\DeviceGuard" /v "Unlocked" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\WindowsUpdate\\UX\\Settings" /v "UxOption" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows\\DriverSearching" /v "DriverServerSelection" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Classes\\.txt" /f',
    'reg add "HKEY_CLASSES_ROOT\\giffile\\shell\\edit\\command" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Internet Explorer\\SearchScopes" /v "DefaultScope" /t REG_SZ /d "{89418666-DF74-4CAC-A2BD-B69FB4A0228A}" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Internet Explorer\\Main" /v "Search Page" /t REG_SZ /d "http://www.google.com" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\DriverSearching" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\CapabilityAccessManager\\ConsentStore\\email" /v "Value" /t REG_SZ /d "Deny" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Office\\16.0\\Outlook\\Preferences" /v "UseNewOutlook" /t REG_DWORD /d "1" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\Licenses\\E79B3F9C-6543-4897-BBA5-5BFB0A02BB5C" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\EdgeUpdate" /v "InstallDefault" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\AdobeARMservice" /v "Start" /t REG_DWORD /d "4" /f',
    'netsh winhttp reset proxy',
    'netsh int tcp set heuristics disabled',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\t" /v "theirs" /t REG_DWORD /d "2" /f',
]
TIER2_SANE = [
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\DeviceGuard" /v "Unlocked" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\WindowsUpdate\\UX\\Settings" /v "UxOption" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\EdgeUpdate" /v "InstallDefault" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\AdobeARMservice" /v "Start" /t REG_DWORD /d "2" /f',
    'netsh winhttp show proxy',
    'netsh int tcp set heuristics enabled',
]
T2_NTP = 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\W32time\\TimeProviders\\NtpClient" /v "%s" /t REG_DWORD /d "%s" /f'
T2_IFEO = 'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Image File Execution Options\\%s.exe" /v "Debugger" /t REG_SZ /d "%%%s%%\\System32\\taskkill.exe" /f'
T2_ZONE = 'reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Internet Settings\\Zones\\3" /v "%s" /t REG_DWORD /d "%s" /f'
T2_SERVICE = 'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\%s" /v "Start" /t REG_DWORD /d "%s" /f'
TIER2_UNWANTED = [
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\NetworkList\\Nla\\Cache\\Intranet" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Update\\DeferFeatureUpdatesPeriodInDays" /v "value" /t REG_DWORD /d "365" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\EdgeUpdate" /v "Install{0D50BFEC-CD6A-4F9A-964C-C7416E3ACB10}" /t REG_DWORD /d "0" /f',
    T2_NTP % ("CrossSiteSyncFlags", 2),
    T2_NTP % ("EventLogFlags", 0),
    T2_NTP % ("ResolvePeerBackoffMaxTimes", 7),
    T2_NTP % ("ResolvePeerBackoffMinutes", 15),
    T2_NTP % ("SpecialPollInterval", 1024),
    "w32tm /config /update",
    "w32tm /resync",
    T2_IFEO % ("MsMpEng", "SYSTEMROOT"),
    T2_IFEO % ("SecHealthUI", "windir"),
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\Interface\\{0E4BEB8C-6FBE-11D3-8A3E-00C04F8B6D7A}" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\Software\\Classes\\Wow6432Node\\AppID\\{2781761E-28E2-4109-99FE-B9D127C57AFE}" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\TypeLib\\{8C86F7C9-2E3D-4F7C-9E8B-1F2A3B4C5D6E}" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\SecurityProviders\\SCHANNEL\\Hashes\\SHA" /v "Enabled" /t REG_DWORD /d "0" /f',
    T2_ZONE % (1400, 3),
    T2_ZONE % (1201, 3),
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\Session Manager\\kernel" /v "MitigationOptions" /t REG_BINARY /d "00010100000000000000000000000000" /f',
    T2_SERVICE % ("defragsvc", 4),
    T2_SERVICE % ("camsvc", 4),
    T2_SERVICE % ("DevQueryBroker", 4),
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Run" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\Schedule" /v "Start" /t REG_DWORD /d "4" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\RunOnce" /v "Hidden" /t REG_SZ /d "reg add HKEY_LOCAL_MACHINE\\SOFTWARE\\h /f" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\Setup" /v "CmdLine" /t REG_SZ /d "X:\\sources\\setup.exe" /f',
    'reg add "HKEY_LOCAL_MACHINE\\COMPONENTS\\DerivedData\\Components\\sample" /v "f!sample.js" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Update\\AllowUpdateService" /v "value" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Update\\AllowAutoUpdate" /v "value" /t REG_DWORD /d "5" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Update\\PauseQualityUpdates" /v "value" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\WindowsUpdate" /v "PauseFeatureUpdates" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\WindowsUpdate" /v "PauseFeatureUpdatesPeriodInDays" /t REG_DWORD /d "365" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\WindowsUpdate\\UpdatePolicy\\Settings" /v "PausedQualityStatus" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\EdgeUpdate" /v "AutoUpdateCheckPeriodMinutes" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\EdgeUpdate" /v "UpdatesSuppressedDurationMin" /t REG_DWORD /d "1440" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\CapabilityAccessManager\\ConsentStore\\serialCommunication" /v "Value" /t REG_SZ /d "Deny" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\AppCompat" /v "DisableEngine" /t REG_DWORD /d "1" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\wscAPI.WSCProductList" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\WindowsRuntime\\ActivatableClassId\\Windows.SecurityCenter.WscBrokerManager" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows NT\\Terminal Services" /v "AllowUnsignedFiles" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\CurrentVersion\\MDM" /v "DisableRegistration" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\AppMgmt" /v "Start" /t REG_DWORD /d "4" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\CloudStore" /v "Version" /t REG_DWORD /d "3" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\CLSID\\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\\shell\\Reboot to Recovery\\command" /ve /t REG_SZ /d "shutdown.exe /r /o /f /t 00" /f',
    'reg add "HKEY_CLASSES_ROOT\\CLSID\\{20D04FE0-3AEA-1069-A2D8-08002B30309D}\\shell\\DeviceManager" /ve /t REG_EXPAND_SZ /d "Device Manager..." /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows Script\\Settings" /v "AmsiEnable" /t REG_DWORD /d "0" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\Software\\Classes\\CLSID\\{1B48339C-D15E-45F3-AD55-A851CB66BE6B}" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\WOW6432Node\\CLSID\\{17072F7B-9ABE-4A74-A261-1EB76B55107A}" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\Software\\Microsoft\\WindowsRuntime\\ActivatableClassId\\Windows.Internal.WaaSMedicDocked.CBSHelper" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\NlaSvc\\Parameters\\Internet" /v "PassivePollPeriod" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\Bluetooth" /v "AllowBluetooth" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\BluetoothUserService" /v "Start" /t REG_DWORD /d "4" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\CapabilityAccessManager\\ConsentStore\\bluetooth" /v "Value" /t REG_SZ /d "Deny" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Windows\\WindowsUpdate\\AU" /v "NoAutoUpdate" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Update\\DeferQualityUpdatesPeriodInDays" /v "value" /t REG_DWORD /d "30" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Update\\RequireDeferUpdate" /v "value" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\WindowsUpdate" /v "DeferUpdate" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Device Installer" /v "DisableCoInstallers" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_CURRENT_USER\\Control Panel\\International" /v "iNegCurr" /t REG_SZ /d "1" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Policies\\Explorer" /v "SettingsPageVisibility" /t REG_SZ /d "show:home" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Microsoft\\Windows\\CurrentVersion\\Policies\\Associations" /v "DefaultFileTypeRisk" /t REG_DWORD /d "6152" /f',
    'reg delete "HKEY_CLASSES_ROOT\\Directory\\Background\\shell\\cmd" /v "HideBasedOnVelocityId" /f',
    'reg add "HKEY_CLASSES_ROOT\\Drive\\shell\\cmdprompt\\command" /ve /t REG_SZ /d "cmd.exe /s /k pushd \\"%%V\\"" /f',
    'reg add "HKEY_CLASSES_ROOT\\Directory\\Shell\\OpenNew\\Command" /ve /t REG_SZ /d "cmd.exe /k cd %%1" /f',
    'reg add "HKEY_CLASSES_ROOT\\*\\shell\\runas" /v "HasLUAShield" /t REG_SZ /d "" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Policies\\Explorer" /v "NoControlPanel" /f',
    'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Policies\\System" /v "NoDispScrSavPage" /f',
    'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Windows\\Explorer" /v "LockedStartLayout" /f',
    'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Windows\\Personalization" /v "NoLockScreen" /f',
    'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Windows\\System" /v "DisableLogonBackgroundImage" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\WpnService" /v "Start" /t REG_DWORD /d "4" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\ReserveManager" /v "MiscPolicyInfo" /t REG_DWORD /d "2" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows Defender\\Threats" /v "Threats_ThreatSeverityDefaultAction" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows Defender\\Threats\\ThreatSeverityDefaultAction" /v "3" /t REG_SZ /d "9" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\Software\\Classes\\CLSID\\{2781761E-28E0-4109-99FE-B9D127C57AFE}" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\Software\\Microsoft\\AMSI\\UacProviders\\{2781761E-28E2-4109-99FE-B9D127C57AFE}" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\WdFilter\\Instances\\WdFilter Instance" /v "Altitude" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows Defender" /v "ProductAppDataPath" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows Defender" /v "IsServiceRunning" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows Defender\\Policy Manager" /v "AllowRealtimeMonitoring" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Defender\\AllowOnAccessProtection" /v "value" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows Defender\\Real-Time Protection" /v "IOAVMaxSize" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows Defender\\Scan" /v "ArchiveMaxDepth" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows Defender\\Signature Updates" /v "AVSignatureDue" /t REG_DWORD /d "4294967295" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\WINEVT\\Channels\\Microsoft-Windows-Windows Defender/Operational" /v "Enabled" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\MsSecFlt" /v "Start" /t REG_DWORD /d "4" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\calculator\\shell\\open\\command" /ve /t REG_SZ /d "C:\\Windows\\System32\\win32calc.exe" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\App Management\\WindowsFeatureCategories" /v "COMMONSTART/Programs/Accessories/Calculator.lnk" /t REG_SZ /d "SOFTWARE_CATEGORY_UTILITIES" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\WINEVT\\Publishers\\{75f48521-4131-4ac3-9887-65473224fcb2}\\ChannelReferences\\0" /v "Id" /t REG_DWORD /d "16" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\EntAppSvc" /v "Start" /t REG_DWORD /d "4" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\shpamsvc" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control" /v "SvcHostSplitThresholdInKB" /t REG_DWORD /d "67108864" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\SystemCertificates\\AuthRoot" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Policies\\Explorer" /v "NoAutoTrayNotify" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\Windows Search" /v "SearchOnTaskbarMode" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\XboxNetApiSvc" /f',
    'reg delete "HKEY_CURRENT_USER\\Software\\Adobe\\MediaBrowser\\MRU" /va /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\AppPrivacy" /v "LetAppsAccessGraphicsCaptureWithoutBorder" /t REG_DWORD /d "2" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\wmiApSrv" /v "Start" /t REG_DWORD /d "4" /f',
    'mkdir C:\\W10-Backgrounds',
    'cscript.exe //nologo "%SYSTEMROOT%\\System32\\slmgr.vbs" /cpky',
    'sfc /scannow',
    'reg add "HKEY_CURRENT_USER\\Software\\Classes\\.bmp" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\Explorer" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Group Policy Objects\\{7C0F6EBB-E44C-48D1-82A9-0561C4650831}Machine\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Policies\\Servicing"'
    ' /v "**del.RepairContentServerSource" /t REG_SZ /d " " /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\DeviceAccess\\Global\\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "" /t REG_SZ /d "Deny" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\CapabilityAccessManager\\ConsentStore\\microphone" /v "Value" /t REG_SZ /d "Deny" /f',
    'reg add "HKEY_CURRENT_USER\\Control Panel\\Desktop" /v "Win8DpiScaling" /t REG_DWORD /d "0x00000001" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Internet Explorer\\Main" /v "Start Page" /t REG_SZ /d "https://start.duckduckgo.com" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Microsoft\\Windows\\CurrentVersion\\DeviceAccess\\Global\\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Deny" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows Defender\\Features" /v "TamperProtectionSource" /t REG_DWORD /d "2" /f',
    'reg add "HKEY_CLASSES_ROOT\\PhotoViewer.FileAssoc.Png\\shell\\open\\DropTarget" /v "Clsid" /t REG_SZ /d "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /f',
    'reg add "HKEY_CLASSES_ROOT\\SystemFileAssociations\\image\\shell\\Image Preview\\DropTarget" /v "{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}" /t REG_SZ /d "" /f',
    'reg add "HKEY_CLASSES_ROOT\\giffile\\shell\\open" /v "CommandId" /t REG_SZ /d "IE.File" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\CLSID\\{09A47860-11B0-4DA5-AFA5-26D86198A780}" /f',
    'reg delete "HKEY_CURRENT_USER\\Software\\Policies\\Microsoft\\Windows\\Explorer" /v "HideTaskViewButton" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\AppUserModelId\\Windows.SystemToast.SecurityCenter" /f',
    'reg delete "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Run" /v "ctfmon.exe" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows Defender\\Signature Updates" /v "SignatureUpdateInterval" /t REG_DWORD /d "24" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\TroubleshootingSvc" /f',
    'reg delete "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Notifications\\Settings\\Sophia" /v "Enabled" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Multimedia\\SystemProfile\\Tasks\\Games" /v "Priority" /t REG_DWORD /d "6" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\ControlPanel\\NameSpace\\{98641F47-8C25-4936-BEE4-C2CE1298969D}" /ve /t REG_SZ /d "Advanced User Accounts" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\CLSID\\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}" /v "System.ControlPanel.Category" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_CLASSES_ROOT\\CLSID\\{98641F47-8C25-4936-BEE4-C2CE1298969D}\\Shell\\Open\\command" /ve /t REG_SZ /d "netplwiz.exe" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Classes\\CLSID\\{f874310e-b6b7-47dc-bc84-b9e6b38f5903}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\MicrosoftEdge\\PhishingFilter" /v "PreventOverride" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Edge" /v "SmartScreenEnabled" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Policies\\Microsoft\\MicrosoftEdge\\Main" /v "Cookies" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\AppHost" /v "Enabled" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Policies\\Microsoft\\MicrosoftEdge\\Privacy" /v "ClearBrowsingHistoryOnExit" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\Windows\\LocationAndSensors" /v "DisableLocation" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Sensor\\Overrides\\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}" /v "Value" /t REG_SZ /d "Deny" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Policies\\Microsoft\\Internet Explorer\\Geolocation" /v "PolicyDisableGeolocation" /t REG_DWORD /d "1" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\lfsvc" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Policies\\Microsoft\\Windows\\CredUI" /v "DisablePasswordReveal" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Edge\\Recommended" /v "TranslateEnabled" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Mozilla\\Firefox\\AIControls\\Translations" /v "Value" /t REG_SZ /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Edge" /v "LiveVideoTranslationEnabled" /t REG_DWORD /d "0" /f',
    'netsh interface ipv6 set teredo disable',
    T2_KEY % ("theirs", 3),
]
TIER2_WANTED = [
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\EdgeUpdate" /v "Install{2CD8A007-E189-409D-A2C8-9AF4EF3C72AA}" /t REG_DWORD /d "0" /f',
    T2_NTP % ("SpecialPollInterval", 3600),
    T2_NTP % ("EventLogFlags", 2),
    "w32tm /query /status",
    T2_IFEO % ("notepad", "SYSTEMROOT"),
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\CLSID\\{0E4BEB8C-6FBE-11D3-8A3E-00C04F8B6D7A}" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\Interface\\{0E4BEB8C-6FBE-11D3-8A3E-00C04F8B6D7A}\\ProxyStubClsid32" /f',
    T2_ZONE % (1400, 1),
    T2_SERVICE % ("defragsvc", 3),
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Run" /v "Tray" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\Schedule" /v "Start" /t REG_DWORD /d "2" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\RunOnce" /v "Shown" /t REG_SZ /d "C:\\Tools\\app.exe" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\Setup" /v "UninstallWindow" /t REG_DWORD /d "60" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Update\\AllowAutoUpdate" /v "value" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\WindowsUpdate" /v "PauseQualityUpdates" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\EdgeUpdate" /v "AutoUpdateCheckPeriodMinutes" /t REG_DWORD /d "240" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\CapabilityAccessManager\\ConsentStore\\serialCommunication" /v "Value" /t REG_SZ /d "Allow" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\AppCompat" /v "DisableInventory" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\AppMgmt" /v "Start" /t REG_DWORD /d "3" /f',
    'reg add "HKEY_CLASSES_ROOT\\CLSID\\{00000000-0000-0000-0000-000000000002}\\Shell\\Open\\command" /ve /t REG_SZ /d "notepad.exe" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows Script\\Settings" /v "AmsiEnable" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\CapabilityAccessManager\\ConsentStore\\bluetoothSync" /v "Value" /t REG_SZ /d "Deny" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\BluetoothUserService" /v "Start" /t REG_DWORD /d "3" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Update\\DeferQualityUpdatesPeriodInDays" /v "value" /t REG_DWORD /d "7" /f',
    'reg add "HKEY_CURRENT_USER\\Control Panel\\International" /v "sShortDate" /t REG_SZ /d "yyyy-MM-dd" /f',
    'reg add "HKEY_CLASSES_ROOT\\exefile\\shell\\runas" /v "HasLUAShield" /t REG_SZ /d "" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\WpnService" /v "Start" /t REG_DWORD /d "2" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows Defender\\Threats\\ThreatSeverityDefaultAction" /v "5" /t REG_SZ /d "2" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\BackgroundAccessApplications\\Microsoft.WindowsCalculator_8wekyb3d8bbwe" /v "DisabledByUser" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\EntAppSvc" /v "Start" /t REG_DWORD /d "3" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\Directory\\shellex\\ContextMenuHandlers\\EPP" /v "(Default)" /f',
    'reg delete "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Policies\\Explorer" /v "NoAutoTrayNotify" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\System" /v "RunAsPPL" /f',
    'sfc /verifyonly',
    'reg add "HKEY_CURRENT_USER\\Control Panel\\Desktop" /v "LogPixels" /t REG_DWORD /d "96" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Policies\\Explorer" /v "NoTaskGrouping" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Microsoft\\Windows\\CurrentVersion\\DeviceAccess\\Global\\{E5323777-F976-4f5b-9B55-B94699C46E44}" /v "Value" /t REG_SZ /d "Allow" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\Explorer" /v "HideTaskViewButton" /f',
    'reg delete "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Run" /v "Discord" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Classes\\.txt" /ve /t REG_SZ /d "txtfile" /f',
    'reg add "HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows Defender\\Signature Updates" /v "SignatureUpdateInterval" /t REG_DWORD /d "8" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\TroubleshootingSvc" /v "Start" /t REG_DWORD /d "3" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\Policies\\Microsoft\\MicrosoftEdge\\SearchScopes" /v "ShowSearchSuggestionsGlobal" /t REG_DWORD /d "0" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\ContentDeliveryManager" /v "SoftLandingEnabled" /t REG_DWORD /d "0" /f',
    'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\ControlPanel\\NameSpace\\{00000000-0000-0000-0000-000000000001}" /f',
    'reg delete "HKEY_CLASSES_ROOT\\Directory\\Background\\shellex\\ContextMenuHandlers\\igfxcui" /f',
    'reg delete "HKEY_CLASSES_ROOT\\Folder\\ShellEx\\ContextMenuHandlers\\Library Location" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows Defender\\Spynet" /v "SpyNetReportingLocation" /t REG_MULTI_SZ /d "0" /f',
    'reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Policies\\Explorer" /v "ClearRecentDocsOnExit" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Google\\Chrome" /v "TranslateEnabled" /t REG_DWORD /d "1" /f',
]
T2_NAMED = 'reg add "HKEY_CURRENT_USER\\Software\\Sample" /v "Named%d" /t REG_DWORD /d "1" /f'
TIER2_UNWANTED_NAMED = [
    ("# Sophia Script notification sender", T2_NAMED % 2),
    ("# Turn off Windows Spotlight on the lock screen", T2_NAMED % 3),
]
TIER2_INSANE_NAMED = [
    ("# Show the Task view button on the taskbar (default value)", T2_NAMED % 1),
    ("# Google as default search", T2_NAMED % 4),
    ("# Set Bing as the search engine; Turn off tips", T2_NAMED % 5),
]
TIER2_WANTED_NAMED = [
    ("# Restore the default value of the clock", T2_NAMED % 6),
    ("# Search the web from the taskbar", T2_NAMED % 7),
]
TIER2_DROPPED = [T2_KEY % ("same", 1), T2_KEY % ("shut", 0), "bcdedit /set TESTSIGNING OFF", TIER2_SCRIPT[-2] + " /reg:32", TIER2_SCRIPT[-3][:-len(" /reg:32")], 'for /f "delims=" %%K in (\'reg query "HKEY_LOCAL_MACHINE\\SOFTWARE\\loop" /k /f "app" 2^>nul ^| findstr /b /i "HKEY_"\') do reg add "%%K" /v "Off" /t REG_DWORD /d "1" /f']


def tiering():
    problems = []
    theirs = "\r\n".join(TIER2_SCRIPT).encode("utf-8")
    try:
        insane = [(re.compile(re.escape(TIER2_INSANE[-1]) + "|" + re.escape(TIER2_UNWANTED[-1])), "a sample reason")]
        original, tier2.INSANE = tier2.INSANE, tier2.INSANE + insane
        left, tier2.UNWANTED = tier2.UNWANTED, tier2.UNWANTED + [re.compile(re.escape(TIER2_UNWANTED[-1]))]
        try:
            files = tier2.build(swisstool.enforce(sample(TIER2_KEPT + TIER2_AGAINST + TIER2_ELSEWHERE + TIER2_MISSPELLED + TIER2_DROPPED + TIER2_INSANE + TIER2_SANE + TIER2_UNWANTED + TIER2_WANTED)), ("sample.bat", theirs))
        finally:
            tier2.INSANE, tier2.UNWANTED = original, left
        pairs = TIER2_UNWANTED_NAMED + TIER2_INSANE_NAMED + TIER2_WANTED_NAMED
        named = tier2.build(swisstool.enforce(sample([pair[1] for pair in pairs], [pair[0] for pair in pairs])), ("sample.bat", theirs))
    except ValueError as error:
        return ["tier2.py fails on its own sample: " + str(error)[:160]]
    added, held = named[tier2.ADDITIONALS].decode("utf-8"), named[tier2.CONFLICTS].decode("utf-8")
    for label, command in TIER2_UNWANTED_NAMED:
        if command in added or command in held or not tier2.named([label]):
            problems.append("tier2.py writes a command whose setting name the owner asked to leave out of every Tier 2 file: " + label[:120])
    rows = held.split("\r\n")
    for label, command in TIER2_INSANE_NAMED:
        below = rows[rows.index(command) + 1] if command in rows else ""
        if command in added or not below.startswith(swisstool.INSANITY) or not tier2.held([label]):
            problems.append("tier2.py does not send a command whose setting name the owner asked to decide by hand to T2-Conflicts.bat with its reason: " + label[:120])
    for label, command in TIER2_WANTED_NAMED:
        if command not in added or command in held or tier2.named([label]) or tier2.held([label]):
            problems.append("tier2.py holds back a command whose setting name only looks like one the owner asked to leave out or decide by hand: " + label[:120])
    merged, conflicts = files[tier2.MERGED], files[tier2.CONFLICTS].decode("utf-8")
    if not merged.startswith(theirs + b"\r\n"):
        problems.append("tier2.py does not open T2-MERGED.bat with the Tier 2 script byte for byte")
    part = merged[len(theirs):].decode("utf-8")
    additions = files[tier2.ADDITIONALS].decode("utf-8")
    below = merged[len(tier2.joined(theirs)):]
    if files[tier2.ADDITIONALS] != tier2.plain(below) or "\r\n".join(TIER2_SCRIPT[:3]) in additions:
        problems.append("tier2.py does not write T2-ADDITIONALS.bat as the commands of ours below the Tier 2 script in T2-MERGED.bat")
    rows = additions.split("\r\n")
    for number, line in enumerate(rows):
        if line and not line.startswith("#"):
            named = number > 0 and rows[number - 1].startswith("# ") and not rows[number - 1].startswith((swisstool.NOTE, swisstool.GUESS, swisstool.INSANITY))
            if named != tier2.opaque(line):
                problems.append("tier2.py %s the setting name above this command in T2-ADDITIONALS.bat: %s" % ("keeps" if named else "drops", line[:120]))
    for command in TIER2_OPAQUE + [T2_KEY % ("new", 1)]:
        named = command in rows and rows[rows.index(command) - 1].startswith("# Sample")
        if named != (command in TIER2_OPAQUE):
            problems.append("tier2.py does not tell a command a person can read from one whose key or value name is a GUID, a SID or a number: " + command[:120])
    if not any(line.startswith("# Sample") for line in below.decode("utf-8").split("\r\n")):
        problems.append("tier2.py leaves the setting names out of the commands of ours in T2-MERGED.bat")
    for command in TIER2_KEPT:
        if command not in additions:
            problems.append("tier2.py leaves a command that agrees with the Tier 2 script out of T2-ADDITIONALS.bat: " + command[:120])
    for command in TIER2_AGAINST + TIER2_DROPPED:
        if command in additions:
            problems.append("tier2.py writes a command into T2-ADDITIONALS.bat that the Tier 2 script gives, overrules or has commented out: " + command[:120])
    for command in TIER2_KEPT:
        if command not in part or command in conflicts:
            problems.append("tier2.py leaves a command that agrees with the Tier 2 script out of T2-MERGED.bat: " + command[:120])
    for command in TIER2_AGAINST:
        if command in part or command not in conflicts:
            problems.append("tier2.py does not send a command that overrules the Tier 2 script to T2-Conflicts.bat: " + command[:120])
    for command in TIER2_ELSEWHERE:
        if command in part or command not in conflicts:
            problems.append("tier2.py does not send a command that touches what the Tier 2 script has commented out under another path to T2-Conflicts.bat: " + command[:120])
    for command in TIER2_MISSPELLED:
        if command in part or command not in conflicts:
            problems.append("tier2.py does not send a misspelled command of ours to T2-Conflicts.bat as it is: " + command[:120])
    for command in TIER2_DROPPED:
        if command in part or command in conflicts:
            problems.append("tier2.py writes a command the Tier 2 script already gives or has commented out: " + command[:120])
    lines = conflicts.split("\r\n")
    for command in TIER2_INSANE:
        below = lines[lines.index(command) + 1] if command in lines else ""
        if command in part or not below.startswith(swisstool.INSANITY):
            problems.append("tier2.py does not send a command marked INSANITY to T2-Conflicts.bat with its reason below it: " + command[:120])
    for command in TIER2_SANE:
        if command not in additions or command in conflicts:
            problems.append("tier2.py marks a command INSANITY that only looks like one: " + command[:120])
    for command in TIER2_UNWANTED:
        if command in part or command in conflicts:
            problems.append("tier2.py writes a command the owner asked to leave out of every Tier 2 file: " + command[:120])
    for command in TIER2_WANTED:
        if command not in additions or command in conflicts:
            problems.append("tier2.py leaves out a command that only looks like one the owner asked to leave out: " + command[:120])
    if any(tier2.unwanted(command) for command in TIER2_WANTED) or not all(tier2.unwanted(command) for command in TIER2_UNWANTED[:-1]):
        problems.append("the UNWANTED list in tier2.py does not tell the commands the owner asked to leave out from the others")
    if any(tier2.insanity(command) for command in TIER2_SANE) or not all(tier2.insanity(command) for command in TIER2_INSANE[:-1]):
        problems.append("the INSANITY list in tier2.py does not tell the known insane commands from the sane ones")
    if TIER2_SCRIPT[-2] in part or TIER2_SCRIPT[-2] in conflicts:
        problems.append("tier2.py writes a command again that the Tier 2 script gives on a key Windows shares, because ours named a registry view")
    if conflicts.split("\r\n")[:2] != tier2.STOP:
        problems.append("tier2.py does not stop T2-Conflicts.bat at its start, under one comment line saying why")
    return problems


def tiered(original):
    problems = []
    head = tier2.joined(original)
    merged = read(os.path.join(tier2.HERE, tier2.MERGED))
    if not merged.startswith(head):
        return ["swisstool/%s does not open with the Tier 2 script byte for byte" % tier2.MERGED]
    part = merged[len(head):]
    problems += ["swisstool/%s %s" % (tier2.MERGED, problem) for problem in swisstool.breaches(part)]
    lines = {line.strip() for line in tier2.text_of(original).splitlines()}
    for labels, command, notes in swisstool.units(part):
        if command.strip() in lines:
            problems.append("swisstool/%s repeats a line the Tier 2 script already has: %s" % (tier2.MERGED, command[:120]))
    additions = read(os.path.join(tier2.HERE, tier2.ADDITIONALS))
    if additions != tier2.plain(part):
        problems.append("swisstool/%s is not exactly the commands below the Tier 2 script in %s, without their comment lines" % (tier2.ADDITIONALS, tier2.MERGED))
    conflicts = read(os.path.join(tier2.HERE, tier2.CONFLICTS)).decode("utf-8")
    if conflicts.split("\r\n")[:2] != tier2.STOP:
        problems.append("swisstool/%s does not stop at its start, under one comment line saying why" % tier2.CONFLICTS)
    return problems


def once(content):
    seen, found = set(), []
    for labels, command, notes in swisstool.units(content):
        same = swisstool.same(command.strip(), spaces=True)
        if same in seen and command not in found:
            found.append(command)
        seen.add(same)
    return found


def sample(commands, names=None):
    names = names or ["# Sample %d" % number for number in range(len(commands))]
    lines = []
    for name, command in zip(names, commands):
        lines += [name, command]
    return ("\r\n".join(lines) + "\r\n").encode("utf-8")


def rules():
    problems = []
    for command in AS_IS:
        if swisstool.breaches(sample([command])) or command not in swisstool.enforce(sample([command])).decode("utf-8"):
            problems.append("the rules in swisstool.py correct a misspelled name that could exist instead of writing it as the program has it: " + command[:120])
    for text in NOT_READ + READ:
        content = sample(['reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f']).decode("utf-8") + swisstool.NOTE + text + "\r\n"
        if bool(swisstool.breaches(content.encode("utf-8"))) != (text in NOT_READ):
            problems.append("the rules in swisstool.py do not tell a value Windows never reads from a true incorrection: " + text[:120])
    for command in BROKEN:
        if not swisstool.breaches(sample([command])) or command in swisstool.enforce(sample([command])).decode("utf-8"):
            problems.append("the rules in swisstool.py let this line through: " + command[:120])
    for commands in MISORDERED:
        if not swisstool.breaches(sample(commands, ["# Sample"] * len(commands))):
            problems.append("the rules in swisstool.py let these lines through in this order: " + " then ".join(command[:60] for command in commands))
    shared = swisstool.enforce(sample([SOUND[1], SOUND[1]])).decode("utf-8")
    if shared.count(SOUND[1]) != 1 or "# Sample 0; Sample 1\r\n" + SOUND[1] not in shared:
        problems.append("the rules in swisstool.py do not write a command shared by two settings once, under both setting names")
    lengthy = ["# " + "a" * 150, "# " + "b" * 150]
    repeated = swisstool.enforce(sample([SOUND[1], SOUND[1]], lengthy)).decode("utf-8")
    if repeated.count(SOUND[1]) != 2 or any(name + "\r\n" + SOUND[1] not in repeated for name in lengthy) or swisstool.breaches(repeated.encode("utf-8")):
        problems.append("the rules in swisstool.py do not write a command again under a second comment line when its setting names do not fit on one")
    renamed = swisstool.enforce(sample([SOUND[1]], ["# Delete Keylogger and Thelemetry"])).decode("utf-8")
    if "# Delete Keylogger and Telemetry\r\n" not in renamed:
        problems.append("the rules in swisstool.py do not fix a certain spelling mistake in a setting name")
    depends = swisstool.enforce(sample(["sc.exe config x depend= a/b"])).decode("utf-8")
    if 'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\x" /v "DependOnService" /t REG_MULTI_SZ /d "a\\0b" /f' not in depends:
        problems.append("the rules in swisstool.py do not write the services a service depends on through the registry")
    spaced = swisstool.enforce(sample(['sc config "x " start= disabled'])).decode("utf-8")
    if 'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\x" /v "Start" /t REG_DWORD /d "4" /f' not in spaced:
        problems.append("the rules in swisstool.py do not write a service named with a stray space through the registry")
    kept = 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_SZ /d "a  b,%%x" /f'
    if kept not in swisstool.enforce(sample([kept])).decode("utf-8"):
        problems.append("the rules in swisstool.py change the data of a value instead of writing it as the program has it")
    foreign = 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_SZ /d "' + "".join(chr(code) for code in (0x47, 0xF6, 0x6C, 0x200B, 0x131, 0x15F, 0x2019)) + '" /f'
    written = swisstool.enforce(sample([foreign], ["# " + chr(0x15E) + "ifre " + chr(0x201C) + "x" + chr(0x201D)]))
    if written != b'# Sifre "x"\r\nreg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_SZ /d "Golis\'" /f\r\n' or not swisstool.breaches(sample([foreign])):
        problems.append("the rules in swisstool.py do not write every letter outside English as its English equivalent")
    cased = ['reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_SZ /d "Deny" /f', 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_SZ /d "deny" /f']
    both = swisstool.enforce(sample(cased)).decode("utf-8")
    if any(command not in both for command in cased):
        problems.append("the rules in swisstool.py treat two values that differ in letter case as one")
    try:
        swisstool.enforce(sample(["sc config x start= delayed-auto"]))
        problems.append("the rules in swisstool.py write a service start type that has no single Start value")
    except ValueError:
        pass
    for client in swisstool.CLIENTS:
        if getattr(client, "GUESS", swisstool.GUESS) != swisstool.GUESS:
            problems.append("client %d %s marks a worked out value differently from swisstool.py" % (client.ID, client.NAME))
    for first, second, kept in (
        (UNDONE[0], UNDONE[1], False),
        (BUILT + "LEQ 14393 " + UNDONE[0], BUILT + "GTR 14393 " + UNDONE[1], True),
        (BUILT + "GEQ 14393 " + UNDONE[0], BUILT + "LEQ 14393 " + UNDONE[1], False),
        (BUILT + "NEQ 10240 " + UNDONE[0], UNDONE[1], False),
        (STATION + "&& " + UNDONE[0], STATION + "|| " + UNDONE[1], True),
        (STATION + "&& " + UNDONE[0], STATION + "&& " + UNDONE[1], False),
    ):
        written = swisstool.enforce(sample([first, second], ["# Sample"] * 2))
        both = written.decode("utf-8")
        if (UNDONE[0] in both and UNDONE[1] in both) != kept or (UNDONE[0] in both) != (UNDONE[1] in both):
            problems.append("the rules in swisstool.py %s a setting that writes a value and takes it out again: %s" % ("leave out" if kept else "keep", first[-60:]))
        elif kept and (any(command + "\r\n" + swisstool.GUESS not in both for command in UNDONE) or swisstool.breaches(written)):
            problems.append("the rules in swisstool.py do not mark which Windows build or edition each side of a setting is for: " + first[-60:])
    for guarded, plain in PLAIN:
        if swisstool.enforce(sample([guarded])) != sample([plain]):
            problems.append("the rules in swisstool.py do not write a command plainly once its reg query is taken out: " + plain[:120])
    views = swisstool.enforce(sample([VIEWED + " /reg:32", VIEWED, VIEWED + " /reg:64"]))
    if views != ("# Sample 0; Sample 1; Sample 2\r\n" + VIEWED + "\r\n").encode("utf-8"):
        problems.append("the rules in swisstool.py do not write a value once when commands name it with and without a registry view on a key Windows shares")
    sides = [STATION + "&& " + UNDONE[0], STATION + "|| " + UNDONE[1], STATION + "&& " + UNDONE[1], STATION + "|| " + UNDONE[0].replace('"1"', '"0"')]
    shared = swisstool.enforce(sample(sides, ["# On", "# On", "# Off", "# Off"]))
    owned = [swisstool.GATE % ("Off", "Windows workstations"), swisstool.GATE % ("On", "Windows Server")]
    if "# Off; On\r\n" + UNDONE[1] + "\r\n" + "\r\n".join(owned) + "\r\n" not in shared.decode("utf-8") or swisstool.breaches(shared):
        problems.append("the rules in swisstool.py do not say which setting each Windows build or edition note belongs to when two settings share a command")
    written = swisstool.enforce(sample(list(reversed(SOUND)))).decode("utf-8")
    spots = [written.find(command) for command in SOUND]
    if -1 in spots or spots != sorted(spots) or swisstool.breaches(written.encode("utf-8")):
        problems.append("the rules in swisstool.py do not keep a key delete first and the values added after it")
    return problems


def read(path):
    with open(path, "rb") as source:
        return source.read()


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16")
    try:
        text = raw.decode("utf-8-sig")
    except UnicodeDecodeError:
        return None
    return None if "\0" in text else text


def dashes(name, text):
    return ["%s holds an en or em dash" % name] if any(dash in text for dash in DASHES) else []


def contacts(name, text):
    found = [match.group() for match in EMAIL.finditer(text)]
    return ["%s holds an e-mail address" % name] if found else []


def code(name, text):
    problems = []
    for token in tokenize.generate_tokens(io.StringIO(text).readline):
        if token.type == tokenize.COMMENT and not token.string.lstrip("#").strip().startswith(LESSON):
            problems.append("%s carries a code comment on line %d" % (name, token.start[0]))
        if token.type == tokenize.STRING and len(token.string) > LIMIT:
            problems.append("%s has a text of %d characters on line %d, over %d" % (name, len(token.string), token.start[0], LIMIT))
    return problems


def labels(name, text):
    problems = []
    for number, line in enumerate(text.replace("\r\n", "\n").split("\n"), 1):
        if not line.startswith("#"):
            continue
        if len(line) > LIMIT:
            problems.append("%s has a comment line of %d characters on line %d, over %d" % (name, len(line), number, LIMIT))
        if any(ord(char) > 127 and unicodedata.category(char).startswith("L") for char in line):
            problems.append("%s has a letter outside English on line %d" % (name, number))
    return problems


def tracked():
    run = subprocess.run(["git", "ls-files", "-z"], cwd=ROOT, capture_output=True)
    if run.returncode != 0:
        return None
    return [name for name in run.stdout.decode("utf-8").split("\0") if name]


def writing():
    problems = []
    for scan, known in ((dashes, "a " + DASHES[1] + " b"), (contacts, "write to someone" + chr(64) + "example.com"), (code, "x = 1  # note\n"), (code, "x = '" + "y" * LIMIT + "'\n"), (labels, "# Caf" + chr(0xE9)), (labels, "# " + "x" * LIMIT)):
        if not scan("a known case", known):
            problems.append("the %s scan in check.py finds nothing even in a case it must find" % scan.__name__)
    if code("a run lesson", "x = 1  # " + LESSON + " shown by the owner's test\n"):
        problems.append("the code scan in check.py refuses a note that starts with " + LESSON)
    names = tracked()
    if not names:
        return problems + ["check.py cannot list the files git tracks, so the writing rules went unchecked"]
    try:
        head = decoded(tier2.joined(tier2.load()[1]))
    except ValueError as error:
        return problems + [str(error)]
    scanned = 0
    for name in names:
        path = os.path.join(ROOT, name)
        if not os.path.isfile(path):
            continue
        text = decoded(read(path))
        if text is None:
            continue
        scanned += 1
        if name != RULES:
            problems += contacts(name, text)
        if name.startswith(tier2.ORIGINALS + "/"):
            continue
        if name == "swisstool/" + tier2.MERGED and head is not None and text.startswith(head):
            text = text[len(head):]
        problems += dashes(name, text)
        if name.startswith("swisstool/") and name.endswith(".py"):
            problems += code(name, text)
        if name.endswith(".bat"):
            problems += labels(name, text)
    if not any(name.endswith(".py") for name in names) or not scanned:
        problems.append("check.py scanned no source files, so the writing rules went unchecked")
    return problems


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--exe")
    args = parser.parse_args()
    problems = rules() + merging() + tiering() + writing()

    ids = [client.ID for client in swisstool.CLIENTS]
    names = [client.NAME.lower() for client in swisstool.CLIENTS]
    if len(set(ids)) != len(ids):
        problems.append("two clients share an ID")
    if len(set(names)) != len(names):
        problems.append("two clients share a name")

    given = {}
    for client in swisstool.CLIENTS:
        script = os.path.basename(client.__file__)
        if script != "# %d %s.py" % (client.ID, client.NAME):
            problems.append("%s holds client %d %s, so it should be named # %d %s.py" % (script, client.ID, client.NAME, client.ID, client.NAME))
        place = os.path.join(ROOT, swisstool.folder(client))
        written = sorted(name for name in os.listdir(place) if name.lower().endswith(".reg")) if os.path.isdir(place) else []
        if written:
            problems.append("%s holds .reg files, and swisstool writes .bat files only: %s" % (swisstool.folder(client), ", ".join(written)))
        source = os.path.join(place, client.SOURCE)
        if not os.path.isfile(source):
            problems.append("%s has no %s" % (swisstool.folder(client), client.SOURCE))
            continue
        data = read(source)
        claims = [other.NAME for other in swisstool.CLIENTS if other.detect(data)]
        if claims != [client.NAME]:
            problems.append("%s is recognised by %s instead of %s alone" % (client.SOURCE, claims or "no client", client.NAME))
        wanted = swisstool.render(client, data)
        for name, content in wanted.items():
            for labels, command, notes in swisstool.units(content):
                given.setdefault(command.strip().lower(), []).extend(labels)
            problems += ["%s/%s %s" % (swisstool.folder(client), name, problem) for problem in swisstool.breaches(content)]
            target = os.path.join(place, name)
            if not os.path.isfile(target) or read(target) != content:
                problems.append("%s/%s differs from what swisstool writes from %s" % (swisstool.folder(client), name, client.SOURCE))
        if args.exe:
            with tempfile.TemporaryDirectory() as out:
                run = subprocess.run([args.exe, source, "--out", out], capture_output=True, text=True)
                if run.returncode != 0:
                    problems.append("%s failed on %s: %s" % (args.exe, client.SOURCE, run.stderr.strip()))
                    continue
                for name, content in wanted.items():
                    written = os.path.join(out, name)
                    if not os.path.isfile(written) or read(written) != content:
                        problems.append("%s wrote a different %s from %s" % (args.exe, name, client.SOURCE))

    try:
        built = merge.build()
        built.update(tier2.build(built[merge.MERGED]))
        for name, content in built.items():
            path = os.path.join(merge.HERE, name)
            if not os.path.isfile(path) or read(path) != content:
                problems.append("swisstool/%s is out of date, run merge.py" % name)
        problems += ["swisstool/%s %s" % (merge.MERGED, problem) for problem in swisstool.breaches(read(os.path.join(merge.HERE, merge.MERGED)))]
        texts = {name: read(os.path.join(merge.HERE, name)) for name in (merge.MERGED, merge.CONFLICTS, tier2.CONFLICTS)}
        texts[tier2.ADDITIONALS] = read(os.path.join(tier2.HERE, tier2.MERGED))[len(tier2.joined(tier2.load()[1])):]
        for name in (merge.MERGED, merge.CONFLICTS, tier2.ADDITIONALS, tier2.CONFLICTS):
            problems += ["swisstool/%s writes a command more than once: %s" % (name, command[:120]) for command in once(texts[name])]
        problems += tiered(tier2.load()[1])
        for name in (tier2.ADDITIONALS, tier2.CONFLICTS):
            for labels, command, notes in swisstool.units(texts[name]):
                names = given.get(command.strip().lower(), [])
                if tier2.named(names):
                    problems.append("swisstool/%s writes a command a client gives a setting name the owner asked to leave out: %s" % (name, command[:120]))
                if tier2.held(names) and not any(note.startswith(swisstool.INSANITY) for note in notes):
                    problems.append("swisstool/%s writes a command a client gives a setting name the owner asked to decide by hand, without its reason: %s" % (name, command[:120]))
    except ValueError as error:
        problems.append(str(error))

    for problem in problems:
        print(problem)
    if problems:
        return 1
    print("%d client(s) checked" % len(swisstool.CLIENTS))
    return 0


if __name__ == "__main__":
    sys.exit(main())
