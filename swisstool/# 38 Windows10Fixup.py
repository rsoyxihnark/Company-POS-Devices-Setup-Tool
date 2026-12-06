import io
import re
import zipfile

ID = 38
NAME = "Windows10Fixup"
SOURCE = "Windows10Fixup-main.zip"

README = "README.md"
MARK = "# Windows 10 Privacy Fixup"
SCRIPT = "Fixup.ps1"
HIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS", "HKCU": "HKEY_CURRENT_USER"}
TYPES = {"dword": "REG_DWORD", "string": "REG_SZ", "expandstring": "REG_EXPAND_SZ", "binary": "REG_BINARY"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
STARTS = {"automatic": 2, "manual": 3, "disabled": 4}
SKIPPED_SERVICES = {"mpssvc", "vss"}
CALLS = ["TaskSettings", "PowerSettings", "FolderSettings", "PackageSettings", "NetworkSettings", "FeatureSettings", "ServiceSettings", "OneDriveSettings", "RegistrySettings $IsAdmin", "RegistryUserSettings"]
HELPERS = {"mkdir", "adjustPrivs", "takeown"}
LEFT_FUNCTIONS = {"TaskSettings", "FolderSettings", "PackageSettings", "NetworkSettings", "FeatureSettings"}
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
DEFAULT = GUESS + "the program gives no type here, and PowerShell writes the default value of a key as REG_SZ"
EVERY = GUESS + "the program sets this under every key below %s except %s as it runs, so a reg query loop finds those keys here"
LOOP = "for /f \"delims=\" %%%%K in ('reg query \"%s\" /k /f \"*\" 2^>nul ^| findstr /b /i \"HKEY_\" ^| findstr /i /v /r /c:\"%s\"') do "
DOUBLED = "the value carries doubled backslashes copied from .reg file syntax, which PowerShell writes as they stand"
WOW_CLASSES = "Windows keeps 32-bit class keys under HKEY_CLASSES_ROOT\\Wow6432Node\\CLSID, so a key under HKEY_CLASSES_ROOT\\Software is never read"
NOTES = {
    ("HKEY_LOCAL_MACHINE\\Software\\Microsoft\\Windows Photo Viewer\\Capabilitie", None): "the key is meant to be Capabilities, so this makes an empty key named Capabilitie",
    ("HKEY_LOCAL_MACHINE\\Software\\Microsoft\\Windows Photo Viewer\\Capabilities", "ApplicationDescription"): DOUBLED,
    ("HKEY_LOCAL_MACHINE\\Software\\Microsoft\\Windows Photo Viewer\\Capabilities", "ApplicationName"): DOUBLED,
    ("HKEY_CLASSES_ROOT\\PhotoViewer.FileAssoc.Bitmap\\DefaultIcon", "(Default)"): DOUBLED,
    ("HKEY_CLASSES_ROOT\\PhotoViewer.FileAssoc.JFIF\\DefaultIcon", "(Default)"): DOUBLED,
    ("HKEY_CLASSES_ROOT\\PhotoViewer.FileAssoc.Jpeg\\DefaultIcon", "(Default)"): DOUBLED,
    ("HKEY_CLASSES_ROOT\\PhotoViewer.FileAssoc.Wdp\\DefaultIcon", "(Default)"): DOUBLED,
    ("HKEY_LOCAL_MACHINE\\System\\CurrentControlSet\\Control\\Network", "NewNetworkWindowOff"): "Windows reads NewNetworkWindowOff as a key, which the program also makes, and 0xB0940064 is the ShellFolder Attributes value it writes nearby",
    ("HKEY_CURRENT_USER\\Software\\Classes\\CLSID\\{031E4825-7B94-4dc3-B131-E946B44C8DD5}", "System.IsPinnedToNameSpaceTree"): "Windows reads System.IsPinnedToNameSpaceTree as a REG_DWORD, as the program writes it for the other folders",
    ("HKEY_CURRENT_USER\\Control Panel\\Desktop", "AutoEndTasks", "REG_DWORD"): "Windows reads AutoEndTasks as a REG_SZ, as the program also writes it",
    ("HKEY_CURRENT_USER\\Software\\Microsoft\\InputPersonalization\\TrainedDataStore", "HarvestContact"): "the value Windows reads is HarvestContacts, which the program also writes",
    ("HKEY_LOCAL_MACHINE\\System\\CurrentControlSet\\Control\\Session Manager\\Power", "HibernteEnabled"): "the value Windows reads is HibernateEnabled",
    ("HKEY_LOCAL_MACHINE\\System\\CurrentControlSet\\Services\\PcaSvc\\Start", "Start"): "Windows reads Start as a value of the PcaSvc key, which the program also sets, so this makes a subkey named Start",
    ("HKEY_LOCAL_MACHINE\\System\\CurrentControlSet\\Control\\TimeZoneInformation", "DaylightName"): "a time zone name points into tzres.dll with a resource number, such as @tzres.dll,-111, and this one has none",
    ("HKEY_LOCAL_MACHINE\\System\\CurrentControlSet\\Control\\TimeZoneInformation", "StandardName"): "a time zone name points into tzres.dll with a resource number, such as @tzres.dll,-112, and this one has none",
    ("HKEY_CLASSES_ROOT\\Software\\Wow6432Node\\CLSID\\{679f85cb-0220-4080-b29b-5540cc05aab6}\\ShellFolder", "Attributes"): WOW_CLASSES,
    ("HKEY_CLASSES_ROOT\\Software\\Wow6432Node\\CLSID\\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}", "System.IsPinnedToNameSpaceTree"): WOW_CLASSES,
    ("HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\TapiSvr", "Start"): "Windows has no TapiSvr service, the Telephony service is named TapiSrv, so this changes nothing",
}
FOREIGN_SID = re.compile(r"\\S-1-5-21-\d+-\d+-\d+-\d+(\\|$)")
FOREIGN_SID_NOTE = "the SID in this key belongs to one user on the PC the program was written on, so no user on this PC has it"
COMMAND_IN_KEY = ("HKEY_CLASSES_ROOT\\Directory\\Background\\shell\\cmdprompt", "cmd.exe /s /k pushd \"%V\"")
COMMAND_IN_KEY_NOTE = "this puts the command into the cmdprompt key itself, over its name, while the program puts it under cmdprompt\\command for Directory and Drive"
TOKEN = re.compile(r"""\s*(?:\$\("((?:[^"`]|`.)*)"\)|"((?:[^"`]|`.)*)"|'((?:[^']|'')*)'|\(\[byte\[\]\]\(([\d,\s]*)\)\)|(\S+))""")
FUNCTION = re.compile(r"^function (\w+)(\(.*\))? \{$")
HEADING = re.compile(r'^Write-Host -ForegroundColor Cyan "([^"]+)"$')
TYPE_LOOP = re.compile(r'^ForEach \(\$type in @\(((?:"[^"]+", )*"[^"]+")\)\) \{$')
KEY_LOOP = re.compile(r'^ForEach \(\$k in \(Get-ChildItem "([^"]+)"\)\) \{$')
KEY_SKIP = re.compile(r'^if \(\$k\.PSChildName -eq "([^"]+)"\) \{$')
CHILD_LOOP = re.compile(r'^Get-ChildItem -Path "([^"]+)" -Exclude "([^"*]+)\*" \| ForEach-Object \{$')
FSUTIL = re.compile(r"^fsutil behavior set \w+ \d+ \| Out-Null$")
SERVICE = re.compile(r'^Set-Service "([^"]+)" -StartupType (\w+) -ErrorAction SilentlyContinue \| Out-Null(?: #\s*\w+)?$')
SID_CALL = re.compile(r"^(\$u = New-Object System\.Security\.Principal\.NTAccount\(\$env:UserName\)|RegistryUserSettings \$\(\$u\.Translate\(\[System\.Security\.Principal\.SecurityIdentifier\]\)\.value\))$")
LEFT = re.compile(
    r"^(Get-ScheduledTask .* \| Unregister-ScheduledTask -Confirm:\$false \| Out-Null"
    r"|Disable-ScheduledTask -ErrorAction SilentlyContinue -TaskName \"[^\"]+\" \| Out-Null"
    r"|Disable-MMAgent -\w+ -ErrorAction SilentlyContinue \| Out-Null"
    r"|powercfg /.* \| Out-Null"
    r"|Remove-Item -ErrorAction SilentlyContinue -Force (-Recurse )?(-Path )?\"(\$\(\$env:\w+\)|\$env:\w+|C:)\\[^\"]+\"( -Recurse)? \| Out-Null"
    r"|Remove-Item -ErrorAction SilentlyContinue -Force -Recurse \$i\.FullName \| Out-Null"
    r"|Get-AppxPackage (-AllUsers )?(\"[^\"]+\"|\| where-Object \{ !\$_\.Publisher\.Contains\(\"CN=Microsoft \"\) \}) \| Remove-AppxPackage (-AllUsers )?-ErrorAction SilentlyContinue \| Out-Null"
    r"|Get-AppxProvisionedPackage .* \| Remove-AppxProvisionedPackage .*"
    r"|Enable-NetFirewallRule .*"
    r"|Disable-NetAdapterBinding .*"
    r"|Set-NetConnectionProfile .*"
    r"|Set-MpPreference .*"
    r"|Set-SmbServerConfiguration .*"
    r"|Get-WindowsOptionalFeature -Online \| Where-Object .* \| Disable-WindowsOptionalFeature .*"
    r"|(En|Dis)able-WindowsOptionalFeature -Online .*"
    r"|Get-WindowsCapability -Online \| Where-Object .* \| Remove-WindowsCapability .*"
    r"|Remove-Printer .*"
    r"|Start-Process .*"
    r"|Stop-Process .*"
    r"|Start-Sleep .*"
    r"|\$od = \"\$env:SYSTEMROOT\\(SysWOW64|System32)\\OneDriveSetup\.exe\""
    r"|If \(!\(Test-Path \$od\)\) \{"
    r"|if \(Test-Path \$od\) \{"
    r"|foreach \(\$i in \(Get-ChildItem \"\$env:WinDir\\WinSxS\\\*onedrive\*\"\)\) \{"
    r"|takeown \"\w+\" \"[^\"]+\""
    r"|New-PSDrive .*|Remove-PSDrive .*)$"
)
PACKAGE = re.compile(
    r'^(\$p = @\(|"\w+"|\)|Foreach \(\$i in \$p\) \{|Foreach \(\$n in \$m\) \{|If \(\$IsAdmin\) \{|\}|Write-Host -ForegroundColor Cyan "[^"]*"'
    r'|\$m = \(Get-ChildItem "HKLM:\\Software\\Microsoft\\Windows\\CurrentVersion\\Component Based Servicing\\Packages" \| Where-Object Name -Like "\*\$i\*"\)'
    r'|(Set|New)-ItemProperty -ErrorAction SilentlyContinue -Force -Path "HKLM:\$\(\$n\.Name\.Substring\(18\)\)" .* \| Out-Null'
    r'|Remove-Item -ErrorAction SilentlyContinue -Force -Path "HKLM:\$\(\$n\.Name\.Substring\(18\)\)\\Owners" \| Out-Null'
    r"|dism\.exe /Online /Remove-Package .* \| Out-Null)$"
)
MAIN = re.compile(
    r"^(\$IsAdjusted = \$false|\$InvokeURL = \"[^\"]+\"|\$ErrorActionPreference = \"SilentlyContinue\"|\$InvokeMe = .*|\$IsAdmin = .*"
    r"|If \(\$PSCommandPath\.length -eq 0\) \{|\[Console\]::\w+ = \"\w+\"|Clear-Host"
    r"|If \(!?\$IsAdmin\) \{|Else \{|Write-Host -ForegroundColor \w+ \"[^\"]*\"|Start-Process .*|Set-MpPreference .*"
    r"|If \(!\(Get-MpPreference\)\.DisableRealtimeMonitoring\) \{|While \(!\(Get-MpPreference\)\.DisableRealtimeMonitoring\) \{|Start-Sleep .*"
    r"|New-PSDrive .*|Remove-PSDrive .*|New-Item -ItemType Directory -Path \"\$env:TEMP\\vive\" .*|Invoke-WebRequest .*|Expand-Archive .*"
    r"|Remove-Item -Path \"\$env:TEMP\\vive\" .*|\})$"
)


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


def lines(text):
    out, here = [], False
    for raw in text.replace("\r\n", "\n").split("\n"):
        line = raw.strip()
        if here:
            here = not line.startswith("'@")
            continue
        if line.endswith("@'"):
            here = True
            continue
        if line.startswith("#") or not line:
            continue
        out.append(line)
    if here:
        raise ValueError("Windows10Fixup leaves a here-string open")
    return out


def tokens(line):
    out, at = [], 0
    while at < len(line):
        found = TOKEN.match(line, at)
        if not found or found.end() == at:
            break
        at = found.end()
        sub, double, single, raw, bare = found.groups()
        if sub is not None or double is not None:
            text = sub if sub is not None else double
            if "$" in text.replace("`$", ""):
                raise ValueError("Windows10Fixup uses a variable swisstool does not read: " + text[:80])
            out.append(("text", re.sub(r"`(.)", r"\1", text)))
        elif single is not None:
            out.append(("text", single.replace("''", "'")))
        elif raw is not None:
            out.append(("bytes", "".join("%02x" % int(part) for part in raw.split(","))))
        elif bare is not None:
            out.append(("bare", bare))
    if line[at:].strip():
        raise ValueError("Windows10Fixup has a line swisstool cannot split: " + line[:80])
    return out


def parameters(line):
    parts = tokens(line)
    command, found, at = parts[0][1], {}, 1
    while at < len(parts):
        kind, text = parts[at]
        if kind == "bare" and text == "|" and parts[at + 1:] == [("bare", "Out-Null")]:
            break
        if kind != "bare" or not text.startswith("-"):
            found.setdefault("", []).append(parts[at])
            at += 1
            continue
        name = text[1:].lower()
        if name in ("force", "recurse"):
            found[name] = True
            at += 1
            continue
        if at + 1 >= len(parts):
            raise ValueError("Windows10Fixup gives %s no value: %s" % (text, line[:80]))
        found[name] = parts[at + 1]
        at += 2
    return command, found


def full(path):
    hive, _, rest = path.partition(":")
    if hive.upper() not in HIVES or not rest.startswith("\\") or len(rest) < 2:
        return None
    return HIVES[hive.upper()] + rest.rstrip("\\")


def data(text):
    text = text.replace("%", "%%").replace('"', '\\"')
    return text + ("\\" if text.endswith("\\") else "")


class Script:
    def __init__(self, text):
        self.lines = lines(text)
        self.out = []
        self.made = set()
        self.name = None
        self.function = None

    def emit(self, command, notes=()):
        if self.name is None:
            raise ValueError("Windows10Fixup makes a change before any heading: " + command[:80])
        self.out.append((self.name, command, list(notes)))

    def run(self):
        at, calls = 0, []
        while at < len(self.lines):
            line = self.lines[at]
            found = FUNCTION.match(line)
            if found:
                at = self.function_body(found.group(1), at + 1)
                continue
            if line in CALLS:
                calls.append(line)
            elif not MAIN.match(line):
                raise ValueError("Windows10Fixup runs a line swisstool does not read: " + line[:80])
            at += 1
        if calls != CALLS:
            raise ValueError("Windows10Fixup calls its parts in an order swisstool does not read")
        return self.finish()

    def function_body(self, name, at):
        depth, body = 1, []
        while at < len(self.lines):
            line = self.lines[at]
            at += 1
            if line.endswith("{"):
                depth += 1
            elif line == "}":
                depth -= 1
                if depth == 0:
                    break
            body.append(line)
        if depth:
            raise ValueError("Windows10Fixup leaves the function %s open" % name)
        if name in HELPERS:
            return at
        if name in LEFT_FUNCTIONS:
            for line in body:
                if not LEFT.match(line) and not PACKAGE.match(line):
                    raise ValueError("Windows10Fixup runs a line swisstool does not read in %s: %s" % (name, line[:80]))
            return at
        self.function, self.name = name, None
        self.block(body, {})
        return at

    def block(self, body, values):
        at = 0
        while at < len(body):
            line = body[at]
            for variable, value in values.items():
                line = line.replace(variable, value)
            at += 1
            found = HEADING.match(line)
            if found:
                if self.name is None:
                    self.name = found.group(1)
                continue
            found = TYPE_LOOP.match(line)
            if found:
                inner, at = self.inner(body, at)
                for item in re.findall(r'"([^"]+)"', found.group(1)):
                    self.block(inner, dict(values, **{"$type": item}))
                continue
            found = KEY_LOOP.match(line)
            if found:
                inner, at = self.inner(body, at)
                if len(inner) < 3 or not KEY_SKIP.match(inner[0]) or inner[1:3] != ["continue", "}"]:
                    raise ValueError("Windows10Fixup walks keys in a way swisstool does not read")
                self.walk(found.group(1), KEY_SKIP.match(inner[0]).group(1), inner[3:], "$($k.PSChildName)", values)
                continue
            found = CHILD_LOOP.match(line)
            if found:
                inner, at = self.inner(body, at)
                self.walk(found.group(1), found.group(2), inner, "$_.PsPath", values)
                continue
            if self.function == "RegistryUserSettings" and line == "if ($uid.length -gt 0) {":
                inner, at = self.inner(body, at)
                if inner != ['$regpath = "HKU:\\$uid"']:
                    raise ValueError("Windows10Fixup picks the user hive in a way swisstool does not read")
                continue
            if self.function == "RegistrySettings" and line == "If ($IsAdmin) {":
                inner, at = self.inner(body, at)
                if len(inner) != 2 or not all(SID_CALL.match(item) for item in inner):
                    raise ValueError("Windows10Fixup runs an admin block swisstool does not read")
                continue
            if line == '$regpath = "HKCU:"' and self.function == "RegistryUserSettings":
                values["$regpath"] = "HKCU:"
                continue
            if line.startswith("if (Test-Path $od) {") or line.startswith("If (!(Test-Path $od)) {") or line.startswith("foreach ($i in"):
                inner, at = self.inner(body, at)
                for item in inner:
                    if not LEFT.match(item):
                        raise ValueError("Windows10Fixup runs a line swisstool does not read: " + item[:80])
                continue
            self.statement(line)

    def inner(self, body, at):
        depth, inner = 1, []
        while at < len(body):
            line = body[at]
            at += 1
            if line.endswith("{"):
                depth += 1
            elif line == "}":
                depth -= 1
                if depth == 0:
                    return inner, at
            inner.append(line)
        raise ValueError("Windows10Fixup leaves a block open")

    def walk(self, path, skip, inner, marker, values):
        key = self.key(path.replace("$regpath", values.get("$regpath", "$regpath")))
        if key is None:
            raise ValueError("Windows10Fixup walks keys outside the registry: " + path)
        for line in inner:
            line = line.replace("$regpath", values.get("$regpath", "$regpath"))
            if marker == "$_.PsPath":
                line = line.replace("-Path $_.PsPath", '-Path "%s\\$($k.PSChildName)"' % path.replace("$regpath", values.get("$regpath", "$regpath")))
            line = line.replace("$($k.PSChildName)", "KEYNAME")
            command, found = parameters(line)
            if command != "Set-ItemProperty" or set(found) - {"erroraction", "force"} != {"path", "name", "type", "value"}:
                raise ValueError("Windows10Fixup walks keys with a line swisstool does not read: " + line[:80])
            target = self.key(found["path"][1])
            if target != key + "\\KEYNAME":
                raise ValueError("Windows10Fixup walks keys under a path swisstool does not read: " + line[:80])
            kind, text = self.value(found)
            pattern = "\\\\" + re.escape(skip) + ("" if marker == "$_.PsPath" else "$")
            command = LOOP % (key, pattern) + 'reg add "%%%%K" /v "%s" /t %s /d "%s" /f' % (found["name"][1], kind, text)
            self.emit(command, [EVERY % (key.rsplit("\\", 1)[-1], skip + ("*" if marker == "$_.PsPath" else ""))])

    def key(self, path):
        if path.startswith("$regpath"):
            raise ValueError("Windows10Fixup writes the user hive before it picks one: " + path[:80])
        return full(path)

    def value(self, found):
        kind = TYPES.get(found["type"][1].lower())
        if kind is None:
            raise ValueError("Windows10Fixup writes a type swisstool does not read: " + found["type"][1])
        source, text = found["value"]
        if kind == "REG_BINARY":
            if source != "bytes":
                raise ValueError("Windows10Fixup writes binary data swisstool does not read")
            return kind, text
        if kind == "REG_DWORD":
            if source != "bare" or not re.match(r"^(\d+|0x[0-9A-Fa-f]+)$", text):
                raise ValueError("Windows10Fixup writes a DWORD swisstool does not read: " + text)
            return kind, text
        if source != "text" and not (source == "bare" and re.match(r"^\w+$", text)):
            raise ValueError("Windows10Fixup writes a string swisstool does not read: " + text)
        return kind, data(text)

    def note(self, key, name, kind=None):
        texts = [NOTES.get((key, name)), NOTES.get((key, name, kind))]
        if FOREIGN_SID.search(key):
            texts.append(FOREIGN_SID_NOTE)
        return [TAG + text for text in texts if text]

    def statement(self, line):
        if LEFT.match(line):
            return
        if FSUTIL.match(line):
            self.emit(line[: -len(" | Out-Null")])
            return
        found = SERVICE.match(line)
        if found:
            service, start = found.group(1), found.group(2).lower()
            if start not in STARTS:
                raise ValueError("Windows10Fixup gives a start type swisstool does not read: " + start)
            if service.lower() in SKIPPED_SERVICES:
                return
            key = SERVICES + service
            self.emit('reg query "%s" >nul 2>&1 && reg add "%s" /v "Start" /t REG_DWORD /d "%d" /f' % (key, key, STARTS[start]), self.note(key, "Start"))
            return
        line = line.replace("$regpath", self.regpath())
        if line.startswith("mkdir "):
            parts = tokens(line[len("mkdir "):])
            if len(parts) != 1 or parts[0][0] != "text":
                raise ValueError("Windows10Fixup makes a key swisstool does not read: " + line[:80])
            self.create(parts[0][1])
            return
        command, found = parameters(line)
        if command == "New-Item" and set(found) - {"erroraction"} == {"force", "path"}:
            self.create(found["path"][1])
            return
        if command == "Set-Item" and set(found) == {""} and len(found[""]) == 2:
            key = self.key(found[""][0][1])
            if key is None or found[""][1] != ("text", ""):
                raise ValueError("Windows10Fixup sets a default value swisstool does not read: " + line[:80])
            self.emit('reg query "%s" >nul 2>&1 && reg add "%s" /ve /t REG_SZ /d "" /f' % (key, key), [DEFAULT])
            return
        if command == "Set-ItemProperty" and set(found) - {"erroraction", "force"} == {"path", "name", "type", "value"}:
            key = self.key(found["path"][1])
            if key is None:
                raise ValueError("Windows10Fixup writes outside the registry: " + line[:80])
            name = found["name"][1]
            kind, text = self.value(found)
            target = "/ve" if name == "(Default)" else '/v "%s"' % name
            command = 'reg add "%s" %s /t %s /d "%s" /f' % (key, target, kind, text)
            if key.lower() not in self.made:
                command = 'reg query "%s" >nul 2>&1 && %s' % (key, command)
            notes = self.note(key, name, kind)
            if (key, found["value"][1]) == COMMAND_IN_KEY and name == "(Default)":
                notes.append(TAG + COMMAND_IN_KEY_NOTE)
            self.emit(command, notes)
            return
        if command == "Remove-ItemProperty" and set(found) - {"erroraction", "force"} == {"path", "name"}:
            key = self.key(found["path"][1])
            if key is None:
                raise ValueError("Windows10Fixup removes a value outside the registry: " + line[:80])
            self.emit('reg delete "%s" /v "%s" /f' % (key, found["name"][1]), self.note(key, found["name"][1]))
            return
        if command == "Remove-Item" and set(found) - {"erroraction", "force", "recurse"} in ({"path"}, {"literalpath"}):
            key = self.key((found.get("path") or found["literalpath"])[1])
            if key is None:
                raise ValueError("Windows10Fixup removes something swisstool does not read: " + line[:80])
            self.made = {made for made in self.made if made != key.lower() and not made.startswith(key.lower() + "\\")}
            self.emit('reg delete "%s" /f' % key)
            return
        raise ValueError("Windows10Fixup runs a line swisstool does not read: " + line[:80])

    def regpath(self):
        return "HKCU:" if self.function == "RegistryUserSettings" else "$regpath"

    def create(self, path):
        key = self.key(path)
        if key is None:
            raise ValueError("Windows10Fixup makes a key outside the registry: " + path[:80])
        parts = key.split("\\")
        for size in range(2, len(parts) + 1):
            self.made.add("\\".join(parts[:size]).lower())
        self.emit('reg add "%s" /f' % key, self.note(key, None))

    def finish(self):
        writes = set()
        for name, command, notes in self.out:
            found = re.match(r'reg add "([^"]+)" /v', command) or re.match(r'reg add "([^"]+)" /ve', command)
            if found:
                writes.add(found.group(1).lower())
        out = []
        for name, command, notes in self.out:
            bare = re.match(r'reg add "([^"]+)" /f$', command)
            if bare and any(key == bare.group(1).lower() or key.startswith(bare.group(1).lower() + "\\") for key in writes):
                continue
            out.append((name, command, notes))
        return out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Windows10Fixup project")
    return Script(found[SCRIPT].decode("utf-8-sig")).run()


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line[:120])
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, command, notes in settings(data):
        bat += [tag(name), command] + notes
    return {"windows10fixup.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
