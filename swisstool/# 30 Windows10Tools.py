import io
import re
import zipfile

ID = 30
NAME = "Windows10Tools"
SOURCE = "Windows10Tools-master.zip"

README = "README.md"
MARK = "Debloat/Patch files for many known Windows 10 issues, as well as useful utilities."
SCRIPT = "Scripts/Disallow Telemetry.bat"
HIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS", "HKCC": "HKEY_CURRENT_CONFIG"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
ELEVATION = {
    ":: BatchGotAdmin",
    ":-------------------------------------",
    ">nul 2>&1 \"%SYSTEMROOT%\\system32\\cacls.exe\" \"%SYSTEMROOT%\\system32\\config\\system\"",
    ">nul 2>&1 \"%SYSTEMROOT%\\SysWOW64\\cacls.exe\" \"%SYSTEMROOT%\\SysWOW64\\config\\system\"",
    "IF \"%PROCESSOR_ARCHITECTURE%\" EQU \"amd64\" (",
    ") ELSE (",
    ")",
    "if '%errorlevel%' NEQ '0' (",
    "echo Requesting administrative privileges...",
    "goto UACPrompt",
    ") else ( goto gotAdmin )",
    ":UACPrompt",
    "echo Set UAC = CreateObject^(\"Shell.Application\"^) > \"%temp%\\getadmin.vbs\"",
    "set params = %*:\"=\"\"",
    "set params= %*",
    "echo UAC.ShellExecute \"cmd.exe\", \"/c %~s0 %params%\", \"\", \"runas\", 1 >> \"%temp%\\getadmin.vbs\"",
    "echo UAC.ShellExecute \"cmd.exe\", \"/c \"\"%~s0\"\" %params:\"=\"\"%\", \"\", \"runas\", 1 >> \"%temp%\\getadmin.vbs\"",
    "\"%temp%\\getadmin.vbs\"",
    "del \"%temp%\\getadmin.vbs\"",
    "exit /B",
    ":gotAdmin",
    "pushd \"%CD%\"",
}
LAST = "CD /D \"%~dp0\""
REMARK = re.compile(r"(?i)^(@?rem(\s|$)|:)")
QUIET = re.compile(r"(?i)^(@?echo(\s+[^>]*)?|title\s.*|color\s+\w+|pause|timeout\s+\d+|tree|@?setlocal(\s+enableextensions)?|@?cd\s+/d\s+\"%~dp0\"|pushd\s.*|popd|set\s+\"min\.size=\d+\"|#\s.*)$")
RAW = ("sc", "schtasks", "taskkill", "powershell", "del", "rd", "takeown", "icacls", "copy", "ren", "move", "start", "netsh", "powercfg.exe", "dism", "wmic.exe", "install_wim_tweak", "mkdir", "sfc", "for")
REG = re.compile(r"(?i)^reg(?:\.exe)?\s+(add|delete)\s+(.*)$")
REDIRECT = re.compile(r"(?i)\s*>\s*NUL\s+2>&1\s*$")
STOP = re.compile(r'(?i)^stop-service\s+"?([\w.]+)"?$')
DISABLE = re.compile(r'(?i)^set-service\s+"?([\w.]+)"?\s+-startuptype\s+(\w+)$')
SINGLE = re.compile(r"(?<!%)%[A-Za-z](?![A-Za-z0-9_%])")
POLICY = re.compile(r'(?i)\\Policies\\Microsoft\\Windows\\Windows Search"?\s+/v\s+"?(BingSearchEnabled|CortanaConsent)\b')
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
LOOP = TAG + "the program names the loop variable with one percent sign instead of two in a .bat file, so cmd stops the script at this line and deletes nothing"
CMDLET = TAG + "the program runs this PowerShell command straight in a .bat file, where cmd does not know it, so the service is left as it was"
SEARCH = TAG + "Windows reads %s from HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Search, not from this policy key"


def files(data):
    if data[:2] != b"PK":
        return None
    try:
        with zipfile.ZipFile(io.BytesIO(data)) as archive:
            names = [name for name in archive.namelist() if not name.endswith("/")]
            roots = {name.split("/", 1)[0] for name in names}
            if len(roots) != 1 or not all("/" in name for name in names):
                return None
            root = roots.pop() + "/"
            found = {name[len(root):]: archive.read(name) for name in names}
    except zipfile.BadZipFile:
        return None
    if SCRIPT not in found or MARK not in found.get(README, b"").decode("utf-8", "replace"):
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


def notes(line):
    found = POLICY.search(line)
    return [SEARCH % found.group(1)] if found else []


def registry(line):
    found = REG.match(line)
    line = "reg %s %s" % (found.group(1).lower(), REDIRECT.sub("", found.group(2)).rstrip())
    return [(line, notes(line))]


def command(line, path):
    if REG.match(line):
        return registry(line)
    found = STOP.match(line)
    if found:
        return [('reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, found.group(1)), [CMDLET])]
    found = DISABLE.match(line)
    if found:
        if found.group(2).lower() != "disabled":
            raise ValueError("Windows10Tools gives a service start type swisstool does not read in %s: %s" % (path, line[:80]))
        return [('reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, found.group(1)), [CMDLET])]
    head = line.split()[0].lower()
    if head not in RAW:
        raise ValueError("Windows10Tools runs a line swisstool does not read in %s: %s" % (path, line[:80]))
    if head == "for" and SINGLE.search(line):
        return [(line, [LOOP])]
    return [(line, [])]


def batch(text, path):
    out, block = [], False
    for raw in text.split("\n"):
        line = raw.strip()
        if line == ":: BatchGotAdmin":
            block = True
        if block:
            if line == LAST:
                block = False
            elif line and line not in ELEVATION and not REMARK.match(line):
                raise ValueError("Windows10Tools asks for administrator rights in a way swisstool does not read in %s: %s" % (path, line[:80]))
            continue
        if not line or REMARK.match(line) or (QUIET.match(line) and ">" not in line):
            continue
        out += command(line, path)
    if block:
        raise ValueError("Windows10Tools asks for administrator rights without going on afterwards in " + path)
    return out


def full(key):
    hive, _, rest = key.partition("\\")
    return HIVES.get(hive.upper(), hive) + ("\\" + rest if rest else "")


def reg_file(text, path):
    out, key, added = [], None, False

    def close():
        if key is not None and not added:
            out.append(('reg add "%s" /f' % key, []))

    for raw in text.split("\n"):
        line = raw.strip()
        if not line or line.startswith((";", "#")) or line == "Windows Registry Editor Version 5.00":
            continue
        if line.startswith("[") and line.endswith("]") and not line.startswith("[-"):
            close()
            key, added = full(line[1:-1]), False
            continue
        found = re.fullmatch(r'"([^"]+)"=(-|dword:([0-9A-Fa-f]{8}))', line)
        if not found or key is None:
            raise ValueError("Windows10Tools has a registry line swisstool does not read in %s: %s" % (path, line[:80]))
        if found.group(2) == "-":
            out.append(('reg delete "%s" /v "%s" /f' % (key, found.group(1)), []))
        else:
            command_line = 'reg add "%s" /v "%s" /t REG_DWORD /d "%d" /f' % (key, found.group(1), int(found.group(3), 16))
            out.append((command_line, notes(command_line)))
            added = True
    close()
    return out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Windows10Tools project")
    out = []
    for path in sorted(found):
        stem, _, extension = path.rsplit("/", 1)[-1].rpartition(".")
        if extension.lower() == "bat":
            lines = batch(decoded(found[path]), path)
        elif extension.lower() == "reg":
            lines = reg_file(decoded(found[path]), path)
        else:
            continue
        out += [(stem, line, marks) for line, marks in lines]
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, marks in settings(data):
        bat += [tag(name), line] + marks
    return {"windows10tools.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
