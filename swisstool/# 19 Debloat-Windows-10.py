import io
import re
import zipfile

ID = 19
NAME = "Debloat-Windows-10"
SOURCE = "Debloat-Windows-10-master.zip"

MARK = "# Debloat Windows 10"
README = "README.md"
LIBRARY = "lib/New-FolderForced.psm1"
FOLDERS = ("scripts/", "utils/")
SKIPPED = ("experimental_unfuckery", "boot-advanced-startup")
QUIET = ("takeown-registry", "takeown-file", "takeown-folder", "elevate-privileges")
DRIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS", "HKCC": "HKEY_CURRENT_CONFIG"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
STARTS = {"disabled": 4, "manual": 3, "automatic": 2, "boot": 0, "system": 1}
KINDS = {"dword": "REG_DWORD", "qword": "REG_QWORD", "string": "REG_SZ", "expandstring": "REG_EXPAND_SZ", "multistring": "REG_MULTI_SZ", "binary": "REG_BINARY"}
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
UNTYPED = GUESS + "the script gives no type here, and PowerShell only writes %s when the value does not exist yet"
EMPTY = GUESS + "the script gives no type and no value here, so REG_SZ and an empty value were worked out for it"
DRIVE = TAG + "this script uses the HKCR drive without making it, so on its own PowerShell finds no such drive and writes nothing here"
WIDE = TAG + "regedit reads at most eight hex digits after dword:, and this line gives nine or more (%s)"
NOTES = {
    ("HKEY_CURRENT_USER\\Control Panel\\Desktop", "LowLevelHooksTimeout"): TAG + "dword:00001000 is hexadecimal, so this sets 4096 milliseconds rather than the 1000 this tweak usually sets",
    ("HKEY_CURRENT_USER\\Control Panel\\Desktop", "WaitToKillServiceTimeout"): TAG + "Windows reads WaitToKillServiceTimeout as a string from HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control, not from this key, and dword:00002000 is 8192",
}


class Unknown:
    def __init__(self, what=""):
        self.what = what


class Stored:
    def __init__(self, key, name):
        self.key, self.name = key, name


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
            close = "\n" + char_after(source, at) + "@"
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
                found.append(("var", (match.group(1) or match.group(2)).lower(), space))
                at += match.end()
        else:
            match = re.match(r"[^\s(){}\[\],;|='\"$]+", source[at:])
            found.append(("word", match.group(0), space))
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


def char_after(source, at):
    return source[at + 1]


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
    raise ValueError("a Debloat-Windows-10 script has a bracket that is never closed")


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
            if current and kind == "nl" and next_value(tokens, at) == "{" and (current[-1][1] == ")" or str(current[-1][1]).lower() in ("try", "finally", "else")):
                at += 1
                continue
            if current and current[-1][1] == "}" and next_word(tokens, at) in ("else", "elseif", "catch", "finally"):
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
    def piece(found):
        inner = found.group(1) or found.group(2)
        value = evaluate(lex(inner), names) if found.group(1) else names.get(inner.lower(), Unknown(inner))
        return value if isinstance(value, str) else "\x00"
    out = re.sub(r"\$\(([^)]*)\)|\$([A-Za-z_][\w:]*)", piece, raw.replace("`$", "\x01"))
    out = re.sub(r"`(.)", lambda found: {"n": "\n", "t": "\t", "0": "\x00"}.get(found.group(1), found.group(1)), out).replace("\x01", "$")
    return Unknown(raw) if "\x00" in out else out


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


def evaluate(tokens, names):
    raw = list(tokens)
    while raw and raw[0][0] == "nl":
        raw = raw[1:]
    while raw and raw[-1][0] == "nl":
        raw = raw[:-1]
    tokens = [token for token in tokens if token[0] != "nl"]
    if not tokens:
        return Unknown()
    if len(split(tokens, ",")) > 1:
        return [evaluate(part, names) for part in split(tokens, ",")]
    kind, value, space = tokens[0]
    if len(tokens) == 1:
        if kind == "str":
            return value
        if kind == "xstr":
            return interpolate(value, names)
        if kind == "var":
            return {"true": True, "false": False, "null": None}.get(value, names.get(value, Unknown(value)))
        if kind == "word" and re.fullmatch(r"-?\d+|0x[0-9A-Fa-f]+", value):
            return int(value, 16) if value.lower().startswith("0x") else int(value)
        return Unknown(value)
    if kind == "var" and tokens[1][1] == "[" and not tokens[1][2] and closing(tokens, 1) == len(tokens) - 1:
        found, index = names.get(value, Unknown(value)), evaluate(tokens[2:-1], names)
        return found[index] if isinstance(found, list) and isinstance(index, int) and 0 <= index < len(found) else Unknown(value)
    if value == "(" and len(tokens) > 3 and str(tokens[1][1]).lower() == "get-itemproperty" and closing(tokens, 0) == len(tokens) - 2 and tokens[-1][0] == "word" and tokens[-1][1].startswith(".") and not tokens[-1][2]:
        named, flags = parameters(tokens[2:-2], ("path", "name"), names)
        key = registry(named.get("path"))
        if key and isinstance(named.get("name"), str) and named["name"].lower() == tokens[-1][1][1:].lower():
            return Stored(key, named["name"])
        return Unknown("read")
    if kind == "var" and all(token[0] == "word" and token[1].startswith(".") and not token[2] for token in tokens[1:]):
        found = names.get(value, Unknown(value))
        for token in tokens[1:]:
            found = found.get(token[1][1:].lower(), Unknown(token[1])) if isinstance(found, dict) else Unknown(token[1])
        return found
    if value in ("@(", "(") and closing(raw, 0) == len(raw) - 1:
        inner = raw[1:-1]
        found = [evaluate(part, names) for part in split(inner, ",")] if value == "@(" else evaluate(inner, names)
        return found
    if value == "@{" and closing(raw, 0) == len(raw) - 1:
        found = {}
        for part in statements(raw[1:-1]):
            if len(part) > 2 and part[1][1] == "=":
                found[part[0][1].lower()] = evaluate(part[2:], names)
        return found
    if value == "[" and [token[1].lower() for token in tokens[:5]] == ["[", "byte", "[", "]", "]"] and tokens[5][1] == "(":
        found = evaluate(tokens[5:], names)
        return bytes(found) if isinstance(found, list) and all(isinstance(item, int) for item in found) else Unknown("bytes")
    if kind == "word" and value.lower() == "join-path":
        parts = [evaluate([token], names) for token in tokens[1:] if not (token[0] == "word" and token[1].startswith("-"))]
        if len(parts) == 2 and all(isinstance(part, str) for part in parts):
            return parts[0].rstrip("\\") + "\\" + parts[1].lstrip("\\")
    return Unknown(" ".join(str(token[1]) for token in tokens))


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


def parameters(tokens, order, names):
    named, loose, flags = {}, [], set()
    groups = items([token for token in tokens if token[0] != "nl"])
    at = 0
    while at < len(groups):
        group = groups[at]
        word = group[0][1] if len(group) == 1 and group[0][0] == "word" else ""
        if word.startswith("-") and len(word) > 1 and not re.fullmatch(r"-\d+", word):
            key = word[1:].lower()
            if ":" in key or key in ("force", "recurse", "passthru", "wait", "nonewwindow", "allusers", "online", "norestart") or at + 1 == len(groups):
                flags.add(key.split(":")[0])
                at += 1
                continue
            named[key] = bare(groups[at + 1], names)
            at += 2
            continue
        loose.append(bare(group, names))
        at += 1
    for key in order:
        if key not in named and loose:
            named[key] = loose.pop(0)
    return named, flags


def bare(group, names):
    if len(group) == 1 and group[0][0] == "word" and not re.fullmatch(r"-?\d+", group[0][1]):
        return group[0][1]
    return evaluate(group, names)


def registry(path):
    if not isinstance(path, str):
        return None
    match = re.match(r"(?i)^(?:Registry::)?(HKLM|HKCU|HKCR|HKU|HKCC|HKEY_[A-Z_]+):?\\(.*)$", path)
    if not match:
        return None
    return DRIVES.get(match.group(1).upper(), match.group(1).upper()) + "\\" + match.group(2).rstrip("\\")


class Child:
    def __init__(self, parent):
        self.parent = parent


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
    if LIBRARY not in found or not found.get(README, b"").decode("utf-8", "replace").startswith(MARK):
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16")
    return raw.decode("utf-8-sig")


def join(tokens, names):
    parts = split(tokens, "+")
    if len(parts) < 2:
        return evaluate(tokens, names)
    out = ""
    for part in parts:
        if len(part) == 2 and part[0][0] == "var" and isinstance(names.get(part[0][1]), Child) and str(part[1][1]).lower() == ".pschildname":
            out += "\x01"
            continue
        value = evaluate(part, names)
        if not isinstance(value, str):
            return Unknown("joined")
        out += value
    return out


def value(group, names):
    if len(group) == 1 and group[0][0] == "word" and re.fullmatch(r"-?\d+|0x[0-9A-Fa-f]+", group[0][1]):
        return int(group[0][1], 16) if group[0][1].lower().startswith("0x") else int(group[0][1])
    if group and group[0][1] == "(" and closing(group, 0) == len(group) - 1:
        return join(group[1:-1], names)
    return bare(group, names)


def arguments(tokens, order, names):
    found = {}
    groups = items([token for token in tokens if token[0] != "nl"])
    at = 0
    loose = []
    while at < len(groups):
        group = groups[at]
        word = group[0][1] if len(group) == 1 and group[0][0] == "word" else ""
        if word.startswith("-") and len(word) > 1 and not re.fullmatch(r"-\d+", word):
            key = word[1:].lower()
            if key in ("force", "recurse", "passthru") or at + 1 == len(groups):
                at += 1
                continue
            found[key] = value(groups[at + 1], names)
            at += 2
            continue
        loose.append(value(group, names))
        at += 1
    for key in order:
        if key not in found and loose:
            found[key] = loose.pop(0)
    return found


def kind_of(data):
    if isinstance(data, bool) or data is None or isinstance(data, Unknown):
        return None
    if isinstance(data, bytes):
        return "REG_BINARY"
    if isinstance(data, int):
        return "REG_DWORD"
    if isinstance(data, str):
        return "REG_SZ"
    return None


def written(data):
    if isinstance(data, bytes):
        return data.hex()
    if isinstance(data, int):
        return str(data & 0xFFFFFFFF)
    if '"' in data:
        raise ValueError("Debloat-Windows-10 writes a value swisstool cannot quote: " + data[:80])
    return data.replace("%", "%%")


def typed(kind, data):
    if kind is None:
        return None
    found = KINDS.get(str(kind).lower())
    if found is None or (found == "REG_DWORD" and not isinstance(data, int)) or (found == "REG_SZ" and not isinstance(data, str)):
        raise ValueError("Debloat-Windows-10 gives a type swisstool cannot read: " + str(kind))
    return found


class Script:
    def __init__(self):
        self.drive = False
        self.made = set()

    def key(self, path):
        if isinstance(path, str) and path.upper().startswith("HKCR:") and not self.drive:
            return registry(path), [DRIVE]
        return registry(path), []

    def run(self, tokens, names):
        found = []
        for part in statements(tokens):
            found += self.statement(part, names)
        return found

    def statement(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        if head in ("do", "continue", "break", "return"):
            return []
        if head == "foreach":
            end = closing(tokens, 1)
            inner = tokens[2:end]
            variable = inner[0][1]
            source = inner[2:]
            stop = closing(tokens, end + 1)
            body = tokens[end + 2:stop]
            if source and source[0][1] == "(" and len(source) > 2 and str(source[1][1]).lower() == "get-childitem":
                parent = registry(evaluate(source[2:-1], names))
                if parent is None:
                    return []
                return self.loop(parent, body, dict(names, **{variable: Child(parent)}))
            listed = evaluate(source, names)
            found = []
            for item in listed if isinstance(listed, list) else []:
                found += self.run(body, dict(names, **{variable: item}))
            return found
        if head == "if":
            end = closing(tokens, 1)
            stop = closing(tokens, end + 1)
            return self.guarded(tokens[2:end], self.run(tokens[end + 2:stop], names), names)
        if tokens[0][0] == "var" and len(tokens) > 1 and tokens[1][1] == "=":
            names[tokens[0][1]] = evaluate(tokens[2:], names)
            return []
        stages = split(tokens, "|")
        if len(stages) == 2 and str(stages[0][0][1]).lower() == "get-service" and str(stages[1][0][1]).lower() == "set-service":
            service = arguments(stages[0][1:], ("name",), names).get("name")
            start = arguments(stages[1][1:], (), names).get("startuptype")
            if not isinstance(service, str) or str(start).lower() not in STARTS:
                raise ValueError("Debloat-Windows-10 changes a service swisstool cannot read")
            return [('reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, service, STARTS[str(start).lower()]), [])]
        return self.command(tokens, names)

    def command(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        if head in QUIET:
            return []
        if head == "new-folderforced":
            target = registry(arguments(tokens[1:], ("path",), names).get("path"))
            if target:
                self.made.add(target.lower())
            return []
        if head == "new-psdrive":
            if str(arguments(tokens[1:], (), names).get("name")).upper() == "HKCR":
                self.drive = True
            return []
        if head in ("mkdir", "md", "new-item"):
            path = arguments(tokens[1:], ("path",), names).get("path")
            key, marks = self.key(path)
            if key:
                self.made.add(key.lower())
            return []
        if head in ("set-itemproperty", "sp", "new-itemproperty"):
            found = arguments(tokens[1:], ("path", "name", "value"), names)
            key, marks = self.key(found.get("path"))
            name, data = found.get("name"), found.get("value", "" if head == "new-itemproperty" else None)
            if key is None or not isinstance(name, str):
                raise ValueError("Debloat-Windows-10 writes a value swisstool cannot place: " + " ".join(str(token[1]) for token in tokens[:8]))
            given = typed(found.get("type") or found.get("propertytype"), data)
            kind = given or kind_of(data)
            if kind is None or (head == "new-itemproperty" and given is None and "value" in found):
                raise ValueError("Debloat-Windows-10 writes a value swisstool cannot read: " + " ".join(str(token[1]) for token in tokens[:8]))
            mark = [] if given else [EMPTY] if head == "new-itemproperty" else [UNTYPED % kind]
            line = 'reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, name, kind, written(data))
            if head == "new-itemproperty":
                line = 'reg query "%s" >nul 2>&1 && (reg query "%s" /v "%s" >nul 2>&1 || %s)' % (key, key, name, line)
            elif key.lower() not in self.made and "\x01" not in key:
                line = 'reg query "%s" >nul 2>&1 && %s' % (key, line)
            return [(line, mark + marks)]
        if head == "set-item":
            found = arguments(tokens[1:], ("path", "value"), names)
            key, marks = self.key(found.get("path"))
            data = found.get("value")
            if key is None or kind_of(data) != "REG_SZ":
                raise ValueError("Debloat-Windows-10 sets a default value swisstool cannot read")
            line = 'reg add "%s" /ve /t REG_SZ /d "%s" /f' % (key, written(data))
            if key.lower() not in self.made:
                line = 'reg query "%s" >nul 2>&1 && %s' % (key, line)
            return [(line, [UNTYPED % "REG_SZ"] + marks)]
        if head == "remove-itemproperty":
            found = arguments(tokens[1:], ("path", "name"), names)
            key, marks = self.key(found.get("path"))
            if key is None or not isinstance(found.get("name"), str):
                raise ValueError("Debloat-Windows-10 deletes a value swisstool cannot place")
            return [('reg delete "%s" /v "%s" /f' % (key, found["name"]), marks)]
        if head == "remove-item":
            found = arguments(tokens[1:], ("path",), names)
            key, marks = self.key(found.get("path"))
            return [('reg delete "%s" /f' % key, marks)] if key else []
        if head == "fsutil":
            return [(" ".join(str(token[1]) for token in tokens), [])]
        if head == "reg":
            text = " ".join('"%s"' % token[1] if token[0] in ("str", "xstr") else str(token[1]) for token in tokens)
            if re.search(r"(?i)\breg\s+(load|unload)\b|HKEY_USERS\\Default|\bhku\\Default", text):
                return []
            return [(text, [])]
        if re.search(r"(?i)\bHK(LM|CU|CR|U|CC):|ItemProperty|-Service\b|\breg\b", " ".join(str(token[1]) for token in tokens)):
            if not re.match(r"(?i)^(Write-Output|Write-Host|echo|Get-ItemProperty|Test-Path|Remove-PSDrive)$", str(tokens[0][1])):
                raise ValueError("Debloat-Windows-10 runs a PowerShell line swisstool does not read: " + " ".join(str(token[1]) for token in tokens[:10]))
        return []

    def guarded(self, condition, body, names):
        if not body:
            return []
        words = [str(token[1]).lower() for token in condition]
        if words[:1] == ["test-path"]:
            key, marks = self.key(evaluate(condition[1:], names))
            if key:
                return [('reg query "%s" >nul 2>&1 && %s' % (key, line) if not line.startswith("reg query") else line, notes) for line, notes in body]
        raise ValueError("Debloat-Windows-10 changes the registry under a condition swisstool does not read: " + " ".join(words[:10]))

    def loop(self, parent, body, names):
        skip = []
        for part in statements(body):
            if part and str(part[0][1]).lower() == "if" and len(part) > 3 and part[2][0] == "var" and str(part[3][1]).lower() == ".pschildname" and str(part[4][1]).lower() == "-eq":
                skip.append(evaluate(part[5:closing(part, 1)], names))
        found = []
        for part in statements(body):
            if part and str(part[0][1]).lower() == "if":
                continue
            for line, notes in self.statement(part, names):
                if "\x01" not in line:
                    raise ValueError("Debloat-Windows-10 writes outside the key it walks through")
                command = line.replace(parent + "\\\x01", "%%K")
                search = "reg query \"%s\" /k /f \"*\" 2^>nul ^| findstr /b /i \"HKEY_\"" % parent
                for name in skip:
                    search += " ^| findstr /v /i /l /e /c:\"\\%s\"" % name
                found.append(("for /f \"delims=\" %%%%K in ('%s') do %s" % (search, command), notes))
        return found


def reg_file(text):
    lines, key, joined = [], None, []
    for raw in text.replace("\r\n", "\n").split("\n"):
        if joined and joined[-1].endswith("\\"):
            joined[-1] = joined[-1][:-1] + raw.strip()
        else:
            joined.append(raw.strip())
    for line in joined:
        if not line or line.startswith(";") or line.startswith("Windows Registry Editor"):
            continue
        if line.startswith("[-") and line.endswith("]"):
            lines.append(('reg delete "%s" /f' % line[2:-1], []))
            key = None
        elif line.startswith("[") and line.endswith("]"):
            key = line[1:-1]
            lines.append(('reg add "%s" /f' % key, []))
        elif "=" in line and key:
            name, data = line.split("=", 1)
            name = name.strip().strip('"')
            target = "/ve" if name == "@" else '/v "%s"' % name
            data = data.strip()
            notes = [NOTES[(key, name)]] if (key, name) in NOTES else []
            if data == "-":
                lines.append(('reg delete "%s" %s /f' % (key, target), notes))
            elif re.fullmatch(r"(?i)dword:[0-9a-f]+", data):
                if len(data) > 14:
                    notes = notes + [WIDE % data]
                lines.append(('reg add "%s" %s /t REG_DWORD /d "%d" /f' % (key, target, int(data[6:], 16) & 0xFFFFFFFF), notes))
            elif re.fullmatch(r"(?i)hex:([0-9a-f]{2}(,[0-9a-f]{2})*)?", data):
                lines.append(('reg add "%s" %s /t REG_BINARY /d "%s" /f' % (key, target, data[4:].replace(",", "").lower()), notes))
            elif data.startswith('"') and data.endswith('"') and '\\"' not in data:
                lines.append(('reg add "%s" %s /t REG_SZ /d "%s" /f' % (key, target, written(data[1:-1].replace("\\\\", "\\"))), notes))
            else:
                raise ValueError("Debloat-Windows-10 has a registry value swisstool does not read: " + line[:80])
        else:
            raise ValueError("Debloat-Windows-10 has a registry line swisstool does not read: " + line[:80])
    keys = [re.match(r'reg \w+ "([^"]+)"', line).group(1).lower() for line, notes in lines]
    return [(line, notes) for at, (line, notes) in enumerate(lines) if not (re.fullmatch(r'reg add "[^"]+" /f', line) and any(other == keys[at] or other.startswith(keys[at] + "\\") for spot, other in enumerate(keys) if spot != at))]


def batch(text):
    lines = []
    for raw in text.replace("\r\n", "\n").split("\n"):
        line = raw.strip()
        if re.match(r"(?i)^reg(\.exe)?\s+(add|delete)\s", line):
            lines.append((line, []))
        elif line and not re.match(r"(?i)^(@?echo\s+off|rem\b|taskkill(\.exe)?\s|move\s)", line):
            raise ValueError("Debloat-Windows-10 has a batch line swisstool does not read: " + line[:80])
    return lines


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Debloat-Windows-10 project")
    out = []
    for path in sorted(found):
        if not path.startswith(FOLDERS):
            continue
        stem, dot, extension = path.rsplit("/", 1)[-1].rpartition(".")
        if stem in SKIPPED:
            continue
        text = decoded(found[path]) if extension.lower() in ("ps1", "reg", "bat") else ""
        if extension.lower() == "ps1":
            lines = Script().run(lex(text.replace("\r\n", "\n")), {})
        elif extension.lower() == "reg":
            lines = reg_file(text)
        elif extension.lower() == "bat":
            lines = batch(text)
        else:
            continue
        out.append((stem, lines))
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, lines in settings(data):
        for line, notes in lines:
            bat += [tag(name), line] + notes
    return {"debloat_windows_10.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
