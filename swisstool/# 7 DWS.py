import io
import re
import struct
import zipfile

import dnfile

ID = 7
NAME = "DWS"
SOURCE = "DWS-RE-1.0.2.0.23.zip"

TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
IGNORED = re.compile(r"(?i)(Remove-AppxPackage|Remove-AppxProvisionedPackage|netsh\s+advfirewall|FirewallPolicy\\FirewallRules|\\drivers\\etc\\hosts|^route\s|^schtasks\b|ScheduledTask"
                     r"|\b(powershell|pwsh)(\.exe)?\b|\.ps1\b|%te?mp%|\$env:te?mp\b|certutil|^(if\s+(not\s+)?exist\s+(\"[^\"]*\"|\S+)\s+)?(del|erase|rd|rmdir)\s|\\Shell Icons\b|>>?\s*\"[^\"]+\"\s*echo\b)")
GONE = {
    "diagnostics tracking service": "Diagnostics Tracking Service is the display name of DiagTrack, not its service name, so no service of this name exists to delete",
    "dmwappushsvc": "the service is named dmwappushservice, so no service called dmwappushsvc exists to delete",
}
CALLS = ("RunCmd", "DisableService", "DeleteService", "AddHostToHosts", "DigTrackFullRemove", "ProcStartargs", "SetRegValueHkcu", "SetRegValueHklm", "CreateRestorePoint", "get_windowsdefender_disable", "GetPathRoot")
KINDS = {1: "REG_SZ", 2: "REG_EXPAND_SZ", 3: "REG_BINARY", 4: "REG_DWORD", 7: "REG_MULTI_SZ", 11: "REG_QWORD"}
CACHE = {}

ONE = {}
def op(code, name, arg):
    ONE[code] = (name, arg)
for c, n in [(0x00,"nop"),(0x01,"break"),(0x02,"ldarg.0"),(0x03,"ldarg.1"),(0x04,"ldarg.2"),(0x05,"ldarg.3"),(0x06,"ldloc.0"),(0x07,"ldloc.1"),(0x08,"ldloc.2"),(0x09,"ldloc.3"),(0x0A,"stloc.0"),(0x0B,"stloc.1"),(0x0C,"stloc.2"),(0x0D,"stloc.3"),(0x14,"ldnull"),(0x15,"ldc.i4.m1"),(0x16,"ldc.i4.0"),(0x17,"ldc.i4.1"),(0x18,"ldc.i4.2"),(0x19,"ldc.i4.3"),(0x1A,"ldc.i4.4"),(0x1B,"ldc.i4.5"),(0x1C,"ldc.i4.6"),(0x1D,"ldc.i4.7"),(0x1E,"ldc.i4.8"),(0x25,"dup"),(0x26,"pop"),(0x2A,"ret"),(0x46,"ldind.i1"),(0x51,"stind.ref"),(0x58,"add"),(0x59,"sub"),(0x5A,"mul"),(0x5F,"and"),(0x60,"or"),(0x66,"neg"),(0x67,"conv.i1"),(0x69,"conv.i4"),(0x6A,"conv.i8"),(0x6E,"conv.u8"),(0x7A,"throw"),(0x8E,"ldlen"),(0x9A,"ldelem.ref"),(0xA2,"stelem.ref"),(0xD1,"conv.u2"),(0xD2,"conv.u1"),(0xDC,"endfinally")]:
    op(c, n, 0)
for c in range(0x0E, 0x14): op(c, ["ldarg.s","ldarga.s","starg.s","ldloc.s","ldloca.s","stloc.s"][c-0x0E], 1)
op(0x1F, "ldc.i4.s", 1); op(0x20, "ldc.i4", 4); op(0x21, "ldc.i8", 8); op(0x22, "ldc.r4", 4); op(0x23, "ldc.r8", 8)
for c, n in [(0x27,"jmp"),(0x28,"call"),(0x29,"calli"),(0x6F,"callvirt"),(0x70,"cpobj"),(0x71,"ldobj"),(0x72,"ldstr"),(0x73,"newobj"),(0x74,"castclass"),(0x75,"isinst"),(0x79,"unbox"),(0x7B,"ldfld"),(0x7C,"ldflda"),(0x7D,"stfld"),(0x7E,"ldsfld"),(0x7F,"ldsflda"),(0x80,"stsfld"),(0x81,"stobj"),(0x8C,"box"),(0x8D,"newarr"),(0x8F,"ldelema"),(0xA3,"ldelem"),(0xA4,"stelem"),(0xA5,"unbox.any"),(0xC2,"refanyval"),(0xC6,"mkrefany"),(0xD0,"ldtoken")]:
    op(c, n, 4)
for c in range(0x2B, 0x38): op(c, "br.s", 1)
for c in range(0x38, 0x45): op(c, "br", 4)
op(0x45, "switch", -1); op(0xDD, "leave", 4); op(0xDE, "leave.s", 1)
for c in list(range(0x47, 0x51)) + list(range(0x52, 0x58)) + list(range(0x5B, 0x5F)) + list(range(0x61, 0x66)) + [0x68] + list(range(0x6B, 0x6E)) + list(range(0x76, 0x79)) + list(range(0x82, 0x8C)) + list(range(0x90, 0x9A)) + list(range(0x9B, 0xA2)) + list(range(0xB3, 0xBB)) + [0xC3] + list(range(0xD3, 0xD9)) + [0xD9, 0xDA, 0xDB, 0xDF, 0xE0]:
    ONE.setdefault(c, ("op%02x" % c, 0))
TWO = {0x06: ("ldftn", 4), 0x07: ("ldvirtftn", 4), 0x09: ("ldarg", 2), 0x0A: ("ldarga", 2), 0x0B: ("starg", 2), 0x0C: ("ldloc", 2), 0x0D: ("ldloca", 2), 0x0E: ("stloc", 2), 0x12: ("unaligned", 1), 0x15: ("initobj", 4), 0x16: ("constrained", 4), 0x1C: ("sizeof", 4), 0x1A: ("rethrow", 0), 0x13: ("volatile", 0), 0x14: ("tail", 0), 0x17: ("cpblk", 0), 0x18: ("initblk", 0), 0x01: ("ceq", 0), 0x02: ("cgt", 0), 0x03: ("cgt.un", 0), 0x04: ("clt", 0), 0x05: ("clt.un", 0), 0x1D: ("refanytype", 0), 0x0F: ("localloc", 0), 0x11: ("endfilter", 0), 0x00: ("arglist", 0)}



def text(value):
    return str(value.value if hasattr(value, "value") else value)


def walk(code):
    pos = 0
    while pos < len(code):
        first = code[pos]
        pos += 1
        if first == 0xFE:
            name, size = TWO.get(code[pos], ("fe%02x" % code[pos], 0))
            pos += 1
        else:
            name, size = ONE.get(first, ("op%02x" % first, 0))
        value = None
        if size == -1:
            count = struct.unpack_from("<I", code, pos)[0]
            pos += 4 + 4 * count
        elif size:
            value = int.from_bytes(code[pos:pos + size], "little", signed=name.startswith("ldc"))
            pos += size
        yield name, value


def resources(exe, program, name):
    base = program.get_offset_from_rva(program.net.struct.ResourcesRva)
    for row in program.net.mdtables.ManifestResource:
        if text(row.Name) == name:
            size = struct.unpack_from("<I", exe, base + row.Offset)[0]
            return exe[base + row.Offset + 4:base + row.Offset + 4 + size]
    raise ValueError("the AntiSpy program has no resource " + name)


def number(blob, pos):
    value, shift = 0, 0
    while True:
        byte = blob[pos]
        pos += 1
        value |= (byte & 0x7F) << shift
        shift += 7
        if not byte & 0x80:
            return value, pos


def strings(blob):
    skip = struct.unpack_from("<I", blob, 8)[0]
    pos = 12 + skip
    count, kinds = struct.unpack_from("<II", blob, pos + 4)
    pos += 12
    for kind in range(kinds):
        size, pos = number(blob, pos)
        pos += size
    pos += (8 - pos % 8) % 8
    pos += 8 * count
    data = struct.unpack_from("<I", blob, pos)[0]
    pos += 4
    found = {}
    for entry in range(count):
        size, pos = number(blob, pos)
        key = blob[pos:pos + size].decode("utf-16-le")
        pos += size
        place = data + struct.unpack_from("<I", blob, pos)[0]
        pos += 4
        code, at = number(blob, place)
        if code == 1:
            size, at = number(blob, at)
            found[key] = blob[at:at + size].decode("utf-8")
    return found


def program(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    exe = data
    try:
        if data[:2] == b"PK":
            with zipfile.ZipFile(io.BytesIO(data)) as archive:
                names = [name for name in archive.namelist() if name.lower().endswith("dws.exe")]
                exe = archive.read(names[0]) if names else b""
        if exe[:2] == b"MZ":
            loaded = dnfile.dnPE(data=exe)
            if loaded.net and any(text(row.TypeName) == "DwsResources" for row in loaded.net.mdtables.TypeDef):
                found = (exe, loaded)
    except Exception:
        found = None
    CACHE[data] = found
    return found


def detect(data):
    return program(data) is not None


def body(exe, loaded, method):
    offset = loaded.get_offset_from_rva(method.Rva)
    head = exe[offset]
    if head & 3 == 2:
        return exe[offset + 1:offset + 1 + (head >> 2)]
    flags, stack, size = struct.unpack_from("<HHI", exe, offset)
    return exe[offset + (flags >> 12) * 4:offset + (flags >> 12) * 4 + size]


def member(loaded, token):
    tables = loaded.net.mdtables
    table, row = token >> 24, token & 0xFFFFFF
    if table == 0x06:
        return text(tables.MethodDef[row - 1].Name)
    if table == 0x0A:
        return text(tables.MemberRef[row - 1].Name)
    if table == 0x04:
        return text(tables.Field[row - 1].Name)
    return ""


def method(loaded, name):
    for row in loaded.net.mdtables.MethodDef:
        if text(row.Name) == name and row.Rva:
            return row
    raise ValueError("the DWS program has no method " + name)


def events(exe, loaded, name, switches):
    heap = loaded.net.user_strings
    found, current, args, loop, root = [], None, [], None, False
    for op, value in walk(body(exe, loaded, method(loaded, name))):
        if op == "ldstr":
            args.append(heap.get(value & 0xFFFFFF).value)
        elif op == "ldnull":
            args.append(None)
        elif op.startswith("ldc.i4"):
            args.append(value if value is not None else (-1 if op.endswith("m1") else int(op.split(".")[-1])))
        elif op in ("ldfld", "ldsfld"):
            field = member(loaded, value)
            if field in switches:
                current, args, loop = field, [], None
            elif field in LISTS:
                loop = field
        elif op in ("call", "callvirt"):
            called = member(loaded, value)
            if called == "GetPathRoot":
                root = True
            elif called in CALLS:
                found.append((current, called, list(args), loop, root))
                args, root = [], False
            elif called == "Log":
                args = []
            elif called == "Dispose":
                loop = None
    return found


LISTS = ("Disabletaskslist", "Regkeyvalandother", "IpAddr", "ServicesList", "Hostsdomains")


def lists(exe, loaded):
    heap = loaded.net.user_strings
    found, current = {}, []
    for op, value in walk(body(exe, loaded, [row for row in loaded.net.mdtables.MethodDef if text(row.Name) == ".cctor" and row.Rva and any(member(loaded, v) == "Hostsdomains" for o, v in walk(body(exe, loaded, row)) if o == "stsfld")][0])):
        if op == "ldstr":
            current.append(heap.get(value & 0xFFFFFF).value)
        elif op == "stsfld":
            found[member(loaded, value)] = current
            current = []
    return found


def labels(exe, loaded):
    blob = resources(exe, loaded, "DWS.g.resources")
    found = {}
    for field in [member(loaded, value) for op, value in walk(body(exe, loaded, method(loaded, "MainDWSButton_Click"))) if op == "ldfld"]:
        at = blob.find(field.encode())
        if field.startswith("Switch") and at >= 0:
            texts = [part.decode("ascii") for part in re.findall(rb"[\x20-\x7e]{3,}", blob[at + len(field):at + len(field) + 200])]
            found[field] = [part for part in texts if part not in ("IsChecked$", "TrueY", "FalseY")][0].lstrip("\x24\x26")
    return found


def regfile(content):
    lines, key = [], None
    for raw in content.replace("\r\n", "\n").split("\n"):
        line = raw.strip()
        if line.startswith("[-"):
            lines.append('reg delete "%s" /f' % line[2:-1])
        elif line.startswith("["):
            key = line[1:-1]
        elif "=" in line and key:
            name, value = line.split("=", 1)
            name = name.strip('"')
            target = '/ve' if name == "@" else '/v "%s"' % name
            if value == "-":
                lines.append('reg delete "%s" %s /f' % (key, target))
            elif value.lower().startswith("dword:"):
                lines.append('reg add "%s" %s /t REG_DWORD /d "%d" /f' % (key, target, int(value[6:], 16)))
            elif value.startswith('"'):
                lines.append('reg add "%s" %s /t REG_SZ /d "%s" /f' % (key, target, value[1:-1].replace("\\\\", "\\")))
            else:
                raise ValueError("unknown value in the DWS registry file: " + line)
            if key.upper().startswith("HKEY_LOCALMACHINE"):
                lines.append(TAG + "the key starts with HKEY_LOCALMACHINE instead of HKEY_LOCAL_MACHINE, so Windows rejects it and nothing is written")
    return lines


def service(name):
    return 'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\%s" /v "Start" /t REG_DWORD /d "4" /f' % name


def deleted(name):
    name = name.strip('"')
    return ['reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\%s" /f' % name] + ([TAG + GONE[name.lower()]] if name.lower() in GONE else [])


def command(text_):
    text_ = text_[3:] if text_.lower().startswith("/c ") else text_
    if IGNORED.search(text_.strip()):
        return []
    found = re.match(r'(?i)sc config "?([^"\s]+)"? start= ?disabled$', text_.strip())
    if found:
        return [service(found.group(1))] + ([TAG + "sc needs a space after start=, so this command in DWS never changes the service"] if "start=disabled" in text_ else [])
    found = re.match(r'(?i)(?:sc(?:\.exe)?|net) stop "?([^"]+?)"?$', text_.strip())
    if found:
        return [service(found.group(1))]
    found = re.match(r'(?i)sc(?:\.exe)? delete "?([^"]+?)"?$', text_.strip())
    if found:
        return deleted(found.group(1))
    return [re.sub(r"%([A-Za-z])\b", r"%%\1", text_)]


def translate(event, data, exe, loaded):
    current, called, args, loop, root = event
    texts = [arg for arg in args if isinstance(arg, str)]
    looped = bool(loop) and not root and (
        (called in ("RunCmd", "ProcStartargs") and texts and "{0}" in texts[-1])
        or (called == "DisableService" and not texts)
        or (called in ("SetRegValueHkcu", "SetRegValueHklm") and len([arg for arg in args if not isinstance(arg, int)]) == 2 and args and args[-2] == "Deny"))
    items = sorted(data[loop], key=str.lower) if looped else [None]
    out = []
    for item in items:
        if called == "RunCmd":
            pattern = [arg for arg in args if isinstance(arg, str)][-1]
            out += command(pattern.replace("{0}", item if item is not None else "%SystemDrive%\\"))
        elif called == "ProcStartargs":
            if len(texts) < 2:
                continue
            program_, line = texts[-2:]
            line = "%s %s" % (program_, line.replace("{0}", item))
            if not IGNORED.search(line):
                out.append(line)
        elif called == "DisableService":
            out.append(service(item if item is not None else [arg for arg in args if isinstance(arg, str)][-1]))
        elif called == "DeleteService":
            out += deleted([arg for arg in args if isinstance(arg, str)][-1])
        elif called in ("SetRegValueHkcu", "SetRegValueHklm"):
            root = "HKEY_CURRENT_USER\\" if called.endswith("Hkcu") else "HKEY_LOCAL_MACHINE\\"
            kind = args[-1]
            given = [arg for arg in args[:-1] if not isinstance(arg, int)]
            if item is not None:
                key, (name, value) = item, given[-2:]
            elif len(given) >= 3:
                key, name, value = given[-3:]
            else:
                key, value, name = given[-2], given[-1], None
            target = '/ve' if name is None else '/v "%s"' % name
            out.append('reg add "%s%s" %s /t %s /d "%s" /f' % (root, key.strip("\\"), target, KINDS[kind], value))
        elif called == "get_windowsdefender_disable":
            out += regfile(strings(resources(exe, loaded, "DWS.Properties.Resources.resources"))["windowsdefender_disable"])
        elif called == "DigTrackFullRemove":
            for inner in events(exe, loaded, "DigTrackFullRemove", ()):
                out += translate((current,) + inner[1:], data, exe, loaded)
    return out


HIVES = {"hklm": "HKEY_LOCAL_MACHINE", "hkcu": "HKEY_CURRENT_USER", "hkcr": "HKEY_CLASSES_ROOT", "hku": "HKEY_USERS", "hkcc": "HKEY_CURRENT_CONFIG"}


def standard(line):
    line = re.sub(r"(?i)(?<![A-Za-z0-9_])(HKLM|HKCU|HKCR|HKU|HKCC):\\", lambda found: "Registry::" + HIVES[found.group(1).lower()] + "\\", line)
    line = re.sub(r"(?i)(?<![A-Za-z0-9_:])(HKLM|HKCU|HKCR|HKU|HKCC)(?=\\)", lambda found: HIVES[found.group(1).lower()], line)
    if re.match(r"(?i)\s*reg(\.exe)?\s+(add|delete)\s", line):
        line = re.sub(r'(?i)^(\s*reg(?:\.exe)?\s+(?:add|delete)\s+)([^\s"]+)', lambda found: found.group(1) + quoted(found.group(2)), line)
        line = re.sub(r'(?i)(\s/[vd]\s+)(?!/)([^\s"]+)', lambda found: found.group(1) + quoted(found.group(2)), line)
    return line


def quoted(text):
    return '"' + text + ("\\" if text.endswith("\\") else "") + '"'


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248:
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    found = program(data)
    if not found:
        raise ValueError("this file holds no DWS rule set")
    exe, loaded = found
    data_ = lists(exe, loaded)
    names = labels(exe, loaded)
    closure = {}
    fields = [(op, member(loaded, value)) for op, value in walk(body(exe, loaded, method(loaded, "MainDWSButton_Click"))) if op in ("ldfld", "stfld")]
    for (op, switch), (op2, stored) in zip(fields, fields[1:]):
        if op == "ldfld" and switch in names and op2 == "stfld":
            closure[stored] = names[switch]
    blocks = {}
    for event in events(exe, loaded, "<MainDWSButton_Click>b__0", tuple(closure)):
        if event[0] in closure and event[1] != "GetPathRoot":
            blocks.setdefault(closure[event[0]], []).extend(translate(event, data_, exe, loaded))
    update = []
    for event in events(exe, loaded, "ButtonDisableWindowsUpdate_Click", ()):
        update += translate(event, data_, exe, loaded)
    blocks["Disable Windows Update"] = update
    bat = ["chcp 65001 >nul"]
    for name in sorted(blocks, key=lambda item: item.strip().lower()):
        seen, repeat = set(), False
        for line in blocks[name]:
            if line.startswith(TAG):
                if not repeat:
                    bat.append(line)
                continue
            line = standard(line)
            repeat = line.lower() in seen
            if repeat:
                continue
            seen.add(line.lower())
            bat.append(tag(name))
            bat.append(line)
    return {"dws.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
