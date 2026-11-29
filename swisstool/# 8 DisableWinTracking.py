import io
import re
import struct
import zipfile
import zlib

ID = 8
NAME = "DisableWinTracking"
SOURCE = "dwt-3.2.6-cp39-win_x86.zip"

COOKIE = b"MEI\x0c\x0b\x0a\x0b\x0e"
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
SKIPPED = ("ip_block", "host_file", "app_manager")
NOTES = {
    ("services", "Start", 3): "DisableWinTracking writes 3 (start by hand) here when it turns the service off and 4 (disabled) when it reverts, the wrong way round",
    ("onedrive", "DisableFileSyncNGSC", 0): "DisableWinTracking writes 0 here, which leaves OneDrive file sync allowed, and 1 when it reverts, the wrong way round",
    ("onedrive", "System.IsPinnedToNameSpaceTree", 1): "DisableWinTracking writes 1 here, which keeps OneDrive in the File Explorer sidebar, though Uninstall OneDrive says it removes it from Explorer",
}
WRONG_NAMES = {"dmwappushsvc": "the service is named dmwappushservice, so no service called dmwappushsvc exists"}
GREYED = ("defender",)
GREYED_NOTE = "DisableWinTracking greys out Windows Defender collection and leaves it out of -silent, so the program never writes this line"
SIZE_NOTE = "DisableWinTracking reads the size of its Service Method box instead of the choice, so its window always deletes the services and only -silent runs this line"
NAMES = {1: "POP_TOP", 4: "DUP_TOP", 12: "UNARY_NOT", 25: "BINARY_SUBSCR", 83: "RETURN_VALUE", 90: "STORE_NAME", 95: "STORE_ATTR", 100: "LOAD_CONST", 101: "LOAD_NAME",
         102: "BUILD_TUPLE", 103: "BUILD_LIST", 105: "BUILD_MAP", 106: "LOAD_ATTR", 110: "JUMP_FORWARD", 113: "JUMP_ABSOLUTE", 114: "POP_JUMP_IF_FALSE", 115: "POP_JUMP_IF_TRUE",
         116: "LOAD_GLOBAL", 124: "LOAD_FAST", 125: "STORE_FAST", 131: "CALL_FUNCTION", 136: "LOAD_DEREF", 141: "CALL_FUNCTION_KW", 156: "BUILD_CONST_KEY_MAP",
         160: "LOAD_METHOD", 161: "CALL_METHOD"}
ARGS = {"LOAD_NAME": "names", "STORE_NAME": "names", "STORE_ATTR": "names", "LOAD_ATTR": "names", "LOAD_GLOBAL": "names", "LOAD_METHOD": "names",
        "LOAD_FAST": "varnames", "STORE_FAST": "varnames", "LOAD_CONST": "consts"}
CACHE = {}


class Code:
    pass


class Name:
    def __init__(self, text):
        self.text = text


def unmarshal(data):
    refs, pos = [], [0]

    def take(size):
        part = data[pos[0]:pos[0] + size]
        pos[0] += size
        return part

    def number():
        return struct.unpack("<i", take(4))[0]

    def item():
        code = take(1)[0]
        flag, kind = code & 0x80, chr(code & 0x7F)
        slot = len(refs)
        if flag:
            refs.append(None)

        def keep(value):
            if flag:
                refs[slot] = value
            return value

        if kind in "0N":
            return None
        if kind in "FT":
            return kind == "T"
        if kind == ".":
            return Ellipsis
        if kind == "i":
            return keep(number())
        if kind == "l":
            size, value = number(), 0
            for step in range(abs(size)):
                value |= struct.unpack("<H", take(2))[0] << (15 * step)
            return keep(-value if size < 0 else value)
        if kind == "g":
            return keep(struct.unpack("<d", take(8))[0])
        if kind == "s":
            return keep(take(number()))
        if kind in "tu":
            return keep(take(number()).decode("utf-8", "surrogatepass"))
        if kind in "aA":
            return keep(take(number()).decode("latin-1"))
        if kind in "zZ":
            return keep(take(take(1)[0]).decode("latin-1"))
        if kind == "r":
            return refs[number()]
        if kind in "()[<>":
            size = take(1)[0] if kind == ")" else number()
            return keep(tuple(item() for _ in range(size)))
        if kind == "{":
            found = {}
            while data[pos[0]] != ord("0"):
                key = item()
                found[key] = item()
            pos[0] += 1
            return keep(found)
        if kind == "c":
            block = keep(Code())
            for field in ("argcount", "posonly", "kwonly", "nlocals", "stacksize", "flags"):
                setattr(block, field, number())
            for field in ("code", "consts", "names", "varnames", "freevars", "cellvars", "filename", "name"):
                setattr(block, field, item())
            block.firstlineno = number()
            block.lnotab = item()
            return block
        raise ValueError("unknown marshal type %r" % kind)

    return item()


def ops(code):
    extended = 0
    for at in range(0, len(code.code), 2):
        op, arg = code.code[at], code.code[at + 1] | extended
        if op == 144:
            extended = arg << 8
            continue
        extended = 0
        name = NAMES.get(op, "OP%d" % op)
        table = ARGS.get(name)
        yield at, name, getattr(code, table)[arg] if table else arg


def children(code):
    for const in code.consts:
        if isinstance(const, Code):
            yield const
            yield from children(const)


def modules(data):
    if data in CACHE:
        return CACHE[data]
    exe, found = data, None
    try:
        archive = zipfile.ZipFile(io.BytesIO(data))
        exe = next((archive.read(name) for name in archive.namelist() if name.lower().endswith(".exe")), b"")
    except zipfile.BadZipFile:
        pass
    at = exe.rfind(COOKIE)
    if at >= 0:
        try:
            length, toc, size = struct.unpack("!III", exe[at + 8:at + 20])
            start, pos, found = at + 88 - length, at + 88 - length + toc, {}
            while pos < start + toc + size:
                entry, offset, packed, full, flag, kind = struct.unpack("!IIIIBc", exe[pos:pos + 18])
                name = exe[pos + 18:pos + entry].rstrip(b"\0").decode("utf-8", "replace")
                if kind == b"s" and name in ("dwt", "dwt_util"):
                    blob = exe[start + offset:start + offset + packed]
                    found[name] = unmarshal(zlib.decompress(blob) if flag else blob)
                pos += entry
            if len(found) != 2:
                found = None
        except (struct.error, zlib.error, ValueError, IndexError):
            found = None
    CACHE[data] = found
    return found


def detect(data):
    return modules(data) is not None


def function(module, name):
    for code in children(module):
        if code.name == name:
            return code
    raise ValueError("the DisableWinTracking program has no function " + name)


def call(target, args, keywords, writes):
    text = target.text if isinstance(target, Name) else None
    if text == "int":
        return int(args[0])
    if text == "is_64bit":
        return True
    if text == "set_registry":
        writes.extend(args[0].values())
        return None
    if text == "os.path.join":
        return args[0] + args[1]
    if isinstance(target, tuple) and target[1] == "format":
        return target[0].format(**keywords)
    return None


def run(code):
    stack, local, writes = [], {"undo": False}, []
    steps = list(ops(code))
    where = {at: number for number, (at, name, arg) in enumerate(steps)}
    number = 0
    while number < len(steps):
        at, name, arg = steps[number]
        number += 1
        if name == "LOAD_CONST":
            stack.append(arg)
        elif name == "LOAD_FAST":
            stack.append(local.get(arg))
        elif name == "STORE_FAST":
            local[arg] = stack.pop()
        elif name == "LOAD_GLOBAL":
            stack.append(Name(arg))
        elif name in ("LOAD_ATTR", "LOAD_METHOD"):
            base = stack.pop()
            stack.append(Name(base.text + "." + arg) if isinstance(base, Name) else (base, arg))
        elif name == "BINARY_SUBSCR":
            key, base = stack.pop(), stack.pop()
            stack.append("%" + key + "%" if isinstance(base, Name) and base.text == "os.environ" else None)
        elif name == "UNARY_NOT":
            stack.append(not stack.pop())
        elif name == "DUP_TOP":
            stack.append(stack[-1])
        elif name == "POP_TOP":
            stack.pop()
        elif name == "BUILD_LIST":
            items = stack[len(stack) - arg:]
            del stack[len(stack) - arg:]
            stack.append(items)
        elif name == "BUILD_MAP":
            items = stack[len(stack) - 2 * arg:]
            del stack[len(stack) - 2 * arg:]
            stack.append(dict(zip(items[::2], items[1::2])))
        elif name == "BUILD_CONST_KEY_MAP":
            keys = stack.pop()
            items = stack[len(stack) - arg:]
            del stack[len(stack) - arg:]
            stack.append(dict(zip(keys, items)))
        elif name in ("POP_JUMP_IF_FALSE", "POP_JUMP_IF_TRUE"):
            if bool(stack.pop()) == (name == "POP_JUMP_IF_TRUE"):
                number = where[arg]
        elif name == "JUMP_FORWARD":
            number = where[at + 2 + arg]
        elif name in ("CALL_FUNCTION", "CALL_METHOD", "CALL_FUNCTION_KW"):
            names = stack.pop() if name == "CALL_FUNCTION_KW" else ()
            args = stack[len(stack) - arg:] if arg else []
            del stack[len(stack) - arg:]
            keywords = dict(zip(names, args[len(args) - len(names):])) if names else {}
            target = stack.pop()
            stack.append(call(target, args[:len(args) - len(names)], keywords, writes))
        else:
            break
    return local, writes


def labels(panel):
    found, widget, text, choices = {}, None, None, None
    for at, name, arg in ops(panel):
        if name == "LOAD_ATTR" and arg in ("CheckBox", "RadioBox"):
            widget, text, choices = arg, None, None
        elif name == "LOAD_CONST" and widget and text is None and isinstance(arg, str):
            text = arg
        elif name == "LOAD_CONST" and widget and isinstance(arg, tuple) and arg and arg[0] != "label":
            choices = arg
        elif name == "STORE_ATTR" and widget:
            found[arg] = (text, choices)
            widget = None
    return found


def settings(go, names):
    steps = list(ops(go))
    found, current, split = [], None, None
    for number, (at, name, arg) in enumerate(steps):
        following = steps[number + 1:number + 4]
        if name == "LOAD_ATTR" and arg.endswith("_check") and following and following[0][2] == "IsChecked":
            current, split = names[arg][0], None
        elif name == "LOAD_ATTR" and arg.endswith("_rad") and len(following) == 3 and following[2][1] == "POP_JUMP_IF_FALSE":
            split = (names[arg][1], following[0][2], following[2][2])
        elif name == "LOAD_GLOBAL" and arg == "dwt_util" and current:
            choice, unreachable = None, False
            if split:
                choices, method, start = split
                choice = choices[0] if at >= start else choices[1]
                unreachable = at >= start and method != "GetSelection"
            args = []
            for later in steps[number + 2:]:
                if later[1] != "LOAD_CONST":
                    break
                args.append(later[2])
            found.append((current, choice, unreachable, steps[number + 1][2], args))
    return found


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if re.search(r"[\r\n]", line) or len(line) > 248:
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def notes(command, extra):
    found = [TAG + text for key, text in WRONG_NAMES.items() if re.search(r'\\%s"' % re.escape(key), command, re.I)]
    return found + [TAG + text for text in extra]


def extract(data):
    found = modules(data)
    if not found:
        raise ValueError("this file holds no DisableWinTracking program")
    util = found["dwt_util"]
    panel = function(function(found["dwt"], "MainPanel"), "__init__")
    go = function(function(found["dwt"], "MainPanel"), "go")
    bat = ["chcp 65001 >nul"]
    for setting, choice, unreachable, target, args in settings(go, labels(panel)):
        lines = []
        if target in SKIPPED:
            continue
        if target == "delete_service":
            lines.append(('reg delete "%s%s" /f' % (SERVICES, args[0]), []))
        elif target == "disable_service":
            lines.append(('reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, args[0]), []))
        elif target == "clear_diagtrack":
            local, writes = run(function(util, target))
            lines += [(command, []) for command in local["cmds"]]
        else:
            local, writes = run(function(util, target))
            if not writes:
                raise ValueError("DisableWinTracking setting %s writes nothing swisstool knows" % target)
            for hive, key, value, kind, content in writes:
                command = 'reg add "%s\\%s" /v "%s" /t %s /d "%s" /f' % (hive.text.split(".")[-1], key, value, kind.text.split(".")[-1], content)
                lines.append((command, [NOTES[(target, value, content)]] if (target, value, content) in NOTES else []))
        for command, extra in lines:
            bat.append(tag(setting))
            bat.append(command)
            bat += notes(command, extra + ([SIZE_NOTE] if unreachable else []) + ([GREYED_NOTE] if target in GREYED else []))
    return {"disablewintracking.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
