import hashlib
import lzma
import re
import struct
import zlib

import dnfile

ID = 11
NAME = "DoNotSpy11"
SOURCE = "DoNotSpy11-1.3.0.0-Setup.exe"

OWNER = "DoNotSpy11.Repository.RegistryTweakRepository"
FORM = "DoNotSpy11.Form1"
ENGLISH = "DoNotSpy11.Languages.Strings.en.resources"
LOADER = b"rDlPtS\xcd\xe6\xd7{\x0b*"
SETUP = b"Inno Setup Setup Data (6.5"
ENTRY = 89
SINGLE = 20
LINE = re.compile(r"^\d+(-[^;]*)?;")
PREFIX = re.compile(r"^[A-Za-z]{2,12}:\s+")
KINDS = {"1": "REG_BINARY", "2": "REG_DWORD", "3": "REG_EXPAND_SZ", "4": "REG_MULTI_SZ", "5": "REG_QWORD", "6": "REG_SZ"}
SKIPPED = ("ignore", "exists")
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
NOTES = {
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\DeliveryOptimization\\Config", "DODownloadMode"): "Windows reads the Delivery Optimization policy from HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\DeliveryOptimization, so this key has no effect",
    ("HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\Storage\\EnabledDenyGP", "DenyAllGPState"): "DenyAllGPState 1 is the policy state that denies access to all removable storage, which Disable OneDrive does not say it does",
}
USER_NOTES = (
    ("HKEY_CURRENT_USER\\SYSTEM\\CurrentControlSet\\Services\\", "Windows reads services only from HKEY_LOCAL_MACHINE, so this copy under HKEY_CURRENT_USER has no effect"),
    ("HKEY_CURRENT_USER\\SYSTEM\\CurrentControlSet\\Control\\Remote Assistance\"", "Windows reads Remote Assistance settings only from HKEY_LOCAL_MACHINE, so this copy under HKEY_CURRENT_USER has no effect"),
)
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


def resources(exe, loaded, name):
    base = loaded.get_offset_from_rva(loaded.net.struct.ResourcesRva)
    for row in loaded.net.mdtables.ManifestResource or []:
        if text(row.Name) == name:
            size = struct.unpack_from("<I", exe, base + row.Offset)[0]
            return exe[base + row.Offset + 4:base + row.Offset + 4 + size]
    return None


def lzma1(raw):
    return lzma.LZMADecompressor(format=lzma.FORMAT_ALONE).decompress(raw[:5] + b"\xff" * 8 + raw[5:])


def block(data, at):
    check, size, packed = struct.unpack_from("<IIB", data, at)
    if zlib.crc32(data[at + 4:at + 9]) != check:
        raise ValueError("the DoNotSpy11 setup has a damaged header")
    pos, raw, left = at + 9, [], size
    while left > 0:
        count = min(4096, left - 4)
        if zlib.crc32(data[pos + 4:pos + 4 + count]) != struct.unpack_from("<I", data, pos)[0]:
            raise ValueError("the DoNotSpy11 setup has a damaged header")
        raw.append(data[pos + 4:pos + 4 + count])
        pos, left = pos + 4 + count, left - 4 - count
    raw = b"".join(raw)
    return (lzma1(raw) if packed else raw), pos


def unfilter(buffer):
    code = bytearray(buffer)
    at, end = 0, len(code) - 4
    while at < end:
        if code[at] in (0xE8, 0xE9):
            at += 1
            if code[at + 3] in (0x00, 0xFF):
                stored = code[at] | (code[at + 1] << 8) | (code[at + 2] << 16)
                relative = (stored - at - 4) & 0xFFFFFF
                if relative & 0x800000:
                    code[at + 3] ^= 0xFF
                code[at:at + 3] = relative.to_bytes(3, "little")
            at += 4
        else:
            at += 1
    return bytes(code)


def unpack(data):
    at = data.find(LOADER)
    if at < 0 or struct.unpack_from("<I", data, at + 12)[0] != 2:
        return []
    first, second = struct.unpack_from("<QQ", data, at + 40)
    if not data[first:first + 64].startswith(SETUP) or data[second:second + 4] != b"zlb\x1a":
        return []
    head = first + 64
    start = next(spot for spot in range(head, head + 256) if zlib.crc32(data[spot + 4:spot + 9]) == struct.unpack_from("<I", data, spot)[0])
    locations = block(data, block(data, start)[1])[0]
    solid = lzma1(data[second + 4:first])
    found = []
    for spot in range(0, len(locations) - ENTRY + 1, ENTRY):
        entry = locations[spot:spot + ENTRY]
        offset, size = struct.unpack_from("<QQ", entry, 16)
        content = solid[offset:offset + size]
        if hashlib.sha256(content).digest() != entry[40:72] and entry[88] & 0x10:
            content = unfilter(content)
        if hashlib.sha256(content).digest() != entry[40:72]:
            raise ValueError("the DoNotSpy11 setup holds a damaged file")
        found.append(content)
    return found


def owns(loaded, name):
    return loaded.net and any(text(row.TypeNamespace) + "." + text(row.TypeName) == name for row in loaded.net.mdtables.TypeDef)


def program(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    try:
        if data[:2] == b"MZ" and LOADER in data:
            exe, english = None, None
            for content in unpack(data):
                if content[:2] != b"MZ":
                    continue
                loaded = dnfile.dnPE(data=content)
                if owns(loaded, OWNER):
                    exe = (content, loaded)
                elif loaded.net and resources(content, loaded, ENGLISH):
                    english = strings(resources(content, loaded, ENGLISH))
            if exe and english:
                found = exe + (english,)
    except Exception:
        found = None
    CACHE[data] = found
    return found


def detect(data):
    return program(data) is not None


def lines(exe, loaded):
    tables, heap, found = loaded.net.mdtables, loaded.net.user_strings, []
    for row in tables.TypeDef:
        if text(row.TypeNamespace) + "." + text(row.TypeName) == FORM:
            for item in row.MethodList:
                method = tables.MethodDef[item.row_index - 1]
                if text(method.Name) == ".ctor":
                    for op, value in walk(body(exe, loaded, method)):
                        if op == "ldstr":
                            line = heap.get(value & 0xFFFFFF).value
                            if LINE.match(line) and line.count(";") >= SINGLE - 1:
                                found.append(line)
    if not found:
        raise ValueError("the DoNotSpy11 program has no settings list swisstool knows")
    return found


def settings(line):
    cols = line.split(";")
    if len(cols) == SINGLE:
        return cols[0].split("-")[0], [(cols[2], cols[3], cols[5], cols[7], cols[8])]
    count = int(cols[0])
    if len(cols) != 3 + 6 * count + 12:
        raise ValueError("DoNotSpy11 setting %s has a shape swisstool does not know" % cols[1])
    return cols[1].split("-")[0], [tuple(cols[3 + 6 * at + spot] for spot in (0, 1, 3, 4, 5)) for at in range(count)]


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def write(key, value, data, kind):
    if data == "removed":
        return 'reg delete "%s" /v "%s" /f' % (key, value)
    if data == "removedKey":
        return 'reg delete "%s" /f' % key
    if kind == "1":
        data = "%02x" % int(data)
    return 'reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, value, KINDS[kind], data.replace('"', '\\"'))


def commands(key, value, data, kind, hive):
    data = data.strip()
    if data in SKIPPED or (kind not in KINDS and data not in ("removed", "removedKey")):
        return []
    found = [write(key, value, data, kind)]
    if hive == "1" and "HKEY_LOCAL_MACHINE" in key:
        user = key.replace("HKEY_LOCAL_MACHINE", "HKEY_CURRENT_USER")
        if data == "removedKey":
            found.append(write(user, value, data, kind))
        else:
            found.append('reg query "%s" /v "%s" >nul 2>&1 && %s' % (user, value, write(user, value, data, kind)))
    return found


def extract(data):
    found = program(data)
    if not found:
        raise ValueError("this file holds no DoNotSpy11 program")
    exe, loaded, english = found
    bat = ["chcp 65001 >nul"]
    for line in lines(exe, loaded):
        ident, items = settings(line)
        title = english.get("Tweak_Title_" + ident)
        if title is None:
            raise ValueError("DoNotSpy11 setting %s has no English name" % ident)
        for key, value, enabled, kind, hive in items:
            for command in commands(key, value, enabled, kind, hive):
                bat += [tag(PREFIX.sub("", title)), command]
                note = NOTES.get((key, value))
                bat += [TAG + note] if note and "reg add" in command else []
                bat += [TAG + said for start, said in USER_NOTES if '"' + start.lower() in command.lower()]
    return {"donotspy11.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
