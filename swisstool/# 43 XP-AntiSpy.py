import hashlib
import io
import re
import struct
import zipfile

import pefile

ID = 43
NAME = "XP-AntiSpy"
SOURCE = "xp-AntiSpy_english.zip"
PROGRAM = "xp-AntiSpy.exe"
DIGEST = "4be74024be800b066de04475cbba582f43d9910765359e97cc84973d372387ad"
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
CHECK = GUESS + "the program makes this change only when a check it runs on the computer comes out a certain way"
WORKED = {
    ("hkey_current_user", "software\\microsoft\\windows\\currentversion\\wintrust\\trust providers\\software publishing", "state"): (
        146432, GUESS + "the program clears the 512 bit of the State value it finds and writes nothing when that bit is clear, so 146432, the Windows default, was worked out for it"),
}
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
WRONG = {
    ("hkey_local_machine", "system\\currentcontrolset\\services\\cdrom", "autorun", 1): (
        TAG + "AutoRun 1 turns AutoPlay on for CD drives, the opposite of No AutoPlay, while 0 turns it off"),
}
FIREWALL = re.compile(r"(?i)\bfirewall\b")
NAMES = 0x40E22C
ACTIVATE = 0x403ED0
HIVES = {0x80000000: "HKEY_CLASSES_ROOT", 0x80000001: "HKEY_CURRENT_USER", 0x80000002: "HKEY_LOCAL_MACHINE", 0x80000003: "HKEY_USERS"}
TYPES = {1: "REG_SZ", 2: "REG_EXPAND_SZ", 7: "REG_MULTI_SZ"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
EAX, ECX, EDX, EBX, ESP, EBP, ESI, EDI = range(8)
MASK = 0xFFFFFFFF
ALU = ("add", "or", "adc", "sbb", "and", "sub", "xor", "cmp")
DOMAIN = frozenset(range(64)) | {0x7FFFFFFF, 0x80000000, 0xFFFFFFFF}
CC = ("o", "no", "b", "ae", "e", "ne", "be", "a", "s", "ns", "p", "np", "l", "ge", "le", "g")
HELPERS = {
    0x40A4EA: ("wow64", 0, {"GetCurrentProcess"}),
    0x4063DE: ("dword", 16, {"RegOpenKeyExW", "RegSetValueExW"}),
    0x4062E4: ("dword", 20, {"RegOpenKeyExW", "RegSetValueExW"}),
    0x4062B2: ("string", 28, {"RegOpenKeyExW", "RegSetValueExW", "wcslen"}),
    0x406191: ("string", 32, {"RegOpenKeyExW", "RegSetValueExW", "wcslen"}),
    0x406511: ("binary", 16, {"RegOpenKeyExW", "RegSetValueExW"}),
    0x406B1A: ("delvalue", 12, {"RegDeleteValueW"}),
    0x406A9F: ("delsub", 12, {"RegDeleteKeyW"}),
    0x406994: ("deltree", 8, {"RegEnumKeyExW", "RegDeleteKeyW"}),
    0x4068ED: ("exists", 0, {"RegOpenKeyExW"}),
    0x4068B2: ("exists", 0, {"RegOpenKeyExW"}),
    0x406700: ("read", 0, {"RegQueryValueExW"}),
    0x40F100: ("config", 8, {"ChangeServiceConfigW"}),
    0x40F094: ("stop", 4, {"ControlService"}),
    0x40F047: ("start", 4, {"StartServiceW"}),
    0x406C19: ("run", 4, {"ShellExecuteExW"}),
    0x406D86: ("run", 0, {"ShellExecuteExW"}),
    0x406C9D: ("uninstall", 0, {"ShellExecuteExW"}),
    0x4070A2: ("rename", 4, {"_wrename"}),
    0x4071DB: ("file", 0, {"CreateFileW", "FindResourceW"}),
    0x40727D: ("file", 0, {"CreateFileW", "FindResourceW"}),
    0x40A511: ("redirect", 0, set()),
    0x40A525: ("redirect", 0, set()),
    0x40130B: ("value", 0, {"GetVersionExW"}),
    0x406EFE: ("value", 0, {"_wtoi"}),
    0x406E9A: ("value", 0, {"_wtoi"}),
    0x407193: ("value", 0, {"RegOpenKeyExW"}),
    0x406EF0: ("check", 0, {"_wtoi"}),
    0x406E8A: ("check", 0, {"_wtoi"}),
    0x406ED4: ("check", 0, {"_wtoi"}),
    0x406EE2: ("check", 0, {"_wtoi"}),
    0x406E36: ("check", 0, {"RegQueryValueExW"}),
    0x406E60: ("check", 0, {"RegQueryValueExW"}),
    0x40717A: ("check", 4, {"QueryServiceConfigW"}),
    0x406F74: ("check", 4, {"_wstat"}),
    0x406DC8: ("check", 0, {"LookupAccountNameW"}),
    0x419EC0: ("prolog", 0, set()),
}
MFC = {540: ("empty", 0), 800: ("none", 0), 535: ("copy", 4), 538: ("text", 4), 4155: ("load", 4), 2810: ("format", 0), 823: ("none", 0), 825: ("none", 0)}
API = {
    "RegOpenKeyExW": (20, "open"), "RegCreateKeyExW": (36, "create"), "RegCloseKey": (4, "zero"), "ShellExecuteExW": (4, "shell"),
    "SendMessageW": (16, "none"), "Sleep": (4, "none"), "GetWindowsDirectoryW": (8, "none"), "CreateToolhelp32Snapshot": (8, "none"),
    "Process32FirstW": (8, "none"), "Process32NextW": (8, "none"), "OpenProcess": (12, "none"), "GetExitCodeProcess": (8, "none"),
    "TerminateProcess": (8, "none"), "GetLastError": (0, "none"), "CopyFileW": (12, "none"), "DeleteFileW": (4, "none"),
    "LoadLibraryW": (4, "none"), "GetProcAddress": (8, "proc"), "memset": (0, "none"), "_wcsicmp": (0, "none"), "wcslen": (0, "none"),
    "wcscmp": (0, "none"), "GetCurrentProcess": (0, "none"),
}
CACHE = {}


class Ins:
    def __init__(self, va, size, op, **fields):
        self.va, self.size, self.op = va, size, op
        self.a = self.b = self.cc = self.target = None
        self.byte = False
        self.pops = 0
        self.__dict__.update(fields)


def operand(code, at):
    byte = code[at]
    mod, reg, rm = byte >> 6, (byte >> 3) & 7, byte & 7
    at += 1
    if mod == 3:
        return at, reg, ("r", rm)
    base, index, scale, disp = rm, None, 1, 0
    if rm == 4:
        sib = code[at]
        at += 1
        scale, index, base = 1 << (sib >> 6), (sib >> 3) & 7, sib & 7
        index = None if index == 4 else index
        if base == 5 and mod == 0:
            base = None
            disp = struct.unpack_from("<i", code, at)[0]
            at += 4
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
    return at, reg, ("m", base, index, scale, disp)


def decode(code, offset, va):
    at = offset
    wide = 4
    while code[at] in (0x66, 0x67, 0xF2, 0xF3, 0x26, 0x2E, 0x36, 0x3E, 0x64, 0x65, 0xF0):
        if code[at] == 0x66:
            wide = 2
        at += 1
    op = code[at]
    at += 1

    def imm(size, signed=True):
        nonlocal at
        value = int.from_bytes(code[at:at + size], "little", signed=signed)
        at += size
        return value & MASK

    def done(name, **fields):
        return Ins(va, at - offset, name, **fields)

    if op < 0x40 and op & 7 < 6:
        if op & 7 < 4:
            at, reg, rm = operand(code, at)
            if op & 2:
                return done(ALU[op >> 3], a=("r", reg), b=rm, byte=not op & 1)
            return done(ALU[op >> 3], a=rm, b=("r", reg), byte=not op & 1)
        small = op & 7 == 4
        return done(ALU[op >> 3], a=("r", EAX), b=("i", imm(1 if small else wide)), byte=small)
    if op < 0x40 and op != 0x0F:
        return done("misc")
    if 0x40 <= op < 0x48:
        return done("inc", a=("r", op & 7))
    if 0x48 <= op < 0x50:
        return done("dec", a=("r", op & 7))
    if 0x50 <= op < 0x58:
        return done("push", b=("r", op & 7))
    if 0x58 <= op < 0x60:
        return done("pop", a=("r", op & 7))
    if op in (0x68, 0x6A):
        return done("push", b=("i", imm(wide if op == 0x68 else 1)))
    if op in (0x69, 0x6B):
        at, reg, rm = operand(code, at)
        imm(wide if op == 0x69 else 1)
        return done("write", a=("r", reg))
    if 0x70 <= op < 0x80:
        rel = imm(1)
        return done("jcc", cc=CC[op & 15], target=(va + at - offset + rel) & MASK)
    if 0x80 <= op <= 0x83:
        at, reg, rm = operand(code, at)
        value = imm(wide if op == 0x81 else 1)
        return done(ALU[reg], a=rm, b=("i", value), byte=op == 0x80)
    if op in (0x84, 0x85):
        at, reg, rm = operand(code, at)
        return done("test", a=rm, b=("r", reg), byte=op == 0x84)
    if op in (0x86, 0x87):
        at, reg, rm = operand(code, at)
        return done("xchg", a=rm, b=("r", reg))
    if 0x88 <= op <= 0x8B:
        at, reg, rm = operand(code, at)
        small = not op & 1 or wide == 2
        if op & 2:
            return done("mov", a=("r", reg), b=rm, byte=small)
        return done("mov", a=rm, b=("r", reg), byte=small)
    if op == 0x8D:
        at, reg, rm = operand(code, at)
        return done("lea", a=("r", reg), b=rm)
    if op == 0x8F:
        at, reg, rm = operand(code, at)
        return done("pop", a=rm)
    if op == 0x90:
        return done("misc")
    if 0x91 <= op <= 0x97:
        return done("xchg", a=("r", EAX), b=("r", op & 7))
    if op in (0x98, 0x99):
        return done("write", a=("r", EAX if op == 0x98 else EDX))
    if 0xA0 <= op <= 0xA3:
        place = ("m", None, None, 1, imm(4, False))
        if op < 0xA2:
            return done("mov", a=("r", EAX), b=place, byte=op == 0xA0)
        return done("mov", a=place, b=("r", EAX), byte=op == 0xA2)
    if op in (0xA8, 0xA9):
        value = imm(1 if op == 0xA8 else wide)
        return done("test", a=("r", EAX), b=("i", value), byte=op == 0xA8)
    if 0xA4 <= op <= 0xAF:
        return done("string")
    if 0xB0 <= op < 0xB8:
        imm(1)
        return done("write", a=("r", op & 3))
    if 0xB8 <= op < 0xC0:
        return done("mov", a=("r", op & 7), b=("i", imm(wide, False)))
    if op in (0xC0, 0xC1, 0xD0, 0xD1, 0xD2, 0xD3):
        at, reg, rm = operand(code, at)
        if op < 0xC2:
            imm(1)
        return done("write", a=rm)
    if op == 0xC2:
        return done("ret", pops=imm(2, False))
    if op == 0xC3:
        return done("ret", pops=0)
    if op in (0xC6, 0xC7):
        at, reg, rm = operand(code, at)
        value = imm(1 if op == 0xC6 else wide, False)
        return done("mov", a=rm, b=("i", value), byte=op == 0xC6)
    if op == 0xC9:
        return done("leave")
    if 0xD8 <= op <= 0xDF:
        at, reg, rm = operand(code, at)
        return done("misc")
    if op == 0xE8:
        rel = imm(4)
        return done("call", target=(va + at - offset + rel) & MASK)
    if op in (0xE9, 0xEB):
        rel = imm(4 if op == 0xE9 else 1)
        return done("jmp", target=(va + at - offset + rel) & MASK)
    if op in (0xF6, 0xF7):
        at, reg, rm = operand(code, at)
        if reg < 2:
            value = imm(1 if op == 0xF6 else wide)
            return done("test", a=rm, b=("i", value), byte=op == 0xF6)
        if reg == 3:
            return done("neg", a=rm)
        return done("write", a=rm if reg == 2 else ("r", EAX))
    if op in (0xFE, 0xFF):
        at, reg, rm = operand(code, at)
        if op == 0xFF and reg == 2:
            return done("calli", b=rm)
        if op == 0xFF and reg == 4:
            return done("jmpi", b=rm)
        if op == 0xFF and reg == 6:
            return done("push", b=rm)
        return done("write", a=rm)
    if op == 0x0F:
        second = code[at]
        at += 1
        if 0x80 <= second < 0x90:
            rel = imm(4)
            return done("jcc", cc=CC[second & 15], target=(va + at - offset + rel) & MASK)
        at, reg, rm = operand(code, at)
        if 0x90 <= second < 0xA0:
            return done("setcc", a=rm, cc=CC[second & 15])
        if second in (0xB6, 0xB7, 0xBE, 0xBF, 0xAF) or 0x40 <= second < 0x50:
            return done("write", a=("r", reg))
    raise ValueError("the XP-AntiSpy program holds code swisstool cannot read at %x" % va)


def ident(key):
    return (key[0].lower(), key[1].lower(), key[2])


def below(top, key):
    return top[0] == key[0] and top[2] == key[2] and (key[1].lower() == top[1].lower() or key[1].lower().startswith(top[1].lower() + "\\"))


def implies(strong, weak):
    return all(any(below(need, have) for have in strong) for need in weak)


class Image:
    def __init__(self, exe):
        self.pe = pefile.PE(data=exe)
        self.memory = self.pe.get_memory_mapped_image()
        self.base = self.pe.OPTIONAL_HEADER.ImageBase
        self.imports = {}
        for entry in self.pe.DIRECTORY_ENTRY_IMPORT:
            for item in entry.imports:
                self.imports[item.address] = item.name.decode() if item.name else item.ordinal
        self.strings = {}
        for kind in self.pe.DIRECTORY_ENTRY_RESOURCE.entries:
            if kind.id != pefile.RESOURCE_TYPE["RT_STRING"]:
                continue
            for block in kind.directory.entries:
                for language in block.directory.entries:
                    data = self.pe.get_data(language.data.struct.OffsetToData, language.data.struct.Size)
                    at = 0
                    for number in range(16):
                        size = struct.unpack_from("<H", data, at)[0]
                        if size:
                            self.strings[(block.id - 1) * 16 + number] = data[at + 2:at + 2 + size * 2].decode("utf-16-le")
                        at += 2 + size * 2
        self.cache = {}

    def ins(self, va):
        if va not in self.cache:
            self.cache[va] = decode(self.memory, va - self.base, va)
        return self.cache[va]

    def dword(self, va):
        return struct.unpack_from("<I", self.memory, va - self.base)[0]

    def text(self, va):
        at = va - self.base
        if not 0 <= at < len(self.memory):
            return None
        end = at
        while end + 1 < len(self.memory) and self.memory[end:end + 2] != b"\0\0":
            end += 2
        return self.memory[at:end].decode("utf-16-le")

    def thunk(self, va):
        at = va - self.base
        if self.memory[at:at + 2] == b"\xFF\x25":
            return self.imports.get(self.dword(va + 2))
        return None

    def uses(self, va, depth=2):
        found, seen, todo = set(), set(), [(va, depth)]
        while todo:
            start, level = todo.pop()
            if start in seen:
                continue
            seen.add(start)
            at = start
            for _ in range(600):
                ins = self.ins(at)
                if ins.op in ("calli", "mov") and ins.b is not None and ins.b[0] == "m" and ins.b[1] is None and ins.b[4] in self.imports:
                    found.add(self.imports[ins.b[4]])
                elif ins.op == "call":
                    name = self.thunk(ins.target)
                    if name is not None:
                        found.add(name)
                    elif level:
                        todo.append((ins.target, level - 1))
                if ins.op == "ret":
                    break
                at += ins.size
        return found

    def first_ret(self, va):
        at = va
        for _ in range(2000):
            ins = self.ins(at)
            if ins.op == "ret":
                return ins.pops
            at += ins.size
        raise ValueError("the XP-AntiSpy program has a function with no end at %x" % va)

    def switch(self, va):
        at, count, default = va, None, None
        for _ in range(40):
            ins = self.ins(at)
            if ins.op == "cmp" and ins.b[0] == "i" and count is None:
                count = ins.b[1] + 1
            if ins.op == "jcc" and ins.cc == "a":
                default = ins.target
            if ins.op == "jmpi" and count and default:
                return [self.dword(ins.b[4] + 4 * number) for number in range(count)], default
            at += ins.size
        raise ValueError("the XP-AntiSpy program has no settings list at %x" % va)

    def label(self, va, stop):
        regs, stack = {}, []
        for _ in range(40):
            if va == stop:
                return regs.get(ESI)
            ins = self.ins(va)
            if ins.op == "push" and ins.b[0] == "i":
                stack.append(ins.b[1])
            elif ins.op == "pop" and ins.a[0] == "r" and stack:
                regs[ins.a[1]] = stack.pop()
            elif ins.op == "mov" and ins.a[0] == "r" and ins.b[0] == "i":
                regs[ins.a[1]] = ins.b[1]
            elif ins.op == "jmp":
                va = ins.target
                continue
            va += ins.size
        return None


class State:
    def __init__(self, regs, stack, frame):
        self.regs, self.stack, self.frame = regs, stack, frame
        self.flags = None
        self.carry = None
        self.known = {}
        self.conds = ()
        self.facts = {}
        self.events = []
        self.visits = {}
        self.pushed = 0

    def copy(self):
        twin = State(dict(self.regs), list(self.stack), dict(self.frame))
        twin.flags, twin.carry, twin.known, twin.conds, twin.facts = self.flags, self.carry, dict(self.known), self.conds, dict(self.facts)
        twin.events, twin.visits, twin.pushed = list(self.events), dict(self.visits), self.pushed
        return twin


class Walker:
    def __init__(self, image):
        self.image = image
        self.registry = {}
        for va, (kind, pops, needs) in HELPERS.items():
            if kind != "prolog" and (image.first_ret(va) != pops or not needs <= image.uses(va)):
                raise ValueError("the XP-AntiSpy program is not the build swisstool reads, at %x" % va)

    def cid(self, info):
        self.registry[len(self.registry)] = info
        return len(self.registry) - 1

    def load(self, state, place):
        if place[0] == "r":
            return state.regs.get(place[1])
        if place[0] == "i":
            return place[1]
        _, base, index, scale, disp = place
        if index is not None:
            return None
        if base == EBP:
            return state.frame.get(disp)
        if base == ESP:
            slot = len(state.stack) - 1 - disp // 4
            return state.stack[slot] if disp % 4 == 0 and 0 <= slot < len(state.stack) else None
        if base is None:
            return ("api", self.image.imports[disp]) if disp in self.image.imports else None
        return self.deref(state, state.regs.get(base), disp)

    def deref(self, state, pointer, disp=0):
        if isinstance(pointer, tuple) and pointer[0] == "addr":
            return state.frame.get(pointer[1] + disp)
        if isinstance(pointer, tuple) and pointer[0] == "slot" and disp % 4 == 0 and 0 <= pointer[1] - disp // 4 < len(state.stack):
            return state.stack[pointer[1] - disp // 4]
        return None

    def put(self, state, pointer, value, disp=0):
        if isinstance(pointer, tuple) and pointer[0] == "addr":
            state.frame[pointer[1] + disp] = value
        elif isinstance(pointer, tuple) and pointer[0] == "slot" and disp % 4 == 0 and 0 <= pointer[1] - disp // 4 < len(state.stack):
            state.stack[pointer[1] - disp // 4] = value

    def store(self, state, place, value):
        if place[0] == "r":
            if place[1] == ESP:
                raise ValueError("the XP-AntiSpy program moves its stack in a way swisstool cannot follow")
            state.regs[place[1]] = value
            return
        _, base, index, scale, disp = place
        if index is not None or base is None:
            return
        if base == EBP:
            state.frame[disp] = value
        elif base == ESP:
            self.put(state, ("slot", len(state.stack) - 1), value, disp)
        else:
            self.put(state, state.regs.get(base), value, disp)

    def pointer(self, state, place):
        _, base, index, scale, disp = place
        if index is not None:
            return None
        if base == EBP:
            return ("addr", disp)
        if base == ESP and disp % 4 == 0:
            return ("slot", len(state.stack) - 1 - disp // 4)
        if base is None:
            return disp
        return None

    def string(self, state, value):
        if isinstance(value, int):
            return self.image.text(value)
        if isinstance(value, tuple) and value[0] in ("addr", "slot"):
            return self.string(state, self.deref(state, value))
        if isinstance(value, tuple) and value[0] == "res":
            return self.image.strings.get(value[1])
        if isinstance(value, tuple) and value[0] == "text":
            return value[1]
        return None

    def key(self, state, root, path, view):
        path = self.string(state, path)
        if path is None:
            return None
        if isinstance(root, int) and root in HIVES and view is not None:
            return (HIVES[root], path.strip("\\"), view)
        if isinstance(root, tuple) and root[0] == "handle" and root[1] is not None:
            hive, parent, parent_view = root[1]
            return (hive, (parent + "\\" + path).strip("\\"), parent_view)
        return None

    def need(self, state, key):
        return state.known.get(ident(key), frozenset([key]))

    def emit(self, state, event, guard=frozenset()):
        state.events.append((event, guard, state.conds))

    def helper(self, state, kind, args, va):
        if kind in ("dword", "string", "binary"):
            view = 64
            if va in (0x4062E4, 0x406191):
                flag = args[4] if va == 0x4062E4 else args[7]
                view = None if not isinstance(flag, int) else 64 if flag else 32
            key, name = self.key(state, args[0], args[1], view), self.string(state, args[2])
            if kind == "dword":
                data = args[3] if isinstance(args[3], int) else ("computed",) if args[3] == ("computed",) else None
                kind_name = "REG_DWORD"
            elif kind == "binary":
                data = "%02x" % (args[3] & 0xFF) if isinstance(args[3], int) else None
                kind_name = "REG_BINARY"
            else:
                data, kind_name = self.string(state, args[3]), TYPES.get(args[4])
            if key is None or name is None or data is None or kind_name is None:
                raise ValueError("the XP-AntiSpy program writes a value swisstool cannot read at %x" % va)
            self.emit(state, ("set", key, name, kind_name, data), self.need(state, key))
            return 1
        if kind == "delvalue":
            key, name = self.key(state, args[0], args[1], 64), self.string(state, args[2])
            if key is None or name is None:
                raise ValueError("the XP-AntiSpy program deletes a value swisstool cannot read at %x" % va)
            self.emit(state, ("delvalue", key, name))
            return 1
        if kind in ("delsub", "deltree"):
            path = self.string(state, args[1])
            if path is not None and kind == "delsub":
                child = self.string(state, args[2])
                path = path + "\\" + child if child is not None else None
            key = self.key(state, args[0], ("text", path), 64) if path is not None else None
            if key is None:
                raise ValueError("the XP-AntiSpy program deletes a key swisstool cannot read at %x" % va)
            self.emit(state, ("delkey", key))
            return 1
        if kind == "exists":
            key = self.key(state, args[0], args[1], 64 if va == 0x4068ED or args[2] else 32)
            if key is None:
                raise ValueError("the XP-AntiSpy program checks a key swisstool cannot read at %x" % va)
            return ("cond", self.cid(("key", key)), True)
        if kind == "read":
            return ("read",)
        if kind in ("config", "stop"):
            service = self.string(state, args[1] if kind == "config" else args[0])
            start = args[0] if kind == "config" else 4
            if service is None or not isinstance(start, int):
                raise ValueError("the XP-AntiSpy program changes a service swisstool cannot read at %x" % va)
            self.emit(state, ("service", service, start))
            return 1
        if kind == "run":
            for command in self.inside(va, args):
                self.emit(state, ("run", command))
            return 1
        if kind == "wow64":
            return 1
        if kind == "value":
            return ("value", va)
        if kind == "check":
            return ("cond", self.cid(("check", va)), True)
        return None

    def inside(self, va, args):
        state = State({EBP: "frame"}, [None] * 16, {8 + 4 * number: value for number, value in enumerate(args)})
        found = set()
        for done in self.walk(state, va, nested=True):
            found |= {event[1] for event, guard, conds in done.events if event[0] == "run"}
        if not found:
            raise ValueError("the XP-AntiSpy program runs a command swisstool cannot read at %x" % va)
        return sorted(found)

    def api(self, state, name, args):
        if isinstance(name, int):
            if name not in MFC:
                raise ValueError("the XP-AntiSpy program calls an MFC function swisstool does not know: %d" % name)
            kind, pops = MFC[name]
            target = state.regs.get(ECX)
            if kind == "empty":
                self.put(state, target, None)
            elif kind == "copy":
                self.put(state, target, self.deref(state, args[0]))
            elif kind == "text":
                self.put(state, target, args[0])
            elif kind == "load":
                self.put(state, target, ("res", args[0]) if isinstance(args[0], int) else None)
            elif kind == "format":
                pattern = self.string(state, args[1])
                parts = [self.string(state, arg) for arg in args[2:2 + (pattern or "").count("%s")]]
                self.put(state, args[0], ("text", pattern % tuple(parts)) if pattern is not None and None not in parts else None)
            return pops, None
        if name not in API:
            raise ValueError("the XP-AntiSpy program calls %s, which swisstool does not know" % name)
        pops, kind = API[name]
        if kind == "open":
            view = (64 if args[3] & 0x100 else 32) if isinstance(args[3], int) else None
            key = self.key(state, args[0], args[1], view)
            self.put(state, args[4], ("handle", key))
            return pops, ("cond", self.cid(("key", key)), False) if key else None
        if kind == "create":
            parent = args[0]
            if isinstance(parent, int):
                view = (64 if args[5] & 0x100 else 32) if isinstance(args[5], int) else None
                key, guard = self.key(state, parent, args[1], view), frozenset()
            elif isinstance(parent, tuple) and parent[0] == "handle" and parent[1] is not None:
                key, guard = self.key(state, parent, args[1], None), self.need(state, parent[1])
            else:
                key = None
            if key is None:
                raise ValueError("the XP-AntiSpy program creates a registry key swisstool cannot follow")
            self.emit(state, ("create", key), guard)
            state.known[ident(key)] = guard
            self.put(state, args[7], ("handle", key))
            return pops, 0
        if kind == "shell":
            program = self.string(state, self.deref(state, args[0], 0x10))
            options = self.string(state, self.deref(state, args[0], 0x14))
            if program is None or options is None:
                raise ValueError("the XP-AntiSpy program runs a command swisstool cannot read")
            self.emit(state, ("run", (program + " " + options.strip()).strip()))
            return pops, 1
        if kind == "zero":
            return pops, 0
        if kind == "proc":
            return pops, ("proc",)
        return pops, None

    def call(self, state, ins, target):
        name = target[1] if isinstance(target, tuple) and target[0] == "api" else self.image.thunk(target) if isinstance(target, int) else None
        args = [state.stack[len(state.stack) - 1 - number] if number < len(state.stack) else None for number in range(8)]
        if name is not None:
            pops, result = self.api(state, name, args)
        elif isinstance(target, int) and target in HELPERS:
            kind, pops, needs = HELPERS[target]
            result = self.helper(state, kind, args, target)
            if kind == "prolog":
                state.regs[EBP] = "frame"
        elif target == ("proc",):
            pops, result = 4 * state.pushed, None
        else:
            raise ValueError("the XP-AntiSpy program calls code swisstool does not know at %x" % ins.va)
        if pops // 4 > len(state.stack):
            raise ValueError("the XP-AntiSpy program uses its stack in a way swisstool cannot follow at %x" % ins.va)
        del state.stack[len(state.stack) - pops // 4:]
        state.regs[EAX] = result
        state.regs[ECX] = state.regs[EDX] = None
        state.pushed = 0

    def arithmetic(self, state, ins, left, right):
        if ins.op == "xor" and ins.a == ins.b:
            return 0
        if ins.op == "and" and right == 0:
            return 0
        if left in (("read",), ("computed",)) and isinstance(right, int) and ins.op in ("add", "sub"):
            return ("computed",)
        if not isinstance(left, int) or not isinstance(right, int):
            return None
        high, width = 0, MASK
        if ins.byte:
            high, width = left & ~0xFF & MASK, 0xFF
            left, right = left & 0xFF, right & 0xFF
        carry = state.carry
        if ins.op in ("adc", "sbb") and carry is None:
            return None
        value = {"add": left + right, "sub": left - right, "and": left & right, "or": left | right, "xor": left ^ right,
                 "adc": left + right + (carry or 0), "sbb": left - right - (carry or 0)}[ins.op]
        return high | (value & width)

    def decide(self, state, cc):
        if state.flags is None:
            return None
        kind, left, right, byte = state.flags
        if isinstance(left, tuple) and left[0] == "cond" and cc in ("e", "ne") and ((kind == "test" and left == right) or (kind == "cmp" and right == 0)):
            return ("fork", left[1], left[2] if cc == "e" else not left[2])
        if not isinstance(left, int) or not isinstance(right, int):
            return None
        return self.flagged(kind, left, right, byte, cc)

    def flagged(self, kind, left, right, byte, cc):
        width = 0xFF if byte else MASK
        left, right = left & width, right & width
        top = (width + 1) >> 1
        if kind == "test":
            zero, sign, carry, over = (left & right) == 0, bool(left & right & top), False, False
        else:
            result = (left - right) & width
            zero, sign, carry = result == 0, bool(result & top), left < right
            over = bool((left ^ right) & (left ^ result) & top)
        table = {"o": over, "no": not over, "b": carry, "ae": not carry, "e": zero, "ne": not zero, "be": carry or zero,
                 "a": not (carry or zero), "s": sign, "ns": not sign, "l": sign != over, "ge": sign == over,
                 "le": zero or sign != over, "g": not zero and sign == over}
        return table.get(cc)

    def split(self, state, cc):
        if state.flags is None or cc not in CC:
            return None
        kind, left, right, byte = state.flags
        if kind != "cmp" or not isinstance(left, tuple) or left[0] != "value" or not isinstance(right, int):
            return None
        could = state.facts.get(left[1], DOMAIN)
        yes = frozenset(value for value in could if self.flagged(kind, value, right, byte, cc))
        return left[1], yes, could - yes

    def settle(self, state, number, outcome):
        info = self.registry[number]
        if info[0] == "key":
            if ident(info[1]) in state.known:
                return outcome
            for other, before in state.conds:
                if self.registry[other][0] == "key" and ident(self.registry[other][1]) == ident(info[1]) and before != outcome:
                    return False
            if outcome:
                state.known[ident(info[1])] = frozenset([info[1]])
        state.conds = state.conds + ((number, outcome),)
        return True

    def walk(self, state, va, nested=False):
        finished, todo, steps = [], [(state, va)], 0
        while todo:
            state, va = todo.pop()
            while True:
                steps += 1
                if steps > 300000:
                    raise ValueError("the XP-AntiSpy program has more paths than swisstool follows")
                state.visits[va] = state.visits.get(va, 0) + 1
                if state.visits[va] > 3:
                    break
                ins = self.image.ins(va)
                following = va + ins.size
                if ins.op == "push":
                    state.stack.append(("slot", len(state.stack) - 1) if ins.b == ("r", ESP) else self.load(state, ins.b))
                    state.pushed += 1
                elif ins.op == "pop":
                    if not state.stack:
                        if nested:
                            break
                        raise ValueError("the XP-AntiSpy program uses its stack in a way swisstool cannot follow at %x" % va)
                    self.store(state, ins.a, state.stack.pop())
                elif ins.op == "mov":
                    value = ("slot", len(state.stack) - 1) if ins.b == ("r", ESP) else self.load(state, ins.b)
                    if ins.a == ("r", EBP):
                        state.regs[EBP] = "frame"
                    else:
                        self.store(state, ins.a, None if ins.byte else value)
                elif ins.op == "lea":
                    self.store(state, ins.a, self.pointer(state, ins.b))
                elif ins.op in ALU:
                    left, right = self.load(state, ins.a), self.load(state, ins.b)
                    if ins.a == ("r", ESP):
                        if not isinstance(right, int) or right % 4 or ins.op not in ("add", "sub"):
                            raise ValueError("the XP-AntiSpy program moves its stack in a way swisstool cannot follow at %x" % va)
                        if ins.op == "add":
                            if right // 4 > len(state.stack):
                                raise ValueError("the XP-AntiSpy program uses its stack in a way swisstool cannot follow at %x" % va)
                            del state.stack[len(state.stack) - right // 4:]
                        else:
                            state.stack += [None] * (right // 4)
                    elif ins.op == "cmp":
                        state.flags = ("cmp", left, right, ins.byte)
                    else:
                        value = self.arithmetic(state, ins, left, right)
                        state.carry = 0 if ins.op in ("and", "or", "xor") else None
                        state.flags = ("cmp", value, 0, ins.byte) if isinstance(value, int) else None
                        self.store(state, ins.a, value)
                elif ins.op == "test":
                    state.flags = ("test", self.load(state, ins.a), self.load(state, ins.b), ins.byte)
                elif ins.op == "neg":
                    value = self.load(state, ins.a)
                    state.carry = int(value != 0) if isinstance(value, int) else None
                    self.store(state, ins.a, (-value) & MASK if isinstance(value, int) else None)
                    state.flags = None
                elif ins.op in ("inc", "dec"):
                    value = self.load(state, ins.a)
                    self.store(state, ins.a, (value + (1 if ins.op == "inc" else -1)) & MASK if isinstance(value, int) else None)
                    state.flags = None
                elif ins.op == "setcc":
                    verdict, old = self.decide(state, ins.cc), self.load(state, ins.a)
                    if isinstance(verdict, bool):
                        value = ((old if isinstance(old, int) else 0) & ~0xFF & MASK) | int(verdict)
                    elif isinstance(verdict, tuple):
                        value = ("cond", verdict[1], not verdict[2])
                    else:
                        value = None
                    self.store(state, ins.a, value)
                elif ins.op == "xchg":
                    left, right = self.load(state, ins.a), self.load(state, ins.b)
                    self.store(state, ins.a, right)
                    self.store(state, ins.b, left)
                elif ins.op == "string":
                    state.regs[EDI] = state.regs[ECX] = None
                elif ins.op == "write":
                    self.store(state, ins.a, None)
                    state.flags = None
                elif ins.op == "ret":
                    if not nested and len(state.stack) != 5:
                        raise ValueError("the XP-AntiSpy program leaves its stack in a way swisstool cannot follow at %x" % va)
                    finished.append(state)
                    break
                elif ins.op in ("call", "calli"):
                    target = ins.target if ins.op == "call" else self.load(state, ins.b)
                    if target is None:
                        raise ValueError("the XP-AntiSpy program calls code swisstool cannot follow at %x" % va)
                    self.call(state, ins, target)
                elif ins.op == "jmp":
                    va = ins.target
                    continue
                elif ins.op == "jcc":
                    verdict = self.decide(state, ins.cc)
                    if isinstance(verdict, bool):
                        va = ins.target if verdict else following
                        continue
                    number, taken = (verdict[1], not verdict[2]) if isinstance(verdict, tuple) else (self.cid(("check", va)), True)
                    went = state.copy()
                    split = self.split(state, ins.cc)
                    if split is not None:
                        source, yes, no = split
                        if not yes or not no:
                            va = ins.target if yes else following
                            continue
                        went.facts[source], state.facts[source] = yes, no
                    went_ok, stay_ok = self.settle(went, number, taken), self.settle(state, number, not taken)
                    if went_ok:
                        todo.append((went, ins.target))
                    if not stay_ok:
                        break
                elif ins.op not in ("misc", "leave"):
                    raise ValueError("the XP-AntiSpy program holds code swisstool cannot follow at %x" % va)
                va = following
        return finished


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


def where(key):
    return key[0] + "\\" + key[1]


def view(key):
    return " /reg:%d" % key[2]


def safe(text):
    if re.search(r'["&|<>^\r\n]', text):
        raise ValueError("value cannot be written to a batch file: " + repr(text))
    return text


def command(event, guard):
    kind = event[0]
    if kind == "set":
        key, name, kind_name, data = event[1:]
        if kind_name == "REG_DWORD":
            data = str(data)
        elif kind_name != "REG_BINARY":
            data = safe(data).replace("%", "%%")
        place = '/v "%s"' % safe(name) if name else "/ve"
        line = 'reg add "%s" %s /t %s /d "%s" /f%s' % (safe(where(key)), place, kind_name, data, view(key))
    elif kind == "create":
        line = 'reg add "%s" /f%s' % (safe(where(event[1])), view(event[1]))
    elif kind == "delvalue":
        line = 'reg delete "%s" /v "%s" /f%s' % (safe(where(event[1])), safe(event[2]), view(event[1]))
    elif kind == "delkey":
        line = 'reg delete "%s" /f%s' % (safe(where(event[1])), view(event[1]))
    elif kind == "service":
        line = 'reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, safe(event[1]), event[2])
    else:
        line = safe(event[1])
    tests = "".join('reg query "%s"%s >nul 2>&1 && ' % (safe(where(key)), view(key)) for key in sorted(guard))
    return tests + line


def effect(event):
    if event[0] == "set":
        return ("set", event[1][0].lower(), event[1][1].lower(), event[2].lower(), event[3], event[4])
    if event[0] == "service":
        return ("set", "hkey_local_machine", "system\\currentcontrolset\\services\\" + event[1].lower(), "start", "REG_DWORD", event[2])
    return event


def covered(walker, path, event, guard):
    for number, outcome in path.conds:
        info = walker.registry[number]
        if info[0] != "key":
            continue
        if not outcome and any(below(info[1], key) for key in guard):
            return True
        if outcome and event[0] == "create" and below(event[1], info[1]):
            return True
    return False


def changes(walker, paths):
    seen = {}
    for index, path in enumerate(paths):
        for event, guard, conds in path.events:
            seen.setdefault(event, {}).setdefault(guard, set()).add(index)
    found = []
    for event, guards in seen.items():
        weakest = [guard for guard in guards if all(implies(other, guard) for other in guards)]
        variants = {weakest[0]: set().union(*guards.values())} if weakest else guards
        for guard, present in variants.items():
            missing = [path for index, path in enumerate(paths) if index not in present]
            found.append((event, guard, any(not covered(walker, path, event, guard) for path in missing)))
    plain = {effect(event) for event, guard, conditional in found if not guard and not conditional}
    return [(event, guard, conditional) for event, guard, conditional in found if not ((guard or conditional) and effect(event) in plain)]


def tag(name):
    line = "# " + name
    if re.search(r"[%&|<>^\r\n]", line) or len(line) > 248:
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    exe = program(data)
    if exe is None:
        raise ValueError("this file holds no XP-AntiSpy program swisstool knows")
    image = Image(exe)
    walker = Walker(image)
    labels, label_default = image.switch(NAMES)
    cases, default = image.switch(ACTIVATE)
    if len(labels) != len(cases):
        raise ValueError("the XP-AntiSpy settings list and its names do not match")
    bat = ["chcp 65001 >nul"]
    for number, start in enumerate(cases):
        label = image.label(labels[number], label_default)
        name = image.strings.get(label, "").strip() if label is not None else ""
        if not name or start == default or FIREWALL.search(name):
            continue
        state = State({EAX: number, ESI: "this", EBP: "frame"}, [None] * 8, {8: number, -0x1C: "this"})
        paths = walker.walk(state, start)
        if not paths:
            raise ValueError("swisstool could not follow the XP-AntiSpy setting " + name)
        for event, guard, conditional in sorted(changes(walker, paths), key=lambda item: command(item[0], item[1])):
            if event[0] == "set" and event[4] == ("computed",):
                worked = WORKED.get((event[1][0].lower(), event[1][1].lower(), event[2].lower()))
                if worked is None:
                    raise ValueError("the XP-AntiSpy program works out a value swisstool has no answer for: " + event[2])
                bat += [tag(name), command(event[:4] + (worked[0],), guard), worked[1]]
                continue
            wrong = WRONG.get((event[1][0].lower(), event[1][1].lower(), event[2].lower(), event[4])) if event[0] == "set" else None
            bat += [tag(name), command(event, guard)] + ([CHECK] if conditional else []) + ([wrong] if wrong else [])
    return {"xp_antispy.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
