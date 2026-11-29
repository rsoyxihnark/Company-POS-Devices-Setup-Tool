import io
import re
import struct
import zipfile
import zlib

import dnfile

ID = 15
NAME = "O&O ShutUp10"
SOURCE = "OOSU10-3.7.1143.0.zip"

BUNDLE = bytes.fromhex("8b1202b96a612038727b930214d7a03213f5b9e6efae3318ee3b2dce24b36aae")
APP = "OOSU10.dll"
ENGINE = "OOSoftware.ShutUp10.Lib.Engine.dll"
RECALL = "OOSoftware.ShutUp10.RecallTerminator.Lib.UI.dll"
LIBRARIES = (APP, ENGINE, RECALL)
SETTINGS = "OOSoftware.ShutUp10.WinApp.Properties.Settings.resources"
OWNER = "SettingCollection"
CALLBACKS = "_Add_NewEdge_DnsOverHttpsCallbacks"
HIVES = {0: "HKEY_LOCAL_MACHINE", 1: "HKEY_CURRENT_USER"}
KINDS = {1: "REG_SZ", 2: "REG_EXPAND_SZ", 3: "REG_BINARY", 4: "REG_DWORD", 7: "REG_MULTI_SZ", 11: "REG_QWORD"}
WRITE, DELETE = (0, 1), 4
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
NOTES = {
    ("SensorPermissionState", 1, "0"): "O&O ShutUp10 writes 0 here as text (REG_SZ), though Windows reads SensorPermissionState as a number (REG_DWORD)",
}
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
POPS = {"brfalse": 1, "brtrue": 1, "beq": 2, "bge": 2, "bgt": 2, "ble": 2, "blt": 2, "bne.un": 2, "bge.un": 2, "bgt.un": 2, "ble.un": 2, "blt.un": 2}
BRANCHES = ["br", "brfalse", "brtrue", "beq", "bge", "bgt", "ble", "blt", "bne.un", "bge.un", "bgt.un", "ble.un", "blt.un"]


class Unknown:
    def __init__(self, what):
        self.what = what


def text(value):
    return str(value.value if hasattr(value, "value") else value)


def walk(code):
    pos = 0
    while pos < len(code):
        at, first = pos, code[pos]
        pos += 1
        if first == 0xFE:
            name, size = TWO.get(code[pos], ("fe%02x" % code[pos], 0))
            pos += 1
        else:
            name, size = ONE.get(first, ("op%02x" % first, 0))
            if 0x2B <= first <= 0x44:
                name = BRANCHES[(first - 0x2B) % 13]
        value = None
        if size == -1:
            count = struct.unpack_from("<I", code, pos)[0]
            pos += 4 + 4 * count
        elif size:
            value = int.from_bytes(code[pos:pos + size], "little", signed=name.startswith("ldc") or name in POPS or name == "br")
            pos += size
        yield at, pos, name, value


def number(blob, pos):
    value, shift = 0, 0
    while True:
        byte = blob[pos]
        pos += 1
        value |= (byte & 0x7F) << shift
        shift += 7
        if not byte & 0x80:
            return value, pos


def bundle(data):
    at = data.find(BUNDLE)
    if at < 8:
        return None
    pos = struct.unpack_from("<q", data, at - 8)[0]
    if not 0 < pos < len(data):
        return None
    major, minor, count = struct.unpack_from("<IIi", data, pos)
    size, pos = number(data, pos + 12)
    pos += size + (40 if major >= 2 else 0)
    found = {}
    for entry in range(count):
        offset, size, packed = struct.unpack_from("<qqq", data, pos)
        pos += 24 if major >= 6 else 16
        if major < 6:
            packed = 0
        pos += 1
        length, pos = number(data, pos)
        name = data[pos:pos + length].decode("utf-8")
        pos += length
        if name in LIBRARIES:
            raw = data[offset:offset + (packed or size)]
            found[name] = zlib.decompress(raw, -15) if packed else raw
    return found


def files(data):
    if data[:2] == b"PK":
        try:
            with zipfile.ZipFile(io.BytesIO(data)) as archive:
                names = {name.rsplit("/", 1)[-1]: name for name in archive.namelist()}
                found = {name: archive.read(names[name]) for name in LIBRARIES if name in names}
        except zipfile.BadZipFile:
            return None
    elif data[:2] == b"MZ":
        found = bundle(data)
    else:
        return None
    return found if found and len(found) == len(LIBRARIES) else None


def program(data):
    if data in CACHE:
        return CACHE[data]
    found = files(data)
    if found:
        try:
            found = {name: (content, dnfile.dnPE(data=content)) for name, content in found.items()}
        except Exception:
            found = None
    if found and not any(text(row.TypeName) == OWNER for row in found[ENGINE][1].net.mdtables.TypeDef):
        found = None
    CACHE.clear()
    CACHE[data] = found
    return found


def detect(data):
    return program(data) is not None


def resources(exe, loaded, name):
    base = loaded.get_offset_from_rva(loaded.net.struct.ResourcesRva)
    for row in loaded.net.mdtables.ManifestResource or []:
        if text(row.Name) == name:
            size = struct.unpack_from("<I", exe, base + row.Offset)[0]
            return exe[base + row.Offset + 4:base + row.Offset + 4 + size]
    raise ValueError("the O&O ShutUp10 program has no resource " + name)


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


def body(exe, loaded, method):
    offset = loaded.get_offset_from_rva(method.Rva)
    head = exe[offset]
    if head & 3 == 2:
        return exe[offset + 1:offset + 1 + (head >> 2)]
    flags, stack, size = struct.unpack_from("<HHI", exe, offset)
    return exe[offset + (flags >> 12) * 4:offset + (flags >> 12) * 4 + size]


def owners(loaded):
    found = {}
    for row in loaded.net.mdtables.TypeDef:
        for item in row.MethodList or []:
            found[0x06000000 | item.row_index] = text(row.TypeName)
    return found


def target(loaded, token, owned):
    tables = loaded.net.mdtables
    table, row = token >> 24, token & 0xFFFFFF
    if table == 0x2B:
        method = tables.MethodSpec[row - 1].Method
        token = (0x06 if method.table.name == "MethodDef" else 0x0A) << 24 | method.row_index
        table, row = token >> 24, token & 0xFFFFFF
    if table == 0x06:
        item = tables.MethodDef[row - 1]
        name = owned.get(token, "") + "::" + text(item.Name)
    else:
        item = tables.MemberRef[row - 1]
        parent = item.Class.row
        name = text(getattr(parent, "TypeName", None) or getattr(parent, "Name", "")) + "::" + text(item.Name)
    blob = item.Signature.value
    pos = 1
    if blob[0] & 0x10:
        size, pos = number(blob, pos)
    count, pos = number(blob, pos)
    return name, bool(blob[0] & 0x20), count, blob[pos] != 0x01


def kind(loaded, token):
    tables = loaded.net.mdtables
    table, row = token >> 24, token & 0xFFFFFF
    if table == 0x0A:
        parent = tables.MemberRef[row - 1].Class.row
        return text(getattr(parent, "TypeNamespace", "")) + "." + text(getattr(parent, "TypeName", ""))
    for item in tables.TypeDef:
        if any(0x06000000 | method.row_index == token for method in item.MethodList or []):
            return text(item.TypeNamespace) + "." + text(item.TypeName)
    return ""


def replacements(found, english):
    texts = {}
    for exe, loaded in found.values():
        for row in loaded.net.mdtables.ManifestResource or []:
            name = text(row.Name)
            if name.endswith(".resources") and not name.endswith(".g.resources"):
                texts[name[:-len(".resources")]] = strings(resources(exe, loaded, name))
    exe, loaded = found[APP]
    owned = owners(loaded)
    method = [loaded.net.mdtables.MethodDef[(token & 0xFFFFFF) - 1] for token, owner in owned.items() if owner == "App" and text(loaded.net.mdtables.MethodDef[(token & 0xFFFFFF) - 1].Name) == "InitLanguage"]
    if len(method) != 1:
        raise ValueError("the O&O ShutUp10 program has no text replacements")
    stack, pairs = [], {}
    for at, end, name, value in walk(body(exe, loaded, method[0])):
        if name == "ldstr":
            stack.append(text(loaded.net.user_strings.get(value & 0xFFFFFF)))
        elif name in ("call", "callvirt") and target(loaded, value, owned)[0].endswith("::AddReplacement") and len(stack) >= 2:
            pairs[stack[-2]] = stack[-1]
            del stack[-2:]
        elif name == "call" and target(loaded, value, owned)[0].split("::")[1].startswith("get_"):
            stack.append(texts.get(kind(loaded, value), {}).get(target(loaded, value, owned)[0].split("::get_")[1]))
    return {key: value for key, value in pairs.items() if isinstance(value, str)}


def replace(name, pairs):
    for round in range(4):
        name = re.sub(r"#[A-Z0-9_]+#", lambda found: pairs.get(found.group(), found.group()), name)
    if re.search(r"#[A-Z0-9_]+#", name):
        raise ValueError("an O&O ShutUp10 setting name keeps a placeholder: " + name)
    return name


def enum(loaded, name):
    tables = loaded.net.mdtables
    fields = {}
    for row in tables.TypeDef:
        if text(row.TypeName) == name:
            for item in row.FieldList or []:
                fields[item.row_index] = text(tables.Field[item.row_index - 1].Name)
    found = {}
    for row in tables.Constant or []:
        if row.Parent.table.name == "Field" and row.Parent.row_index in fields:
            found[struct.unpack("<i", row.Value.value[:4])[0]] = fields[row.Parent.row_index]
    return found


def run(exe, loaded, method, owned, sets):
    stack, slots, saved, after = [], {}, {}, False
    for at, end, name, value in walk(body(exe, loaded, method)):
        if after:
            stack = list(saved.get(at, []))
        elif at in saved and len(saved[at]) != len(stack):
            raise ValueError("the O&O ShutUp10 settings code has paths that do not meet at %d" % at)
        after = False
        if name.startswith("ldc.i4"):
            stack.append(-1 if name == "ldc.i4.m1" else value if value is not None else int(name[7:]))
        elif name == "ldstr":
            stack.append(text(loaded.net.user_strings.get(value & 0xFFFFFF)))
        elif name == "ldnull":
            stack.append(None)
        elif name in ("box", "nop"):
            pass
        elif name == "ldarg.0":
            stack.append("collection")
        elif name.startswith("ldloc."):
            stack.append(slots.get(int(name[6]) if value is None else value))
        elif name in ("ldloc.s", "ldloc"):
            stack.append(slots.get(value))
        elif name.startswith("stloc"):
            slots[int(name[6]) if value is None else value] = stack.pop()
        elif name in ("ldloca.s", "ldloca"):
            stack.append(("slot", value))
        elif name == "dup":
            stack.append(stack[-1])
        elif name == "pop":
            stack.pop()
        elif name in ("ldfld", "ldsfld"):
            if name == "ldfld":
                stack.pop()
            stack.append(Unknown("field"))
        elif name in ("ceq", "cgt", "cgt.un", "clt", "clt.un"):
            del stack[-2:]
            stack.append(Unknown("comparison"))
        elif name in BRANCHES:
            del stack[len(stack) - POPS.get(name, 0):]
            saved.setdefault(end + value, list(stack))
            after = name == "br"
        elif name == "ret":
            after = True
        elif name in ("call", "callvirt", "newobj"):
            called, this, count, returns = target(loaded, value, owned)
            args = [stack.pop() for item in range(count)][::-1]
            if this and name != "newobj":
                args.insert(0, stack.pop())
            stack += call(called, name, args, slots, sets, returns)
        else:
            raise ValueError("an O&O ShutUp10 settings instruction swisstool does not read: %s at %d" % (name, at))


def call(called, kind, args, slots, sets, returns):
    if called == "SettingSet::.ctor":
        return [{"id": None, "setting": None, "keys": []}]
    if called == "SettingSet::Init":
        args[0]["id"], args[0]["setting"] = args[1], args[3]
        return []
    if called == "RegKey::.ctor":
        return [{"root": args[0], "path": args[1], "kind": args[2], "name": args[3]}]
    if called == "Action::.ctor":
        return [{"command": args[1], "value": args[2]} if args else None]
    if called == "SettingSet::AddRegistryKey":
        args[0]["keys"].append((args[1], args[2] or {"command": 1, "value": 0}))
        return []
    if called == "SettingCollection::AddItem":
        sets.append(args[1])
        return []
    if called == "String::Concat":
        return [Unknown("joined") if any(not isinstance(part, str) for part in args) else "".join(args)]
    if called.startswith("DefaultInterpolatedStringHandler::"):
        slot = args[0][1]
        if called.endswith("::.ctor"):
            slots[slot] = []
        elif called.endswith("::ToStringAndClear"):
            return [Unknown("formatted")]
        return []
    return [Unknown(called)] if returns or kind == "newobj" else []


def settings(data):
    found = program(data)
    if found is None:
        raise ValueError("this file holds no O&O ShutUp10 program")
    exe, loaded = found[ENGINE]
    owned = owners(loaded)
    ids = enum(loaded, "SettingID")
    english = strings(resources(*found[APP], SETTINGS))
    pairs = replacements(found, english)
    sets = []
    tables = loaded.net.mdtables
    for token, owner in owned.items():
        method = tables.MethodDef[(token & 0xFFFFFF) - 1]
        if owner == OWNER and re.match(r"^_?Add_", text(method.Name)) and text(method.Name) != CALLBACKS and method.Rva:
            run(exe, loaded, method, owned, sets)
    for item in sets:
        key = ids.get(item["setting"])
        if key not in english:
            raise ValueError("O&O ShutUp10 setting %s has no English name" % item["id"])
        item["name"] = replace(english[key], pairs)
    return sets


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def written(kind, value):
    if kind == 4 and isinstance(value, int):
        return str(value & 0xFFFFFFFF)
    if kind == 11 and isinstance(value, int):
        return str(value & 0xFFFFFFFFFFFFFFFF)
    if kind in (1, 2) and isinstance(value, int):
        return str(value)
    if kind in (1, 2) and isinstance(value, str) and '"' not in value:
        return value.replace("%", "%%")
    raise ValueError("an O&O ShutUp10 value swisstool cannot write: %r" % (value,))


def command(key, action):
    if not isinstance(key["path"], str) or not isinstance(action, dict) or action["command"] not in WRITE + (DELETE,):
        return None
    path = HIVES[key["root"]] + "\\" + key["path"]
    name = '/v "%s"' % key["name"] if key["name"] else "/ve"
    if action["command"] == DELETE:
        return 'reg delete "%s" %s /f' % (path, name)
    return 'reg add "%s" %s /t %s /d "%s" /f' % (path, name, KINDS[key["kind"]], written(key["kind"], action["value"]))


def extract(data):
    bat = ["chcp 65001 >nul"]
    for item in settings(data):
        for key, action in item["keys"]:
            line = command(key, action)
            if line:
                bat += [tag(item["name"]), line]
                spot = (key["name"], key["kind"], str(action["value"]))
                if key["kind"] == 1 and isinstance(action["value"], int) and spot not in NOTES:
                    raise ValueError("O&O ShutUp10 writes a number as text with no note: " + line)
                note = NOTES.get(spot)
                if note:
                    bat.append(TAG + note)
    return {"oo_shutup10.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
