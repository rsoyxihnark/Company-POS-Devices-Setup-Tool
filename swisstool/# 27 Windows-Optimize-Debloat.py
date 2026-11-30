import io
import re
import zipfile

ID = 27
NAME = "Windows-Optimize-Debloat"
SOURCE = "Windows-Optimize-Debloat-main.zip"

MARK = "# Windows-Optimize-Debloat"
SCRIPT = "sos-optimize-windows.ps1"
README = "README.md"
DRIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS", "HKCC": "HKEY_CURRENT_CONFIG"}
MADE_DRIVES = ("HKCR", "HKU")
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
STARTS = {"disabled": 4, "manual": 3, "automatic": 2}
KINDS = {"dword": "REG_DWORD", "qword": "REG_QWORD", "string": "REG_SZ", "expandstring": "REG_EXPAND_SZ", "multistring": "REG_MULTI_SZ", "binary": "REG_BINARY", "none": "REG_NONE"}
POLICY_KINDS = {0: "REG_NONE", 1: "REG_SZ", 2: "REG_EXPAND_SZ", 3: "REG_BINARY", 4: "REG_DWORD", 7: "REG_MULTI_SZ", 11: "REG_QWORD"}
POLICY_HIVES = {"machine": "HKEY_LOCAL_MACHINE", "user": "HKEY_CURRENT_USER"}
FLAGS = {"force", "recurse", "passthru", "verbose", "wait", "nonewwindow", "online", "norestart", "confirm", "whatif", "noprofile", "allusers", "file"}
LOADED = re.compile(r"(?i)\b(HKU|HKEY_USERS)\\+Default(_User)?\b|\bHKLM\\+Temp\b|\breg(\.exe)?\s+(load|unload)\b|\bReg\.exe\b")
WRITES = re.compile("(?i)" + "|".join((
    r"\b(New|Set|Remove|Clear|Rename)-ItemProperty\b",
    r"\b(New|Remove|Set)-Item\b",
    r"\bmkdir\b",
    r"\b(Set|Stop|New|Remove)-Service\b",
    r"\breg(\.exe)?\s+(add|delete|import)\b",
    r"\bsetx\b",
    r"SetEnvironmentVariable",
    r"\.(SetValue|CreateSubKey|DeleteValue|DeleteSubKey)\b",
)))
QUIET = (
    "write-verbose", "write-warning", "write-error", "start-sleep", "start-service", "stop-process", "start-process", "import-module",
    "unblock-file", "copy-item", "install-windowsupdate", "get-wuinstall", "clear-recyclebin", "clear-bccache", "set-windowssearchsetting",
    "add-appxpackage", "remove-appxpackage", "remove-appxprovisionedpackage", "disable-windowsoptionalfeature", "set-location", "takeown-folder",
    "takeown-registry", "wait-job", "receive-job", "get-job", "checkpoint-computer", "out-null", "get-appxpackage", "get-scheduledtask",
)
RAW = ("schtasks", "schtasks.exe", "dism", "takeown", "icacls", "powershell")
NATIVE = ("secedit", "gpupdate", "net")
ENV = "\x03"
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
CONDITION = GUESS + "the program makes this change only when a check it runs on the computer comes out a certain way"
POLICY = GUESS + "the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file"
UNTYPED = GUESS + "the program gives no type here, and PowerShell only writes %s when the value does not exist yet"
FILLED = GUESS + "the program fills in the %s environment variable as it runs, so it was written here for Windows to fill in"
DRIVE = TAG + "the program uses the %s drive in a background job that never makes it, so PowerShell finds no such drive and writes nothing here"
SYNTAX = TAG + "reg.exe does not take PowerShell's -Name and -Force, so it refuses this line and deletes nothing"
NOTES = {
    ("HKEY_LOCAL_MACHINE\\Software\\CurrentControlSet\\Control", "SvcHostSplitThresholdInKB"): TAG + "the key is under Software instead of SYSTEM, so Windows never reads SvcHostSplitThresholdInKB here",
}
DEFAULT = object()


class Unknown:
    def __init__(self, what=""):
        self.what = what


class Worked:
    pass


def lex(source):
    found, at, size = [], 0, len(source)
    space = True
    while at < size:
        char = source[at]
        if char in " \t\r":
            at += 1
            space = True
            continue
        if char == "`" and source[at + 1:at + 2] == "\n":
            at += 2
            space = True
            continue
        if char == "\n":
            found.append(("nl", "\n", True))
            at += 1
            space = True
            continue
        if source.startswith("<#", at):
            at = source.index("#>", at) + 2
            space = True
            continue
        if char == "#":
            end = source.find("\n", at)
            at = size if end < 0 else end
            continue
        if source.startswith("@'\n", at) or source.startswith('@"\n', at):
            close = "\n" + source[at + 1] + "@"
            end = source.index(close, at + 3)
            found.append(("str", source[at + 3:end], space))
            at = end + len(close)
        elif char == "'":
            end = at + 1
            while True:
                end = source.index("'", end)
                if source[end + 1:end + 2] == "'":
                    end += 2
                    continue
                break
            found.append(("str", source[at + 1:end].replace("''", "'"), space))
            at = end + 1
        elif char == '"':
            end = quoted(source, at + 1)
            found.append(("xstr", source[at + 1:end], space))
            at = end + 1
        elif source.startswith("@(", at) or source.startswith("@{", at) or source.startswith("$(", at):
            found.append(("open", source[at:at + 2], space))
            at += 2
        elif char in "(){}[],;|=!":
            found.append(("open" if char in "([{" else "close" if char in ")]}" else "punct", char, space))
            at += 1
        elif char == "$":
            match = re.match(r"\$\{([^}]+)\}|\$([\w:?]+)", source[at:])
            if not match:
                found.append(("word", char, space))
                at += 1
            else:
                name = match.group(1) or match.group(2)
                found.append(("var", "env:" + name[4:] if name.lower().startswith("env:") else name.lower(), space))
                at += match.end()
        else:
            match = re.match(r"(?:`.|[^\s(){}\[\],;|='\"$`])+", source[at:])
            found.append(("word", re.sub(r"`(.)", r"\1", match.group(0)), space))
            at += match.end()
        space = False
    return found


def quoted(source, at):
    while True:
        piece = source[at]
        if piece == "`":
            at += 2
        elif source.startswith("$(", at):
            at = inner(source, at + 2) + 1
        elif piece == '"':
            if source[at + 1:at + 2] != '"':
                return at
            at += 2
        else:
            at += 1


def inner(source, at):
    depth = 1
    while True:
        piece = source[at]
        if piece == "`":
            at += 2
            continue
        if piece == "(":
            depth += 1
        elif piece == ")":
            depth -= 1
            if not depth:
                return at
        elif piece == '"':
            at = quoted(source, at + 1)
        elif piece == "'":
            at = source.index("'", at + 1)
        at += 1


def closing(tokens, at):
    depth = 0
    for spot in range(at, len(tokens)):
        kind, value, space = tokens[spot]
        if kind == "open":
            depth += 1
        elif kind == "close":
            depth -= 1
            if not depth:
                return spot
    raise ValueError("a Windows-Optimize-Debloat script has a bracket that is never closed")


def statements(tokens):
    found, current, at = [], [], 0
    while at < len(tokens):
        kind, value, space = tokens[at]
        if kind == "open":
            end = closing(tokens, at)
            current += tokens[at:end + 1]
            at = end + 1
            continue
        if kind == "nl" or value == ";":
            if current and (current[-1][1] in ("|", ",", "=") or (at + 1 < len(tokens) and tokens[at + 1][1] == "|")):
                at += 1
                continue
            if current and kind == "nl" and next_value(tokens, at) == "{" and (current[-1][1] in (")", "]") or str(current[-1][1]).lower() in ("try", "finally", "else", "catch", "do") or str(current[0][1]).lower() == "function"):
                at += 1
                continue
            if current and kind == "nl" and current[-1][0] == "word" and str(current[-1][1]).lower() in ("if", "elseif", "foreach", "switch", "while", "param") and next_value(tokens, at) == "(":
                at += 1
                continue
            if current and current[-1][1] == "}" and next_word(tokens, at) in ("else", "elseif", "catch", "finally", "until", "while"):
                at += 1
                continue
            if current:
                found.append(current)
            current = []
        else:
            current.append(tokens[at])
        at += 1
    if current:
        found.append(current)
    return found


def next_value(tokens, at):
    for kind, value, space in tokens[at:]:
        if kind != "nl":
            return value
    return None


def next_word(tokens, at):
    for kind, value, space in tokens[at:]:
        if kind != "nl":
            return value.lower() if kind == "word" else None
    return None


def interpolate(raw, names):
    out, at = [], 0
    raw = raw.replace("`$", "\x01")
    while at < len(raw):
        if raw.startswith("$(", at):
            end = inner(raw, at + 2)
            value = evaluate(lex(raw[at + 2:end]), names)
            at = end + 1
        elif raw[at] == "$":
            found = re.match(r"\$([A-Za-z_][\w:]*)", raw[at:])
            if not found:
                out.append("$")
                at += 1
                continue
            name = found.group(1)
            value = ENV + name[4:] + ENV if name.lower().startswith("env:") else names.get(name.lower(), Unknown(name))
            at += found.end()
        else:
            out.append(raw[at])
            at += 1
            continue
        if isinstance(value, Worked):
            return value
        out.append(value if isinstance(value, str) else "\x00")
    text = re.sub(r"`(.)", lambda found: {"n": "\n", "t": "\t", "0": "\x00"}.get(found.group(1), found.group(1)), "".join(out)).replace("\x01", "$")
    return Unknown(raw) if "\x00" in text else text


def split(tokens, mark):
    parts, current, at = [], [], 0
    while at < len(tokens):
        kind, value, space = tokens[at]
        if kind == "open":
            end = closing(tokens, at)
            current += tokens[at:end + 1]
            at = end + 1
            continue
        if value == mark or (mark == "," and kind == "nl"):
            if current:
                parts.append(current)
            current = []
        else:
            current.append(tokens[at])
        at += 1
    if current:
        parts.append(current)
    return parts


def text_of(tokens):
    return " ".join(str(token[1]) for token in tokens if token[0] != "nl")


def evaluate(tokens, names):
    raw = list(tokens)
    while raw and raw[0][0] == "nl":
        raw = raw[1:]
    while raw and raw[-1][0] == "nl":
        raw = raw[:-1]
    if [str(token[1]).lower() for token in raw[:4]] == ["[", "ordered", "]", "@{"]:
        raw = raw[3:]
    if raw and raw[0][1] == "@{" and closing(raw, 0) == len(raw) - 1:
        return table(raw, names)
    tokens = [token for token in tokens if token[0] != "nl"]
    if not tokens:
        return Unknown()
    if any(token[0] == "word" and str(token[1]).lower() == "get-itemproperty" for token in tokens):
        return Worked()
    if tokens[0][0] == "var" and isinstance(names.get(tokens[0][1]), Worked):
        return Worked()
    joins = [spot for spot, token in enumerate(tokens) if token[0] == "word" and str(token[1]).lower() == "-join"]
    if len(joins) == 1 and len(split(tokens, ",")) == 1 and tokens[0][0] == "open" and closing(tokens, 0) == joins[0] - 1:
        found, mark = evaluate(tokens[:joins[0]], names), evaluate(tokens[joins[0] + 1:], names)
        if isinstance(found, list) and all(isinstance(item, str) for item in found) and isinstance(mark, str):
            return mark.join(found)
        return Unknown("join")
    if len(split(tokens, ",")) > 1:
        return [evaluate(part, names) for part in split(tokens, ",")]
    kind, value, space = tokens[0]
    if len(tokens) == 1:
        if kind == "str":
            return value
        if kind == "xstr":
            return interpolate(value, names)
        if kind == "var":
            return variable(value, names)
        if kind == "word" and re.fullmatch(r"-?\d+|0x[0-9A-Fa-f]+", value):
            return int(value, 16) if value.lower().startswith("0x") else int(value)
        return Unknown(value)
    if re.fullmatch(r'(?i)\[ System\.Environment \] ::GetFolderPath \( (Desktop) \)', text_of(tokens)):
        return ENV + "USERPROFILE" + ENV + "\\Desktop"
    if kind == "var":
        return postfix(variable(value, names), tokens[1:], names)
    if value in ("@(", "(", "$(") and closing(raw, 0) == len(raw) - 1:
        inside = raw[1:-1]
        return [evaluate(part, names) for part in split(inside, ",")] if value == "@(" else evaluate(inside, names)
    if value in ("(", "$(") and not tokens[closing(tokens, 0) + 1][2]:
        end = closing(tokens, 0)
        return postfix(evaluate(tokens[1:end], names), tokens[end + 1:], names)
    if kind == "word" and value.lower() == "get-variable":
        name = arguments(tokens[1:], ("name",), names).get("name")
        return {"Value": names.get(name.lower(), Unknown(name))} if isinstance(name, str) else Unknown("variable")
    if value == "[" and [str(token[1]).lower() for token in tokens[:5]] == ["[", "byte", "[", "]", "]"] and tokens[5][1] in ("(", "@("):
        found = evaluate(tokens[5:], names)
        found = [found] if isinstance(found, int) and not isinstance(found, bool) else found
        return bytes(found) if isinstance(found, list) and all(isinstance(item, int) for item in found) else Unknown("bytes")
    return Unknown(text_of(tokens))


def variable(value, names):
    if value.startswith("env:"):
        return ENV + value[4:] + ENV
    return {"true": True, "false": False, "null": None}.get(value, names.get(value, Unknown(value)))


def member(found, name):
    if not isinstance(found, dict):
        return Unknown(name)
    for key, value in found.items():
        if key.lower() == name.lower():
            return value
    return list(found) if name.lower() == "keys" else Unknown(name)


def postfix(found, rest, names):
    at = 0
    while at < len(rest):
        kind, value, space = rest[at]
        if space:
            return Unknown("postfix")
        if kind == "word" and value.startswith(".") and len(value) > 1:
            if at + 1 < len(rest) and rest[at + 1][1] == "(" and not rest[at + 1][2]:
                end = closing(rest, at + 1)
                given = [evaluate(part, names) for part in split(rest[at + 2:end], ",")]
                if value[1:].lower() != "containskey" or not isinstance(found, dict) or len(given) != 1 or not isinstance(given[0], str):
                    return Unknown(value)
                found = any(key.lower() == given[0].lower() for key in found)
                at = end + 1
                continue
            found = member(found, value[1:])
            at += 1
        elif value == "[":
            end = closing(rest, at)
            index = evaluate(rest[at + 1:end], names)
            if isinstance(found, dict) and isinstance(index, str):
                found = member(found, index)
            elif isinstance(found, list) and isinstance(index, int) and not isinstance(index, bool) and -len(found) <= index < len(found):
                found = found[index]
            else:
                return Unknown("index")
            at = end + 1
        else:
            return Unknown("postfix")
    return found


def items(tokens):
    found, at = [], 0
    while at < len(tokens):
        kind, value, space = tokens[at]
        end = at
        if kind == "open":
            end = closing(tokens, at)
        if value == "[":
            while end + 1 < len(tokens) and tokens[end + 1][0] == "open" and not tokens[end + 1][2]:
                end = closing(tokens, end + 1)
        while end + 1 < len(tokens) and not tokens[end + 1][2] and tokens[end + 1][0] in ("word", "var", "str", "xstr", "open"):
            end = closing(tokens, end + 1) if tokens[end + 1][0] == "open" else end + 1
        found.append(tokens[at:end + 1])
        at = end + 1
    return found


def bare(group, names):
    if len(group) == 1 and group[0][0] == "word" and not re.fullmatch(r"-?\d+|0x[0-9A-Fa-f]+", group[0][1]):
        return group[0][1]
    if group and group[0][1] in ("(", "$(") and closing(group, 0) == len(group) - 1:
        return evaluate(group[1:-1], names)
    return evaluate(group, names)


def arguments(tokens, order, names, flags=FLAGS):
    found, loose, at = {}, [], 0
    groups = items([token for token in tokens if token[0] != "nl"])
    while at < len(groups):
        group = groups[at]
        word = group[0][1] if len(group) == 1 and group[0][0] == "word" else ""
        if word.startswith("@") and len(word) > 1:
            splat = names.get(word[1:].lower())
            if not isinstance(splat, dict):
                raise ValueError("Windows-Optimize-Debloat passes parameters swisstool cannot read: " + word)
            found.update({key.lower(): value for key, value in splat.items()})
            at += 1
            continue
        if word.startswith("-") and len(word) > 1 and not re.fullmatch(r"-\d+", word):
            key = word[1:].lower()
            if key.endswith(":"):
                found[key[:-1]] = bare(groups[at + 1], names) if at + 1 < len(groups) else True
                at += 2
                continue
            if key in flags or at + 1 == len(groups) or (len(groups[at + 1]) == 1 and str(groups[at + 1][0][1]).startswith("-") and groups[at + 1][0][0] == "word" and not re.fullmatch(r"-\d+", groups[at + 1][0][1])):
                found[key] = True
                at += 1
                continue
            listed = [str(groups[at + 1][0][1]) if key == "name" and len(groups[at + 1]) == 1 and groups[at + 1][0][0] == "word" else bare(groups[at + 1], names)]
            at += 2
            while at < len(groups) and groups[at][0][1] == ",":
                if len(groups[at]) > 1:
                    listed.append(bare(groups[at][1:], names))
                    at += 1
                elif at + 1 < len(groups):
                    listed.append(bare(groups[at + 1], names))
                    at += 2
                else:
                    break
            found[key] = listed[0] if len(listed) == 1 else listed
            continue
        loose.append(bare(group, names))
        at += 1
    for key in order:
        if key not in found and loose:
            found[key] = loose.pop(0)
    return found


def table(tokens, names):
    found = {}
    for part in statements(tokens[1:closing(tokens, 0)]):
        if len(part) < 3 or part[1][1] != "=":
            return Unknown("table")
        found[str(part[0][1]).strip("'\"")] = evaluate(part[2:], names)
    return found


def registry(path):
    if not isinstance(path, str):
        return None
    match = re.match(r"(?i)^(?:Registry::|Microsoft\.PowerShell\.Core\\Registry::)?(?:(HKLM|HKCU|HKCR|HKU|HKCC)(?::\\?|\\)|(HKEY_[A-Z_]+)\\)(.+)$", path)
    if not match:
        return None
    hive = (match.group(1) or match.group(2)).upper()
    key = DRIVES.get(hive, hive) + "\\" + match.group(3).rstrip("\\")
    if "\x00" in key or ENV in key or "*" in key or "?" in key:
        return Unknown(key)
    return key


def top(tokens):
    found, spot = [], 0
    while spot < len(tokens):
        found.append(spot)
        spot = closing(tokens, spot) + 1 if tokens[spot][0] == "open" else spot + 1
    return found


def joined(group, names):
    parts = [bare([token], names) for token in group]
    parts = [str(part) if isinstance(part, int) and not isinstance(part, bool) else part for part in parts]
    return "".join(parts) if all(isinstance(part, str) for part in parts) else Unknown("joined")


def listed(value):
    return value if isinstance(value, list) else [value]


def typed(kind, data):
    found = KINDS.get(str(kind).lower())
    if found is None:
        raise ValueError("Windows-Optimize-Debloat gives a type swisstool cannot read: " + str(kind))
    if found in ("REG_DWORD", "REG_QWORD") and isinstance(data, str) and re.fullmatch(r"-?\d+|0x[0-9A-Fa-f]+", data):
        data = int(data, 16) if data.lower().startswith("0x") else int(data)
    if found in ("REG_SZ", "REG_EXPAND_SZ") and isinstance(data, int) and not isinstance(data, bool):
        data = str(data)
    if found == "REG_MULTI_SZ" and isinstance(data, str):
        data = [data]
    if found in ("REG_BINARY", "REG_NONE") and isinstance(data, list) and all(isinstance(item, int) and not isinstance(item, bool) for item in data):
        data = bytes(data)
    good = {
        "REG_DWORD": isinstance(data, int) and not isinstance(data, bool),
        "REG_QWORD": isinstance(data, int) and not isinstance(data, bool),
        "REG_SZ": isinstance(data, str),
        "REG_EXPAND_SZ": isinstance(data, str),
        "REG_MULTI_SZ": isinstance(data, list) and all(isinstance(item, str) for item in data),
        "REG_BINARY": isinstance(data, bytes),
        "REG_NONE": isinstance(data, bytes),
    }[found]
    if not good:
        raise ValueError("Windows-Optimize-Debloat writes a %s value swisstool cannot read: %r" % (found, data))
    return found, data


def written(kind, data):
    if isinstance(data, bytes):
        return data.hex(), []
    if isinstance(data, int):
        return str(data & (0xFFFFFFFFFFFFFFFF if kind == "REG_QWORD" else 0xFFFFFFFF)), []
    if isinstance(data, list):
        data = "\\0".join(data)
    if "\\" + '"' in data or data.endswith("\\") or "\n" in data or "\x00" in data:
        raise ValueError("Windows-Optimize-Debloat writes a value swisstool cannot quote: " + data[:80])
    notes = [FILLED % name for name in re.findall(ENV + "([A-Za-z_]+)" + ENV, data)]
    text = data.replace("%", "%%").replace('"', '\\"')
    return re.sub(ENV + "([A-Za-z_]+)" + ENV, r"%\1%", text), notes


def unknown(value):
    return isinstance(value, (Unknown, Worked)) or (isinstance(value, list) and any(unknown(item) for item in value))


def grouped(line):
    return "(%s)" % line if " && " in line or " || " in line else line


def target(name):
    return "/ve" if name == "" or name.lower() == "(default)" else '/v "%s"' % name


def exists(key):
    return ('reg query "%s" >nul 2>&1 && ' % key, 'reg query "%s" >nul 2>&1 || ' % key)


def flipped(state):
    if isinstance(state, bool):
        return not state
    if isinstance(state, tuple):
        return (state[1], state[0])
    return None


class Block:
    def __init__(self, tokens):
        self.tokens = tokens


class Stop(Exception):
    def __init__(self, scope):
        Exception.__init__(self, scope)
        self.scope = scope
        self.lines = []


def parameters(body):
    found = {}
    for part in statements(body):
        if str(part[0][1]).lower() != "param":
            continue
        inside = part[2:closing(part, 1)]
        for piece in split([token for token in inside if token[0] != "nl"], ","):
            variables, spot = [], 0
            while spot < len(piece):
                if piece[spot][0] == "open":
                    spot = closing(piece, spot) + 1
                    continue
                if piece[spot][0] == "var":
                    variables.append(spot)
                spot += 1
            if not variables:
                continue
            spot = variables[0]
            words = [str(token[1]).lower() for token in piece[:spot]]
            text = text_of(piece[:spot])
            chosen = re.search(r'(?i)ParameterSetName = (?:"([^"]*)"|\'([^\']*)\'|(\S+))', text)
            default = evaluate(piece[spot + 2:], {}) if spot + 1 < len(piece) and piece[spot + 1][1] == "=" else None
            found[piece[spot][1]] = ("switch" in words, chosen and (chosen.group(1) or chosen.group(2) or chosen.group(3)), default)
        break
    return found



def files(data):
    if data[:2] != b"PK":
        return None
    try:
        with zipfile.ZipFile(io.BytesIO(data)) as archive:
            names = [name for name in archive.namelist() if not name.endswith("/")]
            roots = {name.split("/", 1)[0] for name in names}
            if len(roots) != 1 or not all("/" in name for name in names):
                return None
            root = roots.pop() + "/"
            found = {name[len(root):]: archive.read(name) for name in names}
    except zipfile.BadZipFile:
        return None
    if SCRIPT not in found or not found.get(README, b"").decode("utf-8", "replace").startswith(MARK):
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16").replace("\r\n", "\n")
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


def policies(raw):
    if raw[:8] != b"PReg\x01\x00\x00\x00":
        raise ValueError("Windows-Optimize-Debloat holds a registry.pol file swisstool cannot read")
    at, found = 8, []

    def text():
        nonlocal at
        end = at
        while raw[end:end + 2] != b"\x00\x00":
            end += 2
        value, at = raw[at:end].decode("utf-16-le"), end + 2
        return value

    def mark(char):
        nonlocal at
        if raw[at:at + 2] != char.encode("utf-16-le"):
            raise ValueError("Windows-Optimize-Debloat holds a registry.pol file swisstool cannot read")
        at += 2

    while at < len(raw):
        mark("[")
        key = text()
        mark(";")
        name = text()
        mark(";")
        kind = int.from_bytes(raw[at:at + 4], "little")
        at += 4
        mark(";")
        size = int.from_bytes(raw[at:at + 4], "little")
        at += 4
        mark(";")
        data = raw[at:at + size]
        at += size
        mark("]")
        found.append((key, name, kind, data))
    return found


def policy_data(kind, data):
    if kind in ("REG_SZ", "REG_EXPAND_SZ"):
        return data.decode("utf-16-le").rstrip("\x00")
    if kind == "REG_MULTI_SZ":
        return [part for part in data.decode("utf-16-le").rstrip("\x00").split("\x00")]
    if kind in ("REG_DWORD", "REG_QWORD"):
        return int.from_bytes(data, "little")
    return bytes(data)


class Script:
    def __init__(self, found):
        self.found = found
        self.name = "the script"
        self.made = set()
        self.drives = set()
        self.prefix = ""
        self.marks = []
        self.label = None
        self.shadow = False
        self.skipped = set()

    def emit(self, op, key, value, line, notes=()):
        if self.prefix and not line.startswith(self.prefix):
            line = self.prefix + grouped(line)
        notes = list(notes)
        return [(op, key, value, line, notes + [mark for mark in self.marks if mark not in notes], self.label)]

    def statement(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        if tokens[0][1] == "[" and closing(tokens, 0) == len(tokens) - 1:
            return []
        if head == "function":
            return []
        if head == "param":
            for name, (switch, chosen, default) in parameters(tokens).items():
                names[name] = default
            return []
        if head in ("return", "exit", "throw"):
            raise Stop("function")
        if head in ("continue", "break"):
            raise Stop(head)
        if head == "switch":
            return self.switch(tokens, names)
        if head == "if":
            return self.branches(tokens, names)
        if head == "foreach":
            return self.foreach(tokens, names)
        if head in ("for", "while", "do"):
            return self.loop(tokens, names)
        if head == "try":
            return self.attempt(tokens, names)
        if tokens[0][0] == "var" and len(tokens) > 1 and tokens[1][1] == "=":
            variable = tokens[0][1].split(":")[-1]
            rest = tokens[2:]
            if rest[0][0] == "word" and (str(rest[0][1]).lower() == "start-job" or WRITES.search(text_of(rest))):
                names[variable] = Unknown(variable)
                return self.statement(rest, names)
            names[variable] = self.value(rest, names)
            return []
        if tokens[0][0] == "var" and len(split(tokens, "=")) > 1:
            if WRITES.search(text_of(tokens)):
                raise ValueError("Windows-Optimize-Debloat changes the registry inside an assignment swisstool does not read: " + text_of(tokens)[:100])
            names[tokens[0][1].split(":")[-1]] = Unknown(tokens[0][1])
            return []
        stages = split(tokens, "|")
        while len(stages) > 1 and [str(token[1]).lower() for token in stages[-1]] == ["out-null"]:
            stages = stages[:-1]
        if len(stages) > 1:
            return self.pipeline(stages, names)
        return self.command(stages[0], names)

    def job(self, tokens, names):
        spot = [index for index, token in enumerate(tokens) if token[0] == "word" and str(token[1]).lower() == "-scriptblock"]
        if not spot or tokens[spot[0] + 1][1] != "{":
            raise ValueError("Windows-Optimize-Debloat starts a job swisstool cannot read: " + text_of(tokens)[:100])
        body = tokens[spot[0] + 2:closing(tokens, spot[0] + 1)]
        saved = (self.drives, self.shadow, self.label)
        self.drives, self.shadow = set(), False
        try:
            lines = self.run(body, {"true": True, "false": False})
        except Stop as stop:
            lines = stop.lines
        shadow = self.shadow
        self.drives, self.shadow, self.label = saved
        return [] if shadow else lines

    def pipeline(self, stages, names):
        first = [str(token[1]).lower() for token in stages[0]]
        last = [str(token[1]).lower() for token in stages[-1]]
        middle = [str(stage[0][1]).lower() for stage in stages[1:-1]]
        text = text_of([token for stage in stages for token in stage])
        if first[0] == "get-service" and last[0] in ("stop-service", "set-service") and all(word == "where-object" for word in middle):
            service = arguments(stages[0][1:], ("name",), names).get("name")
            found = arguments(stages[-1][1:], (), names)
            start = "disabled" if last[0] == "stop-service" else str(found.get("startuptype")).lower()
            return self.service(service, start)
        if first[0] in ("get-appxpackage", "get-appxprovisionedpackage", "get-scheduledtask", "get-wmiobject"):
            return []
        if first[0] in ("get-childitem", "get-item") and all(registry(part) is None for part in listed(arguments(stages[0][1:], ("path",), names).get("path"))):
            return []
        if first[0] in ("secedit", "gpupdate") and last[0] == "out-null":
            return self.command(stages[0], names)
        if WRITES.search(text):
            raise ValueError("Windows-Optimize-Debloat pipes into a command swisstool does not read: " + text[:120])
        return []

    def service(self, service, start):
        if isinstance(service, list):
            return [line for item in service for line in self.service(item, start)]
        if not isinstance(service, str):
            return []
        if not re.fullmatch(r"[\w .$-]+", service) or start not in STARTS:
            raise ValueError("Windows-Optimize-Debloat changes a service swisstool cannot read: %s %s" % (service, start))
        key = SERVICES + service
        return self.emit("add", key, "Start", 'reg add "%s" /v "Start" /t REG_DWORD /d "%d" /f' % (key, STARTS[start]))

    def key(self, path):
        notes = []
        if isinstance(path, str):
            drive = re.match(r"(?i)^(HKCR|HKU):", path)
            if drive and drive.group(1).upper() not in self.drives:
                notes.append(DRIVE % drive.group(1).upper())
            if LOADED.search(path):
                return None, notes
        return registry(path), notes

    def label_from(self, tokens, names):
        groups = [group for group in items([token for token in tokens if token[0] != "nl"]) if not (len(group) == 1 and group[0][0] == "word" and str(group[0][1]).startswith("-"))]
        flags = [index for index, token in enumerate(tokens) if token[0] == "word" and str(token[1]).lower() in ("-foregroundcolor", "-backgroundcolor")]
        if flags:
            groups = [group for group in items([token for token in tokens[:flags[0]] if token[0] != "nl"])]
        if len(groups) != 1:
            return
        found = bare(groups[0], names)
        if isinstance(found, str) and found.strip():
            self.label = found.strip()

    def command(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        text = text_of(tokens)
        if head in ("write-host", "write-output"):
            self.label_from(tokens[1:], names)
            return []
        if head in QUIET:
            if head == "checkpoint-computer":
                self.shadow = True
            return []
        if head == "start-job":
            return self.job(tokens, names)
        if head == "new-psdrive":
            name = arguments(tokens[1:], (), names).get("name")
            if isinstance(name, str):
                self.drives.add(name.upper())
            return []
        if head == "remove-psdrive":
            return []
        if head == "import-gpos":
            return self.gpos(arguments(tokens[1:], ("gposdir",), names).get("gposdir"))
        if head in ("set-itemproperty", "new-itemproperty"):
            return self.write(tokens, names)
        if head == "remove-itemproperty":
            found = arguments(tokens[1:], ("path", "name"), names)
            out = []
            for path in listed(found.get("path")):
                key, notes = self.key(path)
                for name in listed(found.get("name")):
                    if isinstance(key, str) and isinstance(name, str):
                        out += self.emit("delete", key, name, 'reg delete "%s" %s /f' % (key, target(name)), notes)
            return out
        if head in ("new-item", "mkdir", "md"):
            found = arguments(tokens[1:], ("path",), names)
            out = []
            for path in listed(found.get("path")):
                if isinstance(path, str) and isinstance(found.get("name"), str):
                    path = path.rstrip("\\") + "\\" + found["name"]
                key, notes = self.key(path)
                if not isinstance(key, str):
                    continue
                if not self.marks:
                    parts = key.lower().split("\\")
                    self.made.update("\\".join(parts[:end]) for end in range(2 if found.get("force") else len(parts), len(parts) + 1))
                out += self.emit("key", key, "", 'reg add "%s" /f' % key, notes)
            return out
        if head == "remove-item":
            found = arguments(tokens[1:], ("path",), names)
            out = []
            for path in listed(found.get("literalpath", found.get("path"))):
                key, notes = self.key(path)
                if isinstance(key, str):
                    out += self.emit("delete", key, "", 'reg delete "%s" /f' % key, notes)
            return out
        if head in ("set-service", "stop-service"):
            found = arguments(tokens[1:], ("name",), names)
            start = "disabled" if head == "stop-service" else str(found.get("startuptype")).lower()
            return self.service(found.get("name"), start)
        if tokens[0][1] == "[" and re.match(r"(?i)^\[ System\.Environment \] ::SetEnvironmentVariable \(", text):
            return self.environment(tokens, names)
        if head == "reg":
            return self.reg(tokens, names)
        if head in RAW + NATIVE:
            line, notes = self.plain(tokens, names)
            return self.emit("native", head, line, line, notes) if line else []
        if head == "int":
            return []
        if WRITES.search(text):
            raise ValueError("Windows-Optimize-Debloat runs a command swisstool does not read: " + text[:120])
        return []

    def plain(self, tokens, names):
        parts = []
        for group in items([token for token in tokens if token[0] != "nl"]):
            if len(group) == 1 and group[0][0] == "word" and re.fullmatch(r"\d?>&?\d?|2>nul|>|\$null", str(group[0][1]), re.I):
                continue
            part = joined(group, names)
            if not isinstance(part, str):
                return None, []
            parts.append('"%s"' % part if group[0][0] in ("str", "xstr") or " " in part else part)
        line = " ".join(parts)
        notes = [FILLED % name for name in re.findall(ENV + "([A-Za-z_]+)" + ENV, line)]
        line = re.sub(ENV + "([A-Za-z_]+)" + ENV, r"%\1%", line.replace("%", "%%"))
        line = re.sub(r"(?i)\s+(>\s*\$null|2>nul|>\s*nul)(\s+2>&1)?\s*$", "", line)
        return line, notes

    def reg(self, tokens, names):
        line, notes = self.plain(tokens, names)
        if line is None or LOADED.search(line):
            return []
        verb = line.split()[1].lower() if len(line.split()) > 1 else ""
        if verb not in ("add", "delete"):
            raise ValueError("Windows-Optimize-Debloat runs a reg command swisstool does not read: " + line[:100])
        line = "reg %s%s" % (verb, line[len(line.split()[0]) + 1 + len(line.split()[1]):])
        if re.search(r"(?i)\s-(Name|Force)\b", line):
            notes.append(SYNTAX)
        return self.emit("native", "reg", line, line, notes)

    def environment(self, tokens, names):
        start = [index for index, token in enumerate(tokens) if token[1] == "("][0]
        parts = split(tokens[start + 1:closing(tokens, start)], ",")
        if len(parts) != 3 or not re.fullmatch(r"(?i)\[ System\.EnvironmentVariableTarget \] ::Machine", text_of(parts[2])):
            raise ValueError("Windows-Optimize-Debloat sets an environment variable swisstool cannot read")
        name, data = evaluate(parts[0], names), evaluate(parts[1], names)
        if not isinstance(name, str) or not re.fullmatch(r"\w+", name) or not isinstance(data, (str, int)) or isinstance(data, bool):
            raise ValueError("Windows-Optimize-Debloat sets an environment variable swisstool cannot read")
        return self.emit("native", "setx", name, 'setx %s "%s" /M' % (name, str(data).replace("%", "%%")))

    def write(self, tokens, names):
        text = text_of(tokens)
        found = arguments(tokens[1:], ("path", "name", "value"), names)
        out = []
        for path in listed(found.get("literalpath", found.get("path"))):
            key, notes = self.key(path)
            name, data = found.get("name"), found.get("value", "")
            kind = found.get("propertytype", found.get("type"))
            if isinstance(path, str) and LOADED.search(path):
                continue
            if not isinstance(key, str) or not isinstance(name, str) or unknown(data) or data is None:
                if isinstance(key, str):
                    self.skipped.add(key.lower())
                if key is None and isinstance(path, str):
                    raise ValueError("Windows-Optimize-Debloat writes a value swisstool cannot place: " + text[:100])
                continue
            if isinstance(data, bool):
                data = int(data)
            if kind is None:
                given = "REG_DWORD" if isinstance(data, int) else "REG_SZ" if isinstance(data, str) else None
                if given is None:
                    raise ValueError("Windows-Optimize-Debloat writes a value with no type swisstool cannot read: " + text[:100])
                notes.append(UNTYPED % given)
            else:
                given, data = typed(kind, data)
            value, more = written(given, data)
            line = 'reg add "%s" %s /t %s /d "%s" /f' % (key, target(name), given, value)
            if key.lower() not in self.made:
                line = 'reg query "%s" >nul 2>&1 && %s' % (key, line)
            out += self.emit("add", key, name, line, notes + more + ([NOTES[(key, name)]] if (key, name) in NOTES else []))
        return out

    def gpos(self, folder):
        if not isinstance(folder, str):
            raise ValueError("Windows-Optimize-Debloat imports group policies from a folder swisstool cannot place")
        base = folder.replace("\\", "/").lstrip("./").rstrip("/") + "/"
        children = sorted({path[len(base):].split("/", 1)[0] for path in self.found if path.startswith(base)}, key=str.lower)
        saved, out = self.label, []
        for child in children:
            self.label = "Importing %s GPOs..." % child
            for path in sorted(path for path in self.found if path.startswith(base + child + "/") and path.lower().endswith("/registry.pol")):
                hive = POLICY_HIVES.get(path.split("/")[-2].lower())
                if hive is None:
                    raise ValueError("Windows-Optimize-Debloat holds a registry.pol file swisstool cannot place: " + path)
                out += self.policy_lines(hive, policies(self.found[path]))
        self.label = saved
        return out

    def policy_lines(self, hive, entries):
        out = []
        for key, name, kind, data in entries:
            key = hive + "\\" + key.strip("\\")
            if name.lower().startswith("**del."):
                out += self.emit("delete", key, name[6:], 'reg delete "%s" %s /f' % (key, target(name[6:])), [POLICY])
                continue
            if name.lower() == "**delvals.":
                out += self.emit("delete", key, "", 'reg delete "%s" /va /f' % key, [POLICY])
                continue
            if name.startswith("**"):
                raise ValueError("Windows-Optimize-Debloat holds a policy entry swisstool does not read: " + name)
            given = POLICY_KINDS.get(kind)
            if given is None:
                raise ValueError("Windows-Optimize-Debloat holds a policy type swisstool cannot read: %d" % kind)
            value, more = written(given, policy_data(given, data))
            out += self.emit("add", key, name, 'reg add "%s" %s /t %s /d "%s" /f' % (key, target(name), given, value), [POLICY] + more)
        return out

    def run(self, tokens, names):
        found = []
        for part in statements(tokens):
            try:
                found += self.statement(part, names)
            except Stop as stop:
                stop.lines = found + stop.lines
                raise
        return found

    def block(self, tokens, at):
        while at < len(tokens) and tokens[at][0] == "nl":
            at += 1
        if at >= len(tokens) or tokens[at][1] != "{":
            raise ValueError("Windows-Optimize-Debloat has a block swisstool cannot read in %s" % self.name)
        end = closing(tokens, at)
        return tokens[at + 1:end], end + 1

    def branch(self, block, names, guard, mark, out):
        saved = (self.prefix, list(self.marks))
        self.prefix += guard[0] if guard else ""
        if mark and CONDITION not in self.marks:
            self.marks.append(CONDITION)
        entry = (self.prefix, list(self.marks))
        local = dict(names)
        stop = None
        try:
            lines = self.run(block, local)
        except Stop as found:
            stop, lines = found, found.lines
        inner = (self.prefix, list(self.marks))
        self.prefix, self.marks = saved
        plain = not guard and not mark
        for key, value in local.items():
            if key not in names or names[key] is not value:
                names[key] = value if plain else Unknown(key)
        out += lines
        if stop is not None:
            if plain:
                stop.lines = list(out)
                raise stop
            if guard:
                self.prefix += guard[1]
            elif CONDITION not in self.marks:
                self.marks.append(CONDITION)
        elif inner != entry:
            if plain:
                self.prefix, self.marks = inner
            elif CONDITION not in self.marks:
                self.marks.append(CONDITION)
        return stop

    def value(self, tokens, names):
        if tokens and tokens[0][0] == "word" and str(tokens[0][1]).lower() in ("switch", "foreach", "if"):
            return Unknown("block")
        return evaluate(tokens, names)

    def known(self, condition, names):
        tokens = [token for token in condition if token[0] != "nl"]
        if not tokens:
            return None
        words = [str(token[1]).lower() for token in tokens]
        if words[0] in ("-not", "!") and len(tokens) > 1 and tokens[1][1] == "(" and closing(tokens, 1) == len(tokens) - 1:
            return flipped(self.known(tokens[2:-1], names))
        if words[0] in ("-not", "!") and len(tokens) > 1 and len(split(tokens, "-and")) == 1 and len(split(tokens, "-or")) == 1:
            return flipped(self.known(tokens[1:], names))
        if tokens[0][1] in ("(", "$(") and closing(tokens, 0) == len(tokens) - 1:
            return self.known(tokens[1:-1], names)
        for joint in ("-or", "-and"):
            parts = split(tokens, joint)
            if len(parts) > 1:
                states = [self.known(part, names) for part in parts]
                if joint == "-and" and False in states or joint == "-or" and True in states:
                    return joint == "-or"
                if all(isinstance(state, bool) for state in states):
                    return all(states) if joint == "-and" else any(states)
                return None
        stages = split(tokens, "|")
        if len(stages) > 1:
            return self.filtered(stages, names)
        if words[0] == "test-path":
            path = arguments(tokens[1:], ("path",), names).get("literalpath", arguments(tokens[1:], ("path",), names).get("path"))
            key = registry(path)
            return exists(key) if isinstance(key, str) else None
        if words[0] == "get-service":
            service = arguments(tokens[1:], ("name",), names).get("name")
            if isinstance(service, str) and re.fullmatch(r"[\w.$-]+", service):
                return exists(SERVICES + service)
            return None
        for spot in top(tokens):
            word = words[spot]
            if word in ("-eq", "-ne", "-in", "-notin", "-contains", "-notcontains") and tokens[spot][0] == "word":
                one, two = evaluate(tokens[:spot], names), evaluate(tokens[spot + 1:], names)
                if word in ("-contains", "-notcontains"):
                    one, two, word = two, one, "-in" if word == "-contains" else "-notin"
                plain = (str, int, bool)
                if word in ("-eq", "-ne") and isinstance(one, plain) and isinstance(two, plain):
                    same = str(one).lower() == str(two).lower()
                    return same if word == "-eq" else not same
                if word in ("-in", "-notin") and isinstance(one, plain) and isinstance(two, list) and all(isinstance(item, plain) for item in two):
                    inside = str(one).lower() in [str(item).lower() for item in two]
                    return inside if word == "-in" else not inside
                return None
        if len(tokens) == 1 or tokens[0][0] == "var" or tokens[0][1] in ("(", "$("):
            found = evaluate(tokens, names)
            if isinstance(found, bool) or found is None:
                return bool(found)
            if isinstance(found, (str, int, list, dict)):
                return bool(found)
        return None

    def branches(self, tokens, names):
        chain, at = [], 0
        while at < len(tokens):
            word = str(tokens[at][1]).lower()
            if tokens[at][0] == "nl":
                at += 1
            elif word in ("if", "elseif") and at + 1 < len(tokens) and tokens[at + 1][1] == "(":
                end = closing(tokens, at + 1)
                condition = tokens[at + 2:end]
                block, at = self.block(tokens, end + 1)
                chain.append((condition, block))
            elif word == "else":
                block, at = self.block(tokens, at + 1)
                chain.append((None, block))
            else:
                raise ValueError("Windows-Optimize-Debloat has an If swisstool cannot read in %s" % self.name)
        out, before = [], []
        for condition, block in chain:
            state = True if condition is None else self.known(condition, names)
            if state is False:
                before.append(False)
                continue
            open_states = [one for one in before if one is not False]
            if not open_states and state is True:
                guard, mark = None, False
            elif not open_states and isinstance(state, tuple):
                guard, mark = state, False
            elif condition is None and len(open_states) == 1 and isinstance(open_states[0], tuple):
                guard, mark = flipped(open_states[0]), False
            else:
                guard, mark = None, True
            self.branch(block, names, guard, mark, out)
            before.append(state)
            if state is True:
                break
        return out

    def foreach(self, tokens, names):
        end = closing(tokens, 1)
        inside = [token for token in tokens[2:end] if token[0] != "nl"]
        if len(inside) < 3 or inside[0][0] != "var" or str(inside[1][1]).lower() != "in":
            raise ValueError("Windows-Optimize-Debloat has a Foreach swisstool cannot read in %s" % self.name)
        variable = inside[0][1]
        items_found = self.value(inside[2:], names)
        block = self.block(tokens, end + 1)[0]
        return self.walk(block, names, variable, items_found)

    def walk(self, block, names, variable, found):
        out = []
        if found is None or found == []:
            return out
        known = isinstance(found, list) and not unknown(found) or isinstance(found, (str, int)) and not isinstance(found, bool)
        for item in (listed(found) if known else [Unknown("item")]):
            local = dict(names)
            local[variable] = item
            try:
                self.branch(block, local, None, not known, out)
            except Stop as stop:
                if stop.scope == "function":
                    raise
                out = stop.lines
                if stop.scope == "break":
                    break
            for key, value in local.items():
                if key != variable and (key not in names or names[key] is not value):
                    names[key] = value
        return out

    def loop(self, tokens, names):
        at = 1
        out = []
        while at < len(tokens):
            if tokens[at][1] == "{":
                block, at = self.block(tokens, at)
                try:
                    self.branch(block, dict(names), None, True, out)
                except Stop as stop:
                    if stop.scope == "function":
                        raise
                    out = stop.lines
            elif tokens[at][0] == "open":
                at = closing(tokens, at) + 1
            else:
                at += 1
        return out

    def attempt(self, tokens, names):
        out, at, first = [], 1, True
        while at < len(tokens):
            if tokens[at][1] == "{":
                block, at = self.block(tokens, at)
                self.branch(block, names, None, not first, out)
                first = False
            elif tokens[at][0] == "word" and str(tokens[at][1]).lower() == "finally":
                block, at = self.block(tokens, at + 1)
                self.branch(block, names, None, False, out)
            elif tokens[at][0] == "open":
                at = closing(tokens, at) + 1
            else:
                at += 1
        return out

    def case(self, block, names, item, mark, out):
        local = dict(names)
        local["_"] = item
        self.branch(block, local, None, mark, out)
        for key, value in local.items():
            if key != "_" and (key not in names or names[key] is not value):
                names[key] = value

    def switch(self, tokens, names):
        at = 1
        options = []
        while at < len(tokens) and tokens[at][0] == "word" and str(tokens[at][1]).startswith("-"):
            options.append(str(tokens[at][1]).lower())
            at += 1
        if at >= len(tokens) or tokens[at][1] != "(":
            raise ValueError("Windows-Optimize-Debloat has a Switch swisstool cannot read in %s" % self.name)
        end = closing(tokens, at)
        subject = self.value(tokens[at + 1:end], names)
        body = self.block(tokens, end + 1)[0]
        cases, spot = [], 0
        while spot < len(body):
            if body[spot][0] == "nl" or body[spot][1] == ";":
                spot += 1
                continue
            if body[spot][1] == "{":
                label = Unknown("script")
                block, spot = self.block(body, closing(body, spot) + 1)
            else:
                token = body[spot]
                label = DEFAULT if token[0] == "word" and str(token[1]).lower() == "default" else bare([token], names)
                block, spot = self.block(body, spot + 1)
            cases.append((label, block))
        defaults = [block for label, block in cases if label is DEFAULT]
        out = []
        for item in listed(subject):
            known = isinstance(item, (str, int)) and not isinstance(item, bool) and not options
            matched = doubtful = False
            try:
                for label, block in cases:
                    if label is DEFAULT:
                        continue
                    if known and isinstance(label, (str, int)):
                        if str(label).lower() != str(item).lower():
                            continue
                        matched = True
                        self.case(block, names, item, False, out)
                    else:
                        doubtful = True
                        self.case(block, names, item, True, out)
                for block in defaults:
                    if not matched:
                        self.case(block, names, item, doubtful or not known, out)
            except Stop as stop:
                if stop.scope != "break":
                    raise
                out = stop.lines
        return out

    def filtered(self, stages, names):
        found = self.value(stages[0], names)
        if not isinstance(found, list):
            return None
        for stage in stages[1:]:
            word = str(stage[0][1]).lower()
            if word == "where-object" and len(stage) > 1 and stage[1][1] == "{" and closing(stage, 1) == len(stage) - 1:
                kept = []
                for item in found:
                    state = self.known(stage[2:-1], dict(names, **{"_": item}))
                    if not isinstance(state, bool):
                        return None
                    if state:
                        kept.append(item)
                found = kept
            elif word == "select-object" and len(stage) == 1:
                continue
            elif found:
                return None
        return bool(found)


def tidy(lines, skipped):
    touched = {line[1].lower() for line in lines if line[0] in ("add", "delete")}
    out = []
    for line in lines:
        if line[0] == "key" and any(other == line[1].lower() or other.startswith(line[1].lower() + "\\") for other in touched):
            continue
        if line[0] in ("delete", "key") and line[2] == "" and line[1].lower() in skipped:
            continue
        out.append(line)
    return out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Windows-Optimize-Debloat project")
    script = Script(found)
    try:
        lines = script.run(lex(decoded(found[SCRIPT])), {"true": True, "false": False})
    except Stop as stop:
        lines = stop.lines
    out = []
    for op, key, value, line, notes, label in tidy(lines, script.skipped):
        if label is None:
            raise ValueError("Windows-Optimize-Debloat runs a command before it shows any message: " + line[:80])
        out.append((label, line, notes))
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line[:120])
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, notes in settings(data):
        bat += [tag(name), line] + notes
    return {"windows_optimize_debloat.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
