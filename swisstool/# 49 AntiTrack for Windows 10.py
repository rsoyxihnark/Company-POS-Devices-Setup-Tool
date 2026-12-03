import hashlib
import lzma
import re
import struct
import zlib

import pefile

ID = 49
NAME = "AntiTrack for Windows 10"
SOURCE = "antitrack_setup-v1.0.exe"
PROGRAM = "AntiTrackWin10.exe"
DIGEST = "62a9169e960bd9a2d66e47d06e9e958b2aae445da060deccad379b4666c1ecf5"
LOADER = b"rDlPtS\xcd\xe6\xd7{\x0b*"
SETUP = b"Inno Setup Setup Data (5.5.6) (u)"
ENTRY = 74
LOOP = 0x5EF98E
STEP = 0x5EF9E3
ACCESS = (0x5EDA48, 0x5EDAED, 0x5EDB95, 0x5EDC31)
KINDS = {0: 0x4F111F, 1: 0x4F13EA}
DATA_TYPES = {1: "REG_SZ", 3: "REG_DWORD"}
FIELDS = {"name": 4, "root": 12, "key": 16, "value": 20, "kind": 24, "on": 28}
HIVES = {0x80000001: "HKEY_CURRENT_USER", 0x80000002: "HKEY_LOCAL_MACHINE"}
LITERAL = b"\xb0\x04\x02\x00\xff\xff\xff\xff"
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
WRONG = {
    ("Disable WiFi Sense", "FeatureStates"): TAG + "the SID in this key belongs to one user on the PC the program was written on, so no user on this PC has it",
    ("Disable app access to calendar", "Value"): TAG + "Disable app access to calendar writes this radios key, the key of Disable app access to wireless connections, instead of the calendar key {D89823BA-7180-4B81-B50C-7E471E6121A3}",
    ("Disable access to local language for browsers", "HttpAcceptLanguageOptOut"): TAG + "HttpAcceptLanguageOptOut 0 lets websites read the language list, the opposite of disabling access to it",
}
CACHE = {}


def lzma1(raw):
    return lzma.LZMADecompressor(format=lzma.FORMAT_ALONE).decompress(raw[:5] + b"\xff" * 8 + raw[5:])


def block(data, at):
    check, size, packed = struct.unpack_from("<IIB", data, at)
    if zlib.crc32(data[at + 4:at + 9]) != check:
        raise ValueError("the AntiTrack setup has a damaged header")
    pos, raw, left = at + 9, [], size
    while left > 0:
        count = min(4096, left - 4)
        if zlib.crc32(data[pos + 4:pos + 4 + count]) != struct.unpack_from("<I", data, pos)[0]:
            raise ValueError("the AntiTrack setup has a damaged header")
        raw.append(data[pos + 4:pos + 4 + count])
        pos, left = pos + 4 + count, left - 4 - count
    raw = b"".join(raw)
    return (lzma1(raw) if packed else raw), pos


def unfilter(buffer):
    code = bytearray(buffer)
    for base in range(0, len(code), 0x10000):
        at, end = base, min(base + 0x10000, len(code)) - 4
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
    if at < 0 or struct.unpack_from("<I", data, at + 12)[0] != 1:
        return []
    first, second = struct.unpack_from("<II", data, at + 32)
    if not data[first:first + 64].startswith(SETUP) or data[second:second + 4] != b"zlb\x1a":
        return []
    head = first + 64
    start = next(spot for spot in range(head, head + 256) if zlib.crc32(data[spot + 4:spot + 9]) == struct.unpack_from("<I", data, spot)[0])
    locations = block(data, block(data, start)[1])[0]
    solid = lzma1(data[second + 4:first])
    found = []
    for spot in range(0, len(locations) - ENTRY + 1, ENTRY):
        entry = locations[spot:spot + ENTRY]
        offset, size = struct.unpack_from("<QQ", entry, 12)
        content = solid[offset:offset + size]
        if struct.unpack_from("<H", entry, 72)[0] & 0x10:
            content = unfilter(content)
        if hashlib.sha1(content).digest() != entry[36:56]:
            raise ValueError("the AntiTrack setup holds a damaged file")
        found.append(content)
    return found


def program(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    try:
        if data[:2] == b"MZ" and LOADER in data:
            found = next((exe for exe in unpack(data) if hashlib.sha256(exe).hexdigest() == DIGEST), None)
    except (ValueError, lzma.LZMAError, struct.error, StopIteration):
        found = None
    CACHE[data] = found
    return found


def detect(data):
    return program(data) is not None


class Image:
    def __init__(self, exe):
        self.pe = pefile.PE(data=exe, fast_load=True)
        self.base = self.pe.OPTIONAL_HEADER.ImageBase
        if self.pe.FILE_HEADER.Machine != 0x14C:
            raise ValueError("AntiTrack is not the 32-bit program swisstool knows")

    def at(self, va, size):
        found = self.pe.get_data(va - self.base, size)
        if len(found) != size:
            raise ValueError("AntiTrack has no data at 0x%X" % va)
        return found

    def dword(self, va):
        return struct.unpack("<I", self.at(va, 4))[0]

    def text(self, va):
        if self.at(va - 12, 8) != LITERAL:
            raise ValueError("AntiTrack has no text at 0x%X" % va)
        return self.at(va, 2 * self.dword(va - 4)).decode("utf-16-le")


def view(image):
    masks = set()
    for spot in ACCESS:
        if image.at(spot, 3) != b"\xc7\x43\x18":
            raise ValueError("AntiTrack opens a key in a way swisstool does not read at 0x%X" % spot)
        masks.add(image.dword(spot + 3))
    if len(masks) != 1:
        raise ValueError("AntiTrack opens keys with more than one access mask")
    mask = masks.pop()
    if mask & 0x300 == 0x300:
        raise ValueError("AntiTrack asks for both registry views at once")
    return " /reg:64" if mask & 0x100 else " /reg:32"


def kinds(image):
    found = {}
    for kind, spot in KINDS.items():
        pushed = image.at(spot, 2)
        if pushed[0] != 0x6A or pushed[1] not in DATA_TYPES:
            raise ValueError("AntiTrack writes a registry type swisstool cannot read at 0x%X" % spot)
        found[kind] = DATA_TYPES[pushed[1]]
    return found


def table(image):
    if image.at(LOOP, 1) != b"\xbe" or image.at(LOOP + 5, 2) != b"\x8b\x1d" or image.at(STEP, 2) != b"\x83\xc3":
        raise ValueError("AntiTrack keeps its settings in a way swisstool does not read")
    count, start, size = image.dword(LOOP + 1), image.dword(image.dword(LOOP + 7)), image.at(STEP + 2, 1)[0]
    return [start + number * size for number in range(count)]


def safe(text):
    if re.search(r'["&|<>^%\r\n]', text):
        raise ValueError("value cannot be written to a batch file: " + repr(text))
    return text


def tag(name):
    line = "# " + name
    if len(line) > 248 or re.search(r"[&|<>^%\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def settings(image):
    reg_view, types = view(image), kinds(image)
    found = []
    for record in table(image):
        field = {name: image.dword(record + offset) for name, offset in FIELDS.items()}
        name, key, value, on = (image.text(field[part]) for part in ("name", "key", "value", "on"))
        kind = field["kind"] & 0xFF
        if field["root"] not in HIVES or kind not in types:
            raise ValueError("AntiTrack has a setting swisstool does not read: " + name)
        where = HIVES[field["root"]] + "\\" + safe(re.sub(r"\\{2,}", r"\\", key).strip("\\"))
        data = str(int(on, 10)) if types[kind] == "REG_DWORD" else safe(on)
        line = 'reg add "%s" /v "%s" /t %s /d "%s" /f%s' % (where, safe(value), types[kind], data, reg_view)
        found.append((name, line, [WRONG[(name, value)]] if (name, value) in WRONG else []))
    return found


def extract(data):
    exe = program(data)
    if exe is None:
        raise ValueError("this file holds no AntiTrack for Windows 10 program swisstool knows")
    bat = ["chcp 65001 >nul"]
    for name, line, notes in settings(Image(exe)):
        bat += [tag(name), line] + notes
    return {"antitrack_for_windows_10.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
