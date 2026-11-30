import io
import re
import zipfile

ID = 25
NAME = "Sophia Script for Windows"
SOURCE = "Sophia-Script-for-Windows-8.1.0.zip"

MARK = 'Default preset file for "Sophia Script for Windows'
EDITIONS = "src/"
MODULE = "Module/Sophia.psm1"
PRIVATE = "Module/Private/"
PRESET = "Sophia.ps1"
START = "Preset configuration starts here"
DRIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS", "HKCC": "HKEY_CURRENT_CONFIG"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
STARTS = {"disabled": 4, "manual": 3, "automatic": 2}
KINDS = {"dword": "REG_DWORD", "qword": "REG_QWORD", "string": "REG_SZ", "expandstring": "REG_EXPAND_SZ", "multistring": "REG_MULTI_SZ", "binary": "REG_BINARY", "none": "REG_NONE"}
SCOPES = {"computer": "HKEY_LOCAL_MACHINE", "user": "HKEY_CURRENT_USER"}
POLICIES = {"dword": "dword", "sz": "string", "exsz": "expandstring"}
FLAGS = {"force", "recurse", "passthru", "verbose", "wait", "nonewwindow", "online", "norestart", "confirm", "whatif", "noprofile", "physical", "all"}
CYRILLIC = re.compile("[\u0400-\u04ff]")
DASHES = re.compile("[\u2013\u2014]")
WRITES = re.compile("(?i)" + "|".join((
    r"\b(New|Set|Remove|Clear|Rename)-ItemProperty\b",
    r"\b(New|Remove|Set)-Item\b",
    r"-Policy\b",
    r"\b(Set|Stop|New|Remove)-Service\b",
    r"\breg(\.exe)?\s+(add|delete|import|load)\b",
    r"\b(setx|auditpol)(\.exe)?\b",
    r"Win32\.Registry",
    r"\.(SetValue|CreateSubKey|DeleteValue|DeleteSubKey)\b",
)))
QUIET = ("write-information", "write-warning", "write-verbose", "write-host", "write-output", "write-error", "start-sleep", "start-service", "restart-service", "out-null")
ENV = "\x03"
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
CONDITION = GUESS + "the program makes this change only when a check it runs on the computer comes out a certain way"
POLICY = GUESS + "the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from it"
FILLED = GUESS + "the program fills in the %s environment variable as it runs, so it was written here for Windows to fill in"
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
    raise ValueError("a Sophia Script for Windows function has a bracket that is never closed")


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
                raise ValueError("Sophia Script for Windows passes parameters swisstool cannot read: " + word)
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
    editions = [path[:-len(MODULE)] for path in found if path.startswith(EDITIONS) and path.endswith("/" + MODULE)]
    if not editions or not all(MARK in decoded(found.get(edition + PRESET, b"")) for edition in editions):
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16").replace("\r\n", "\n")
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


def typed(kind, data):
    found = KINDS.get(str(kind).lower())
    if found is None:
        raise ValueError("Sophia Script for Windows gives a type swisstool cannot read: " + str(kind))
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
        raise ValueError("Sophia Script for Windows writes a %s value swisstool cannot read: %r" % (found, data))
    return found, data


def written(kind, data):
    if isinstance(data, bytes):
        return data.hex(), []
    if isinstance(data, int):
        return str(data & (0xFFFFFFFFFFFFFFFF if kind == "REG_QWORD" else 0xFFFFFFFF)), []
    if isinstance(data, list):
        data = "\\0".join(data)
    if "\\" + '"' in data or data.endswith("\\") or "\n" in data or "\x00" in data:
        raise ValueError("Sophia Script for Windows writes a value swisstool cannot quote: " + data[:80])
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


class Block:
    def __init__(self, tokens):
        self.tokens = tokens


class Stop(Exception):
    def __init__(self, scope):
        Exception.__init__(self, scope)
        self.scope = scope
        self.lines = []


class Edition:
    def __init__(self, folder, sources):
        self.folder = folder
        self.functions = {}
        for source in sources:
            for part in statements(lex(source)):
                if str(part[0][1]).lower() == "function" and len(part) > 3 and part[2][1] == "{":
                    self.functions[str(part[1][1]).lower().split(":")[-1]] = part[3:closing(part, 2)]
        self.params = {name: parameters(body) for name, body in self.functions.items()}
        self.tasks = self.removal = False

    def call(self, name, given, depth=0):
        if depth > 6:
            raise ValueError("Sophia Script for Windows calls functions deeper than swisstool follows: " + name)
        params = self.params[name.lower()]
        local = {}
        for key, (switch, chosen, default) in params.items():
            local[key] = given.get(key, False if switch else default)
        sets = [params[key][1] for key in given if key in params and params[key][1]]
        local["pscmdlet"] = {"ParameterSetName": sets[0] if sets else Unknown("set")}
        local["psboundparameters"] = dict(given)
        script = Script(self, name, depth)
        try:
            lines = script.run(self.functions[name.lower()], local)
        except Stop as stop:
            lines = stop.lines
        return script.finish(lines)


class Script:
    def __init__(self, edition, name, depth):
        self.edition, self.name, self.depth = edition, name, depth
        self.made = set()
        self.prefix = ""
        self.marks = []
        self.policies = []
        self.skipped = set()

    def finish(self, lines):
        lines = [line for line in lines if not (line[0] in ("delete", "key") and line[2] == "" and line[1].lower() in self.skipped)]
        direct = {(key.lower(), value.lower()) for op, key, value, line, notes in lines if op != "native"}
        for op, key, value, line, notes in self.policies:
            if (key.lower(), value.lower()) not in direct:
                lines.append((op, key, value, line, notes))
        return lines

    def emit(self, op, key, value, line, notes=()):
        if self.prefix:
            line = self.prefix + grouped(line)
        notes = list(notes)
        return [(op, key, value, line, notes + [mark for mark in self.marks if mark not in notes])]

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
            raise ValueError("Sophia Script for Windows has a block swisstool cannot read in %s" % self.name)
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

    def statement(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        if tokens[0][1] == "[" and closing(tokens, 0) == len(tokens) - 1:
            return []
        if head in ("param", "function"):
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
            if rest[0][1] == "{" and closing(rest, 0) == len(rest) - 1:
                names[variable] = Block(rest[1:-1])
                return []
            if WRITES.search(text_of(rest)) and rest[0][0] == "word":
                names[variable] = Unknown(variable)
                return self.statement(rest, names)
            if rest[0][0] == "word" and str(rest[0][1]).lower() in self.edition.functions:
                names[variable] = Unknown(variable)
                return self.statement(rest, names)
            names[variable] = self.value(rest, names)
            return []
        if tokens[0][0] == "var" and len(split(tokens, "=")) > 1:
            if WRITES.search(text_of(tokens)):
                raise ValueError("Sophia Script for Windows changes the registry inside an assignment swisstool does not read in %s: %s" % (self.name, text_of(tokens)[:100]))
            names[tokens[0][1].split(":")[-1]] = Unknown(tokens[0][1])
            return []
        stages = split(tokens, "|")
        while len(stages) > 1 and [str(token[1]).lower() for token in stages[-1]] == ["out-null"]:
            stages = stages[:-1]
        if len(stages) > 1:
            return self.pipeline(stages, names)
        return self.command(stages[0], names)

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
                raise ValueError("Sophia Script for Windows has an If swisstool cannot read in %s" % self.name)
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

    def switch(self, tokens, names):
        at = 1
        options = []
        while at < len(tokens) and tokens[at][0] == "word" and str(tokens[at][1]).startswith("-"):
            options.append(str(tokens[at][1]).lower())
            at += 1
        if at >= len(tokens) or tokens[at][1] != "(":
            raise ValueError("Sophia Script for Windows has a Switch swisstool cannot read in %s" % self.name)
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

    def case(self, block, names, item, mark, out):
        local = dict(names)
        local["_"] = item
        start, spare, before = len(out), len(self.policies), (self.edition.tasks, self.edition.removal)
        self.edition.tasks = self.edition.removal = False
        try:
            self.branch(block, local, None, mark, out)
        except Stop as stop:
            if self.edition.tasks or self.edition.removal:
                del stop.lines[start:]
            raise
        finally:
            if self.edition.tasks or self.edition.removal:
                del out[start:]
                del self.policies[spare:]
            self.edition.tasks, self.edition.removal = before
        for key, value in local.items():
            if key != "_" and (key not in names or names[key] is not value):
                names[key] = value

    def foreach(self, tokens, names):
        end = closing(tokens, 1)
        inside = [token for token in tokens[2:end] if token[0] != "nl"]
        if len(inside) < 3 or inside[0][0] != "var" or str(inside[1][1]).lower() != "in":
            raise ValueError("Sophia Script for Windows has a Foreach swisstool cannot read in %s" % self.name)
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

    def pipeline(self, stages, names):
        first = [str(token[1]).lower() for token in stages[0]]
        last = [str(token[1]).lower() for token in stages[-1]]
        text = text_of([token for stage in stages for token in stage])
        middle = [str(stage[0][1]).lower() for stage in stages[1:-1]]
        if first[0] == "get-service" and last[0] in ("stop-service", "set-service", "start-service", "restart-service") and all(word == "where-object" for word in middle):
            service = arguments(stages[0][1:], ("name",), names).get("name")
            if last[0] in ("start-service", "restart-service"):
                return []
            found = arguments(stages[-1][1:], (), names)
            start = "disabled" if last[0] == "stop-service" else str(found.get("startuptype")).lower()
            if not middle:
                return self.service(service, start)
            saved = list(self.marks)
            self.marks += [CONDITION] if CONDITION not in self.marks else []
            try:
                return self.service(service, start)
            finally:
                self.marks = saved
        if last[0] == "foreach-object":
            spot = [index for index, token in enumerate(stages[-1]) if token[1] == "{"]
            if not spot:
                raise ValueError("Sophia Script for Windows runs a ForEach-Object swisstool cannot read in %s" % self.name)
            body = stages[-1][spot[0] + 1:closing(stages[-1], spot[0])]
            source = self.value(stages[0], names) if len(stages) == 2 and stages[0][0][0] in ("var", "open", "str", "xstr") else Unknown("piped")
            return self.walk(body, names, "_", source)
        if first[0] in ("get-item", "get-childitem") and last[0] in ("remove-item", "remove-itemproperty", "set-itemproperty", "new-itemproperty"):
            found = arguments(stages[0][1:], ("path",), names)
            paths = [registry(part) for part in listed(found.get("literalpath", found.get("path")))]
            if all(path is None for path in paths):
                return []
            if first[0] == "get-childitem" or middle or not all(isinstance(path, str) for path in paths):
                return []
            if last[0] == "remove-item" and len(stages) == 2:
                return [line for path in paths for line in self.emit("delete", path, "", 'reg delete "%s" /f' % path)]
        if WRITES.search(text):
            raise ValueError("Sophia Script for Windows pipes into a command swisstool does not read in %s: %s" % (self.name, text[:120]))
        return []

    def service(self, service, start):
        if isinstance(service, list):
            return [line for item in service for line in self.service(item, start)]
        if not isinstance(service, str):
            return []
        if not re.fullmatch(r"[\w.$-]+", service) or start not in STARTS:
            raise ValueError("Sophia Script for Windows changes a service swisstool cannot read in %s: %s %s" % (self.name, service, start))
        key = SERVICES + service
        return self.emit("add", key, "Start", 'reg add "%s" /v "Start" /t REG_DWORD /d "%d" /f' % (key, STARTS[start]))

    def command(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        text = text_of(tokens)
        if head in QUIET:
            return []
        if head in ("register-scheduledtask", "unregister-scheduledtask"):
            self.edition.tasks = True
            return []
        if head == "start-process" and re.search(r"(?i)uninstall", text):
            self.edition.removal = True
            return []
        if head in self.edition.functions and head not in ("add-policy", "remove-policy"):
            return self.nested(head, tokens, names)
        if head in ("new-itemproperty", "set-itemproperty"):
            return self.write(tokens, names)
        if head == "remove-itemproperty":
            found = arguments(tokens[1:], ("path", "name"), names)
            out = []
            for path in listed(found.get("literalpath", found.get("path"))):
                key = registry(path)
                for name in listed(found.get("name")):
                    if isinstance(key, str) and isinstance(name, str):
                        out += self.emit("delete", key, name, 'reg delete "%s" %s /f' % (key, target(name)))
                    elif key is None and isinstance(path, str) or not unknown(path) and not unknown(name):
                        raise ValueError("Sophia Script for Windows deletes a value swisstool cannot place in %s: %s" % (self.name, text[:100]))
            return out
        if head == "new-item":
            found = arguments(tokens[1:], ("path",), names)
            out = []
            for path in listed(found.get("path")):
                key = registry(path)
                if not isinstance(key, str):
                    continue
                if not self.marks:
                    parts = key.lower().split("\\")
                    self.made.update("\\".join(parts[:end]) for end in range(2, len(parts) + 1))
                out += self.emit("key", key, "", 'reg add "%s" /f' % key)
            return out
        if head == "remove-item":
            found = arguments(tokens[1:], ("path",), names)
            out = []
            for path in listed(found.get("literalpath", found.get("path"))):
                key = registry(path)
                if isinstance(key, str):
                    out += self.emit("delete", key, "", 'reg delete "%s" /f' % key)
            return out
        if head in ("add-policy", "remove-policy"):
            return self.policy(head, tokens, names)
        found = re.match(r"(?i)^\[ Microsoft\.Win32\.Registry \] ::(CurrentUser|LocalMachine|ClassesRoot|Users)\.(DeleteSubKey|DeleteSubKeyTree) \(", text)
        if found and tokens[4][1] == "(" and closing(tokens, 4) == len(tokens) - 1:
            subkey = evaluate(split(tokens[5:-1], ",")[0], names)
            hive = {"currentuser": "HKEY_CURRENT_USER", "localmachine": "HKEY_LOCAL_MACHINE", "classesroot": "HKEY_CLASSES_ROOT", "users": "HKEY_USERS"}[found.group(1).lower()]
            key = registry(hive + "\\" + subkey) if isinstance(subkey, str) else None
            return self.emit("delete", key, "", 'reg delete "%s" /f' % key) if isinstance(key, str) else []
        if head in ("set-service", "stop-service"):
            found = arguments(tokens[1:], ("name",), names)
            start = "disabled" if head == "stop-service" else str(found.get("startuptype")).lower()
            return self.service(found.get("name"), start)
        if head == "&" and len(tokens) == 2 and tokens[1][0] == "var" and isinstance(names.get(tokens[1][1]), Block):
            return self.run(names[tokens[1][1]].tokens, names)
        if head == "&" and len(tokens) > 1:
            program = joined(items(tokens[1:])[0], names)
            program = program.replace("\\", "/").rsplit("/", 1)[-1].lower() if isinstance(program, str) else ""
            spot = [index for index, token in enumerate(tokens) if token[1] == "{"]
            if program.startswith("powershell") and spot:
                end = closing(tokens, spot[0])
                body = tokens[spot[0] + 1:end]
                local = dict(names)
                given = listed(arguments(tokens[end + 1:], (), names).get("args", []))
                for part in statements(body)[:1]:
                    if str(part[0][1]).lower() == "param":
                        order = [token[1] for token in part[2:closing(part, 1)] if token[0] == "var"]
                        local.update({name: given[at] if at < len(given) else None for at, name in enumerate(order)})
                return self.run(body, local)
            command = [tokens[spot + 1][1] for spot in range(2, len(tokens) - 1) if str(tokens[spot][1]).lower() == "-command" and tokens[spot + 1][0] in ("str", "xstr")]
            command = command[0] if len(command) == 1 else None
            if program.startswith("powershell") and isinstance(command, str):
                inner = [token for token in lex(command) if token[0] != "nl"]
                if inner[:2] == [("word", "&", True), ("open", "{", True)] and closing(inner, 1) == len(inner) - 1:
                    inner = inner[2:-1]
                return self.run(inner, names)
            if program in ("setx.exe", "auditpol.exe"):
                return self.native(program[:-4], tokens[2:], names)
        if WRITES.search(text):
            raise ValueError("Sophia Script for Windows runs a command swisstool does not read in %s: %s" % (self.name, text[:120]))
        return []

    def native(self, program, tokens, names):
        parts = [joined(group, names) for group in items([token for token in tokens if token[0] != "nl"])]
        if any(not isinstance(part, (str, int)) or " " in str(part) for part in parts):
            raise ValueError("Sophia Script for Windows runs %s in a way swisstool does not read in %s" % (program, self.name))
        parts = [str(part) for part in parts]
        if program == "setx":
            if len(parts) != 3 or parts[0].lower() != "/m" or not re.fullmatch(r"\w+", parts[1]) or '"' in parts[2]:
                raise ValueError("Sophia Script for Windows runs setx in a way swisstool does not read in %s" % self.name)
            return self.emit("native", "setx", parts[1], 'setx %s "%s" /M' % (parts[1], parts[2].replace("%", "%%")))
        line = "auditpol " + " ".join('/subcategory:"%s"' % part.split(":", 1)[1] if part.lower().startswith("/subcategory:") else part for part in parts)
        return self.emit("native", "auditpol", line, line)

    def write(self, tokens, names):
        text = text_of(tokens)
        found = arguments(tokens[1:], ("path", "name", "value"), names)
        out = []
        for path in listed(found.get("literalpath", found.get("path"))):
            key = registry(path)
            name, data = found.get("name"), found.get("value", "")
            kind = found.get("propertytype", found.get("type"))
            if not isinstance(key, str) or not isinstance(name, str) or unknown(data) or data is None:
                if isinstance(key, str):
                    self.skipped.add(key.lower())
                if key is None and isinstance(path, str):
                    raise ValueError("Sophia Script for Windows writes a value swisstool cannot place in %s: %s" % (self.name, text[:100]))
                continue
            if kind is None:
                raise ValueError("Sophia Script for Windows writes a value with no type in %s: %s" % (self.name, text[:100]))
            given, data = typed(kind, data)
            value, notes = written(given, data)
            line = 'reg add "%s" %s /t %s /d "%s" /f' % (key, target(name), given, value)
            if key.lower() not in self.made:
                line = 'reg query "%s" >nul 2>&1 && %s' % (key, line)
            out += self.emit("add", key, name, line, notes)
        return out

    def policy(self, head, tokens, names):
        found = arguments(tokens[1:], (), names)
        hive = SCOPES.get(str(found.get("scope")).lower())
        path, name = found.get("path"), found.get("name")
        if unknown(path) or unknown(name) or unknown(found.get("value")):
            return []
        if hive is None or not isinstance(path, str) or not isinstance(name, str):
            raise ValueError("Sophia Script for Windows sets a policy swisstool cannot read in %s: %s" % (self.name, text_of(tokens)[:100]))
        key = hive + "\\" + path.strip("\\")
        if head == "remove-policy":
            self.policies += self.emit("delete", key, name, 'reg delete "%s" %s /f' % (key, target(name)), [POLICY])
            return []
        given, data = typed(POLICIES.get(str(found.get("type")).lower()), found.get("value"))
        value, notes = written(given, data)
        self.policies += self.emit("add", key, name, 'reg add "%s" %s /t %s /d "%s" /f' % (key, target(name), given, value), [POLICY] + notes)
        return []

    def nested(self, head, tokens, names):
        params = self.edition.params[head]
        flags = {key for key, (switch, chosen, default) in params.items() if switch}
        given = {key: value for key, value in arguments(tokens[1:], (), names, flags).items() if key in params}
        lines = self.edition.call(head, given, self.depth + 1)
        out = []
        for op, key, value, line, notes in lines:
            out += self.emit(op, key, value, line, notes)
        return out


def preset(text, functions):
    lines = text.split("\n")
    starts = [spot for spot, line in enumerate(lines) if START in line]
    if not starts:
        raise ValueError("Sophia Script for Windows has a preset file swisstool cannot read")
    found, pending, block, called = [], None, None, False
    for raw in lines[starts[0] + 1:]:
        line = raw.strip()
        if block is not None:
            if line.startswith("#>"):
                pending, block, called = block or None, None, False
            elif not block and line and not CYRILLIC.search(line):
                block = line
            continue
        if line.startswith("<#"):
            block = ""
            continue
        if not line:
            pending, called = None, False
            continue
        call = line.lstrip("#").strip()
        first = call.split()[0] if call else ""
        if first.lower() in functions and re.fullmatch(r"[\w-]+(\s.*)?", call):
            if pending is None:
                raise ValueError("Sophia Script for Windows calls %s with no setting name above it" % first)
            found.append((pending, first, call[len(first):].strip()))
            called = True
            continue
        if not line.startswith("#"):
            raise ValueError("Sophia Script for Windows runs a preset line swisstool does not read: " + line[:80])
        if CYRILLIC.search(line) or re.match(r"#\s*(end)?region\b", line) or set(line) <= set("# ") or pending is not None and not called:
            continue
        pending, called = call, False
    return found


def tidy(lines):
    touched = {key.lower() for op, key, value, line, notes in lines if op in ("add", "delete")}
    out = []
    for op, key, value, line, notes in lines:
        if op == "key" and any(other == key.lower() or other.startswith(key.lower() + "\\") for other in touched):
            continue
        out.append((op, key, value, line, notes))
    return out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Sophia Script for Windows project")
    folders = sorted(path[:-len(MODULE)] for path in found if path.startswith(EDITIONS) and path.endswith("/" + MODULE))
    out = []
    for folder in folders:
        sources = [decoded(found[folder + MODULE])] + [decoded(found[path]) for path in sorted(found) if path.startswith(folder + PRIVATE) and path.endswith(".ps1")]
        edition = Edition(folder, sources)
        for name, function, given in preset(decoded(found[folder + PRESET]), edition.functions):
            params = edition.params[function.lower()]
            flags = {key for key, (switch, chosen, default) in params.items() if switch}
            bound = arguments(lex(given), (), {}, flags)
            if any(key not in params for key in bound):
                raise ValueError("Sophia Script for Windows passes %s a parameter swisstool cannot find" % function)
            edition.tasks = edition.removal = False
            lines = tidy(edition.call(function, bound))
            if edition.tasks or edition.removal:
                lines = []
            out.append((name, [(line, notes) for op, key, value, line, notes in lines]))
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", DASHES.sub("-", name)).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line[:120])
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, lines in settings(data):
        for line, notes in lines:
            bat += [tag(name), line] + notes
    return {"sophia_script_for_windows.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
