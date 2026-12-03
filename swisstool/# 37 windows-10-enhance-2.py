import io
import re
import zipfile

ID = 37
NAME = "windows-10-enhance-2"
SOURCE = "windows-10-enhance-2-master.zip"

README = "README.md"
MARK = "# Windows 10 Privacy and Control Enhance"
SCRIPT = "windows-10-enhance-privacy-and-control.ps1"
SID = "$sid"
SID_LOOP = "for /f \"tokens=2 delims=,\" %%S in ('whoami /user /fo csv /nh') do "
SID_LINE = "$sid = (New-Object System.Security.Principal.NTAccount([Environment]::UserName)).Translate([System.Security.Principal.SecurityIdentifier]).ToString()"
POLICY = re.compile(r"^(Group Policy|Local Security Policy) > ")
SCOPES = {"Group Policy > User Configuration": "HKCU", "Group Policy > Computer Configuration": "HKLM", "Local Security Policy > ": "HKLM"}
HIVES = {"HKCU": "HKCU", "HKEY_CURRENT_USER": "HKCU", "HKLM": "HKLM", "HKEY_LOCAL_MACHINE": "HKLM"}
ASIDE = re.compile(r"^(Note:|See https?://)")
OPEN = re.compile(r"^if \((.+)\) \{$")
INLINE = re.compile(r"^if \((.+)\) \{ (.+) \}$")
CONDITION = re.compile(r"^(\$\w+(\.isPresent)?)( -and \$editGroupPolicies)?$")
REG = re.compile(r'^reg (add|delete) "[^"]+"( /v ("[^"]+"|\S+))?( /t REG_\w+)?( /d ("[^"]*"|\S+))? /f$')
SC = re.compile(r"^sc\.exe (stop [\w.]+|config [\w.]+ start= disabled)$")
LEFT = re.compile(
    r"^(schtasks /Change /TN \"[^\"]+\" /Disable"
    r"|Get-AppxPackage \S+ \| Remove-AppxPackage"
    r"|(Get-AppxProvisionedPackage -Online|\$appxProvisionedPackage) \| Where-Object \{ \$_\.PackageName -Like \"[^\"]+\" \} \| ForEach-Object \{ Remove-AppxProvisionedPackage -Online -PackageName \$_\.PackageName ?\}"
    r"|\$appxProvisionedPackage = Get-AppxProvisionedPackage -Online"
    r"|& \"\$env:SystemRoot\\(System32|SysWOW64)\\OneDriveSetup\.exe\" /Uninstall"
    r"|Remove-Item \S+.* -Recurse -Force"
    r"|Set-MpPreference -\w+ \w+)$"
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


def body(text):
    lines = text.replace("\r\n", "\n").split("\n")
    for index, line in enumerate(lines):
        if line == ")" and any(earlier.startswith("Param(") for earlier in lines[:index]):
            return lines[index + 1:]
    raise ValueError("windows-10-enhance-2 has no Param block swisstool can find")


def leaves(block):
    lines = []
    for raw in block:
        text = raw.lstrip("#")
        depth = len(text) - len(text.lstrip(" "))
        text = text.strip()
        if text and not ASIDE.match(text):
            lines.append((depth, text))
    if not lines:
        return []
    deepest = max(depth for depth, text in lines)
    return [text for depth, text in lines if depth == deepest]


def scope(name):
    for start, hive in SCOPES.items():
        if name.startswith(start):
            return hive
    return None


def hive(command):
    found = re.search(r'"(HKEY_[A-Z_]+|HK[A-Z]{2})\\', command)
    return HIVES.get(found.group(1)) if found else None


class Segment:
    def __init__(self, names):
        self.names = names
        self.commands = []


class Script:
    def __init__(self, text):
        self.lines = body(text)
        self.segments = []
        self.sid = False

    def run(self):
        stack = [None]
        dead = 0
        block = []
        for raw in self.lines:
            line = raw.strip()
            if dead:
                if OPEN.match(line):
                    dead += 1
                elif line == "}":
                    dead -= 1
                continue
            if line.startswith("#"):
                block.append(line)
                continue
            if block:
                stack[-1] = Segment(leaves(block))
                self.segments.append(stack[-1])
                block = []
            if not line:
                continue
            if line == "}":
                if len(stack) == 1:
                    raise ValueError("windows-10-enhance-2 closes a block it never opened")
                stack.pop()
                continue
            found = INLINE.match(line)
            if found:
                if self.live(found.group(1)):
                    self.command(found.group(2), stack[-1])
                continue
            found = OPEN.match(line)
            if found:
                if self.live(found.group(1)):
                    stack.append(stack[-1])
                else:
                    dead = 1
                continue
            self.command(line, stack[-1])
        if len(stack) != 1 or dead:
            raise ValueError("windows-10-enhance-2 leaves a block open")
        return self.named()

    def live(self, condition):
        if condition == "$false":
            return False
        if not CONDITION.match(condition):
            raise ValueError("windows-10-enhance-2 checks a condition swisstool does not read: " + condition)
        return True

    def command(self, line, segment):
        if LEFT.match(line):
            return
        if line == SID_LINE:
            self.sid = True
            return
        if segment is None:
            raise ValueError("windows-10-enhance-2 makes a change with no comment above it: " + line[:80])
        if SC.match(line):
            segment.commands.append(line)
            return
        if not REG.match(line):
            raise ValueError("windows-10-enhance-2 runs a line swisstool does not read: " + line[:80])
        if SID in line:
            if not self.sid or line.count(SID) != 1 or "\\" + SID + '"' not in line:
                raise ValueError("windows-10-enhance-2 uses the user SID in a way swisstool does not read: " + line[:80])
            line = SID_LOOP + line.replace(SID, "%%~S")
        elif "$" in line:
            raise ValueError("windows-10-enhance-2 uses a variable swisstool does not read: " + line[:80])
        segment.commands.append(line)

    def named(self):
        out = []
        for segment in self.segments:
            if not segment.commands:
                continue
            if not segment.names:
                raise ValueError("windows-10-enhance-2 has a change under a comment with no setting name")
            fitting = [[name for name in segment.names if scope(name) in (None, hive(command))] or list(segment.names) for command in segment.commands]
            for at, command in enumerate(segment.commands):
                names = fitting[at]
                same = [spot for spot, other in enumerate(fitting) if other == names]
                if len(names) > 1 and len(same) == len(names) and all(POLICY.match(name) for name in names):
                    names = [names[same.index(at)]]
                written = [name for name in names if len(tag(name)) <= 248] or names
                out.append(("; ".join(written), command))
        return out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no windows-10-enhance-2 project")
    return Script(found[SCRIPT].decode("utf-8-sig")).run()


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line[:120])
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line in settings(data):
        bat += [tag(name), line]
    return {"windows_10_enhance_2.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
