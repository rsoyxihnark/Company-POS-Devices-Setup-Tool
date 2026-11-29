import hashlib
import re
import struct
import zlib

import dnfile

ID = 10
NAME = "PrivateWin10"
SOURCE = "PrivateWin10-Setup-v0.85.exe"

SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
INDEX = "PrivateSetup.Resources.FILE_IDX.TXT"
ENGINE = "TweakEngine.dll"
OWNER = "TweakEngine.TweakPresets"
KINDS = {1: "SetRegistry", 2: "SetGPO", 3: "DisableService", 4: "DisableTask", 5: "BlockFile"}
SKIPPED = ("DisableTask", "BlockFile")
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
NOTES = {
    ("Teredo_State", "Disabled"): "Disabled turns off Teredo, the tunnel that carries IPv6 traffic over IPv4, which is a network setting rather than a privacy one",
    ("DODownloadMode", "100"): "PrivateWin10 writes 100 here as text (REG_SZ), though Delivery Optimization reads DODownloadMode as a number (REG_DWORD)",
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


def resources(exe, loaded, name):
    base = loaded.get_offset_from_rva(loaded.net.struct.ResourcesRva)
    for row in loaded.net.mdtables.ManifestResource:
        if text(row.Name) == name:
            size = struct.unpack_from("<I", exe, base + row.Offset)[0]
            return exe[base + row.Offset + 4:base + row.Offset + 4 + size]
    return None


def owns(loaded, name):
    return loaded.net and any(text(row.TypeNamespace) + "." + text(row.TypeName) == name for row in loaded.net.mdtables.TypeDef)


def engine(exe, loaded):
    index = resources(exe, loaded, INDEX)
    if index is None:
        return None
    for line in index.decode("utf-8").splitlines():
        part, digest, name = line.split("\t")
        if name.lower() == ENGINE.lower():
            packed = resources(exe, loaded, "PrivateSetup.Resources." + part)
            dll = zlib.decompress(packed, -15)
            if hashlib.md5(dll).hexdigest().lower() != digest.lower():
                raise ValueError("the PrivateWin10 setup holds a damaged " + ENGINE)
            return dll
    return None


def program(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    try:
        if data[:2] == b"MZ":
            loaded = dnfile.dnPE(data=data)
            exe = data if owns(loaded, OWNER) else engine(data, loaded)
            if exe:
                loaded = loaded if exe is data else dnfile.dnPE(data=exe)
                if owns(loaded, OWNER):
                    found = (exe, loaded)
    except Exception:
        found = None
    CACHE[data] = found
    return found


def detect(data):
    return program(data) is not None


def types(loaded):
    tables, found = loaded.net.mdtables, {}
    for row in tables.TypeDef:
        for item in row.MethodList or []:
            found[0x06000000 | item.row_index] = text(row.TypeName)
    return found


def presets(exe, loaded):
    tables = loaded.net.mdtables
    for row in tables.TypeDef:
        if text(row.TypeNamespace) + "." + text(row.TypeName) == OWNER:
            for item in row.MethodList:
                if text(tables.MethodDef[item.row_index - 1].Name) == "InitTweaks":
                    return body(exe, loaded, tables.MethodDef[item.row_index - 1])
    raise ValueError("the PrivateWin10 program has no settings list swisstool knows")


class Qword(int):
    pass


def settings(exe, loaded):
    heap, tables, owner = loaded.net.user_strings, loaded.net.mdtables, types(loaded)
    found, stack, current = [], [], None
    for op, value in walk(presets(exe, loaded)):
        if op == "ldstr":
            stack.append(heap.get(value & 0xFFFFFF).value)
        elif op.startswith("ldc.i4") or op == "ldc.i8":
            stack.append(value if value is not None else (-1 if op.endswith("m1") else int(op.split(".")[-1])))
        elif op == "ldnull":
            stack.append(None)
        elif op == "box":
            kind = text(tables.TypeRef[(value & 0xFFFFFF) - 1].TypeName) if value >> 24 == 0x01 else ""
            stack.append(Qword(stack.pop()) if kind == "Int64" else stack.pop())
        elif op == "call" and member(loaded, value).startswith("get_Win"):
            stack.append(None)
        elif op == "newobj" and owner.get(value) == "Tweak":
            name, kind = stack[0], stack[1]
            if kind not in KINDS:
                raise ValueError("PrivateWin10 setting %s has a kind swisstool does not know: %r" % (name, kind))
            current, stack = {"name": name, "kind": KINDS[kind], "Path": None, "Key": None, "Value": None, "usrLevel": False}, []
        elif op == "newobj" and owner.get(value) in ("Category", "Group"):
            stack = []
        elif op == "stfld" and current is not None:
            current[member(loaded, value)] = stack.pop()
        elif op == "callvirt" and owner.get(value) == "Group" and current is not None:
            found.append(current)
            current, stack = None, []
        elif op == "callvirt":
            stack = []
        elif current is not None and op != "dup":
            raise ValueError("PrivateWin10 setting %s uses a step swisstool does not know: %s" % (current["name"], op))
    return found


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def command(setting):
    if setting["kind"] == "DisableService":
        return 'reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, setting["Key"])
    key = ("HKEY_CURRENT_USER\\" if setting["usrLevel"] else "HKEY_LOCAL_MACHINE\\") + setting["Path"]
    data = setting["Value"]
    if data is None:
        return 'reg delete "%s" /v "%s" /f' % (key, setting["Key"])
    kind = "REG_SZ" if isinstance(data, str) else "REG_QWORD" if isinstance(data, Qword) else "REG_DWORD"
    return 'reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, setting["Key"], kind, str(data).replace('"', '\\"'))


def extract(data):
    found = program(data)
    if not found:
        raise ValueError("this file holds no PrivateWin10 program")
    bat = ["chcp 65001 >nul"]
    for setting in settings(*found):
        if setting["kind"] not in SKIPPED:
            bat += [tag(setting["name"]), command(setting)]
            note = NOTES.get((setting["Key"], setting["Value"]))
            bat += [TAG + note] if note and isinstance(setting["Value"], str) else []
    return {"privatewin10.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
