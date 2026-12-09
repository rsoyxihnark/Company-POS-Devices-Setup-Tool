import argparse
import importlib.util
import operator
import unicodedata
import os
import re
import sys

VERSION = "1.60.0"
HERE = getattr(sys, "_MEIPASS", os.path.dirname(os.path.abspath(__file__)))
SCRIPT = re.compile(r"^# (\d+) (.+)\.py$")


def load():
    found = []
    for name in sorted(os.listdir(HERE)):
        match = SCRIPT.match(name)
        if not match:
            continue
        spec = importlib.util.spec_from_file_location("client_" + match.group(1), os.path.join(HERE, name))
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        found.append(module)
    return sorted(found, key=lambda client: client.ID)


CLIENTS = load()


def folder(client):
    return "#%d - %s" % (client.ID, client.NAME)


NOTE = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
INSANITY = "# INSANITY : "
NOT_READ = re.compile("|".join((
    r"never reads|is never read|has no effect|does nothing|changes nothing",
    r"no service (called|named|of this name)|no user on this PC|no policy uses it|while the policy needs",
    r"^Windows reads .*\bnot (from|in|a value|as)\b|^Windows reads \S+ as a key|Windows reads it from",
    r"the value Windows reads is|instead of being the default value|never gets a working",
    r"makes (an empty key|a subkey) named|instead of the default value of the key|its name stops at|Windows has no \w+ service",
)))
HIVES = {"hklm": "HKEY_LOCAL_MACHINE", "hkcu": "HKEY_CURRENT_USER", "hkcr": "HKEY_CLASSES_ROOT", "hku": "HKEY_USERS", "hkcc": "HKEY_CURRENT_CONFIG"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
STARTS = {"boot": 0, "system": 1, "auto": 2, "demand": 3, "disabled": 4}
LEFT_OUT = {name: re.compile("(?i)" + pattern) for name, pattern in {
    "the firewall": r"netsh\s+advfirewall|NetFirewallRule|\\FirewallPolicy\b|\\WindowsFirewall\b|\\Services\\(MpsSvc|mpsdrv|BFE)\"|"
                    r"\\Firewall and network protection\b",
    "IP addresses or routes": r"(^|[&|(]\s*)route(\.exe)?\s|(^|[&|(]\s*)ipconfig(\.exe)?\s+/(release|renew)6?\b",
    "the hosts file": r"\\drivers\\etc\b|>>\s*\"?hosts\b",
    "app package removal": r"Remove-AppxPackage|Remove-AppxProvisionedPackage|Remove-ProvisionedAppxPackage",
    "an uninstall": r"/uninstall\b|--uninstall\b|--force-uninstall\b|msiexec(\.exe)?\s+/x|Uninstall-Package|geekuninstaller|install_wim_tweak|OneDriveSetup\.exe|,UninstallPackage\b|/v\s+\"?AllowUninstall\b",
    "closing a process": r"(^|[\s&|(;\"])(taskkill|tskill)(\.exe)?\s|Stop-Process|\.Kill\(\)",
    "renaming files": r"(^|[\s&|(;])(ren|rename)\s|Rename-Item|(^|[&|(]\s*|\bdo\s+)move(\.exe)?\s|Move-Item",
    "a scheduled task": r"(^|[\s&|(;\"])schtasks(\.exe)?\s|ScheduledTask|\\(System32|SysNative)\\Tasks\\",
    "deleting files or folders": r"(^|[&|(]\s*|\bdo\s+|^if\s+(not\s+)?exist\s+(\"[^\"]*\"|\S+)\s+)(del|erase|rd|rmdir)\s|"
                                 r"(^|[&|(]\s*|\bdo\s+)if\s+(/i\s+)?(not\s+)?\S+\s+(equ|neq|lss|leq|gtr|geq)\s+\S+\s+(del|erase|rd|rmdir)\s",
    "PowerShell": r"\b(powershell|pwsh)(\.exe)?\b|\.ps1\b",
    "the temporary folder": r"%te?mp%|\$env:te?mp\b|\\Windows\\Temp\\",
    "certutil": r"\bcertutil\b",
    "writing a file": r">>?\s*\"[^\"]+\"\s*echo\b|\btype\s+nul\s*>|\becho\b[^&|]*>>?\s*(?!nul\b)[^\s>&|]",
    "copying files": r"(^|[&|(]\s*|\bdo\s+|^if\s+(not\s+)?exist\s+(\"[^\"]*\"|\S+)\s+)(copy|xcopy|robocopy)(\.exe)?\s|Copy-Item",
    "downloading": r"\b(curl|wget|bitsadmin)(\.exe)?\s|Invoke-WebRequest|Start-BitsTransfer|\bwinget(\.exe)?\s+(install|upgrade)\b",
    "starting a program or a page": r"(^|[&|(]\s*|\bdo\s+)start\s",
    "restore points and shadow copies": r"\bvssadmin(\.exe)?\s|\bwmic(\.exe)?\s+shadowcopy|\bdiskshadow(\.exe)?\b|\\Services\\(VSS|swprv)\"|\bCreateRestorePoint\b|Checkpoint-Computer\b",
    "dism": r"(^|[\s&|(;\"])dism(\.exe)?\s",
    "power settings": r"(^|[\s&|(;\"])powercfg(\.exe)?\s",
    "file permissions": r"\b(icacls|cacls|takeown|attrib)(\.exe)?\s",
    "an icon file": r"\\Shell Icons\b",
    "a loop": r"(^|[\s&|(])for\s+/[a-z]\b",
    "a code page change": r"(^|[\s&|(;])chcp(\.com)?\b",
}.items()}
JOIN = "; "
INVISIBLE = "[" + "".join(chr(code) for code in (0xAD, 0x200B, 0x200C, 0x200D, 0xFEFF)) + "]"
ENGLISH = {0x131: "i", 0xDF: "ss", 0xE6: "ae", 0xC6: "AE", 0xF8: "o", 0xD8: "O", 0x142: "l", 0x141: "L", 0x111: "d", 0x110: "D", 0xA0: " ", 0x2026: "..."}
ENGLISH.update({code: "'" for code in (0x2018, 0x2019, 0x201A, 0x2032)})
ENGLISH.update({code: '"' for code in (0x201C, 0x201D, 0x201E, 0x2033)})
ENGLISH.update({code: "-" for code in (0x2010, 0x2011, 0x2012, 0x2013, 0x2014, 0x2212)})
TYPOS = {
    r"\bHKEY_LOCALMACHINE\b": "HKEY_LOCAL_MACHINE",
    r"\bHKEY_CURRENTUSER\b": "HKEY_CURRENT_USER",
    r"\bHKEY_CLASSESROOT\b": "HKEY_CLASSES_ROOT",
    r"\bHKEY_CURRENTCONFIG\b": "HKEY_CURRENT_CONFIG",
    r"\bDisbale(?=[A-Z])": "Disable",
    r"\bDontUserPowerShellOnWinx\b": "DontUsePowerShellOnWinX",
    r"\bHandwritingErrorReport(?=\")": "HandwritingErrorReports",
}
NAME_TYPOS = {
    r"\bThelemetry\b": "Telemetry",
    r"\bOne Drive\b": "OneDrive",
    r"\bTorn off\b": "Turn off",
    r"\bTurn of\b(?= [A-Z])": "Turn off",
    r"\bSmartScrean\b": "SmartScreen",
    r"\bTest Collection\b": "Text Collection",
    r"\bInc Collection\b": "Ink Collection",
    r"\bBlank Stat Page\b": "Blank Start Page",
    r"\bProbeing\b": "Probing",
    r"\bRequestes\b": "Requests",
    r"\bTips, Ticks\b": "Tips, Tricks",
    r"\bCleanining\b": "Cleaning",
    r"\u00a0": " ",
    r'"Videos"folder\b': '"Videos" folder',
    r"\bphising\b": "phishing",
    r"\bingore\b": "ignore",
    r"\budpates\b": "updates",
    r"\bfor know file types\b": "for known file types",
    r"\bRegystry\b": "Registry",
    r"\bregystry\b": "registry",
    r"\bRemoveing\b": "Removing",
    r"\bAuthenticacion\b": "Authentication",
    r"\bone drive\b": "onedrive",
    r"(?<=\S)  +(?=\S)": " ",
    r"\binstallation or DevHome\b": "installation of DevHome",
    r"\bDont\b": "Don't",
    r"\bauthentification\b": "authentication",
    r"\bJava Script\b": "JavaScript",
    r"\bKelogger\b": "Keylogger",
    r"\bresert\b": "reset",
    r"\bfuncionality\b": "functionality",
    r"\bhandwritting\b": "handwriting",
}
SERVICE = re.compile(r'(?i)(^|[\s&|(;"])(sc(\.exe)?\s+(stop|start|config|delete|create|failure|sdset|pause|query|qc)\b|net\s+(stop|start)\b|(Stop|Start|Set|Remove|New|Suspend|Restart)-Service\b)')
DATA = re.compile(r'(?i)(\s/d\s+)("(?:[^"\\]|\\.)*"|[^\s"]+)')
COMMAND = re.compile(r'(?i)\breg(?:\.exe)?\s+(add|delete)\s+"([^"]+)"(.*)$')
QUERY = re.compile(r'(?i)\breg\s+query\s+"([^"]+)"(?:.*?\s/f\s+"([^"]+)")?')
VALUE = re.compile(r'(?i)\s/v\s+"([^"]*)"')
BUILD = re.compile(r"""for /f "tokens=3" %%B in \('reg query "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion" /v "CurrentBuild" 2\^>nul \^\| findstr "REG_SZ"'\) do ((?:if %%B (?:EQU|NEQ|GEQ|GTR|LEQ|LSS) \d+ )+)""")
WORKSTATION = re.compile(r'reg query "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\ProductOptions" /v "ProductType" 2>nul \| findstr /i /e /c:"REG_SZ    WinNT" >nul (&&|\|\|) ')
COMPARE = {"EQU": operator.eq, "NEQ": operator.ne, "GEQ": operator.ge, "GTR": operator.gt, "LEQ": operator.le, "LSS": operator.lt}
GATE = GUESS + "%s makes this change only on %s"
GATED = re.compile("^" + re.escape(GUESS) + "(.+?) makes this change only on (.+)$")
WORDS = (("GEQ", "%d or later", r"(\d+) or later"), ("GTR", "later than %d", r"later than (\d+)"), ("LEQ", "%d or earlier", r"(\d+) or earlier"),
         ("LSS", "earlier than %d", r"earlier than (\d+)"), ("NEQ", "other than %d", r"other than (\d+)"), ("EQU", "%d", r"(\d+)"))
SERVICE_LOOP = re.compile(r"""(?i)^for /f "[^"]*" (%%?\w) in \(\s*'\s*reg(?:\.exe)? query "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services"\s+/k\s+/f\s+"([^"]*[^"_])"([^']*)'\s*\) do (\(?)reg (add|delete) "\1"([^()]*?)\s*(\)?)$""")
WOW64 = {
    "HKEY_LOCAL_MACHINE\\SOFTWARE": True,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\Appid": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\CLSID": True,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\DirectShow": True,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\HCP": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\Interface": True,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\Media Type": True,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\MediaFoundation": True,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Clients": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\COM3": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Cryptography\\Calais\\Current": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Cryptography\\Calais\\Readers": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Cryptography\\Services": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\CTF\\SystemShared": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\CTF\\TIP": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\DFS": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Driver Signing": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\EnterpriseCertificates": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\EventSystem": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\MSMQ": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Non-Driver Signing": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Notepad\\DefaultFonts": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\OLE": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\RAS": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\RPC": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\SOFTWARE\\Microsoft\\Shared Tools\\MSInfo": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\SystemCertificates": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\TermServLicensing": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\TransactionServer": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Console": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\FontDpi": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\FontLink": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\FontMapper": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Fonts": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\FontSubstitutes": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Gre_Initialize": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Image File Execution Options": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Language Pack": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\NetworkCards": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Perflib": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Ports": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Print": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\ProfileList": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Time Zones": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\App Paths": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Control Panel\\Cursors\\Schemes": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\AutoplayHandlers": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\DriveIcons": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\KindMap": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Group Policy": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Policies": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\PreviewHandlers": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Setup": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Telephony\\Locations": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies": False,
    "HKEY_LOCAL_MACHINE\\SOFTWARE\\RegisteredApplications": False,
}
VIEW = re.compile(r"(?i)\s+/reg:(32|64)\b")
CLASSES = re.compile(r"(?i)^(HKEY_CLASSES_ROOT|HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes|HKEY_CURRENT_USER\\SOFTWARE\\Classes|HKEY_USERS\\[^\\]+\\SOFTWARE\\Classes|HKEY_USERS\\[^\\]+_Classes)(?=\\|$)")
SOFTWARE = re.compile(r"(?i)^HKEY_LOCAL_MACHINE\\SOFTWARE(?=\\|$)")
GUARD = re.compile(r'(?i)reg(?:\.exe)?\s+query\s+"[^"]*"(?:\s+/v\s+"[^"]*"|\s+/ve)?(?:\s+/reg:(?:32|64))?(?:\s+>nul\s+2>&1|\s+2>nul\s+\|\s+(?:findstr|find)(?:\s+/[a-z]+)*\s+(?:/c:)?"[^"]*"\s+>nul)\s+(?:&&|\|\|)\s+')


def quoted(text):
    return '"' + text + ("\\" if text.endswith("\\") else "") + '"'


def data(line):
    found = DATA.search(line) if re.search(r"(?i)\breg(\.exe)?\s+add\s", line) else None
    return (found.start(2), found.end(2)) if found else (len(line), len(line))


def same(command, spaces=False):
    start, end = data(command)
    outside = [command[:start], command[end:]]
    if spaces:
        outside = [re.sub(r"\s+", " ", part) for part in outside]
        outside[0], outside[1] = outside[0].lstrip(), outside[1].rstrip()
    return outside[0].lower() + command[start:end] + outside[1].lower()


def undecided(notes):
    return any(note.startswith(GUESS) or note.startswith(NOTE) for note in notes)


def switches(text):
    return re.sub(r'(?i)(\s/[vd]\s+)(?!/)([^\s"()]+)', lambda part: part.group(1) + quoted(part.group(2)), text)


def standard(line):
    start, end = data(line)
    line = re.sub(INVISIBLE, "", line[:start]) + line[start:end] + re.sub(INVISIBLE, "", line[end:])
    for wrong, right in TYPOS.items():
        line = re.sub("(?i)" + wrong, right, line)
    line = re.sub(r"(?i)(?<![A-Za-z0-9_])(HKLM|HKCU|HKCR|HKU|HKCC):\\", lambda found: "Registry::" + HIVES[found.group(1).lower()] + "\\", line)
    line = re.sub(r"(?i)(?<![A-Za-z0-9_:])(HKLM|HKCU|HKCR|HKU|HKCC)(?=\\)", lambda found: HIVES[found.group(1).lower()], line)
    found = re.search(r"(?i)\breg(\.exe)?\s+(add|delete)\s", line)
    if found:
        head, tail = line[:found.start()], line[found.start():]
        tail = re.sub(r'(?i)^(reg(?:\.exe)?\s+(?:add|delete)\s+)([^\s"()]+)', lambda part: part.group(1) + quoted(part.group(2)), tail)
        start, end = data(tail)
        if tail[start:end].startswith('"'):
            tail = switches(tail[:start]) + tail[start:end] + switches(tail[end:])
        else:
            tail = switches(tail)
        tail = re.sub(r'(?i)(\s/v\s+")([^"]*)"', lambda part: part.group(1) + part.group(2).strip() + '"', tail)
        tail = re.sub(r'(?i)^(reg(?:\.exe)?\s+(?:add|delete)\s+)"([^"]*)"', lambda part: part.group(1) + '"' + re.sub(r"\\{2,}", r"\\", part.group(2)).rstrip("\\") + '"', tail)
        line = head + tail
    return line


def closing(text):
    depth, inside, index = 1, False, 0
    while index < len(text):
        char = text[index]
        if char == '"':
            inside = not inside
        elif not inside and char == "^":
            index += 1
        elif not inside and char == "(":
            depth += 1
        elif not inside and char == ")":
            depth -= 1
            if not depth:
                return index
        elif not inside and char in "&|" and depth == 1:
            return None
        index += 1
    return None


def bare(line):
    while True:
        found = next((match for match in GUARD.finditer(line) if not WORKSTATION.match(line, match.start())), None)
        if found is None:
            return line
        head, tail = line[:found.start()], line[found.end():]
        end = closing(tail) if head.endswith("(") else None
        if end is not None:
            head, tail = head[:-1], tail[:end] + tail[end + 1:]
        line = head + tail


def redirected(key):
    found = CLASSES.match(key)
    if found:
        key = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes" + key[found.end():]
    key = key.lower().rstrip("\\")
    rows = [name.lower() for name in WOW64 if key == name.lower() or key.startswith(name.lower() + "\\")]
    return WOW64[next(name for name in WOW64 if name.lower() == max(rows, key=len))] if rows else False


def viewless(line):
    found = COMMAND.search(line)
    if not found:
        return line
    start, end = data(line)
    views = [view for view in VIEW.finditer(line, found.end(2)) if not start <= view.start() < end]
    if not views:
        return line
    if len({view.group(1) for view in views}) > 1:
        raise ValueError("a command names both registry views: " + line[:120])
    key = found.group(2)
    if views[0].group(1) == "32" and "\\wow6432node\\" not in key.lower() + "\\" and redirected(key):
        place = CLASSES.match(key) or SOFTWARE.match(key)
        key = key[:place.end()] + "\\WOW6432Node" + key[place.end():]
    for view in reversed(views):
        line = line[:view.start()] + line[view.end():]
    return line[:found.start(2)] + key + line[found.end(2):]


def service(line):
    text = line.strip()
    found = re.match(r'(?i)sc(?:\.exe)?\s+config\s+"?\s*([^"\s]+)\s*"?\s+start=\s*"?([a-z-]+)"?$', text)
    if found and found.group(2).lower() not in STARTS:
        raise ValueError("a service start type swisstool cannot write as one Start value: " + text[:120])
    if found:
        return 'reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, found.group(1), STARTS[found.group(2).lower()])
    found = re.match(r'(?i)sc(?:\.exe)?\s+config\s+"?([^"\s]+)"?\s+depend=\s*"?([^"\s]*)"?$', text)
    if found:
        needs = "" if found.group(2) == "/" else found.group(2).replace("/", "\\0")
        return 'reg add "%s%s" /v "DependOnService" /t REG_MULTI_SZ /d "%s" /f' % (SERVICES, found.group(1), needs)
    found = re.match(r'(?i)(?:sc(?:\.exe)?|net)\s+stop\s+"?([^"]+?)"?$', text)
    if found:
        return 'reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, found.group(1))
    found = re.match(r'(?i)sc(?:\.exe)?\s+delete\s+"?([^"]+?)"?$', text)
    if found:
        return 'reg delete "%s%s" /f' % (SERVICES, found.group(1))
    return None if SERVICE.search(text) else line


def place(line):
    found = COMMAND.search(line)
    if not found or line.startswith("#"):
        return None
    key = found.group(2)
    loop = re.match(r"%%?[A-Za-z](?![^\\])", key)
    if loop:
        query = QUERY.search(line)
        if query:
            key = query.group(1) + ("\\" + query.group(2) if query.group(2) else "") + key[loop.end():]
    value = VALUE.search(found.group(3))
    if value:
        value = value.group(1).lower()
    elif re.search(r"(?i)\s/ve\b", found.group(3)):
        value = ""
    return found.group(1).lower(), key.lower(), value


def condition(command, notes=(), label=None):
    found = BUILD.search(command)
    tests = [(test, int(number)) for test, number in re.findall(r"if %%B (\w+) (\d+) ", found.group(1))] if found else []
    station = WORKSTATION.search(command)
    station = (station.group(1) == "&&") if station else None
    for phrase in gates(notes, label):
        for part in phrase.split(", "):
            if part in ("Windows workstations", "Windows Server"):
                station = part == "Windows workstations"
            elif part.startswith("Windows build "):
                for term in part[len("Windows build "):].split(" and "):
                    tests += [(test, int(found.group(1))) for test, shown, read in WORDS for found in [re.fullmatch(read, term)] if found][:1]
    return tests, station


def ungated(command):
    tests, station = [], None
    while True:
        found = BUILD.match(command)
        if found:
            tests += [(test, int(number)) for test, number in re.findall(r"if %%B (\w+) (\d+) ", found.group(1))]
            command = command[found.end():]
            continue
        found = WORKSTATION.match(command)
        if found:
            station = found.group(1) == "&&"
            command = command[found.end():]
            continue
        break
    if command.startswith("(") and closing(command[1:]) == len(command) - 2:
        command = command[1:-1]
    parts = [] if station is None else ["Windows workstations" if station else "Windows Server"]
    if tests:
        parts.append("Windows build " + " and ".join(shown % number for test, number in tests for name, shown, read in WORDS if name == test))
    return command, ", ".join(parts) if parts else None


def gates(notes, label):
    return [found.group(2) for found in map(GATED.match, notes) if found and found.group(1) in ("the program", label)]


def gating(labels, phrases):
    found = [phrases.get(label, []) for label in labels]
    if all(one == found[0] for one in found):
        return [GATE % ("the program", phrase) for phrase in found[0]]
    return [GATE % (label, phrase) for label in labels for phrase in phrases.get(label, [])]


def unlooped(command):
    found = SERVICE_LOOP.match(command)
    if not found or bool(found.group(4)) != bool(found.group(7)) or re.search(r"(?i)\s/v\b", found.group(3)):
        return command
    return 'reg %s "%s%s"%s' % (found.group(5), SERVICES, found.group(2), found.group(6).rstrip())


def together(one, two):
    if one[1] is not None and two[1] is not None and one[1] != two[1]:
        return False
    tests = one[0] + two[0]
    points = {0, 10 ** 9} | {number + step for test, number in tests for step in (-1, 0, 1)}
    return any(all(COMPARE[test](point, number) for test, number in tests) for point in points)


def units(content):
    found, labels = [], []
    for line in content.decode("utf-8").split("\r\n"):
        if line.startswith(NOTE) or line.startswith(GUESS) or line.startswith(INSANITY):
            if labels or not found:
                raise ValueError("an incorrection note has no command above it: " + line[:120])
            found[-1][2].append(line)
        elif line.startswith("# "):
            labels.append(line)
        elif not line:
            continue
        elif not labels:
            raise ValueError("a command has no setting name above it: " + line[:120])
        else:
            found.append([labels, line, []])
            labels = []
    if labels:
        raise ValueError("a setting name has no command below it: " + labels[0][:120])
    return found


def names(labels):
    found = []
    for label in labels:
        for name in label[2:].split(JOIN):
            for wrong, right in NAME_TYPOS.items():
                name = re.sub(wrong, right, name)
            if name not in found:
                found.append(name)
    return sorted(found, key=str.lower)


def labelled(names, tail=""):
    groups = [[]]
    for name in names:
        if groups[-1] and len("# " + JOIN.join(groups[-1] + [name]) + tail) > 248:
            groups.append([])
        groups[-1].append(name)
    lines = ["# " + JOIN.join(group) + tail for group in groups]
    for line in lines:
        if len(line) > 248:
            raise ValueError("a setting name does not fit on one comment line: " + line[:120])
    return lines


def english(text):
    text = unicodedata.normalize("NFKD", re.sub(INVISIBLE, "", text).translate(ENGLISH))
    text = "".join(letter for letter in text if not unicodedata.combining(letter))
    if not text.isascii():
        raise ValueError("swisstool has no English letter for a character in: " + next(line for line in text.split("\n") if not line.isascii())[:120])
    return text


def enforce(content):
    content = english(content.decode("utf-8")).encode("utf-8")
    kept = []
    for labels, command, notes in units(content):
        command = service(command)
        if command is None:
            continue
        command = viewless(unlooped(bare(standard(command))))
        if any(rule.search(ungated(command)[0]) for rule in LEFT_OUT.values()):
            continue
        kept.append([names(labels), command, notes])
    touched = {}
    for labels, command, notes in kept:
        spot = place(command)
        if spot and spot[2] is not None:
            for label in labels:
                touched.setdefault(label, {}).setdefault(spot[1:], []).append((spot[0], condition(command, notes, label)))
    temporary = {label for label, values in touched.items() if any(one[0] != two[0] and together(one[1], two[1]) for ops in values.values() for one in ops for two in ops)}
    merged, unique = {}, []
    for labels, command, notes in kept:
        labels = [label for label in labels if label not in temporary]
        if not labels:
            continue
        spot = place(command)
        command, gate = ungated(command)
        phrases = {}
        for label in labels:
            phrases[label] = gates(notes, label)
            if gate and spot and spot[2] is not None and len({op for op, test in touched[label][spot[1:]]}) > 1:
                phrases[label].append(gate)
        notes = [note for note in notes if not GATED.match(note)]
        if same(command) not in merged:
            merged[same(command)] = (labels, command, notes, {})
            unique.append(merged[same(command)])
        own, first, others, found = merged[same(command)]
        own += [label for label in labels if label not in own]
        own.sort(key=str.lower)
        others += [note for note in notes if note not in others]
        for label, phrase in phrases.items():
            found[label] = sorted(set(found.get(label, []) + phrase))
    blocks = []
    for op in ("delete", "add", None):
        block = [unit for unit in unique if (place(unit[1]) or (None,))[0] == op]
        if op:
            block.sort(key=lambda unit: place(unit[1])[1:2] + ((place(unit[1])[2] or ""),))
        else:
            block.sort(key=lambda unit: unit[0][0].lower())
        if block:
            blocks.append(block)
    lines = []
    for number, block in enumerate(blocks):
        if number:
            lines.append("")
        for labels, command, notes, phrases in block:
            notes = notes + gating(labels, phrases)
            if any(len(note) > 248 for note in notes):
                raise ValueError("a note does not fit on one comment line: " + max(notes, key=len)[:120])
            for label in labelled(labels):
                lines += [label, command] + notes
    return ("\r\n".join(lines) + "\r\n").encode("utf-8")


def breaches(content):
    if not content.isascii():
        return ["writes a character outside plain English: " + next(line for line in content.split(b"\n") if not line.isascii()).decode("utf-8", "replace")[:120]]
    try:
        parsed = units(content)
    except ValueError as error:
        return [str(error)]
    problems = []
    for labels, command, notes in parsed:
        try:
            service(command)
        except ValueError as error:
            problems.append(str(error))
            continue
        if service(command) != command:
            problems.append("runs a service command instead of going through the registry: " + command[:120])
        elif standard(command) != command:
            problems.append("shortens a registry hive or leaves a key, value name or value without quotes: " + command[:120])
        elif viewless(command) != command:
            problems.append("names a registry view with /reg:32 or /reg:64 instead of writing the key it means: " + command[:120])
        elif bare(command) != command or ungated(command)[0] != command or unlooped(command) != command or re.search(r"(?i)\breg(\.exe)?\s+query\b", command):
            problems.append("asks reg query about a key, a value or the Windows build or edition instead of writing it plainly: " + command[:120])
        problems += ["touches %s: %s" % (name, command[:120]) for name, rule in LEFT_OUT.items() if rule.search(command)]
        problems += ["marks a value as an incorrection only because Windows never reads it there: " + command[:120] for note in notes if note.startswith(NOTE) and NOT_READ.search(note[len(NOTE):])]
    if not problems and enforce(content) != content:
        problems.append("is not written deletes first, then adds, then the rest, each sorted, with every command once and no setting that undoes itself")
    return problems


def render(client, data):
    files = client.extract(data)
    if len(files) != 1 or not list(files)[0].lower().endswith(".bat"):
        raise ValueError("client %d %s must write one .bat file and nothing else, not %s" % (client.ID, client.NAME, ", ".join(files)))
    return {name: enforce(content) for name, content in files.items()}


def find(client_id):
    for client in CLIENTS:
        if client.ID == client_id:
            return client
    return None


def main(argv=None):
    parser = argparse.ArgumentParser(prog="swisstool", description="Reads a client's rule set file and writes the client's .bat file from it.")
    parser.add_argument("file", nargs="?", help="the rule set file the client sent")
    parser.add_argument("--client", type=int, metavar="ID", help="use this client ID instead of recognising the client from the file")
    parser.add_argument("--out", metavar="FOLDER", help="write the files here instead of the client's # folder next to the rule set file")
    parser.add_argument("--list", action="store_true", help="list every client swisstool knows, with its ID")
    parser.add_argument("--version", action="version", version="swisstool " + VERSION)
    args = parser.parse_args(argv)

    if args.list:
        for client in CLIENTS:
            print("%d  %s" % (client.ID, client.NAME))
        return 0
    if not args.file:
        parser.error("give the rule set file the client sent")

    with open(args.file, "rb") as source:
        data = source.read()

    if args.client is not None:
        client = find(args.client)
        if client is None:
            print("No client has the ID %d. Run swisstool --list to see every client." % args.client, file=sys.stderr)
            return 2
    else:
        matches = [client for client in CLIENTS if client.detect(data)]
        if not matches:
            print("No client recognises %s. Pass --client ID if you know whose file it is." % args.file, file=sys.stderr)
            return 2
        if len(matches) > 1:
            print("More than one client recognises %s: %s. Pass --client ID to pick one." % (args.file, ", ".join("%d %s" % (c.ID, c.NAME) for c in matches)), file=sys.stderr)
            return 2
        client = matches[0]

    here = os.path.dirname(os.path.abspath(args.file))
    if args.out:
        out = args.out
    elif os.path.basename(here) == folder(client):
        out = here
    else:
        out = os.path.join(here, folder(client))

    files = render(client, data)
    os.makedirs(out, exist_ok=True)
    print("swisstool %s, client %d %s" % (VERSION, client.ID, client.NAME))
    for name, content in files.items():
        path = os.path.join(out, name)
        with open(path, "wb") as target:
            target.write(content)
        print("Wrote " + path)
    return 0


if __name__ == "__main__":
    sys.exit(main())
