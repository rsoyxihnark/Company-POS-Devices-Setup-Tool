import re

ID = 42
NAME = "Debloat-Windows10"
SOURCE = "Y5UGBanc.txt"

MARK = "Debloats and customizes Windows 10 Enterprise N LTSB."
HIVES = {"hkcu": "HKEY_CURRENT_USER", "hklm": "HKEY_LOCAL_MACHINE", "hkcr": "HKEY_CLASSES_ROOT"}
POLICY_HIVES = {"machine": "HKEY_LOCAL_MACHINE", "user": "HKEY_CURRENT_USER"}
POLICY_TYPES = {"dword": "REG_DWORD", "string": "REG_SZ"}
TYPES = {"dword": "REG_DWORD", "string": "REG_SZ"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
POLICY = GUESS + "the program sets this through Local Group Policy with Set-PolicyFileEntry, so the reg command was worked out from the policy it writes"
UNTYPED = GUESS + "the program gives no type here, and PowerShell only writes %s when the value does not exist yet"
CHECK = GUESS + "the program makes this change only when a check it runs on the computer comes out a certain way"
PROGRESS = re.compile(r'^Write-Progress -Activity "([^"]+)" -Status "Progress:" -PercentComplete \d+(\s+#.*)?$')
SERVICE = re.compile(r"^cmd /c sc config (\S+) start= disabled \| out-null(\s+#.*)?$")
POLICY_LINE = re.compile(
    r"^Set-PolicyFileEntry -Path \$env:systemroot\\system32\\GroupPolicy\\(Machine|User)\\registry\.pol"
    r' -Key "([^"]+)" -ValueName (\S+) -Type (\w+) -Data (?:"([^"]*)"|(\S+))$'
)
DROP_VALUE = re.compile(
    r'^if \(\(Get-ItemProperty -Path "([^"]+)" -Name (\w+) -ErrorAction SilentlyContinue\) -ne \$null\)'
    r' \{ Remove-ItemProperty -Path "([^"]+)" -Name "?(\w+)"?(?: -Force)? \}$'
)
PIPED_REG = re.compile(r"^echo Y \| (reg (?:add|delete) .*) \| Out-Null$")
PLAIN_REG = re.compile(r"^(reg delete .*) \| Out-Null$")
CMDLET = re.compile(r"^(Set-ItemProperty|New-ItemProperty|New-Item|Remove-Item) (.*)$")
CALL = re.compile(r"^(Disable-ScheduledTasks|Disable-Services|Tweak-Settings|Edit-Hosts|Tweak-LocalPolicy|Tweak-Registry|Customize-Windows|Remove-Features) \$\w+$")
LEFT = re.compile(
    r"^(cls"
    r"|\$ErrorActionPreference\s*=\s*\"Continue\""
    r"|\$(settings|hosts|localpolicy|registry|features|services|schdtasks|customize) = \$(true|false) #.*"
    r"|function [\w-]+\(\$isenable\)"
    r"|\{|\}|else"
    r"|schtasks /Change /TN \"[^\"]+\" /Disable \| out-null"
    r"|Set-Content \S+ -Value \"\" -Force"
    r"|if \(!\(test-path -PathType Leaf C:\\registry-backup-\w+\.reg\)\) \{ reg export \w+ C:\\registry-backup-\w+\.reg \| Out-Null \}"
    r"|\$file = \"C:\\Windows\\System32\\drivers\\etc\\hosts\""
    r"|\"127\.0\.0\.1 [^\"]+\" \| Out-File -encoding ASCII -append \$file"
    r"|\$command = get-command Set-PolicyFileEntry -ErrorAction SilentlyContinue"
    r"|Write-(Host|Warning) \"[^\"]*\"( -ForegroundColor \w+)?"
    r"|install-module PolicyFileEditor -Force -Confirm:\$true"
    r"|Start-Sleep \d+(\s+#.*)?"
    r"|gpupdate /force \| Out-Null"
    r"|New-PSDrive -Name HKCR -PSProvider Registry -Root HKEY_CLASSES_ROOT( -ErrorAction SilentlyContinue)? \| Out-Null"
    r"|\$OneDrive\w+ = \S+"
    r"|Get-Process \*OneDrive\* \| Stop-Process -Force \| Out-Null"
    r"|& \$OneDrivex(86|64) \"/uninstall\" \| Out-Null"
    r"|taskkill /F /IM explorer\.exe \| Out-Null"
    r"|if \(Test-Path \"[^\"]+\"\) \{ rd \"[^\"]+\" -Recurse -Force \| Out-Null \}"
    r"|rd \"[^\"]+\" -Recurse -Force \| Out-Null"
    r"|cmd\.exe \"/c takeown .*\" \| Out-Null"
    r"|TakeOwnership-RegKey \"\w+\" \"[^\"]+\" \| Out-Null"
    r"|Start-Process explorer\.exe"
    r"|Read-Host\s+\"[^\"]*\""
    r"|Dism /online /(Disable|Enable)-Feature /FeatureName:[\w.-]+ /quiet /norestart)$"
)
OPEN = [
    (re.compile(r"^if \(\$(isenable|schdtasks) -eq \$true\)$"), "plain"),
    (re.compile(r"^if \(\$command -ne \$null\)(\s+#.*)?$"), "plain"),
    (re.compile(r"^if \(\$command -eq \$null\)(\s+#.*)?$"), "skip"),
    (re.compile(r"^if \(\(Get-Command Set-PolicyFileEntry -ErrorAction SilentlyContinue\) -eq \$null\)(\s+#.*)?$"), "skip"),
    (re.compile(r"^else$"), "skip"),
    (re.compile(r"^if \(\(Get-Process \*OneDrive\*\) -ne \$null\)(\s+#.*)?$"), "skip"),
    (re.compile(r"^if \(\$OneDriveEnabled -eq \$true\)$"), "check"),
    (re.compile(r"^if \(Test-Path \$OneDrivex(86|64)\)$"), "skip"),
    (re.compile(r'^if \(Test-Path "\$env:LOCALAPPDATA\\Microsoft\\OneDrive"\)$'), "skip"),
    (re.compile(r'^if \(Test-Path "HK\w\w:\\[^"]+"\)$'), "check"),
    (re.compile(r'^If \(-Not \(Test-Path "(HK\w\w:[^"]+)"\)\)$'), "absent"),
]
SWITCHES = {"force", "recurse"}


def detect(data):
    try:
        text = data.decode("utf-8-sig")
    except UnicodeDecodeError:
        return False
    return text.startswith("<#") and MARK in text[:2000] and "Debloat-Windows10.ps1" in text[:2000]


def full(path):
    found = re.match(r"(?i)^(HKCU|HKLM|HKCR):\\?(.*)$", path)
    if not found:
        raise ValueError("Debloat-Windows10 writes to a registry path swisstool does not read: " + path)
    rest = found.group(2).rstrip("\\")
    return HIVES[found.group(1).lower()] + ("\\" + rest if rest else "")


def unquote(token):
    if token.startswith('"') and token.endswith('"') and len(token) > 1:
        return re.sub(r"`(.)", r"\1", token[1:-1]), "text"
    if token.startswith("'") and token.endswith("'") and len(token) > 1:
        return token[1:-1].replace("''", "'"), "text"
    if re.fullmatch(r"-?\d+|0x[0-9A-Fa-f]+", token):
        return token, "number"
    return token, "bare"


def words(text):
    found, at = [], 0
    while at < len(text):
        if text[at].isspace():
            at += 1
            continue
        start = at
        while at < len(text) and not text[at].isspace():
            if text[at] in "\"'":
                quote = text[at]
                at += 1
                while at < len(text) and text[at] != quote:
                    at += 2 if quote == '"' and text[at] == "`" else 1
                if at >= len(text):
                    raise ValueError("Debloat-Windows10 leaves a quote open: " + text[:80])
            at += 1
        found.append(text[start:at])
    return found


def arguments(text):
    tokens = words(text)
    while tokens and tokens[-1] != "|" and tokens[-1].startswith("#"):
        tokens.pop()
    if "#" in tokens:
        tokens = tokens[:tokens.index("#")]
    if tokens[-2:] != ["|", "Out-Null"]:
        raise ValueError("Debloat-Windows10 runs a registry command swisstool does not read: " + text[:80])
    tokens = tokens[:-2]
    named, positional, at = {}, [], 0
    while at < len(tokens):
        token = tokens[at]
        if token.startswith("-") and not re.fullmatch(r"-\d+", token):
            name = token[1:].lower()
            if name in SWITCHES:
                named[name] = True
                at += 1
                continue
            if at + 1 >= len(tokens):
                raise ValueError("Debloat-Windows10 gives no value to -" + name)
            named[name] = unquote(tokens[at + 1])
            at += 2
            continue
        positional.append(unquote(token))
        at += 1
    if positional and "path" not in named:
        named["path"] = positional.pop(0)
    if positional:
        raise ValueError("Debloat-Windows10 gives an argument swisstool does not read: " + text[:80])
    return named


def bat_text(value):
    return value.replace("%", "%%").replace('"', '\\"')


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def number(value):
    if not re.fullmatch(r"\d+|0x[0-9A-Fa-f]+", value):
        raise ValueError("Debloat-Windows10 writes a number swisstool cannot read: " + value)
    return value


class Script:
    def __init__(self, text):
        self.lines = text.replace("\r\n", "\n").split("\n")
        self.bat = ["chcp 65001 >nul"]
        self.activity = None
        self.made = set()

    def emit(self, command, notes=()):
        if self.activity is None:
            raise ValueError("Debloat-Windows10 changes the registry before it shows what it is doing: " + command[:80])
        self.bat += [tag(self.activity), command] + list(notes)

    def read(self):
        stack, pending, skipping = [], None, None
        for raw in self.lines:
            line = raw.strip()
            if skipping == "header":
                if line == "#>":
                    skipping = None
                continue
            if skipping == "owner":
                if line.startswith("# ====="):
                    skipping = None
                continue
            if line == "<#":
                skipping = "header"
                continue
            if line.startswith("function TakeOwnership-RegKey("):
                skipping = "owner"
                continue
            if not line or line.startswith("#"):
                continue
            if line == "{":
                stack.append(pending or ("plain",))
                pending = None
                continue
            if line == "}":
                if not stack:
                    raise ValueError("Debloat-Windows10 closes a block it never opened")
                stack.pop()
                continue
            opened = self.opening(line)
            if opened:
                pending = opened
                continue
            if any(block[0] == "skip" for block in stack):
                continue
            self.statement(line, stack)
        if stack or skipping:
            raise ValueError("Debloat-Windows10 leaves a block open")
        self.bat.append("")
        return ("\r\n".join(self.bat)).encode("utf-8")

    def opening(self, line):
        for rule, kind in OPEN:
            found = rule.match(line)
            if found:
                return (kind, full(found.group(1))) if kind == "absent" else (kind,)
        if re.match(r"(?i)^if\b", line) and not line.endswith("}"):
            raise ValueError("Debloat-Windows10 checks something swisstool does not read: " + line[:80])
        return None

    def statement(self, line, stack):
        found = PROGRESS.match(line)
        if found:
            self.activity = found.group(1)
            return
        if LEFT.match(line) or CALL.match(line):
            return
        checked = any(block[0] == "check" for block in stack)
        absent = [block[1] for block in stack if block[0] == "absent"]
        found = SERVICE.match(line)
        if found:
            self.emit('reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, found.group(1)))
            return
        found = POLICY_LINE.match(line)
        if found:
            self.policy(*found.groups())
            return
        found = DROP_VALUE.match(line)
        if found:
            if full(found.group(1)).lower() != full(found.group(3)).lower() or found.group(2).lower() != found.group(4).lower():
                raise ValueError("Debloat-Windows10 removes a value other than the one it checks: " + line[:80])
            self.emit('reg delete "%s" /v "%s" /f' % (full(found.group(3)), found.group(4)))
            return
        found = PIPED_REG.match(line) or PLAIN_REG.match(line)
        if found:
            self.reg(found.group(1), checked)
            return
        found = CMDLET.match(line)
        if found:
            self.cmdlet(found.group(1).lower(), arguments(found.group(2)), checked, absent)
            return
        raise ValueError("Debloat-Windows10 runs a line swisstool does not read: " + line[:80])

    def policy(self, scope, key, name, kind, text, bare):
        hive = POLICY_HIVES[scope.lower()] + "\\" + key.rstrip("\\")
        if name.lower().startswith("**del."):
            self.emit('reg delete "%s" /v "%s" /f' % (hive, name[6:]), [POLICY])
            return
        if name.startswith("**"):
            raise ValueError("Debloat-Windows10 writes a policy entry swisstool does not read: " + name)
        typ = POLICY_TYPES.get(kind.lower())
        if typ is None:
            raise ValueError("Debloat-Windows10 writes a policy type swisstool does not know: " + kind)
        data = text if text is not None else bare
        if typ == "REG_DWORD":
            data = number(data)
        self.emit('reg add "%s" /v "%s" /t %s /d "%s" /f' % (hive, name, typ, bat_text(data)), [POLICY])

    def reg(self, command, checked):
        tokens = [unquote(token) for token in words(command)]
        verb = tokens[1][0].lower()
        key = tokens[2][0]
        if not re.match(r"HKEY_(CLASSES_ROOT|CURRENT_USER|LOCAL_MACHINE)\\", key):
            raise ValueError("Debloat-Windows10 runs reg on a key swisstool does not read: " + key)
        rest, at, parts = tokens[3:], 0, []
        while at < len(rest):
            switch = rest[at][0].lower()
            if switch in ("/f", "/ve"):
                parts.append(switch)
                at += 1
            elif switch in ("/v", "/t", "/d") and at + 1 < len(rest):
                value = rest[at + 1][0]
                if switch == "/t" and value.upper() not in ("REG_SZ", "REG_DWORD"):
                    raise ValueError("Debloat-Windows10 runs reg with a type swisstool does not know: " + value)
                if switch == "/d":
                    value = value.replace('\\"', '"')
                parts.append(switch + " " + (value.upper() if switch == "/t" else '"%s"' % bat_text(value)))
                at += 2
            else:
                raise ValueError("Debloat-Windows10 runs reg with a switch swisstool does not read: " + command[:80])
        self.made.add(key.lower())
        self.emit('reg %s "%s" %s' % (verb, key, " ".join(parts)), [CHECK] if checked else [])

    def cmdlet(self, name, found, checked, absent):
        unknown = set(found) - {"path", "name", "value", "propertytype", "type", "force", "recurse", "erroraction"}
        if unknown or found.get("erroraction", ("SilentlyContinue",))[0] != "SilentlyContinue":
            raise ValueError("Debloat-Windows10 runs %s with options swisstool does not read" % name)
        key = full(found["path"][0])
        notes = [CHECK] if checked else []
        if name == "new-item":
            if "name" in found:
                key += "\\" + found["name"][0]
            if not absent:
                self.made.add(key.lower())
                self.emit('reg add "%s" /f' % key, notes)
            return
        if name == "remove-item":
            if not found.get("recurse"):
                raise ValueError("Debloat-Windows10 removes a key without its subkeys: " + key)
            self.emit('reg delete "%s" /f' % key, notes)
            return
        value, form = found["value"]
        kind = (found.get("propertytype") or found.get("type") or (None,))[0]
        if kind is None:
            typ = "REG_DWORD" if form == "number" else "REG_SZ"
            notes.append(UNTYPED % typ)
        else:
            typ = TYPES.get(kind.lower())
            if typ is None:
                raise ValueError("Debloat-Windows10 writes a type swisstool does not know: " + kind)
        data = number(value) if typ == "REG_DWORD" else value
        target = "/ve" if found["name"][0] == "(Default)" else '/v "%s"' % found["name"][0]
        command = 'reg add "%s" %s /t %s /d "%s" /f' % (key, target, typ, bat_text(data))
        if absent:
            if absent[-1].lower() != key.lower():
                raise ValueError("Debloat-Windows10 writes a key other than the one it checks: " + key)
            command = 'reg query "%s" >nul 2>&1 || %s' % (key, command)
        else:
            if name == "new-itemproperty" and not found.get("force"):
                notes.append(CHECK)
            if key.lower() not in self.made:
                command = 'reg query "%s" >nul 2>&1 && %s' % (key, command)
        self.emit(command, notes)


def extract(data):
    text = data.decode("utf-8-sig")
    if not detect(data):
        raise ValueError("this file holds no Debloat-Windows10 script")
    return {"debloat_windows10.bat": Script(text).read()}
