import hashlib
import io
import re
import struct
import zipfile

import dnfile

ID = 46
NAME = "WinPurify"
SOURCE = "winpurify_giant.zip"
PROGRAM = "WinPurify Giant.exe"
DIGEST = "63162362662a4a26d9dd029b49ea74e0de33a649bdbce9f44f0bce287fa1fd31"
HIVES = {"HKCU": "HKEY_CURRENT_USER", "HKLM": "HKEY_LOCAL_MACHINE", "HKEY_CLASSES_ROOT": "HKEY_CLASSES_ROOT"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
VIEW = " /reg:32"
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
NO_SHELL = TAG + "Disable tracking Location info and Diagnostics Tracking Service pass this to CMD.exe without /c, so it never runs from those switches"
SET_CONTENT = TAG + "in PowerShell sc means Set-Content, so WinPurify writes a file named stop here instead of stopping the service"
BROKEN = TAG + "WinPurify writes Set-ItemProperty as Set - ItemProperty here, so PowerShell never makes this change"
REG_FILE = TAG + "WinPurify writes 0001.reg as a single line, so regedit imports none of it"
WRONG = {
    ("hkey_current_user\\software\\microsoft\\input", "tipc"): TAG + "Windows reads Enabled from the TIPC key under this one, not a value named TIPC in this key",
    ("hkey_current_user\\software\\microsoft\\windows\\currentversion", "advertisinginfo"): TAG + "Windows reads Enabled from the AdvertisingInfo key under this one, not a value named AdvertisingInfo in this key",
    ("hkey_current_user\\software\\microsoft\\wcmsvc\\wifinetworkmanager\\config", "autoconnectallowedoem"): TAG + "AutoConnectAllowedOEM 1 lets Wi-Fi Sense connect, the opposite of Disable Wi-fi sense",
    ("hkey_current_user\\software\\policies\\microsoft\\windows", "explorer"): TAG + "Windows reads NoWindowMinimizingShortcuts from the Explorer key under this one, not a value named Explorer in this key",
    ("hkey_current_user\\software\\policies\\microsoft\\windows\\explorer", "explorer"): TAG + "Windows reads EnableLegacyBalloonNotifications in this key, not a value named Explorer",
    ("hkey_current_user\\software\\currentcontrolset\\control\\session manager\\memory management", "clearpagefileatshutdown"): TAG + "Windows reads ClearPageFileAtShutdown under HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet, so this user key does nothing",
    ("hkey_current_user\\software\\microsoft\\windows\\currentversion\\explorer\\visualeffects", "visualfxsetting"): TAG + "VisualFXSetting 0 lets Windows choose the visual effects, so it does not turn them off",
}
LEFT_OUT = re.compile(r"(?i)^(Get-AppxPackage .*\| ?Remove-AppxPackage.*|get-appxpackage .*\| remove-appxpackage|Add-AppxPackage -register .*|Set-MpPreference .*|ipconfig .*|nbtstat .*|cd .*|taskkill .*|C:\\+Windows\\(System32|SysWOW64)\\OneDriveSetup\.exe /uninstall)$")
NEW_ITEM = re.compile(r"^New-Item -Path '(HKCU|HKLM):\\([^']+)'(?: -Force)? \| Out-Null$")
SET_ITEM = re.compile(r"^Set-ItemProperty -Path '(HKCU|HKLM):\\([^']+)' -Name '([^']+)' -Type DWord -Value (\d+)$")
SET_BROKEN = re.compile(r"^Set - ItemProperty - Path '(HKCU|HKLM):\\([^']+)' - Name '([^']+)' - ?Type DWord - ?Value (\d+)'?$")
REG_ADD = re.compile(r"^reg add (HKCU|HKLM)\\(\S+) /v (\w+) /t REG_DWORD /d (\d+) /f$")
SET_SERVICE = re.compile(r"^Get-Service (\w+) \| Set-Service -StartupType Disabled$")
SC_STOP = re.compile(r"^sc stop (\w+)$")
SC_CONFIG = re.compile(r"^sc config (\w+) start=disabled$")
NAMES = {0x00: "nop", 0x02: "ldarg.0", 0x03: "ldarg.1", 0x11: "ldloc.s", 0x13: "stloc.s", 0x26: "pop", 0x28: "call", 0x2A: "ret", 0x2C: "brfalse.s", 0x39: "brfalse", 0x6F: "callvirt", 0x72: "ldstr", 0x73: "newobj", 0x7B: "ldfld"}
NAMES.update({0x06 + number: "ldloc.%d" % number for number in range(4)})
NAMES.update({0x0A + number: "stloc.%d" % number for number in range(4)})
SIZES = {code: 0 for code in list(range(0x00, 0x0E)) + list(range(0x14, 0x1F)) + [0x25, 0x26, 0x2A, 0x76, 0x7A, 0x8E, 0xC3, 0xDF, 0xE0] + list(range(0x46, 0x6F)) + list(range(0x82, 0x8C)) + list(range(0x90, 0xA3)) + list(range(0xB3, 0xBB)) + list(range(0xD1, 0xDD))}
SIZES.update({code: 1 for code in list(range(0x0E, 0x14)) + list(range(0x2B, 0x38)) + [0x1F, 0xDE]})
SIZES.update({code: 4 for code in list(range(0x38, 0x45)) + [0x20, 0x22, 0x27, 0x28, 0x29, 0x6F, 0x70, 0x71, 0x72, 0x73, 0x74, 0x75, 0x79, 0x7B, 0x7C, 0x7D, 0x7E, 0x7F, 0x80, 0x81, 0x8C, 0x8D, 0x8F, 0xA3, 0xA4, 0xA5, 0xC2, 0xC6, 0xD0, 0xDD]})
SIZES.update({0x21: 8, 0x23: 8})
WIDE = {code: 0 for code in [0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x0F, 0x11, 0x13, 0x14, 0x17, 0x18, 0x1A, 0x1D, 0x1E]}
WIDE.update({0x06: 4, 0x07: 4, 0x09: 2, 0x0A: 2, 0x0B: 2, 0x0C: 2, 0x0D: 2, 0x0E: 2, 0x12: 1, 0x15: 4, 0x16: 4, 0x19: 1, 0x1C: 4})
CACHE = {}


def program(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    if data[:4] == b"PK\x03\x04":
        try:
            with zipfile.ZipFile(io.BytesIO(data)) as archive:
                for item in archive.infolist():
                    if item.filename.split("/")[-1].lower() == PROGRAM.lower():
                        exe = archive.read(item)
                        if hashlib.sha256(exe).hexdigest() == DIGEST:
                            found = exe
        except zipfile.BadZipFile:
            found = None
    CACHE[data] = found
    return found


def detect(data):
    return program(data) is not None


def text(value):
    return str(value.value if hasattr(value, "value") else value)


def walk(code):
    pos = 0
    while pos < len(code):
        start, first = pos, code[pos]
        pos += 1
        if first == 0xFE:
            size, name = WIDE.get(code[pos]), "other"
            pos += 1
        elif first == 0x45:
            size, name = 4 + 4 * int.from_bytes(code[pos:pos + 4], "little"), "other"
        else:
            size, name = SIZES.get(first), NAMES.get(first, "other")
        if size is None:
            raise ValueError("WinPurify holds an instruction swisstool cannot follow at %d" % start)
        value = int.from_bytes(code[pos:pos + size], "little") if size and name != "other" else None
        pos += size
        yield start, name, value


class Program:
    def __init__(self, exe):
        self.exe = exe
        self.loaded = dnfile.dnPE(data=exe)
        if not self.loaded.net or not self.loaded.net.Flags.CLR_32BITREQUIRED:
            raise ValueError("WinPurify is built for a platform swisstool does not read")
        self.tables = self.loaded.net.mdtables
        self.raw = self.loaded.net.user_strings.__data__
        self.owner, self.fields, self.bodies = {}, {}, {}
        for row in self.tables.TypeDef:
            for method in row.MethodList:
                self.owner[method.row_index] = text(row.TypeName)
                self.bodies[(text(row.TypeName), text(method.row.Name))] = method.row
            for field in row.FieldList:
                self.fields[field.row_index] = text(row.TypeName)

    def string(self, index):
        first = self.raw[index]
        if first & 0x80 == 0:
            size, head = first, 1
        elif first & 0xC0 == 0x80:
            size, head = ((first & 0x3F) << 8) | self.raw[index + 1], 2
        else:
            size, head = ((first & 0x1F) << 24) | (self.raw[index + 1] << 16) | (self.raw[index + 2] << 8) | self.raw[index + 3], 4
        return self.raw[index + head:index + head + size - 1].decode("utf-16-le")

    def member(self, token):
        table, index = token >> 24, token & 0xFFFFFF
        if table == 0x06:
            return "%s::%s" % (self.owner.get(index), text(self.tables.MethodDef[index - 1].Name))
        if table == 0x0A:
            row = self.tables.MemberRef[index - 1]
            parent = row.Class.row
            return "%s::%s" % (text(getattr(parent, "TypeName", None) or getattr(parent, "Name", "")), text(row.Name))
        if table == 0x04:
            return "%s.%s" % (self.fields.get(index), text(self.tables.Field[index - 1].Name))
        raise ValueError("WinPurify refers to a member swisstool cannot read")

    def code(self, owner, name):
        method = self.bodies.get((owner, name))
        if method is None:
            raise ValueError("WinPurify has no " + owner + "." + name)
        offset = self.loaded.get_offset_from_rva(method.Rva)
        head = self.exe[offset]
        if head & 3 == 2:
            raw = self.exe[offset + 1:offset + 1 + (head >> 2)]
        else:
            flags, stack, size = struct.unpack_from("<HHI", self.exe, offset)
            raw = self.exe[offset + (flags >> 12) * 4:offset + (flags >> 12) * 4 + size]
        found = []
        for start, op, value in walk(raw):
            if op == "ldstr":
                value = self.string(value & 0xFFFFFF)
            elif op in ("call", "callvirt", "newobj", "ldfld"):
                value = self.member(value)
            found.append((start, op, value))
        return found

    def labels(self):
        found = {}
        steps = self.code("Form1", "InitializeComponent")
        for at in range(len(steps) - 3):
            (_, one, field), (_, two, shown), (_, three, call) = steps[at + 1:at + 4]
            if steps[at][1] == "ldarg.0" and one == "ldfld" and two == "ldstr" and three == "callvirt" and call.endswith("::set_Text"):
                field = field.split(".", 1)[1]
                if found.setdefault(field, shown) != shown:
                    raise ValueError("WinPurify shows two names for " + field)
        return found

    def switches(self):
        shown = self.labels()
        steps = self.code("Form1", "btn_start_Click")
        found = []
        for at, (start, op, value) in enumerate(steps):
            if op != "callvirt" or not value.startswith("Functions::"):
                continue
            argument = steps[at - 1][2] if steps[at - 1][1] == "ldstr" else None
            if argument == "restore" or value == "Functions::KILL_EXPLORER":
                continue
            head = [step[1:] for step in steps[at - 6:at]]
            if argument != "none" or [step[0] for step in head] != ["ldarg.0", "ldfld", "callvirt", "brfalse.s", "ldloc.0", "ldstr"] or head[2][1] != "CheckBox::get_Checked":
                raise ValueError("WinPurify runs a setting in a way swisstool does not read: " + value)
            field = head[1][1].split(".", 1)[1]
            if not field.startswith("t_") or shown.get(field) != "Off" or field[2:] not in shown:
                raise ValueError("WinPurify has a switch swisstool cannot name: " + field)
            found.append((shown[field[2:]].strip(), value.split("::", 1)[1]))
        return found

    def run(self, name):
        steps = self.code("Functions", name)
        if [step[1:] for step in steps] == [("newobj", "Core::.ctor"), ("pop", None), ("ret", None)]:
            return []
        head = [step[1:] for step in steps[:6]]
        if head[:5] != [("newobj", "Core::.ctor"), ("stloc.0", None), ("ldarg.1", None), ("ldstr", "none"), ("call", "String::op_Equality")] or head[5][0] not in ("brfalse", "brfalse.s"):
            raise ValueError("WinPurify has a setting swisstool does not read: " + name)
        stack, local, files, events = [], {"0": ("core",)}, {}, []
        for start, op, value in steps[6:]:
            if op == "ret":
                break
            if op == "nop":
                continue
            if op == "ldstr":
                stack.append(value)
            elif op == "ldarg.0":
                stack.append(("this",))
            elif op.startswith("stloc"):
                local[op.split(".")[1] if value is None else value] = stack.pop()
            elif op.startswith("ldloc"):
                stack.append(local[op.split(".")[1] if value is None else value])
            elif op == "pop":
                stack.pop()
            elif op in ("call", "callvirt"):
                self.call(name, value, stack, files, events)
            else:
                raise ValueError("WinPurify runs an instruction swisstool does not read in " + name)
        else:
            raise ValueError("WinPurify has a setting that never ends: " + name)
        if stack:
            raise ValueError("WinPurify leaves values behind in " + name)
        return events

    def call(self, name, value, stack, files, events):
        counts = {"Core::REGISTRY_USER_WRITE": 5, "Core::REGISTRY_WRITE": 5, "Core::POWERSHELL": 2, "Core::CMD": 2, "Core::WRITE_TO_HOST": 2, "Core::DEL_DIR_FILES": 2, "Core::GET_FIRST_DRIVE": 1, "Core::FILE_WRITE_ALL": 3, "Core::KILL_PROCESS": 2, "Functions::SAVE": 3, "String::Concat": 2, "Path::GetTempPath": 0, "Object::ToString": 1, "Process::Start": 2}
        if value not in counts:
            raise ValueError("WinPurify calls something swisstool does not read in %s: %s" % (name, value))
        count = counts[value]
        args = stack[len(stack) - count:] if count else []
        del stack[len(stack) - count:]
        if value in ("Core::REGISTRY_USER_WRITE", "Core::REGISTRY_WRITE"):
            if not all(isinstance(arg, str) for arg in args[1:]) or args[4] not in ("true", "false"):
                raise ValueError("WinPurify writes a registry value swisstool cannot read in " + name)
            events.append(("user" if value == "Core::REGISTRY_USER_WRITE" else "machine",) + tuple(args[1:]))
        elif value in ("Core::POWERSHELL", "Core::CMD"):
            if not isinstance(args[1], str):
                raise ValueError("WinPurify runs a command swisstool cannot read in " + name)
            events.append((value.split("::")[1].lower(), args[1]))
        elif value == "Core::FILE_WRITE_ALL":
            files[args[1]] = args[2]
        elif value == "Process::Start":
            written = files.get(args[1][len("/s "):]) if args[0] == "regedit.exe" and args[1].startswith("/s ") else None
            if written is None:
                raise ValueError("WinPurify starts a program swisstool does not read in " + name)
            events.append(("regedit", written))
            stack.append(("process",))
        elif value in ("Core::GET_FIRST_DRIVE", "Path::GetTempPath"):
            stack.append(("folder",))
        elif value in ("String::Concat", "Object::ToString"):
            stack.append(("folder",))
        elif value in ("Core::WRITE_TO_HOST", "Core::DEL_DIR_FILES", "Core::KILL_PROCESS"):
            events.append(("left out",))
        elif value == "Functions::SAVE":
            if not re.fullmatch(r"winpurify_\w+", str(args[1])):
                raise ValueError("WinPurify saves a mark swisstool does not read in " + name)


def safe(text):
    if re.search(r'["&|<>^%\r\n]', text):
        raise ValueError("value cannot be written to a batch file: " + repr(text))
    return text


def tag(name):
    line = "# " + name
    if len(line) > 248 or re.search(r"[&|<>^%\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def where(hive, path):
    return HIVES[hive] + "\\" + safe(re.sub(r"\\{2,}", r"\\", path).strip("\\"))


def write(key, value, kind, data, test=False, view=VIEW):
    if kind == "REG_DWORD" and not (re.fullmatch(r"\d+", data) and int(data) <= 0xFFFFFFFF):
        raise ValueError("WinPurify writes a number swisstool cannot write as it is: " + data)
    shown = str(int(data)) if kind == "REG_DWORD" else data
    place = '/ve' if value is None else '/v "%s"' % safe(value)
    line = 'reg add "%s" %s /t %s /d "%s" /f%s' % (key, place, kind, shown, view)
    if test:
        line = 'reg query "%s"%s >nul 2>&1 && %s' % (key, view, line)
    notes = []
    if value is not None and (key.lower(), value.lower()) in WRONG:
        notes.append(WRONG[(key.lower(), value.lower())])
    return line, notes


def service(name, notes):
    line, extra = write(SERVICES + safe(name), "Start", "REG_DWORD", "4", test=True)
    return line, extra + notes


def powershell(script, made):
    if LEFT_OUT.match(script):
        return []
    found = NEW_ITEM.match(script)
    if found:
        made.add(where(found.group(1), found.group(2)).lower())
        return []
    for pattern, notes in ((SET_ITEM, []), (SET_BROKEN, [BROKEN])):
        found = pattern.match(script)
        if found:
            key = where(found.group(1), found.group(2))
            line, extra = write(key, found.group(3), "REG_DWORD", found.group(4), test=key.lower() not in made)
            return [(line, extra + notes)]
    found = REG_ADD.match(script)
    if found:
        return [write(where(found.group(1), found.group(2)), found.group(3), "REG_DWORD", found.group(4))]
    found = SET_SERVICE.match(script)
    if found:
        return [service(found.group(1), [])]
    found = SC_STOP.match(script)
    if found:
        return [service(found.group(1), [SET_CONTENT])]
    raise ValueError("WinPurify runs a PowerShell line swisstool does not read: " + script[:120])


def registry_file(written):
    lines = written.replace("\\r\\n", "\n").replace("\\\\", "\\").split("\n")
    joined = []
    for raw in lines:
        if joined and joined[-1].endswith("\\"):
            joined[-1] = joined[-1][:-1] + raw.strip()
        else:
            joined.append(raw.strip())
    if joined[0] != "Windows Registry Editor Version 5.00":
        raise ValueError("WinPurify writes a registry file swisstool does not read")
    found, keys, key = [], [], None
    for line in joined[1:]:
        if not line:
            continue
        head = re.fullmatch(r"\[(HKEY_CLASSES_ROOT)\\([^\]]+)\]", line)
        if head:
            key = where(head.group(1), head.group(2))
            keys.append(key)
            continue
        value = re.fullmatch(r"'([^']+)'='([^']*)'", line)
        expand = re.fullmatch(r"@=hex\(2\):((?:[0-9a-f]{2},)*[0-9a-f]{2})", line)
        if key is None or not (value or expand):
            raise ValueError("WinPurify writes a registry file line swisstool does not read: " + line[:80])
        if value:
            line, notes = write(key, value.group(1), "REG_SZ", safe(value.group(2)), view="")
        else:
            data = bytes(int(part, 16) for part in expand.group(1).split(",")).decode("utf-16-le")
            if not data.endswith("\x00") or "\x00" in data[:-1] or re.search(r'[&|<>^\r\n]', data):
                raise ValueError("WinPurify writes a registry file value swisstool cannot write")
            data = data[:-1].replace("%", "%%").replace('"', '\\"')
            line = 'reg add "%s" /ve /t REG_EXPAND_SZ /d "%s" /f' % (key, data)
            notes = []
        found.append((line, notes + [REG_FILE]))
    for key in keys:
        if not any(re.match(r'reg add "%s(\\|")' % re.escape(key), line, re.I) for line, notes in found):
            found.append(('reg add "%s" /f' % key, [REG_FILE]))
    return found


def commands(events):
    found, made = [], set()
    for event in events:
        if event[0] in ("user", "machine"):
            kind, path, value, data, flag = event
            key = where("HKCU" if kind == "user" else "HKLM", path)
            found.append(write(key, value, "REG_SZ" if flag == "false" else "REG_DWORD", safe(data) if flag == "false" else data, test=kind == "user"))
        elif event[0] == "powershell":
            found += powershell(event[1], made)
        elif event[0] == "cmd":
            match = SC_CONFIG.match(event[1])
            if not match:
                raise ValueError("WinPurify passes a command to CMD.exe that swisstool does not read: " + event[1][:120])
            found.append(service(match.group(1), [NO_SHELL]))
        elif event[0] == "regedit":
            found += registry_file(event[1])
    return found


def extract(data):
    exe = program(data)
    if exe is None:
        raise ValueError("this file holds no WinPurify program swisstool knows")
    loaded = Program(exe)
    bat = ["chcp 65001 >nul"]
    for name, function in loaded.switches():
        for line, notes in commands(loaded.run(function)):
            bat += [tag(name), line] + notes
    return {"winpurify.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
