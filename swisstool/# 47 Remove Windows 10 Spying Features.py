import hashlib
import io
import lzma
import re
import struct
import zipfile
import zlib

import pefile

ID = 47
NAME = "Remove Windows 10 Spying Features"
SOURCE = "Novicorp-Remove-Windows-10-Spying-1.2.0000-Portable.zip"
PROGRAM = "w10as.exe"
DIGEST = "c94937420f9333a9b6e63064ae52e20bf70968e342425f3542fa6be6aee6b2d6"
LANGUAGE = "LANGRES1033"
WORKER = (0x4B6920, 0x4B7856)
CAPTIONS = (0x4BB4E0, 0x4BB753)
RUN, FIND, JOIN, LANG, CAPTION = 0x4B9F3C, 0x4B9DE0, 0x406E4C, 0x4B4FEC, 0x47B4E4
CREATE, ROOT, OPEN, WRITE, CLOSE, DELETE = 0x443D14, 0x443DB8, 0x443F00, 0x444B9C, 0x443D88, 0x44421C
CHECKED = 0xEC
HIVES = {0x80000000: "HKEY_CLASSES_ROOT", 0x80000001: "HKEY_CURRENT_USER", 0x80000002: "HKEY_LOCAL_MACHINE", 0x80000003: "HKEY_USERS"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
SHELL_VIEW = " /reg:32"
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
NESTED = TAG + "the program opens this key inside the key it opened just before it, not at the root of the hive, so Windows never reads the value written here"
LEFT_OUT = re.compile(r'(?i)^(powershell\.exe -command "(Get-AppxPackage \S+ \| Remove-AppxPackage|Disable-ScheduledTask .*)"|SCHTASKS\.exe /.*|cmd\.exe /c (taskkill /f /im \S+|rd ".*" /Q /S|echo y\|cacls ".*" /d "SYSTEM")|ipconfig\.exe /flushdns)$')
NET_STOP = re.compile(r"^net\.exe stop (\w+)$")
SC_DELETE = re.compile(r"^sc\.exe delete (\w+)$")
REG_DELETE = re.compile(r'^cmd\.exe /c REG DELETE "(HKEY_CLASSES_ROOT\\[^"]+)" /f$')
REGISTERS = ("eax", "ecx", "edx", "ebx", "esp", "ebp", "esi", "edi")
UNKNOWN = ("unknown",)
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


def unfilter(body, start, end, cto):
    body = bytearray(body)
    following, last = start, -1
    for found in re.finditer(rb"(?=[\xe8\xe9\x80-\x8f]" + re.escape(bytes([cto])) + rb")", bytes(body[start:end - 4])):
        at = start + found.start()
        if at < following:
            continue
        if body[at] not in (0xE8, 0xE9) and (at == 0 or body[at - 1] != 0x0F or at == last):
            continue
        value = int.from_bytes(body[at + 2:at + 5], "big")
        body[at + 1:at + 5] = ((value - (at - start + 1)) & 0xFFFFFFFF).to_bytes(4, "little")
        following = last = at + 5
    return bytes(body)


class Image:
    def __init__(self, exe):
        packed = pefile.PE(data=exe, fast_load=True)
        packed.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_RESOURCE"]])
        found = exe.find(b"UPX!")
        head = exe[found:found + 32]
        if found < 0 or head[6] != 14 or head[28] != 0x49:
            raise ValueError("the Remove Windows 10 Spying Features program is packed in a way swisstool cannot read")
        adler, size, length = struct.unpack_from("<I4xII", head, 8)
        first, second = packed.sections[0], packed.sections[1]
        stream = exe[second.PointerToRawData:second.PointerToRawData + length]
        lc, lp, pb = stream[1] & 15, stream[1] >> 4, stream[0] & 7
        if stream[0] >> 3 != lc + lp:
            raise ValueError("the Remove Windows 10 Spying Features program holds a packed stream swisstool cannot read")
        filters = [{"id": lzma.FILTER_LZMA1, "lc": lc, "lp": lp, "pb": pb, "dict_size": 1 << 24}]
        body = lzma.LZMADecompressor(lzma.FORMAT_RAW, filters=filters).decompress(stream[2:], size)
        if len(body) != size or zlib.adler32(body) != adler:
            raise ValueError("the Remove Windows 10 Spying Features program did not unpack whole")
        header = body.rfind(b"PE\x00\x00\x4c\x01")
        code, start = struct.unpack_from("<I12xI", body, header + 28)
        if header < 0 or start != first.VirtualAddress:
            raise ValueError("the Remove Windows 10 Spying Features program holds no code section swisstool can find")
        self.base = packed.OPTIONAL_HEADER.ImageBase + first.VirtualAddress
        self.body = unfilter(body, 0, code, head[29])
        self.language = None
        for kind in packed.DIRECTORY_ENTRY_RESOURCE.entries:
            for entry in kind.directory.entries if kind.id == 10 else []:
                if entry.name is not None and str(entry.name) == LANGUAGE:
                    data = entry.directory.entries[0].data.struct
                    self.language = self.body[data.OffsetToData - first.VirtualAddress:][:data.Size]
        if self.language is None:
            raise ValueError("the Remove Windows 10 Spying Features program holds no English text")

    def at(self, va):
        return va - self.base

    def text(self, va):
        at = self.at(va)
        if self.body[at - 12:at - 4] != b"\xb0\x04\x02\x00\xff\xff\xff\xff":
            raise ValueError("the Remove Windows 10 Spying Features program holds no text at %x" % va)
        length = struct.unpack_from("<I", self.body, at - 4)[0]
        return self.body[at:at + 2 * length].decode("utf-16-le")

    def english(self):
        found, at = {}, 0
        while at < len(self.language):
            size, ident, length = struct.unpack_from("<QQQ", self.language, at)
            key = self.language[at + 24:at + 24 + length].decode("utf-16-le")
            value = struct.unpack_from("<Q", self.language, at + 24 + length)[0]
            if 32 + length + value != 8 + size:
                raise ValueError("the Remove Windows 10 Spying Features program holds English text swisstool cannot read")
            found[key] = self.language[at + 32 + length:at + 32 + length + value].decode("utf-16-le")
            at += 8 + size
        return found


def operand(code, at):
    byte = code[at]
    mod, reg, rm = byte >> 6, (byte >> 3) & 7, byte & 7
    at += 1
    base, disp = rm, 0
    if mod == 3:
        return at, reg, ("r", rm)
    if rm == 4:
        sib = code[at]
        at += 1
        base = sib & 7
        if (sib >> 3) & 7 != 4 or (base == 5 and mod == 0):
            raise ValueError("the Remove Windows 10 Spying Features program holds code swisstool cannot read")
    elif rm == 5 and mod == 0:
        base = None
        disp = struct.unpack_from("<I", code, at)[0]
        at += 4
    if mod == 1:
        disp = struct.unpack_from("<b", code, at)[0]
        at += 1
    elif mod == 2:
        disp = struct.unpack_from("<i", code, at)[0]
        at += 4
    return at, reg, ("m", base, disp)


def decode(code, start, va):
    at = start
    while code[at] == 0x64:
        at += 1
    op = code[at]
    at += 1

    def imm(size, signed=False):
        nonlocal at
        value = int.from_bytes(code[at:at + size], "little", signed=signed)
        at += size
        return value

    def done(name, a=None, b=None):
        return at - start, name, a, b

    if op in (0x00, 0x01, 0x02, 0x03, 0x08, 0x09, 0x0A, 0x0B, 0x20, 0x21, 0x22, 0x23, 0x28, 0x29, 0x2A, 0x2B, 0x30, 0x31, 0x32, 0x33, 0x38, 0x39, 0x3A, 0x3B, 0x84, 0x85, 0x88, 0x89, 0x8A, 0x8B):
        at, reg, rm = operand(code, at)
        name = {0x30: "xor", 0x88: "mov"}.get(op & 0xFC, "alu")
        if op in (0x84, 0x85):
            name = "test"
        if op & 2:
            return done(name, ("r", reg), rm)
        return done(name, rm, ("r", reg))
    if 0x40 <= op < 0x60:
        if op < 0x50:
            return done("alu", ("r", op & 7))
        if op < 0x58:
            return done("push", None, ("r", op & 7))
        return done("pop", ("r", op & 7))
    if op in (0x68, 0x6A):
        return done("push", None, ("i", imm(4 if op == 0x68 else 1)))
    if 0x70 <= op < 0x80:
        rel = imm(1, True)
        return done("jcc", op & 15, (va + at - start + rel) & 0xFFFFFFFF)
    if op in (0x80, 0x81, 0x83):
        at, reg, rm = operand(code, at)
        imm(4 if op == 0x81 else 1)
        return done("alu", rm)
    if op == 0x8D:
        at, reg, rm = operand(code, at)
        return done("lea", ("r", reg), rm)
    if op in (0x90, 0xC3):
        return done("ret" if op == 0xC3 else "nop")
    if op == 0xA1:
        return done("mov", ("r", 0), ("m", None, imm(4)))
    if 0xB0 <= op < 0xB8:
        return done("mov", ("r", op & 3), ("i", imm(1)))
    if 0xB8 <= op < 0xC0:
        return done("mov", ("r", op & 7), ("i", imm(4)))
    if op in (0xC6, 0xC7):
        at, reg, rm = operand(code, at)
        return done("mov", rm, ("i", imm(1 if op == 0xC6 else 4)))
    if op in (0xE8, 0xE9, 0xEB):
        rel = imm(1 if op == 0xEB else 4, True)
        return done("call" if op == 0xE8 else "jmp", None, (va + at - start + rel) & 0xFFFFFFFF)
    if op == 0xFF:
        at, reg, rm = operand(code, at)
        if reg in (2, 4, 6):
            return done({2: "calli", 4: "jmpi", 6: "push"}[reg], None, rm)
        return done("alu", rm)
    if op == 0x0F and 0x80 <= code[at] < 0x90:
        second = code[at]
        at += 1
        rel = imm(4, True)
        return done("jcc", second & 15, (va + at - start + rel) & 0xFFFFFFFF)
    raise ValueError("the Remove Windows 10 Spying Features program holds code swisstool cannot read at %x" % va)


def sweep(image, span):
    va = span[0]
    while va < span[1]:
        size, name, a, b = decode(image.body, image.at(va), va)
        yield va, name, a, b
        va += size


def captions(image):
    english, found, key = image.english(), {}, None
    regs = {}
    for va, name, a, b in sweep(image, CAPTIONS):
        if name == "mov" and a[0] == "r":
            regs[a[1]] = b
        if name == "call" and b == LANG:
            key = image.text(regs[1][1])
        if name == "call" and b == CAPTION:
            field = regs[0]
            if key is None or field[0] != "m" or field[1] != 3:
                raise ValueError("the Remove Windows 10 Spying Features program names a switch in a way swisstool cannot read")
            if key not in english:
                raise ValueError("the Remove Windows 10 Spying Features program has no English name for " + key)
            found[field[2]] = english[key]
            key = None
    return found


def value(regs, register):
    found = regs.get(register, UNKNOWN)
    if found[0] != "i":
        raise ValueError("the Remove Windows 10 Spying Features program passes a value swisstool cannot work out")
    return found[1]


def events(image, names):
    found, regs, pushes, locals_, exes = [], {}, [], {}, {}
    current, end, field, registry = None, None, None, None
    for va, name, a, b in sweep(image, WORKER):
        if end is not None and va >= end:
            current, end = None, None
        if name in ("mov", "lea", "xor") and a[0] == "r":
            if name == "xor" and b == a:
                regs[a[1]] = ("i", 0)
            elif name == "mov" and b[0] == "i":
                regs[a[1]] = b
            elif b[0] == "m" and b[1] == 5:
                regs[a[1]] = ("addr" if name == "lea" else "local", b[2])
            elif name == "mov" and b[0] == "m" and b[1] == 0 and b[2] in names:
                regs[a[1]] = ("field", b[2])
            elif name == "mov" and b[0] == "m" and b[1] == 0 and b[2] == 0 and regs.get(0, UNKNOWN)[0] == "field":
                regs[a[1]] = ("table", regs[0][1])
            else:
                regs[a[1]] = UNKNOWN
        elif name in ("alu", "pop") and a is not None and a[0] == "r":
            regs[a[1]] = UNKNOWN
        elif name == "push":
            pushes.append(b if b[0] == "i" else regs.get(b[1], UNKNOWN) if b[0] == "r" else UNKNOWN)
        elif name == "calli":
            if b[1] == 2 and b[2] == CHECKED and regs.get(2, UNKNOWN)[0] == "table":
                field = regs[2][1]
            regs, pushes = {}, []
        elif name == "jcc" and field is not None:
            if a != 4:
                raise ValueError("the Remove Windows 10 Spying Features program tests a switch in a way swisstool cannot read")
            current, end, field = names[field], b, None
        elif name == "call":
            event = call(image, b, regs, pushes, locals_, exes)
            if event and event[0] == "registry":
                registry = event[1]
            elif event:
                if current is None:
                    raise ValueError("the Remove Windows 10 Spying Features program makes a change outside every switch")
                found.append((current, event, registry))
            regs, pushes = {}, []
    return found


def call(image, target, regs, pushes, locals_, exes):
    if target == FIND:
        exes[regs[1][1]] = image.text(value(regs, 2))
    elif target == JOIN:
        count = value(regs, 2)
        parts = pushes[-count:]
        locals_[regs[0][1]] = "".join(image.text(part[1]) if part[0] == "i" else "?" for part in parts)
    elif target == RUN:
        args = regs.get(1, UNKNOWN)
        text = image.text(args[1]) if args[0] == "i" else locals_.get(args[1]) if args[0] == "local" else None
        if text is None or regs.get(2, UNKNOWN)[0] != "local":
            raise ValueError("the Remove Windows 10 Spying Features program runs a command swisstool cannot work out")
        return ("run", exes[regs[2][1]] + " " + text)
    elif target == CREATE:
        return ("registry", {"access": value(regs, 1), "root": None, "current": None, "nested": False})
    elif target in (ROOT, OPEN, WRITE, CLOSE, DELETE):
        return (target, regs.get(1, UNKNOWN), regs.get(2, UNKNOWN))
    return None


def service(name, view):
    return [('reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f%s' % (SERVICES, name, view), [])]


def run(line):
    if LEFT_OUT.match(line):
        return []
    found = NET_STOP.match(line)
    if found:
        return service(found.group(1), SHELL_VIEW)
    found = SC_DELETE.match(line)
    if found:
        return [('reg delete "%s%s" /f%s' % (SERVICES, found.group(1), SHELL_VIEW), [])]
    found = REG_DELETE.match(line)
    if found:
        return [('reg delete "%s" /f%s' % (safe(found.group(1)), SHELL_VIEW), [])]
    raise ValueError("the Remove Windows 10 Spying Features program runs a command swisstool does not read: " + line[:120])


def registry(image, state, event):
    kind, ecx, edx = event
    view = " /reg:64" if state["access"] & 0x100 else " /reg:32" if state["access"] & 0x200 else ""
    if kind == ROOT:
        state["root"] = HIVES[edx[1]]
        return []
    if kind == CLOSE:
        state["current"], state["nested"] = None, False
        return []
    if kind in (OPEN, DELETE):
        path = image.text(edx[1])
        if state["current"] is not None and not path.startswith("\\"):
            state["nested"] = True
        key = state["root"] + "\\" + safe(path.strip("\\"))
        notes = [NESTED] if state["nested"] else []
        if kind == DELETE:
            return [('reg delete "%s" /f%s' % (key, view), notes)]
        if ecx[0] != "i" or ecx[1] & 0xFF != 1:
            raise ValueError("the Remove Windows 10 Spying Features program opens a key without making it, which swisstool does not read")
        state["current"] = key
        return []
    if state["current"] is None or ecx[0] != "i":
        raise ValueError("the Remove Windows 10 Spying Features program writes a value swisstool cannot work out")
    notes = [NESTED] if state["nested"] else []
    return [('reg add "%s" /v "%s" /t REG_DWORD /d "%d" /f%s' % (state["current"], safe(image.text(edx[1])), ecx[1], view), notes)]


def safe(text):
    if re.search(r'["&|<>^%\r\n]', text):
        raise ValueError("value cannot be written to a batch file: " + repr(text))
    return text


def tag(name):
    line = "# " + name
    if len(line) > 248 or re.search(r"[&|<>^%\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    exe = program(data)
    if exe is None:
        raise ValueError("this file holds no Remove Windows 10 Spying Features program swisstool knows")
    image = Image(exe)
    bat = ["chcp 65001 >nul"]
    for name, event, state in events(image, captions(image)):
        lines = run(event[1]) if event[0] == "run" else registry(image, state, event)
        for line, notes in lines:
            bat += [tag(name), line] + notes
    return {"remove_windows_10_spying_features.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
