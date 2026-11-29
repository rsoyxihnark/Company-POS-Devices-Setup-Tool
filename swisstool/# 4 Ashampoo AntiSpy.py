import re
import struct

import dnfile

ID = 4
NAME = "Ashampoo AntiSpy"
SOURCE = "Ashampoo_AntiSpy.exe"

CACHE = {}
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
NOTES = {
    ("donottrack", "0"): "0 turns Do Not Track off in Microsoft Edge, so websites are never asked to stop tracking",
    ("policies\\microsoft\\windows\\currentversion\\deliveryoptimization\\config\\dodownloadmode", "0"): "Windows reads the Delivery Optimization policy from HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\DeliveryOptimization, so this key has no effect",
    ("{bfa794e4-f964-4fdb-90f6-51056bfe4b44}", "allow"): "Allow lets every app use the location, while this program writes Deny for the other app permissions",
}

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
    try:
        loaded = dnfile.dnPE(data=data)
        if loaded.net and any(text(row.TypeName) == "AntiSpyManager" for row in loaded.net.mdtables.TypeDef):
            found = loaded
    except Exception:
        found = None
    CACHE[data] = found
    return found


def detect(data):
    return data[:2] == b"MZ" and program(data) is not None


def items(data, loaded):
    tables = loaded.net.mdtables
    heap = loaded.net.user_strings
    owners = {}
    for row in tables.TypeDef:
        for method in row.MethodList:
            owners[method.row_index] = text(row.TypeName)
    for method in tables.MethodDef:
        if text(method.Name) != "createAntiSpayList" or not method.Rva:
            continue
        offset = loaded.get_offset_from_rva(method.Rva)
        head = data[offset]
        if head & 3 == 2:
            code = data[offset + 1:offset + 1 + (head >> 2)]
        else:
            flags, stack, size = struct.unpack_from("<HHI", data, offset)
            code = data[offset + (flags >> 12) * 4:offset + (flags >> 12) * 4 + size]
        found, children, args, lists, grouped = [], [], [], 0, False
        for name, value in walk(code):
            if name == "ldstr":
                args.append(heap.get(value & 0xFFFFFF).value)
            elif name.startswith("ldc.i4"):
                args.append(value if value is not None else (-1 if name.endswith("m1") else int(name.split(".")[-1])))
            elif name == "newobj":
                owner = owners.get(value & 0xFFFFFF) if value >> 24 == 0x06 else None
                item = None
                if owner == "AntiSpyIntItem":
                    shown, path, entry, best, category, off, on, user = args[-8:]
                    item = {"names": [shown], "path": path, "name": entry, "best": best, "off": off, "on": on, "kind": "REG_DWORD", "user": user, "view": "/reg:64"}
                elif owner == "AntiSpyDenyAllowItem":
                    shown, path, entry, best, category = args[-5:]
                    item = {"names": [shown], "path": path, "name": entry, "data": best, "kind": "REG_SZ", "user": 1, "view": "/reg:32"}
                elif owner == "AntiSpyGroupItem":
                    shown, best = args[-3], args[-2]
                    for child in children:
                        child["names"] = [shown]
                        if "off" in child:
                            child["best"] = best
                    found += children
                    children, grouped = [], False
                elif value >> 24 != 0x06:
                    lists += 1
                    grouped = lists > 1
                if item:
                    (children if grouped else found).append(item)
                args = []
            elif name == "call" and value >> 24 == 0x06 and text(tables.MethodDef[(value & 0xFFFFFF) - 1].Name) == "addToList":
                args = []
        for item in found:
            if "off" in item:
                item["data"] = item["on"] if item["best"] else item["off"]
        return found
    raise ValueError("the AntiSpy program has no settings list swisstool knows")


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
    loaded = program(data)
    if loaded is None:
        raise ValueError("this file holds no Ashampoo AntiSpy rule set")
    english = strings(resources(data, loaded, "AntiSpy.Resources.Strings.en-US.resources"))
    registry = {}
    for item in items(data, loaded):
        key = safe(("HKEY_CURRENT_USER\\" if item["user"] else "HKEY_LOCAL_MACHINE\\") + item["path"].strip("\\"))
        line = 'reg add "%s" /v "%s" /t %s /d "%s" /f %s' % (key, safe(item["name"]), item["kind"], safe(item["data"]), item["view"])
        names = registry.setdefault((key.lower(), item["name"].lower(), line), [line, []])[1]
        for shown in item["names"]:
            if english.get(shown, shown) not in names:
                names.append(english.get(shown, shown))
    bat = ["chcp 65001 >nul"]
    for key in sorted(registry):
        line, names = registry[key]
        bat += tag(names)
        bat.append(line)
        for (where, data), text in NOTES.items():
            if where in key[0].lower() + "\\" + key[1] and ('/d "%s"' % data) in line.lower():
                bat.append(TAG + text)
    return {"ashampoo_antispy.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
