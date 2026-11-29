import io
import re
import zipfile

ID = 21
NAME = "Win10-Initial-Setup-Script"
SOURCE = "Win10-Initial-Setup-Script-master.zip"

MARK = "# Win 10 / Server 2016 / Server 2019 Initial Setup Script - Tweak library"
LIBRARY = "Win10.psm1"
LOADER = "Win10.ps1"
QUIET = (
    "write-output", "write-host", "start-service", "start-sleep", "stop-process", "add-type", "out-null", "export-modulemember",
    "disable-scheduledtask", "enable-scheduledtask", "unregister-scheduledtask", "restart-computer", "set-mppreference",
    "set-smbserverconfiguration", "enable-netadapterbinding", "disable-netadapterbinding", "set-netconnectionprofile",
    "enable-windowsoptionalfeature", "disable-windowsoptionalfeature", "install-windowsfeature", "uninstall-windowsfeature",
    "enable-computerrestore", "disable-computerrestore", "enable-netfirewallrule", "disable-netfirewallrule",
    "set-winuserlanguagelist", "add-printer", "remove-printer",
)
PIPED = ("get-appxpackage", "get-windowsoptionalfeature", "get-windowscapability", "get-content")
NATIVE = ("bcdedit", "reagentc", "fsutil", "powercfg")
REDIRECT = re.compile(r"\d?>&\d|\d?>\S*")
DRIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS", "HKCC": "HKEY_CURRENT_CONFIG"}
MADE_DRIVES = ("HKCR", "HKU")
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
ENVIRONMENT = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\Session Manager\\Environment"
STARTS = {"disabled": 4, "manual": 3, "automatic": 2, "boot": 0, "system": 1}
KINDS = {"dword": "REG_DWORD", "qword": "REG_QWORD", "string": "REG_SZ", "expandstring": "REG_EXPAND_SZ", "multistring": "REG_MULTI_SZ", "binary": "REG_BINARY"}
BUILD = "for /f \"tokens=3\" %%B in ('reg query \"HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\" /v \"CurrentBuild\" 2^>nul ^| findstr \"REG_SZ\"') do "
WORKSTATION = 'reg query "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\ProductOptions" /v "ProductType" 2>nul | findstr /i /e /c:"REG_SZ    WinNT" >nul '
LOOP = "for /f \"delims=\" %%%%%s in ('reg query \"%s\" /k /f \"%s\" 2^>nul ^| findstr /b /i \"HKEY_\"%s') do "
LOOPS = "KLMN"
TOP = 999999
WILD = "\x02"
ENV = "\x03"
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
UNTYPED = GUESS + "the program gives no type here, and PowerShell only writes %s when the value does not exist yet"
FILLED = GUESS + "the program fills in the %s environment variable as it runs, so it was written here for Windows to fill in"
DESKTOP = GUESS + "the program asks Windows for the desktop folder as it runs, so the Desktop folder under USERPROFILE was written for it"
UNSET = GUESS + "the program removes this environment variable through Windows, so the registry value Windows keeps it in was worked out for it"
DRIVE = TAG + "%s uses the %s drive without making it, so on its own PowerShell finds no such drive and writes nothing here"
NOTES = {
    ("HKEY_CURRENT_USER\\Control Panel\\Keyboard", "KeyboardDelay"): TAG + "the program writes KeyboardDelay as a number (REG_DWORD), though Windows keeps it as text (REG_SZ)",
    ("HKEY_USERS\\.DEFAULT\\Control Panel\\Keyboard", "InitialKeyboardIndicators"): TAG + "the program writes InitialKeyboardIndicators as a number (REG_DWORD), though Windows keeps it as text (REG_SZ)",
}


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
                found.append(("var", (match.group(1) or match.group(2)).lower(), space))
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
    raise ValueError("a Win10-Initial-Setup-Script function has a bracket that is never closed")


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
    tokens = [token for token in tokens if token[0] != "nl"]
    if not tokens:
        return Unknown()
    if any(token[0] == "word" and str(token[1]).lower() == "get-itemproperty" for token in tokens):
        return Worked()
    if tokens[0][0] == "var" and isinstance(names.get(tokens[0][1]), Worked):
        return Worked()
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
    if re.fullmatch(r'(?i)\[ System\.Environment \] ::GetFolderPath \( (Desktop) \)', text_of(tokens)):
        return ENV + "USERPROFILE" + ENV + "\\Desktop"
    if kind == "var" and all(token[0] == "word" and token[1].startswith(".") and not token[2] for token in tokens[1:]):
        found = names.get(value, Unknown(value))
        for token in tokens[1:]:
            found = found.get(token[1][1:].lower(), Unknown(token[1])) if isinstance(found, dict) else Unknown(token[1])
        return found
    if value in ("@(", "(", "$(") and closing(raw, 0) == len(raw) - 1:
        inside = raw[1:-1]
        return [evaluate(part, names) for part in split(inside, ",")] if value == "@(" else evaluate(inside, names)
    if value == "[" and [str(token[1]).lower() for token in tokens[:5]] == ["[", "byte", "[", "]", "]"] and tokens[5][1] == "(":
        found = evaluate(tokens[5:], names)
        found = [found] if isinstance(found, int) and not isinstance(found, bool) else found
        return bytes(found) if isinstance(found, list) and all(isinstance(item, int) for item in found) else Unknown("bytes")
    return Unknown(text_of(tokens))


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


def arguments(tokens, order, names):
    found, loose, at = {}, [], 0
    groups = items([token for token in tokens if token[0] != "nl"])
    while at < len(groups):
        group = groups[at]
        word = group[0][1] if len(group) == 1 and group[0][0] == "word" else ""
        if word.startswith("-") and len(word) > 1 and not re.fullmatch(r"-\d+", word):
            key = word[1:].lower()
            if key in ("force", "recurse", "passthru", "verbose", "wait", "nonewwindow", "online", "norestart") or key.endswith(":") or at + 1 == len(groups):
                found.setdefault("flags", set()).add(key.rstrip(":"))
                at += 1 + (1 if key.endswith(":") and at + 1 < len(groups) and groups[at + 1][0][0] == "var" else 0)
                continue
            if key == "exclude":
                listed, at = [], at + 1
                while at < len(groups):
                    listed.append(bare(groups[at], names))
                    if at + 1 < len(groups) and groups[at + 1][0][1] == ",":
                        at += 2
                        continue
                    break
                found[key] = listed
                at += 1
                continue
            found[key] = bare(groups[at + 1], names)
            at += 2
            continue
        loose.append(bare(group, names))
        at += 1
    for key in order:
        if key not in found and loose:
            found[key] = loose.pop(0)
    return found


def registry(path):
    if not isinstance(path, str):
        return None
    match = re.match(r"(?i)^(?:Registry::)?(?:(HKLM|HKCU|HKCR|HKU|HKCC)(?::\\?|\\)|(HKEY_[A-Z_]+)\\)(.+)$", path)
    if not match:
        return None
    hive = (match.group(1) or match.group(2)).upper()
    return DRIVES.get(hive, hive) + "\\" + match.group(3).rstrip("\\")


def drive(path):
    found = re.match(r"(?i)^(HKCR|HKU):", path) if isinstance(path, str) else None
    return found.group(1).upper() if found else None


def wild(path):
    if not isinstance(path, str):
        return path
    return "\\".join(part.replace("*", WILD) if "*" in part else part for part in path.split("\\"))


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
    if LOADER not in found or LIBRARY not in found or MARK not in decoded(found[LIBRARY]).split("\n", 3)[1]:
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16")
    return raw.decode("utf-8-sig")


def kind_of(data):
    if isinstance(data, bool) or data is None or isinstance(data, (Unknown, Worked)):
        return None
    if isinstance(data, bytes):
        return "REG_BINARY"
    if isinstance(data, int):
        return "REG_DWORD"
    if isinstance(data, str):
        return "REG_SZ"
    return None


def typed(kind, data):
    if kind is None:
        return None, data
    found = KINDS.get(str(kind).lower())
    if found in ("REG_DWORD", "REG_QWORD") and isinstance(data, str) and re.fullmatch(r"\d+", data):
        data = int(data)
    if found in ("REG_SZ", "REG_EXPAND_SZ") and isinstance(data, int) and not isinstance(data, bool):
        data = str(data)
    if found is None or (found in ("REG_DWORD", "REG_QWORD") and not isinstance(data, int)) or (found in ("REG_SZ", "REG_EXPAND_SZ") and not isinstance(data, str)) or (found == "REG_BINARY" and not isinstance(data, bytes)):
        raise ValueError("Win10-Initial-Setup-Script gives a type swisstool cannot read: " + str(kind))
    return found, data


def written(data):
    if isinstance(data, bytes):
        return data.hex(), []
    if isinstance(data, int):
        return str(data & 0xFFFFFFFF), []
    if "\\" + '"' in data or data.endswith("\\"):
        raise ValueError("Win10-Initial-Setup-Script writes a value swisstool cannot quote: " + data[:80])
    notes = []
    for name in re.findall(ENV + "([A-Za-z]+)" + ENV, data):
        notes.append(DESKTOP if ENV + name + ENV + "\\Desktop" in data and name == "USERPROFILE" else FILLED % name)
    text = data.replace("%", "%%").replace('"', '\\"')
    return re.sub(ENV + "([A-Za-z]+)" + ENV, r"%\1%", text), notes


def grouped(line):
    return "(%s)" % line if " && " in line or " || " in line else line


def target(name):
    return "/ve" if name.lower() == "(default)" else '/v "%s"' % name


def spans(op, number):
    return {
        "eq": [(number, number)], "ne": [(0, number - 1), (number + 1, TOP)], "ge": [(number, TOP)],
        "gt": [(number + 1, TOP)], "le": [(0, number)], "lt": [(0, number - 1)],
    }[op]


def meet(one, two):
    found = []
    for low, high in one:
        for start, end in two:
            if max(low, start) <= min(high, end):
                found.append((max(low, start), min(high, end)))
    return sorted(found)


def without(one, two):
    rest = [(0, TOP)]
    for low, high in two:
        rest = meet(rest, [(0, low - 1), (high + 1, TOP)])
    return meet(one, rest)


def build_guard(found, numbers):
    if not found:
        raise ValueError("Win10-Initial-Setup-Script has a Windows version branch that can never run")
    low, high = found[0][0], found[-1][1]
    holes = [(end + 1, start - 1) for (begin, end), (start, stop) in zip(found, found[1:])]
    if any(first != last for first, last in holes):
        raise ValueError("Win10-Initial-Setup-Script has a Windows version branch swisstool cannot write as one check")
    tests = []
    if low == high:
        tests.append("EQU %d" % low)
    else:
        if low > 0:
            tests.append("GEQ %d" % low if low in numbers or low - 1 not in numbers else "GTR %d" % (low - 1))
        if high < TOP:
            tests.append("LEQ %d" % high if high in numbers or high + 1 not in numbers else "LSS %d" % (high + 1))
    tests += ["NEQ %d" % first for first, last in holes]
    return BUILD + "".join("if %%%%B %s " % test for test in tests)


def build_test(tokens):
    text = text_of(tokens)
    part = r"\[ System\.Environment \] ::OSVersion\.Version\.Build -(eq|ne|ge|gt|le|lt) (\d+)"
    if not re.fullmatch("(?i)%s( -And %s)*" % (part, part), text):
        return None
    found = [(0, TOP)]
    numbers = set()
    for op, number in re.findall("(?i)" + part, text):
        found = meet(found, spans(op.lower(), int(number)))
        numbers.add(int(number))
    return found, numbers


def product_test(tokens):
    return re.fullmatch(r'(?i)\( Get-CimInstance -Class (Win32_OperatingSystem) \) \.ProductType -eq 1', text_of(tokens)) is not None


class Script:
    def __init__(self, name):
        self.name = name
        self.drives = set()
        self.made = set()
        self.excluded = {}
        self.uninstall = False

    def key(self, path, literal=False):
        marks = []
        hive = drive(path)
        if hive in MADE_DRIVES and hive not in self.drives:
            marks.append(DRIVE % (self.name, hive))
        return registry(path if literal else wild(path)), marks

    def run(self, tokens, names):
        found = []
        for part in statements(tokens):
            found += self.statement(part, names)
        return found

    def statement(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        if head == "do":
            if self.run(tokens[2:closing(tokens, 1)], names):
                raise ValueError("Win10-Initial-Setup-Script changes the registry inside a Do loop in %s" % self.name)
            return []
        if head in ("continue", "break", "return", "param", "exit"):
            return []
        if head == "function":
            raise ValueError("Win10-Initial-Setup-Script defines a function inside %s" % self.name)
        if head == "foreach":
            end = closing(tokens, 1)
            inside = tokens[2:end]
            variable = inside[0][1]
            listed = evaluate(inside[2:], names)
            stop = closing(tokens, end + 1)
            body = tokens[end + 2:stop]
            if not isinstance(listed, list) or not all(isinstance(item, str) for item in listed):
                raise ValueError("Win10-Initial-Setup-Script walks a list swisstool cannot read in %s" % self.name)
            found = []
            for item in listed:
                found += self.run(body, dict(names, **{variable: item}))
            return found
        if head == "if":
            return self.branches(tokens, names)
        if tokens[0][0] == "var" and len(tokens) > 1 and tokens[1][1] == "=":
            names[tokens[0][1]] = evaluate(tokens[2:], names)
            return []
        if tokens[0][0] == "var" and len(split(tokens, "=")) > 1:
            return []
        stages = split(tokens, "|")
        while len(stages) > 1 and [str(token[1]).lower() for token in stages[-1]] == ["out-null"]:
            stages = stages[:-1]
        if len(stages) > 1:
            return self.pipeline(stages, names)
        return self.command(stages[0], names)

    def pipeline(self, stages, names):
        first = str(stages[0][0][1]).lower()
        last = [str(token[1]).lower() for token in stages[-1]]
        if first == "get-childitem" and len(stages) == 2 and last[0] == "foreach-object" and stages[-1][1][1] == "{":
            found = arguments(stages[0][1:], ("path",), names)
            parent = found.get("path")
            body = stages[-1][2:closing(stages[-1], 1)]
            if not isinstance(parent, str) or registry(parent) is None:
                raise ValueError("Win10-Initial-Setup-Script walks keys swisstool cannot place in %s" % self.name)
            walked = wild(parent if "*" in parent.rsplit("\\", 1)[-1] else parent + "\\*")
            lines = self.run(body, dict(names, **{"_": {"pspath": walked}}))
            if lines and ("include" in found or "recurse" in found.get("flags", set())):
                raise ValueError("Win10-Initial-Setup-Script walks keys deeper than swisstool reads in %s" % self.name)
            if found.get("exclude"):
                self.excluded[registry(walked).lower()] = found["exclude"]
            return lines
        if first in PIPED:
            if re.search(r"(?i)ItemProperty|-Service\b|\bHK(LM|CU|CR|U|CC):", text_of([token for stage in stages for token in stage])):
                raise ValueError("Win10-Initial-Setup-Script pipes into a registry command swisstool does not read in %s" % self.name)
            return []
        if first == "(" and any(token[0] == "var" and token[1] == "tmpfile" for token in stages[0]):
            return []
        raise ValueError("Win10-Initial-Setup-Script runs a pipeline swisstool does not read in %s: %s" % (self.name, text_of(stages[0])[:80]))

    def write(self, key, name, kind, data, marks):
        value, notes = written(data)
        line = 'reg add "%s" %s /t %s /d "%s" /f' % (key, target(name), kind, value)
        if key.lower() not in self.made and WILD not in key:
            line = 'reg query "%s" >nul 2>&1 && %s' % (key, line)
        return [(line, marks + notes + ([NOTES[(key, name)]] if (key, name) in NOTES else []))]

    def command(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        text = text_of(tokens)
        if head in QUIET:
            return []
        if head == "start-process":
            self.uninstall = self.uninstall or any(isinstance(token[1], str) and token[1].lower() == "/uninstall" for token in tokens)
            return []
        if head == "new-psdrive":
            name = arguments(tokens[1:], (), names).get("name")
            if isinstance(name, str):
                self.drives.add(name.upper())
            return []
        if head == "secedit":
            if not any(token[0] == "var" and token[1] == "tmpfile" for token in tokens):
                raise ValueError("Win10-Initial-Setup-Script runs secedit in a way swisstool does not read in %s" % self.name)
            return []
        if head in NATIVE:
            if any(token[0] not in ("word", "nl") for token in tokens):
                raise ValueError("Win10-Initial-Setup-Script runs %s in a way swisstool does not read in %s" % (head, self.name))
            return [(" ".join(str(token[1]) for token in tokens if token[0] == "word" and not REDIRECT.fullmatch(str(token[1]))), [])]
        if tokens[0][1] == "[" and re.match(r"(?i)\[ System\.Environment \] ::SetEnvironmentVariable \(", text):
            return self.environment(tokens, names)
        if head == "new-item":
            found = arguments(tokens[1:], ("path",), names)
            path = found.get("path")
            if str(found.get("itemtype", "")).lower() == "directory":
                if not isinstance(path, str) or registry(path) is not None:
                    raise ValueError("Win10-Initial-Setup-Script makes a folder swisstool cannot place in %s" % self.name)
                folder, notes = written(path)
                return [('mkdir "%s"' % folder, notes)]
            key, marks = self.key(path, literal=True)
            if key is None:
                if isinstance(path, str) or isinstance(path, Worked):
                    return []
                raise ValueError("Win10-Initial-Setup-Script makes a key swisstool cannot place in %s" % self.name)
            parts = key.lower().split("\\")
            self.made.update("\\".join(parts[:end]) for end in range(2 if "force" in found.get("flags", set()) else len(parts), len(parts) + 1))
            return [('reg add "%s" /f' % key, marks)]
        if head in ("set-itemproperty", "new-itemproperty"):
            found = arguments(tokens[1:], ("path", "name", "value"), names)
            literal = "literalpath" in found
            path = found.get("literalpath", found.get("path"))
            name, data = found.get("name"), found.get("value")
            if isinstance(path, Worked) or isinstance(data, Worked):
                return []
            key, marks = self.key(path, literal)
            if key is None or not isinstance(name, str):
                raise ValueError("Win10-Initial-Setup-Script writes a value swisstool cannot place in %s: %s" % (self.name, text[:80]))
            given, data = typed(found.get("type") or found.get("propertytype"), data)
            kind = given or kind_of(data)
            if kind is None:
                raise ValueError("Win10-Initial-Setup-Script writes a value swisstool cannot read in %s: %s" % (self.name, text[:80]))
            return self.write(key, name, kind, data, ([] if given else [UNTYPED % kind]) + marks)
        if head == "remove-itemproperty":
            found = arguments(tokens[1:], ("path", "name"), names)
            key, marks = self.key(found.get("literalpath", found.get("path")), "literalpath" in found)
            if key is None or not isinstance(found.get("name"), str):
                raise ValueError("Win10-Initial-Setup-Script deletes a value swisstool cannot place in %s" % self.name)
            return [('reg delete "%s" %s /f' % (key, target(found["name"])), marks)]
        if head == "remove-item":
            found = arguments(tokens[1:], ("path",), names)
            path = found.get("literalpath", found.get("path"))
            key, marks = self.key(path, "literalpath" in found)
            if key is None:
                if isinstance(path, (str, Unknown)):
                    return []
                raise ValueError("Win10-Initial-Setup-Script deletes something swisstool cannot place in %s" % self.name)
            return [] if self.uninstall else [('reg delete "%s" /f' % key, marks)]
        if head in ("stop-service", "set-service"):
            found = arguments(tokens[1:], ("name",), names)
            start = "disabled" if head == "stop-service" else str(found.get("startuptype")).lower()
            if not isinstance(found.get("name"), str) or start not in STARTS:
                raise ValueError("Win10-Initial-Setup-Script changes a service swisstool cannot read in %s" % self.name)
            return [('reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, found["name"], STARTS[start]), [])]
        if re.search(r"(?i)\bHK(LM|CU|CR|U|CC):|HKEY_|Registry::|ItemProperty|-Service\b|\breg(\.exe)?\b|SetEnvironmentVariable", text):
            if head not in ("get-itemproperty", "test-path", "get-service", "get-childitem"):
                raise ValueError("Win10-Initial-Setup-Script runs a PowerShell line swisstool does not read in %s: %s" % (self.name, text[:80]))
        return []

    def environment(self, tokens, names):
        start = [index for index, token in enumerate(tokens) if token[1] == "("][0]
        parts = split(tokens[start + 1:closing(tokens, start)], ",")
        if len(parts) != 3 or not re.fullmatch(r"(?i)\[ System\.EnvironmentVariableTarget \] ::Machine", text_of(parts[2])):
            raise ValueError("Win10-Initial-Setup-Script sets an environment variable swisstool cannot read in %s" % self.name)
        name, data = evaluate(parts[0], names), evaluate(parts[1], names)
        if not isinstance(name, str) or not re.fullmatch(r"\w+", name):
            raise ValueError("Win10-Initial-Setup-Script sets an environment variable swisstool cannot name in %s" % self.name)
        if data is None:
            return [('reg delete "%s" /v "%s" /f' % (ENVIRONMENT, name), [UNSET])]
        if not isinstance(data, str):
            raise ValueError("Win10-Initial-Setup-Script sets an environment variable to a value swisstool cannot read in %s" % self.name)
        value, notes = written(data)
        return [('setx %s "%s" /M' % (name, value), notes)]

    def branches(self, tokens, names):
        found, at = [], 0
        while at < len(tokens):
            word = str(tokens[at][1]).lower()
            if word in ("if", "elseif"):
                end = closing(tokens, at + 1)
                stop = closing(tokens, end + 1)
                found.append((tokens[at + 2:end], self.run(tokens[end + 2:stop], names)))
                at = stop + 1
            elif word == "else":
                stop = closing(tokens, at + 1)
                found.append((None, self.run(tokens[at + 2:stop], names)))
                at = stop + 1
            elif tokens[at][0] == "nl":
                at += 1
            else:
                raise ValueError("Win10-Initial-Setup-Script has an If swisstool cannot read in %s" % self.name)
        if not any(lines for condition, lines in found):
            return []
        conditions = [condition for condition, lines in found if condition is not None]
        tests = [build_test(condition) for condition in conditions]
        if all(tests):
            numbers = set().union(*(test[1] for test in tests))
            out, before = [], []
            for condition, lines in found:
                own = build_test(condition)[0] if condition is not None else [(0, TOP)]
                prefix = build_guard(without(own, before), numbers)
                before = sorted(before + own)
                out += [(prefix + grouped(line), notes) for line, notes in lines]
            return out
        if len(found) <= 2 and product_test(found[0][0]):
            out = [(WORKSTATION + "&& " + grouped(line), notes) for line, notes in found[0][1]]
            if len(found) == 2:
                out += [(WORKSTATION + "|| " + grouped(line), notes) for line, notes in found[1][1]]
            return out
        if len(found) == 1:
            return self.guarded(found[0][0], found[0][1], names)
        raise ValueError("Win10-Initial-Setup-Script changes the registry under a condition swisstool does not read in %s" % self.name)

    def guarded(self, condition, body, names):
        words = [str(token[1]).lower() for token in condition]
        negated = words[:2] in (["!", "("], ["-not", "("])
        inside = condition[2:closing(condition, 1)] if negated else condition
        verb = str(inside[0][1]).lower() if inside else ""
        if verb == "test-path":
            path = arguments(inside[1:], ("path",), names).get("path")
            key, marks = self.key(path)
            if key and negated:
                return [('reg query "%s" >nul 2>&1 || %s' % (key, grouped(line)), notes) for line, notes in body]
            if key:
                plain = 'reg query "%s" >nul 2>&1 && ' % key
                return [(line if line.startswith(plain) else plain + grouped(line), notes) for line, notes in body]
        if verb == "get-service" and not negated:
            service = arguments(inside[1:], ("name",), names).get("name")
            if isinstance(service, str):
                return [('reg query "%s%s" >nul 2>&1 && %s' % (SERVICES, service, grouped(line)), notes) for line, notes in body]
        raise ValueError("Win10-Initial-Setup-Script changes the registry under a condition swisstool does not read in %s: %s" % (self.name, " ".join(words[:10])))


def tidy(lines):
    keys = [(re.findall(r'reg \w+ "([^"]+)"', line) or [None])[-1] for line, notes in lines]
    keys = [key.lower() if key else None for key in keys]
    bare = [re.search(r'reg add "[^"]+" /f\)?$', line) is not None for line, notes in lines]
    out = []
    for at, (line, notes) in enumerate(lines):
        if bare[at] and any(other and (other == keys[at] or other.startswith(keys[at] + "\\")) for spot, other in enumerate(keys) if spot != at and not bare[spot]):
            continue
        out.append((line, notes))
    return out


def expand(line, excluded, depth=0):
    keys = re.findall(r'"([^"]*%s[^"]*)"' % WILD, line)
    if not keys:
        return line
    parts = keys[0].split("\\")
    spot = [index for index, part in enumerate(parts) if WILD in part][0]
    parent, piece = "\\".join(parts[:spot]), parts[spot]
    if not piece.endswith(WILD) or WILD in piece[:-1]:
        raise ValueError("Win10-Initial-Setup-Script names a key pattern swisstool does not know: " + piece.replace(WILD, "*"))
    walked = parent + "\\" + piece
    letter = LOOPS[depth]
    skip = ""
    for pattern in excluded.get(walked.lower(), []):
        if not isinstance(pattern, str) or not pattern.endswith("*") or "*" in pattern[:-1]:
            raise ValueError("Win10-Initial-Setup-Script leaves out keys by a pattern swisstool does not know")
        skip += ' ^| findstr /v /i /l /c:"\\\\%s"' % pattern[:-1]
    body = expand(line.replace(walked, "%%" + letter), excluded, depth + 1)
    return LOOP % (letter, parent, piece[:-1] or "*", skip) + grouped(body)


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Win10-Initial-Setup-Script project")
    out = []
    for part in statements(lex(decoded(found[LIBRARY]).replace("\r\n", "\n"))):
        if str(part[0][1]).lower() != "function":
            continue
        name = str(part[1][1])
        script = Script(name)
        body = part[3:closing(part, 2)]
        lines = tidy(script.run(body, {}))
        out.append((name, [(expand(line, script.excluded), notes) for line, notes in lines]))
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
    return {"win10_initial_setup_script.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
