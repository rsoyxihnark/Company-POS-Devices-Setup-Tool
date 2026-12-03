import hashlib
import io
import re
import struct
import zipfile

import pefile

ID = 45
NAME = "Windows Privacy Tweaker"
SOURCE = "windows_privacy_tweaker_v3-0-2.zip"
PROGRAM = "Windows Privacy Tweaker32.exe"
DIGEST = "deeea108054100b012c6953605907f399ccd162544eae00dfeba3d042b49405e"
BUILDER = (0x690C08, 0x692DC2)
SERVICES = 0x696F9C
GROUP = 0x6857D4
NUMBER = 0x685680
TEXT = 0x685514
TRANSLATE = 0x688FB8
NEW_GROUP = 0x685AE8
NEW_ITEM = 0x685C90
ADD_ITEM = 0x685BD0
ASSIGN = 0x40A1C0
ADD_SERVICE = 0x684F70
KEY, VALUE, DEFAULT, PATCHED = 0x0C, 0x10, 0x14, 0x18
HIVES = {0: "HKEY_CURRENT_USER", 1: "HKEY_LOCAL_MACHINE"}
SERVICE_KEY = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
LITERAL = re.compile(rb"\xb0\x04\x02\x00\xff\xff\xff\xff(....)", re.S)
EAX, ECX, EDX, EBX, ESP, EBP = 0, 1, 2, 3, 4, 5
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
WRONG = {
    ("hkey_current_user\\software\\policies\\microsoft\\office\\15.0\\osm", "enablefileobfuscation"): TAG + "enablefileobfuscation 0 stops Office hiding file names in the data it collects, the opposite of turning Office telemetry off",
    ("hkey_current_user\\software\\policies\\microsoft\\office\\16.0\\osm", "enablefileobfuscation"): TAG + "enablefileobfuscation 0 stops Office hiding file names in the data it collects, the opposite of turning Office telemetry off",
    ((SERVICE_KEY + "fsvc").lower(), "start"): TAG + "Windows has no service named fsvc, so this writes a key that no service reads",
}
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


class Image:
    def __init__(self, exe):
        self.pe = pefile.PE(data=exe, fast_load=True)
        self.data = exe
        self.base = self.pe.OPTIONAL_HEADER.ImageBase
        self.strings = {}
        for match in LITERAL.finditer(exe):
            size = struct.unpack("<I", match.group(1))[0]
            if 0 < size < 2000:
                try:
                    text = exe[match.end():match.end() + 2 * size].decode("utf-16-le")
                    self.strings[self.pe.get_rva_from_offset(match.end()) + self.base] = text
                except (UnicodeDecodeError, TypeError):
                    continue

    def offset(self, va):
        return self.pe.get_offset_from_rva(va - self.base)


def operand(code, at):
    byte = code[at]
    mod, reg, rm = byte >> 6, (byte >> 3) & 7, byte & 7
    at += 1
    if mod == 3:
        return at, reg, ("r", rm)
    if rm == 4 or (rm == 5 and mod == 0):
        raise ValueError("the Windows Privacy Tweaker program holds code swisstool cannot read")
    disp = 0
    if mod == 1:
        disp = struct.unpack_from("<b", code, at)[0]
        at += 1
    elif mod == 2:
        disp = struct.unpack_from("<i", code, at)[0]
        at += 4
    return at, reg, ("m", rm, disp)


def decode(code, at, va):
    start = at
    segment = code[at] == 0x64
    at += 1 if segment else 0
    op = code[at]
    at += 1

    def done(name, **fields):
        return (at - start, name, fields)

    def number(size, signed=False):
        nonlocal at
        value = int.from_bytes(code[at:at + size], "little", signed=signed)
        at += size
        return value

    if segment:
        if op in (0x89, 0xFF):
            at, reg, rm = operand(code, at)
            return done("skip")
        raise ValueError("the Windows Privacy Tweaker program holds code swisstool cannot read at %x" % va)
    if op == 0x0F and code[at] == 0xB6:
        at, reg, rm = operand(code, at + 1)
        return done("clobber", a=reg)
    if op == 0x33:
        at, reg, rm = operand(code, at)
        if rm == ("r", reg):
            return done("zero", a=reg)
        return done("clobber", a=reg)
    if 0x40 <= op < 0x50:
        return done("clobber", a=op & 7)
    if 0x50 <= op < 0x58:
        return done("skip")
    if 0x58 <= op < 0x60:
        return done("clobber", a=op & 7)
    if op == 0x68:
        number(4)
        return done("skip")
    if op == 0x6A:
        number(1)
        return done("skip")
    if 0x70 <= op < 0x80:
        number(1)
        return done("skip")
    if op in (0x88, 0x89, 0x8B, 0x8D):
        at, reg, rm = operand(code, at)
        if op == 0x8D:
            return done("lea", a=reg, b=rm)
        if op == 0x8B:
            return done("load", a=reg, b=rm)
        return done("store", a=rm, b=reg, byte=op == 0x88)
    if op == 0xA1:
        return done("cell", a=EAX, b=number(4))
    if 0xB0 <= op < 0xB4:
        return done("set", a=op & 3, b=number(1))
    if 0xB8 <= op < 0xC0:
        return done("set", a=op & 7, b=number(4))
    if op == 0xC3:
        return done("ret")
    if op == 0xC7:
        at, reg, rm = operand(code, at)
        if reg != 0:
            raise ValueError("the Windows Privacy Tweaker program holds code swisstool cannot read at %x" % va)
        return done("put", a=rm, b=number(4))
    if op == 0xE8:
        rel = number(4, True)
        return done("call", target=(va + at - start + rel) & 0xFFFFFFFF)
    if op == 0xE9:
        number(4)
        return done("skip")
    if op == 0xEB:
        number(1)
        return done("skip")
    if op == 0xFF:
        at, reg, rm = operand(code, at)
        if reg == 2:
            return done("call", target=None)
    raise ValueError("the Windows Privacy Tweaker program holds code swisstool cannot read at %x" % va)


def instructions(image, start, end=None):
    va = start
    while end is None or va < end:
        size, name, fields = decode(image.data, image.offset(va), va)
        yield va, name, fields
        va += size
        if end is None and name == "ret":
            return
    if va != end:
        raise ValueError("the Windows Privacy Tweaker settings code does not end where swisstool expects")


def value(image, number):
    return ("text", image.strings[number]) if number in image.strings else number


def settings(image):
    regs, frame, groups, item = {}, {}, [], None
    for va, name, fields in instructions(image, *BUILDER):
        if name == "set":
            regs[fields["a"]] = value(image, fields["b"])
        elif name == "zero":
            regs[fields["a"]] = 0
        elif name == "clobber":
            regs.pop(fields["a"], None)
        elif name == "cell":
            regs[EAX] = ("cell", fields["b"])
        elif name == "lea":
            place = fields["b"]
            if place[0] == "m" and place[1] == EBP:
                regs[fields["a"]] = ("frame", place[2])
            elif place[0] == "m" and place[1] == EBX and regs.get(EBX) == ("item",):
                regs[fields["a"]] = ("field", place[2])
            else:
                regs.pop(fields["a"], None)
        elif name == "load":
            place = fields["b"]
            if place[0] == "r":
                regs[fields["a"]] = regs.get(place[1])
            elif place[1] == EBP:
                regs[fields["a"]] = frame.get(place[2])
            else:
                regs.pop(fields["a"], None)
        elif name == "store":
            place = fields["a"]
            if place[0] == "m" and place[1] == EBP and not fields["byte"]:
                frame[place[2]] = regs.get(fields["b"])
            elif place[0] == "m" and place[1] == EBX and regs.get(EBX) == ("item",):
                item[place[2]] = regs.get(fields["b"])
        elif name == "put":
            place = fields["a"]
            if place[0] == "m" and place[1] == EBX and regs.get(EBX) == ("item",):
                item[place[2]] = value(image, fields["b"])
        elif name == "call":
            target = fields["target"]
            if target == TRANSLATE:
                if regs.get(EDX, ("",))[0] != "frame" or regs.get(EAX, ("",))[0] != "text":
                    raise ValueError("swisstool could not follow a Windows Privacy Tweaker setting name at %x" % va)
                frame[regs[EDX][1]] = regs[EAX]
            elif target == NEW_GROUP:
                if regs.get(EAX) != ("cell", GROUP) or regs.get(ECX, ("",))[0] != "text":
                    raise ValueError("swisstool could not follow a Windows Privacy Tweaker setting at %x" % va)
                groups.append({"name": regs[ECX][1], "items": []})
                regs[EAX] = ("group",)
            elif target == NEW_ITEM:
                kind = regs.get(EAX)
                if kind not in (("cell", NUMBER), ("cell", TEXT)) or regs.get(ECX) not in HIVES or regs.get(EDX) != 1 or not groups:
                    raise ValueError("swisstool could not follow a Windows Privacy Tweaker registry change at %x" % va)
                item = {"kind": kind[1], "hive": HIVES[regs[ECX]]}
                regs = {EAX: ("item",)}
            elif target == ASSIGN:
                if regs.get(EAX, ("",))[0] == "field" and regs.get(EDX, ("",))[0] == "text":
                    item[regs[EAX][1]] = regs[EDX]
                for reg in (EAX, ECX, EDX):
                    regs.pop(reg, None)
            elif target == ADD_ITEM:
                if regs.get(EDX) != ("item",) or item is None:
                    raise ValueError("swisstool could not follow a Windows Privacy Tweaker registry change at %x" % va)
                groups[-1]["items"].append(item)
                item = None
                for reg in (EAX, ECX, EDX):
                    regs.pop(reg, None)
            else:
                for reg in (EAX, ECX, EDX):
                    regs.pop(reg, None)
    if not groups or any(not group["items"] for group in groups):
        raise ValueError("swisstool found no Windows Privacy Tweaker settings it could read")
    return groups


def services(image):
    regs, found = {}, []
    for va, name, fields in instructions(image, SERVICES):
        if name == "set":
            regs[fields["a"]] = value(image, fields["b"])
        elif name in ("load", "clobber", "lea", "cell"):
            regs.pop(fields["a"], None)
        elif name == "call":
            if fields["target"] == ADD_SERVICE:
                if regs.get(EDX, ("",))[0] != "text":
                    raise ValueError("swisstool could not follow a Windows Privacy Tweaker service at %x" % va)
                found.append(regs[EDX][1])
            for reg in (EAX, ECX, EDX):
                regs.pop(reg, None)
    if not found:
        raise ValueError("swisstool found no Windows Privacy Tweaker services it could read")
    return found


def safe(text):
    if re.search(r'["&|<>^%\r\n]', text):
        raise ValueError("value cannot be written to a batch file: " + repr(text))
    return text


def tag(name):
    line = "# " + name
    if len(line) > 248 or re.search(r"[&|<>^%\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def text(item, field):
    found = item.get(field)
    if not isinstance(found, tuple) or found[0] != "text" or not found[1]:
        raise ValueError("a Windows Privacy Tweaker registry change has no %s" % ("key" if field == KEY else "value name"))
    return found[1]


def command(item):
    key = item["hive"] + "\\" + text(item, KEY).strip("\\")
    name = text(item, VALUE)
    patched = item.get(PATCHED)
    if item["kind"] == NUMBER:
        if not isinstance(patched, int) or not isinstance(item.get(DEFAULT), int):
            raise ValueError("the Windows Privacy Tweaker program writes a number swisstool cannot read under " + key)
        return key, name, 'reg add "%s" /v "%s" /t REG_DWORD /d "%d" /f' % (safe(key), safe(name), patched)
    if not isinstance(patched, tuple) or patched[0] != "text" or not isinstance(item.get(DEFAULT), tuple):
        raise ValueError("the Windows Privacy Tweaker program writes a text swisstool cannot read under " + key)
    return key, name, 'reg add "%s" /v "%s" /t REG_SZ /d "%s" /f' % (safe(key), safe(name), safe(patched[1]))


def extract(data):
    exe = program(data)
    if exe is None:
        raise ValueError("this file holds no Windows Privacy Tweaker program swisstool knows")
    image = Image(exe)
    bat = ["chcp 65001 >nul"]
    for group in settings(image):
        for item in group["items"]:
            key, name, line = command(item)
            wrong = WRONG.get((key.lower(), name.lower()))
            bat += [tag(group["name"]), line] + ([wrong] if wrong else [])
    for service in services(image):
        key = SERVICE_KEY + service
        wrong = WRONG.get((key.lower(), "start"))
        bat += [tag(service), 'reg add "%s" /v "Start" /t REG_DWORD /d "4" /f' % safe(key)] + ([wrong] if wrong else [])
    return {"windows_privacy_tweaker.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
