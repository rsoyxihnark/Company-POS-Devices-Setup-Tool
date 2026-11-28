import io
import json
import re
import struct
import zipfile

import dnfile

ID = 3
NAME = "WPD.app"
SOURCE = "latest.zip"

HIVES = {0: "HKEY_CLASSES_ROOT", 1: "HKEY_CURRENT_USER", 2: "HKEY_LOCAL_MACHINE", 3: "HKEY_USERS", 4: "HKEY_CURRENT_CONFIG"}
SECTIONS = {"Root": 0, "User": 1, "Machine": 2, "Users": 3, "Config": 4}
KINDS = {1: "REG_SZ", 2: "REG_EXPAND_SZ", 3: "REG_BINARY", 4: "REG_DWORD", 7: "REG_MULTI_SZ", 11: "REG_QWORD"}
NAMED = {"String": 1, "ExpandString": 2, "Binary": 3, "DWord": 4, "MultiString": 7, "QWord": 11}
TYPES = {0: "Gp", 1: "Service", 2: "Scheduler", 3: "Registry", 4: "Pro"}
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


def unpack(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    try:
        with zipfile.ZipFile(io.BytesIO(data)) as archive:
            names = {item.filename.lower(): item.filename for item in archive.infolist()}
            if "wpd.exe" in names and "localization.json" in names:
                found = {key: archive.read(name) for key, name in names.items()}
    except zipfile.BadZipFile:
        found = None
    if found:
        try:
            program = dnfile.dnPE(data=found["wpd.exe"])
            if not program.net or not any(text(row.TypeName) == "SwitchTypeEnum" for row in program.net.mdtables.TypeDef):
                found = None
        except Exception:
            found = None
    CACHE[data] = found
    return found


def detect(data):
    return unpack(data) is not None


def loose(raw):
    return json.loads(re.sub(r",(\s*[}\]])", r"\1", raw.decode("utf-8-sig")))


def switches(exe):
    program = dnfile.dnPE(data=exe)
    tables = program.net.mdtables
    strings = program.net.user_strings
    owners = {}
    for number, row in enumerate(tables.TypeDef):
        for method in row.MethodList:
            owners[method.row_index] = text(row.TypeName)
    names = {number: text(row.Name) for number, row in enumerate(tables.Field, 1)}
    for number, method in enumerate(tables.MethodDef, 1):
        if text(method.Name) != "Setup" or not method.Rva:
            continue
        offset = program.get_offset_from_rva(method.Rva)
        head = exe[offset]
        if head & 3 == 2:
            code = exe[offset + 1:offset + 1 + (head >> 2)]
        else:
            flags, stack, size = struct.unpack_from("<HHI", exe, offset)
            code = exe[offset + (flags >> 12) * 4:offset + (flags >> 12) * 4 + size]
        found, current, history, last = [], None, [], None
        for name, value in walk(code):
            if name == "ldstr":
                last = strings.get(value & 0xFFFFFF).value
                history.append(last)
            elif name.startswith("ldc.i4"):
                last = value if value is not None else (-1 if name.endswith("m1") else int(name.split(".")[-1]))
                history.append(last)
            elif name == "box":
                continue
            elif name == "newobj":
                if value >> 24 == 0x06 and owners.get(value & 0xFFFFFF) not in (None, "SwitchParameters") and len(history) >= 2 and isinstance(history[-1], str) and isinstance(history[-2], int):
                    current = {"Type": TYPES.get(history[-2], history[-2]), "Id": history[-1]}
                last, history = None, []
            elif name == "stfld":
                if current is not None and last is not None and value >> 24 == 0x04:
                    current.setdefault(names[value & 0xFFFFFF], last)
                last, history = None, []
            elif name == "call" and value >> 24 == 0x06 and text(tables.MethodDef[(value & 0xFFFFFF) - 1].Name) == "SetupButton":
                if current is not None:
                    found.append(current)
                current, last, history = None, None, []
            elif name in ("ldfld", "ldsfld", "call", "callvirt", "ldloc", "ldloc.s", "ldnull", "ldarg.0"):
                last = None
        if any(item["Id"] == "CEIPEnable" for item in found):
            return found
    raise ValueError("the WPD program has no switch list swisstool knows")


def safe(value):
    value = str(value)
    if re.search(r'[%&|<>^"\r\n]', value):
        raise ValueError("value cannot be written to a batch file: " + repr(value))
    return value


def tag(names):
    lines = []
    for name in names:
        line = "# " + name
        if re.search(r"[%&|<>^\r\n]", line) or len(line) > 248:
            raise ValueError("setting name cannot be written as a comment: " + line)
        lines.append(line)
    return lines


def extract(data):
    files = unpack(data)
    if not files:
        raise ValueError("this file holds no WPD rule set")
    english = loose(files["localization.json"]).get("en-US", {})
    found = [item for item in switches(files["wpd.exe"]) if item.get("Id") and item["Type"] != "Pro"]
    if "constructor.json" in files:
        for item in loose(files["constructor.json"]).get("switches", {}).values():
            params = dict(item.get("Params", {}))
            if "Section" in params:
                params["Section"] = SECTIONS[params["Section"]]
            if "ValueKind" in params:
                params["ValueKind"] = NAMED[params["ValueKind"]]
            params.update({"Type": item["Type"], "Id": "", "Header": item.get("Header", "")})
            found.append(params)
    registry, tasks = {}, {}

    def put(store, key, line, name):
        store.setdefault(key, [line, []])
        if name not in store[key][1]:
            store[key][1].append(name)

    for item in found:
        name = english.get(item["Id"]) or item.get("Header") or item["Name"]
        if item["Type"] in ("Gp", "Registry"):
            key = safe(HIVES[item["Section"]] + "\\" + item["Path"].strip("\\"))
            for value, data in ((item.get("Name"), item.get("ValueOff")), (item.get("Name2"), item.get("ValueOff2"))):
                if value is None or data is None:
                    continue
                kind = KINDS[item["ValueKind"]] if "ValueKind" in item else ("REG_DWORD" if isinstance(data, int) else "REG_SZ")
                line = 'reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, safe(value), kind, safe(data))
                put(registry, (key.lower(), value.lower(), line), line, name)
        elif item["Type"] == "Service":
            key = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\" + safe(item["Name"])
            line = 'reg add "%s" /v "Start" /t REG_DWORD /d "4" /f' % key
            put(registry, (key.lower(), "start", line), line, name)
        elif item["Type"] == "Scheduler":
            task = "\\" + safe(item["Path"].strip("\\")) + "\\" + safe(item["Name"])
            put(tasks, task.lower(), 'schtasks /Change /TN "%s" /Disable' % task, name)
        else:
            raise ValueError("unknown WPD switch type %s" % item["Type"])
    bat = ["chcp 65001 >nul"]
    for store in (registry, tasks):
        for key in sorted(store):
            line, names = store[key]
            bat += tag(names)
            bat.append(line)
        bat.append("")
    while bat[-1] == "":
        bat.pop()
    return {"wpd.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
