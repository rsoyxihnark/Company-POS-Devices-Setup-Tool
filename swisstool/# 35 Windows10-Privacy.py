import io
import re
import zipfile

ID = 35
NAME = "Windows10-Privacy"
SOURCE = "Windows10-Privacy-master.zip"

README = "README.md"
MARK = "./scripts/Windows10_Privacy.ps1:"
PRIVACY = "scripts/Windows10_Privacy.ps1"
CLEANUP = "scripts/Windows10_Cleanup.ps1"
CLEANUP_NAME = "Windows10_Cleanup"
HIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
STARTS = {"automatic": 2, "manual": 3, "disabled": 4}
TYPES = {"dword": "REG_DWORD"}
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
UNTYPED = GUESS + "the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet"
CONDITION = GUESS + "the program makes this change only when a check it runs on the computer comes out a certain way"
RESET = GUESS + "the program sets this to 0 under every cleanup key that already has it, so a reg query loop finds those keys here"
LOOP = "for /f \"delims=\" %%%%K in ('reg query \"%s\" /s /v \"%s\" 2^>nul ^| findstr /b /i \"HKEY_\"') do "

ADMIN = (
    'if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole('
    '[Security.Principal.WindowsBuiltInRole] "Administrator"))'
)
QUIET = {
    "$ErrorActionPreference = \"SilentlyContinue\"",
    "$ErrorActionPreference = \"SilentlyContinue\";",
    "$error.Clear()",
    "$error.Clear();",
    "$arch = $env:PROCESSOR_ARCHITECTURE",
    "$edition = get-windowsedition -online -ErrorAction $ErrorActionPreference",
}
WARNING = re.compile(r'(?i)^(Write-Warning "[^"]*"|Write-Host "Press any key to exit the script"|read-host|exit 0;?)$')
ARCH = re.compile(r'^\$arch = "x(64|86)"$')
LIST = re.compile(r'^\$(\w+) =\s+((?:"[^"]*",)*"[^"]*")$')
PATH = re.compile(r'^\$path = "([^"]+)"$')
HOST = re.compile(r'(?i)^write-host "([^"]*)"$')
SET = re.compile(r'(?i)^Set-ItemProperty -path \$path -name (\w+) -value "([^"]*)"(?: -type "(\w+)")?$')
REMOVE = re.compile(r'(?i)^Remove-ItemProperty -path \$path -name (\w+)$')
SERVICE = re.compile(r'(?i)^set-service \$service -startuptype (\w+)$')
TASK = re.compile(r'(?i)^(\$taskdetail = Get-ScheduledTask \$task -ErrorAction \$ErrorActionPreference|(Dis|En)able-ScheduledTask \$taskdetail)$')
HEADERS = {
    'if ($enable -eq "True")': "mode",
    'if ($arch -eq "AMD64")': "arch",
    ADMIN: "admin",
    "foreach($service in $services)": "services",
    "if (Get-Service $service)": "service",
    "if (!(test-path $path))": "create",
    "if (test-path $path)": "exists",
    'if ($edition.edition -eq "Enterprise")': "edition",
    "foreach($task in $tasks)": "tasks",
    "if ($taskdetail)": "tasks",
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
    if PRIVACY not in found or CLEANUP not in found or MARK not in found.get(README, b"").decode("utf-8", "replace"):
        return None
    return found


def detect(data):
    return files(data) is not None


def statements(raw):
    out, joined = [], ""
    for line in raw.decode("utf-8-sig").replace("\r\n", "\n").split("\n"):
        line = line.strip()
        if line.startswith("#"):
            continue
        if line.endswith("`"):
            joined += line[:-1]
            continue
        line, joined = (joined + line).strip(), ""
        if line:
            out.append(line)
    if joined:
        raise ValueError("Windows10-Privacy ends a script in the middle of a line")
    return out


def full(path):
    hive, _, rest = path.partition(":\\")
    if hive.upper() not in HIVES:
        raise ValueError("Windows10-Privacy writes under a hive swisstool does not read: " + path)
    return HIVES[hive.upper()] + "\\" + rest.rstrip("\\")


def guarded(key, command):
    return 'reg query "%s" >nul 2>&1 && %s' % (key, command)


class Privacy:
    def __init__(self, raw):
        self.lines = statements(raw)
        self.out = []
        self.lists = {}
        self.name = None
        self.path = None
        self.created = set()

    def emit(self, command, notes=()):
        if not self.name:
            raise ValueError("Windows10-Privacy makes a change with no write-host name above it: " + command[:80])
        self.out.append((self.name, command, list(notes)))

    def run(self):
        stack, pending, last = [], None, None
        index = 0
        while index < len(self.lines):
            line = self.lines[index]
            index += 1
            if line == "param":
                if self.lines[index:index + 3] != ["(", "[bool]$enable = $false", ")"]:
                    raise ValueError("Windows10-Privacy takes options swisstool does not read")
                index += 3
                continue
            if line == "{":
                if pending is None:
                    raise ValueError("Windows10-Privacy opens a block with no if, else or foreach above it")
                stack.append(pending)
                pending = None
                continue
            if pending is not None:
                raise ValueError("Windows10-Privacy has an if, else or foreach with no block after it: " + line[:80])
            if line == "}":
                if not stack:
                    raise ValueError("Windows10-Privacy closes a block it never opened")
                last = stack.pop()
                continue
            if line in HEADERS:
                pending = HEADERS[line]
                last = None
                continue
            if line == "else":
                if last not in ("mode", "arch", "edition"):
                    raise ValueError("Windows10-Privacy has an else swisstool does not read")
                pending = "otherwise-" + last
                last = None
                continue
            last = None
            self.statement(line, stack)
        if stack or pending is not None:
            raise ValueError("Windows10-Privacy leaves a block open")
        return self.out

    def statement(self, line, stack):
        kinds = set(stack)
        if kinds & {"admin"}:
            if not WARNING.match(line):
                raise ValueError("Windows10-Privacy does more than stop when it is not run as administrator: " + line[:80])
            return
        if kinds & {"arch", "otherwise-arch"}:
            if not ARCH.match(line):
                raise ValueError("Windows10-Privacy does more than name the processor type: " + line[:80])
            return
        if line in QUIET:
            return
        if kinds & {"tasks"}:
            if not TASK.match(line):
                raise ValueError("Windows10-Privacy does something with scheduled tasks swisstool does not read: " + line[:80])
            return
        found = PATH.match(line)
        if found:
            self.path = full(found.group(1))
            return
        found = LIST.match(line)
        if found:
            self.lists[found.group(1)] = re.findall(r'"([^"]*)"', found.group(2))
            return
        found = HOST.match(line)
        if found:
            if found.group(1).strip():
                self.name = found.group(1).strip()
            return
        if line == "New-Item -path $path":
            if stack[-1:] != ["create"]:
                raise ValueError("Windows10-Privacy creates a key outside a test-path check")
            self.created.add(self.path.lower())
            return
        found = SERVICE.match(line)
        if found:
            self.service(found.group(1), stack)
            return
        found = SET.match(line)
        if found:
            self.write(found, stack)
            return
        found = REMOVE.match(line)
        if found:
            if stack[-1:] != ["exists"]:
                raise ValueError("Windows10-Privacy removes a value outside a test-path check")
            self.emit('reg delete "%s" /v "%s" /f' % (self.path, found.group(1)))
            return
        raise ValueError("Windows10-Privacy runs a line swisstool does not read: " + line[:80])

    def service(self, start, stack):
        if stack[-2:] != ["services", "service"] or start.lower() not in STARTS:
            raise ValueError("Windows10-Privacy sets a service start type swisstool does not read: " + start)
        template = self.name or ""
        if "$service" not in template or not self.lists.get("services"):
            raise ValueError("Windows10-Privacy sets services without naming each one")
        for name in self.lists["services"]:
            key = SERVICES + name
            self.name = template.replace("$service", name)
            self.emit(guarded(key, 'reg add "%s" /v "Start" /t REG_DWORD /d "%d" /f' % (key, STARTS[start.lower()])))
        self.name = template

    def write(self, found, stack):
        value, data, kind = found.group(1), found.group(2), found.group(3)
        notes = []
        if kind:
            if kind.lower() not in TYPES:
                raise ValueError("Windows10-Privacy writes a registry type swisstool does not read: " + kind)
            kind = TYPES[kind.lower()]
        else:
            kind = "REG_SZ"
            notes.append(UNTYPED)
        if {"edition", "otherwise-edition"} & set(stack):
            notes.append(CONDITION)
        command = 'reg add "%s" /v "%s" /t %s /d "%s" /f' % (self.path, value, kind, data)
        if self.path.lower() not in self.created:
            if "exists" not in stack:
                raise ValueError("Windows10-Privacy writes under a key it neither creates nor checks: " + self.path)
            command = guarded(self.path, command)
        self.emit(command, notes)


CLEANUP_LINES = (
    r'\$tag = "(\w+)"',
    r'\$counter = "(\d+)"',
    r'\$stateflags = \$\(\$tag\) \+ \$\(\$counter\)',
    r'\$options =\s+((?:"[^"]*",)*"[^"]*")',
    r'\$ErrorActionPreference = "SilentlyContinue";',
    r'\$error\.Clear\(\);',
    r'function errorhandling\(\$message = \$error\[0\]\.Exception\.Message, \$Code\)',
    r'\{',
    r'\$error \| out-file -PSPath \$env:temp\\PowerShell_Execution_Error\.log -Append;',
    r'\$message = "Error executing section \$\(\$code\): " \+ \$\(\$message\)',
    r'write-warning \$\(\$message\)',
    r'read-host',
    r'exit \$code;',
    r'\}',
    re.escape(ADMIN),
    r'\{',
    r'Write-Warning "[^"]*"',
    r'Write-Host "Press any key to exit the script"',
    r'read-host',
    r'exit 0;',
    r'\}',
    r'\$rootpath = "([^"]+)"',
    r'\$keys = Get-ChildItem -path \$rootpath -Recurse \| Get-ItemProperty -name \$stateflags -ErrorAction SilentlyContinue',
    r'foreach\(\$key in \$keys\.pspath\)',
    r'\{',
    r'Set-ItemProperty -path \$key -name \$stateflags -value "(\d+)" -Type (\w+)',
    r'\}',
    r'foreach\(\$option in \$options\)',
    r'\{',
    r'\$path = \$rootpath \+ \$option',
    r'Set-ItemProperty -path \$path -name \$stateflags -value "(\d+)" -Type (\w+)',
    r'\}',
    r'\$error\.Clear\(\);',
    r'\$prog = "\$env:SystemRoot\\System32\\cleanmgr\.exe"',
    r'\$param = "/sagerun:\$counter /setup"',
    r'start-Process -FilePath \$prog -ArgumentList \$param -wait -passthru',
    r'if \(\$error\.Count -gt 0\)',
    r'\{',
    r'errorhandling -code 1;',
    r'\}',
)


def kind_of(found):
    if found.lower() not in TYPES:
        raise ValueError("Windows10_Cleanup writes a registry type swisstool does not read: " + found)
    return TYPES[found.lower()]


def cleanup(raw):
    lines = statements(raw)
    if len(lines) != len(CLEANUP_LINES):
        raise ValueError("Windows10_Cleanup is not the script swisstool reads")
    captured = []
    for line, pattern in zip(lines, CLEANUP_LINES):
        found = re.fullmatch(pattern, line)
        if not found:
            raise ValueError("Windows10_Cleanup runs a line swisstool does not read: " + line[:80])
        captured += found.groups()
    prefix, counter, options, root, reset, reset_kind, chosen, chosen_kind = captured
    value = prefix + counter
    root = full(root)
    out = [(CLEANUP_NAME, LOOP % (root, value) + 'reg add "%%%%K" /v "%s" /t %s /d "%s" /f' % (value, kind_of(reset_kind), reset), [RESET])]
    for option in re.findall(r'"([^"]*)"', options):
        key = root + "\\" + option
        out.append((CLEANUP_NAME, guarded(key, 'reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, value, kind_of(chosen_kind), chosen)), []))
    return out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Windows10-Privacy project")
    return Privacy(found[PRIVACY]).run() + cleanup(found[CLEANUP])


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, notes in settings(data):
        bat += [tag(name), line] + notes
    return {"windows10_privacy.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
