import io
import re
import zipfile

ID = 36
NAME = "windows-settings"
SOURCE = "windows-settings-main.zip"

README = "README.md"
MARK = "`windows10.ps1`, a powershell script to configure Windows 10/11 system settings"
SCRIPT = "windows10.ps1"
REGISTRY = "Registry/"
HIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
STARTS = {"automatic": 2, "manual": 3, "disabled": 4}
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
UNTYPED = GUESS + "the program gives no type here, and PowerShell only writes %s when the value does not exist yet"
EVERY = GUESS + "the program sets this under every key below %s as it runs, so a reg query loop finds those keys here"
UNDONE = GUESS + "the program takes this value out after %s writes it, and a sorted file runs this delete before that write instead"
LOOP = "for /f \"delims=\" %%%%K in ('reg query \"%s\" /k /f \"*\" 2^>nul ^| findstr /b /i \"HKEY_\"') do "
NOTES = {
    ("HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\WinHttpAutoProxySvc", "Start"):
        TAG + "Start 0 asks Windows to start the service at boot, which only drivers can do, though Disable Web Proxy Autodiscovery Protocol (WPAD) means to turn it off, which 4 would do",
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\CloudContent", "DisableCloudOptimizedContent"):
        TAG + "0 leaves cloud optimized content on, though Disable Cloud Optimized Content means to turn it off, which 1 would do",
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\CloudContent", "DisableConsumerAccountStateContent"):
        TAG + "0 leaves consumer account state content on, though Disable Cloud Optimized Content means to turn it off, which 1 would do",
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\InputPersonalization", "RestrictImplicitTextCollection"):
        TAG + "0 lets Windows collect what you type to learn from it, though Disable Handwriting Data Sharing means to stop it, which 1 would do",
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\InputPersonalization", "RestrictImplicitInkCollection"):
        TAG + "0 lets Windows collect your handwriting to learn from it, though Disable Handwriting Data Sharing means to stop it, which 1 would do",
    ("HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\LanManServer\\Parameters", "EnablePlainTextPassword"):
        TAG + "Windows reads EnablePlainTextPassword from LanmanWorkstation\\Parameters, not from LanManServer, so this value does nothing",
}
SUBORDINATE = {
    ".NET Framework 4",
    ".NET Framework 3.5",
    "Office 2016",
    "Office 2013",
    "Office 2010",
    "Office 2007",
    "Whatsapp Web needs WebAssembly to work",
    "Requerir comprobacion de integridad al trafico LDAP",
}
CODE = re.compile(r"^(Set-ItemProperty|Get-Item|Remove-Item)\b")
ADMIN = re.compile(r'^If \(!\(\[Security\.Principal\.WindowsPrincipal\]\[Security\.Principal\.WindowsIdentity\]::GetCurrent\(\)\)\.IsInRole\(\[Security\.Principal\.WindowsBuiltInRole\]"Administrator"\)\) \{$')
ADMIN_BODY = re.compile(r'^(Start-Process powershell\.exe "-NoProfile -ExecutionPolicy Bypass -File `"\$PSCommandPath`"" -Verb RunAs|Exit)$')
CREATE = re.compile(r'(?i)^If \(!\(Test-Path "([^"]+)"\s*\)\) \{$')
EXISTS = re.compile(r'(?i)^If \(Test-Path "([^"]+)"\) \{$')
FIREWALL = re.compile(r'^If \(!\(Get-NetFirewallRule -DisplayName "[^"]*"\)\) \{$')
FIREWALL_BODY = re.compile(r'^New-NetFirewallRule -DisplayName "[^"]*"\s+-Direction Outbound -Program "[^"]*" -Action Block \| Out-Null$')
JOB = "Start-Job -ScriptBlock {"
JOB_END = "} | Out-Null"
BITS = "if ([Environment]::Is64BitProcess) {"
FEATURE = re.compile(r'^Disable-WindowsOptionalFeature -Online -NoRestart -FeatureName ["\'][\w-]+["\'] -ErrorAction SilentlyContinue$')
CIPHER = re.compile(r'^Disable-TlsCipherSuite -Name "\w+" \| Out-Null$')
WALK = "Get-ChildItem -Path $path -Recurse | Where-Object { $_.GetValue($name) -ne $value } | ForEach-Object {"
WALK_BODY = "Set-ItemProperty -Path ('{0}\\{1}' -f $path, $_.PSChildName) -Name $name -Value $value"
ASSIGN = re.compile(r"""^\$(path|name|value) = (?:'([^']*)'|"([^"]*)"|(\d+))$""")
OUTPUT = re.compile(r'^Write-Output "[^"]*"$')
NEW_ITEM = re.compile(r'(?i)^New-Item (?:-Path\s+)?"([^"]+)"\s+-Force \| Out-Null$')
SET = re.compile(r"""(?i)^Set-ItemProperty -Path "([^"]+)" -Name (?:"([^"]+)"|'([^']+)') -Value (?:"([^"]*)"|(\d+))$""")
REMOVE = re.compile(r'(?i)^Remove-ItemProperty -Path "([^"]+)" -Name "([^"]+)"$')
SERVICE = re.compile(r"(?i)^Set-Service -Name ([\w-]+) -StartupType (\w+)$")
SETX = re.compile(r"(?i)^(setx /M \w+ \S+) \| Out-Null$")
LEFT = re.compile(
    r"^(Start-Service -Name [\w-]+"
    r"|Set-MpPreference -\w+ \w+"
    r"|Add-MpPreference -AttackSurfaceReductionRules_Ids [\w-]+ -AttackSurfaceReductionRules_Actions \w+"
    r'|Invoke-WebRequest -Uri "[^"]+" -OutFile "\$Env:TEMP\\\w+\.xml"'
    r'|Set-ProcessMitigation -PolicyFilePath "\$Env:TEMP\\\w+\.xml"'
    r'|Get-ScheduledTask -TaskName "[^"]+" \| Disable-ScheduledTask'
    r"|\$action = New-ScheduledTaskAction -Execute .*"
    r"|Register-ScheduledTask -Force -Action \$action .*)$"
)
CONTACT = re.compile(r"[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)+")
REG_LINE = re.compile(r'^"([^"]+)"=(dword:([0-9A-Fa-f]{8})|hex:([0-9A-Fa-f]{2}(?:,[0-9A-Fa-f]{2})*))$')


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
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16").replace("\r\n", "\n")
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


def logical(text):
    out, joined = [], ""
    for line in text.split("\n"):
        line = line.strip()
        if line.endswith("`"):
            joined += line[:-1].strip() + " "
            continue
        line, joined = (joined + line).strip(), ""
        out.append(line)
    if joined:
        raise ValueError("windows-settings ends its script in the middle of a line")
    return out


def full(path):
    hive, _, rest = path.partition(":\\")
    if hive.upper() not in HIVES or not rest:
        raise ValueError("windows-settings writes under a hive swisstool does not read: " + path)
    return HIVES[hive.upper()] + "\\" + rest.rstrip("\\")


def heading(line):
    text = line.strip("#").strip()
    if not text:
        return None
    if line.endswith("#") and line.startswith("# "):
        return text
    if text in SUBORDINATE or CODE.match(text):
        return None
    return text


class Script:
    def __init__(self, text):
        self.lines = logical(text)
        self.out = []
        self.name = None
        self.made = set()
        self.values = {}
        self.adds = {}

    def emit(self, command, notes=()):
        if not self.name:
            raise ValueError("windows-settings makes a change with no heading above it: " + command[:80])
        self.out.append([self.name, command, list(notes)])

    def run(self):
        stack, index, last = [], 0, None
        while index < len(self.lines):
            line = self.lines[index]
            index += 1
            if not line:
                continue
            if line.startswith("#"):
                if not stack:
                    found = heading(line)
                    if found:
                        self.name = found
                continue
            if line == "}" or line == JOB_END:
                if not stack:
                    raise ValueError("windows-settings closes a block it never opened")
                last = stack.pop()
                if (line == JOB_END) != (last[0] == "job"):
                    raise ValueError("windows-settings closes a block in a way swisstool does not read")
                continue
            if line == "else {":
                if last is None or last[0] != "bits":
                    raise ValueError("windows-settings has an else swisstool does not read")
                stack.append(last)
                last = None
                continue
            last = None
            opened = self.opening(line, stack)
            if opened is not None:
                stack.append(opened)
                continue
            self.statement(line, stack)
        if stack:
            raise ValueError("windows-settings leaves a block open")
        return self.finish()

    def opening(self, line, stack):
        if ADMIN.match(line):
            return ("admin",)
        found = CREATE.match(line)
        if found:
            return ("create", full(found.group(1)))
        found = EXISTS.match(line)
        if found:
            return ("exists", full(found.group(1)))
        if FIREWALL.match(line):
            return ("firewall",)
        if line == JOB:
            return ("job",)
        if line == BITS:
            return ("bits",)
        if line == WALK:
            return ("walk",)
        return None

    def statement(self, line, stack):
        kinds = [kind[0] for kind in stack]
        if "admin" in kinds:
            if not ADMIN_BODY.match(line):
                raise ValueError("windows-settings does more than ask for administrator rights: " + line[:80])
            return
        if "firewall" in kinds:
            if not FIREWALL_BODY.match(line):
                raise ValueError("windows-settings does more than add a firewall rule: " + line[:80])
            return
        if "bits" in kinds:
            if not FEATURE.match(line):
                raise ValueError("windows-settings does more than turn off a Windows feature: " + line[:80])
            return
        if OUTPUT.match(line) or FEATURE.match(line) or CIPHER.match(line) or LEFT.match(line):
            return
        found = ASSIGN.match(line)
        if found:
            self.values[found.group(1)] = next(part for part in found.groups()[1:] if part is not None)
            return
        if "walk" in kinds:
            if line != WALK_BODY:
                raise ValueError("windows-settings walks keys in a way swisstool does not read: " + line[:80])
            self.walk()
            return
        found = NEW_ITEM.match(line)
        if found:
            key = full(found.group(1))
            if stack and stack[-1][0] == "create":
                if stack[-1][1].lower() != key.lower():
                    raise ValueError("windows-settings creates a key other than the one it checks: " + key)
                self.made.add(key.lower())
                self.emit('reg query "%s" >nul 2>&1 || reg add "%s" /f' % (key, key))
            elif not stack:
                self.made.add(key.lower())
                self.emit('reg add "%s" /f' % key)
            else:
                raise ValueError("windows-settings creates a key inside a block swisstool does not read: " + key)
            return
        found = SET.match(line)
        if found:
            self.write(full(found.group(1)), found.group(2) or found.group(3), found.group(4), found.group(5), stack)
            return
        found = REMOVE.match(line)
        if found:
            if stack and stack[-1][0] != "job":
                raise ValueError("windows-settings removes a value inside a block swisstool does not read")
            key = full(found.group(1))
            self.emit('reg delete "%s" /v "%s" /f' % (key, found.group(2)))
            return
        found = SERVICE.match(line)
        if found:
            start = STARTS.get(found.group(2).lower())
            if start is None or stack:
                raise ValueError("windows-settings sets a service start type swisstool does not read: " + line[:80])
            key = SERVICES + found.group(1)
            self.emit('reg query "%s" >nul 2>&1 && reg add "%s" /v "Start" /t REG_DWORD /d "%d" /f' % (key, key, start))
            return
        found = SETX.match(line)
        if found:
            if stack:
                raise ValueError("windows-settings sets an environment variable inside a block swisstool does not read")
            self.emit(found.group(1))
            return
        raise ValueError("windows-settings runs a line swisstool does not read: " + line[:80])

    def write(self, key, value, text, number, stack):
        kind = "REG_SZ" if text is not None else "REG_DWORD"
        data = text if text is not None else number
        if CONTACT.search(data):
            return
        if "%" in data:
            raise ValueError("windows-settings writes a value swisstool cannot quote: " + data)
        notes = [UNTYPED % kind]
        if (key, value) in NOTES:
            notes.append(NOTES[(key, value)])
        command = 'reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, value, kind, data)
        guard = [block[1] for block in stack if block[0] == "exists"]
        if any(block[0] != "exists" for block in stack):
            raise ValueError("windows-settings writes a value inside a block swisstool does not read: " + key)
        if guard:
            command = 'reg query "%s" >nul 2>&1 && %s' % (guard[-1], command)
        elif key.lower() not in self.made:
            command = 'reg query "%s" >nul 2>&1 && %s' % (key, command)
        self.adds.setdefault((key.lower(), value.lower()), self.name)
        self.emit(command, notes)

    def walk(self):
        if set(self.values) != {"path", "name", "value"} or not self.values["value"].isdigit():
            raise ValueError("windows-settings walks keys without the path, name and value swisstool reads")
        key = full(self.values["path"])
        command = LOOP % key + 'reg add "%%%%K" /v "%s" /t REG_DWORD /d "%s" /f' % (self.values["name"], self.values["value"])
        self.emit(command, [EVERY % key.rsplit("\\", 1)[-1], UNTYPED % "REG_DWORD"])

    def finish(self):
        writes = []
        for name, command, notes in self.out:
            found = re.search(r'reg add "([^"]+)" /v', command)
            if found and not command.startswith("reg query"):
                writes.append(found.group(1).lower())
        out = []
        for name, command, notes in self.out:
            bare = re.search(r'reg add "([^"]+)" /f$', command)
            if bare and any(key == bare.group(1).lower() or key.startswith(bare.group(1).lower() + "\\") for key in writes):
                continue
            found = re.match(r'reg delete "([^"]+)" /v "([^"]+)" /f$', command)
            if found and (found.group(1).lower(), found.group(2).lower()) in self.adds:
                notes = notes + [UNDONE % self.adds[(found.group(1).lower(), found.group(2).lower())]]
            out.append((name, command, notes))
        return out


def reg_file(text, stem):
    out, key = [], None
    for raw in text.split("\n"):
        line = raw.strip()
        if not line or line == "Windows Registry Editor Version 5.00":
            continue
        if line.startswith("[") and line.endswith("]") and not line.startswith("[-"):
            key = line[1:-1].strip()
            continue
        found = REG_LINE.match(line)
        if not found or key is None:
            raise ValueError("windows-settings has a registry line swisstool does not read in %s: %s" % (stem, line[:80]))
        if found.group(3):
            out.append((stem, 'reg add "%s" /v "%s" /t REG_DWORD /d "%d" /f' % (key, found.group(1), int(found.group(3), 16)), []))
        else:
            out.append((stem, 'reg add "%s" /v "%s" /t REG_BINARY /d "%s" /f' % (key, found.group(1), found.group(4).replace(",", "").lower()), []))
    return out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no windows-settings project")
    out = Script(decoded(found[SCRIPT])).run()
    for path in sorted(found):
        if path.startswith(REGISTRY) and path.lower().endswith(".reg"):
            out += reg_file(decoded(found[path]), path[len(REGISTRY):-4])
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, notes in settings(data):
        bat += [tag(name), line] + notes
    return {"windows_settings.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
