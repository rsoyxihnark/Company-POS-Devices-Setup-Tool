import io
import re
import zipfile

ID = 23
NAME = "Windows-10-batch-optimizer"
SOURCE = "Windows-10-batch-optimizer-master.zip"

MARK = "# Windows 10 batch optimizer."
README = "README.md"
SCRIPT = "Win10optimizer.bat"
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services"
HIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS", "HKCC": "HKEY_CURRENT_CONFIG"}
HEADING = re.compile(r"^ECHO \*{10} (.+)$", re.I)
CYRILLIC = re.compile("[Ѐ-ӿ]")
VARIABLE = re.compile(r"(?<!%)%([A-Za-z]\w*)%(?!%)")
ENVIRONMENT = ("SYSTEMDRIVE", "WINDIR", "SYSTEMROOT", "PROGRAMDATA", "USERPROFILE", "LOCALAPPDATA", "ERRORLEVEL")
QUIET = ("@echo", "color", "setlocal", "goto", "pushd", "popd", "timeout", "find", "attrib", "rem")
RAW = ("schtasks", "netsh", "del", "rd", "takeown", "icacls", "copy", "ren", "md", "taskkill", "dism", "start", "sc", "net", "bcdedit")
WMIC = re.compile(r"""(?i)^wmic service where "Name LIKE '%%([\w.]+)%%'" call (StopService|ChangeStartMode Disabled)$""")
STOPPED = re.compile(r'(?i)^PowerShell -Command "Get-Service ([\w.]+) \| Set-Service -StartupType Disabled"$')
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
OPTION = GUESS + "the program takes this value from its %s option, which you are meant to set before running it, and ships it set to %s"
UNTYPED = GUESS + "the program gives no type here, so reg.exe writes REG_SZ, its default"
BACKUP = GUESS + "the program deletes old exports and joins them into Backup.reg, steps left out, so a second run stops to ask before overwriting"
LAST = GUESS + "the program restarts Windows only after every other change, and a sorted file cannot keep this command last"
NOTES = {
    "DisableOnline": "the line ends in / instead of /f, so reg.exe refuses it and writes nothing",
    "NeverShowExt": "adding NeverShowExt hides the extension of this file type, while Show hidden extension needs the value deleted",
    "REG_SZ": "the value is named REG_SZ instead of being the default value, so Photo Viewer does not become the program for this file type",
    "rundll32": "the program splits the Photo Viewer command between a value name and its data, so this key never gets a working default value",
    "3D Objects": "adding this NameSpace key keeps the 3D Objects folder in This PC, while Remove 3D Objects needs the key deleted",
    "HKSU": "HKSU is no registry hive, so reg.exe refuses this line and deletes nothing",
    "Wow6432Node": "Windows Defender reads its policies from SOFTWARE\\Policies\\Microsoft\\Windows Defender, not from this Wow6432Node copy, so this value does nothing",
}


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
    if SCRIPT not in found or not found.get(README, b"").decode("utf-8", "replace").startswith(MARK):
        return None
    return found


def detect(data):
    return files(data) is not None


def notes(line):
    found = []
    if re.match(r"(?i)^reg add ", line) and not re.search(r"(?i)\s/t\s", line) and re.search(r"(?i)\s/v\s", line):
        found.append(UNTYPED)
    if re.search(r'(?i)/v "DisableOnline" .* /$', line):
        found.append(TAG + NOTES["DisableOnline"])
    if re.search(r'(?i)/v "NeverShowExt" /f$', line):
        found.append(TAG + NOTES["NeverShowExt"])
    if re.search(r"(?i)\s/v REG_SZ\s", line):
        found.append(TAG + NOTES["REG_SZ"])
    if re.search(r'(?i)/v "%%%%(SystemRoot|ProgramFiles)%%%%', line):
        found.append(TAG + NOTES["rundll32"])
    if re.search(r'(?i)^reg add "HKLM\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\MyComputer\\NameSpace\\\{0DB7E03F-FC29-4DC6-9020-FF41B59E513A\}" /f$', line):
        found.append(TAG + NOTES["3D Objects"])
    if re.search(r"(?i)^reg delete HKSU\\", line):
        found.append(TAG + NOTES["HKSU"])
    if re.search(r'(?i)"HKLM\\SOFTWARE\\Wow6432Node\\Policies\\Microsoft\\Windows Defender[^"]*" /v ', line):
        found.append(TAG + NOTES["Wow6432Node"])
    return found


def fill(line, options):
    marks = []

    def value(found):
        name = found.group(1)
        if name.upper() in ENVIRONMENT:
            return found.group(0)
        if name.upper() not in options:
            raise ValueError("Windows-10-batch-optimizer uses a variable swisstool cannot read: " + name)
        shipped, option = options[name.upper()]
        if option:
            marks.append(OPTION % (name, shipped))
        return shipped
    return VARIABLE.sub(value, line), marks


def command(line, options):
    head = line.split()[0].lower()
    if head == "reg":
        verb = line.split()[1].lower()
        if verb not in ("add", "delete", "export"):
            raise ValueError("Windows-10-batch-optimizer runs a reg command swisstool does not read: " + line[:80])
        line = "reg %s%s" % (verb, line[len(line.split()[0]) + 1 + len(line.split()[1]):])
        if verb == "export":
            line = re.sub(r"(?i)^reg export (HKLM|HKCU|HKCR|HKU|HKCC) ", lambda found: "reg export %s " % HIVES[found.group(1).upper()], line)
        line, marks = fill(line, options)
        return [(line, marks + ([BACKUP] if verb == "export" else []) + notes(line))]
    found = STOPPED.match(line)
    if found:
        return [('reg add "%s\\%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, found.group(1)), [])]
    if head == "powershell":
        return [(line, [])]
    found = WMIC.match(line)
    if found:
        loop = "for /f \"delims=\" %%%%K in ('reg query \"%s\" /k /f \"%s\" 2^>nul ^| findstr /b /i \"HKEY_\"') do "
        return [((loop % (SERVICES, found.group(1))) + 'reg add "%%K" /v "Start" /t REG_DWORD /d "4" /f', [])]
    if head == "shutdown":
        return [(line, [LAST])]
    if re.match(r"(?i)^IF NOT EXIST \"%RegBackup%\" md \"%RegBackup%\"$", line):
        line, marks = fill(line.replace("IF NOT EXIST", "if not exist"), options)
        return [(line, [BACKUP])]
    if re.match(r"(?i)^IF %ERRORLEVEL% NEQ 0 ECHO .*>>%HOSTS%$", line) or re.match(r"(?i)^IF EXIST ", line):
        return [] if "%HOSTS%" in line else [(line, [])]
    if re.match(r"(?i)^%SystemRoot%\\(System32|SysWOW64)\\OneDriveSetup\.exe /uninstall$", line):
        return [(line, [])]
    if head in RAW:
        return [(line, [])]
    if head == "2>nul":
        return command(line.split(None, 1)[1], options)
    raise ValueError("Windows-10-batch-optimizer runs a line swisstool does not read: " + line[:80])


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Windows-10-batch-optimizer project")
    lines = found[SCRIPT].decode("utf-8-sig").replace("\r\n", "\n").split("\n")
    options, flexible = {}, True
    out, name = [], None
    for raw in lines:
        line = raw.strip()
        if not line or line.startswith("::"):
            if line.startswith("::") and options:
                flexible = False
            continue
        heading = HEADING.match(line)
        if heading:
            if not CYRILLIC.search(heading.group(1)):
                name = heading.group(1).strip()
            continue
        head = line.split()[0].lower()
        if head.startswith(":") or head in QUIET:
            continue
        if head == "echo":
            if ">" in line:
                out.append((name, line, []))
            continue
        if head == "set":
            key, value = line[4:].split("=", 1)
            options[key.strip().upper()] = (value.strip(), flexible)
            continue
        if name is None:
            raise ValueError("Windows-10-batch-optimizer runs a command with no setting name above it: " + line[:80])
        for command_line, marks in command(line, options):
            out.append((name, command_line, marks))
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
    return {"windows_10_batch_optimizer.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
