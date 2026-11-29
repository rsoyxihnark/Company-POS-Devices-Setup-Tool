import io
import json
import re
import zipfile

ID = 16
NAME = "WinUtil"
SOURCE = "winutil-26.11.13.zip"

SCRIPT = "winutil.ps1"
MARK = "$sync.configs.tweaks = @'"
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
KINDS = {"dword": "REG_DWORD", "qword": "REG_QWORD", "string": "REG_SZ", "expandstring": "REG_EXPAND_SZ", "multistring": "REG_MULTI_SZ", "binary": "REG_BINARY"}
STARTS = {"disabled": 4, "manual": 3, "automatic": 2, "boot": 0, "system": 1}
DRIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS", "HKCC": "HKEY_CURRENT_CONFIG"}
REMOVE = "<RemoveEntry>"
UPDATES = ("WPFUpdatessecurity", "WPFUpdatesdefault", "WPFUpdatesdisable")
BUTTONS = {"WPFOOSUbutton": ("Invoke-WPFOOSU", {}), "WPFAddUltPerf": ("Invoke-WPFUltimatePerformance", {"enable": True}), "WPFRemoveUltPerf": ("Invoke-WPFUltimatePerformance", {})}
SKIPPED = ("WPFFeatureInstall", "WPFFixesUpdate")
QUIET = re.compile(r"(?i)^(Write-|Show-|Step-|Start-Sleep|Out-|Measure-|Invoke-WinUtilExplorerUpdate$|Invoke-WinutilThemeChange$|Invoke-WPFSystemRepair$)")
HINT = re.compile(r"(?i)\bHK(LM|CU|CR|U|CC):|HKEY_|Registry::|ItemProperty|-Service\b|SetEnvironmentVariable")
CACHE = {}


class Unknown:
    def __init__(self, what=""):
        self.what = what


class Stored:
    def __init__(self, key, name):
        self.key, self.name = key, name


def text(data):
    if data[:2] == b"PK":
        try:
            with zipfile.ZipFile(io.BytesIO(data)) as archive:
                names = [name for name in archive.namelist() if name.rsplit("/", 1)[-1] == SCRIPT]
                if len(names) != 1:
                    return None
                data = archive.read(names[0])
        except zipfile.BadZipFile:
            return None
    try:
        found = data.decode("utf-8-sig")
    except UnicodeDecodeError:
        return None
    found = found.replace("\r\n", "\n")
    return found if MARK in found and "function Invoke-WinUtilTweaks" in found else None


def detect(data):
    return text(data) is not None


def herestring(source, name):
    head = "$sync.configs.%s = @'\n" % name
    start = source.find(head)
    if start < 0:
        raise ValueError("the WinUtil script has no %s list" % name)
    start += len(head)
    return json.loads(source[start:source.index("\n'@", start)], strict=False)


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
    raise ValueError("the WinUtil script has a bracket that is never closed")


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


def functions(source):
    tokens = lex(source)
    found, at = {}, 0
    while at < len(tokens):
        kind, value, space = tokens[at]
        if kind == "word" and value.lower() == "function" and at + 2 < len(tokens) and tokens[at + 2][1] in ("{", "("):
            brace, head = at + 2, []
            if tokens[brace][1] == "(":
                brace = closing(tokens, at + 2) + 1
                head = [("word", "param", True)] + tokens[at + 2:brace] + [("nl", "\n", True)]
            end = closing(tokens, brace)
            found[tokens[at + 1][1].lower()] = head + tokens[brace + 1:end]
            at = end + 1
            continue
        if kind == "open":
            at = closing(tokens, at) + 1
            continue
        at += 1
    return found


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
        if kind == "word" and re.fullmatch(r"-?\d+", value):
            return int(value)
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


def written(value, kind):
    if kind is None:
        raise ValueError("WinUtil gives no type for a registry value, and swisstool never picks one: %r" % (value,))
    if isinstance(value, bytes):
        return value.hex(), kind or "REG_BINARY"
    if isinstance(value, bool) or value is None or isinstance(value, Unknown):
        return None, kind
    if isinstance(value, int):
        return str(value), kind or "REG_DWORD"
    if isinstance(value, str) and '"' not in value and "\n" not in value:
        return value.replace("%", "%%"), kind or "REG_SZ"
    return None, kind


def add(key, name, value, kind):
    data, kind = written(value, kind)
    if data is None:
        return None
    part = "/ve" if name == "" else '/v "%s"' % name
    return 'reg add "%s" %s /t %s /d "%s" /f' % (key, part, kind, data)


def service(name, start):
    if start.lower() not in STARTS:
        raise ValueError("WinUtil sets a service start type swisstool cannot write as one Start value: " + start)
    return 'reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, name, STARTS[start.lower()])


def condition(tokens, names, body):
    tokens = [token for token in tokens if token[0] != "nl"]
    words = [str(token[1]).lower() for token in tokens]
    parts, current, at, joins = [], [], 0, set()
    while at < len(tokens):
        if tokens[at][0] == "open":
            end = closing(tokens, at)
            current += tokens[at:end + 1]
            at = end + 1
            continue
        if words[at] in ("-and", "-or"):
            joins.add(words[at])
            parts.append(current)
            current = []
        else:
            current.append(tokens[at])
        at += 1
    parts.append(current)
    if joins:
        words = sorted(joins)
        found = [condition(part, names, body) for part in parts]
        if "-and" in words and any(item == "skip" for item in found):
            return "skip"
        if all(item in ("run",) for item in found):
            return "run"
        prefixes = [item for item in found if item not in ("run", "skip")]
        return prefixes[0] if len(prefixes) == 1 and "-or" not in words else "run"
    if words[:1] in (["-not"], ["!"]):
        inner = tokens[1:]
        if inner and inner[0][1] == "(" and closing(inner, 0) == len(inner) - 1:
            inner = inner[1:-1]
        found = condition(inner, names, body)
        if found == "skip":
            return "run"
        if found == "run":
            return "run" if inner and inner[0][0] != "var" else "skip"
        return found.replace(" && ", " || ")
    if words[:1] == ["("] and closing(tokens, 0) == len(tokens) - 1:
        return condition(tokens[1:-1], names, body)
    if words[:1] == ["test-path"]:
        named, flags = parameters(tokens[1:], ("path",), names)
        key = registry(named.get("path")) or registry(named.get("literalpath"))
        return 'reg query "%s" >nul 2>&1 && ' % key if key else "run"
    if words[:1] == ["get-service"]:
        named, flags = parameters(tokens[1:], ("name",), names)
        return 'reg query "%s%s" >nul 2>&1 && ' % (SERVICES, named["name"]) if isinstance(named.get("name"), str) else "run"
    compare = [index for index, word in enumerate(words) if word in ("-eq", "-ne")]
    if len(compare) == 1:
        at = compare[0]
        target, wanted = evaluate(tokens[:at], names), evaluate(tokens[at + 1:], names)
        if isinstance(target, Stored) and isinstance(wanted, (str, int)) and not isinstance(wanted, bool):
            if words[at] == "-ne" and body and all(re.search(r'(?i)/v "%s" .*/d "%s" ' % (re.escape(target.name), re.escape(str(wanted))), line) for line in body if line):
                return "run"
            kind = "REG_DWORD" if isinstance(wanted, int) else "REG_SZ"
            shown = "0x%x" % wanted if isinstance(wanted, int) else wanted
            test = 'reg query "%s" /v "%s" 2>nul | findstr /i /e /c:"%s    %s" >nul' % (target.key, target.name, kind, shown)
            return test + (" && " if words[at] == "-eq" else " || ")
        return "run"
    if len(tokens) == 1 and tokens[0][0] == "var":
        value = evaluate(tokens, names)
        if isinstance(value, bool):
            return "run" if value else "skip"
        return "run"
    return "run"


def run(tokens, names, source):
    found = []
    for part in statements(tokens):
        found += statement(part, names, source)
    return found


def statement(tokens, names, source):
    words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
    head = words[0]
    if head in ("if", "elseif"):
        end = closing(tokens, 1)
        start = end + 1
        stop = closing(tokens, start)
        body = run(tokens[start + 1:stop], names, source)
        test = condition(tokens[2:end], names, body)
        rest = tokens[stop + 1:]
        while rest and rest[0][0] == "nl":
            rest = rest[1:]
        other = []
        if rest and str(rest[0][1]).lower() == "else":
            other = run(rest[2:closing(rest, 1)], names, source)
        elif rest and str(rest[0][1]).lower() == "elseif":
            other = statement(rest, names, source)
        if other and test != "skip":
            raise ValueError("WinUtil has an else branch that changes the registry: " + " ".join(str(token[1]) for token in tokens[:12]))
        if test == "skip":
            return other
        if test == "run":
            return body
        return [test + line for line in body]
    if head == "foreach":
        end = closing(tokens, 1)
        inner = tokens[2:end]
        name, source_items = inner[0][1], evaluate(inner[2:], names)
        stop = closing(tokens, end + 1)
        if not isinstance(source_items, list):
            source_items = [source_items]
        found = []
        for item in source_items:
            found += run(tokens[end + 2:stop], dict(names, **{name: item}), source)
        return found
    if head in ("try", "finally"):
        found, at = [], 1
        while at < len(tokens):
            if tokens[at][1] == "{":
                stop = closing(tokens, at)
                if words[at - 1] in ("try", "finally"):
                    found += run(tokens[at + 1:stop], names, source)
                at = stop + 1
            else:
                at += 1
        return found
    if head == "for":
        end = closing(tokens, 1)
        parts = split(tokens[2:end], ";")
        stop = closing(tokens, end + 1)
        found = []
        if len(parts) == 3 and len(parts[0]) == 3 and parts[0][0][0] == "var" and parts[0][2][1] == "0" and len(parts[1]) == 4 and str(parts[1][1][1]).lower() == "-lt" and str(parts[1][3][1]).lower() == ".count":
            listed = names.get(parts[1][2][1])
            for index in range(len(listed) if isinstance(listed, list) else 0):
                found += run(tokens[end + 2:stop], dict(names, **{parts[0][0][1]: index}), source)
            if isinstance(listed, list):
                return found
        if run(tokens[end + 2:stop], dict(names), source):
            raise ValueError("WinUtil changes the registry in a loop swisstool does not read")
        return []
    if head in ("while", "switch", "do"):
        return []
    if head in ("param",):
        for part in split(tokens[2:closing(tokens, 1)], ","):
            default = [index for index, token in enumerate(part) if token[1] == "="]
            variables = [token[1] for token in part if token[0] == "var"]
            if variables:
                names.setdefault(variables[0], evaluate(part[default[0] + 1:], names) if default else False)
        return []
    if head in ("return", "throw", "break", "continue", "exit", "function"):
        return []
    if tokens[0][0] == "var" and len(tokens) > 1 and tokens[1][1] == "=":
        names[tokens[0][1]] = evaluate(tokens[2:], names)
        return []
    if tokens[0][1] == "[" and len(tokens) > 3 and str(tokens[3][1]).lower() == "::setenvironmentvariable":
        args = evaluate(tokens[4:], names)
        if isinstance(args, list) and len(args) == 3 and isinstance(args[0], str) and isinstance(args[1], str) and str(args[2]).lower() in ("machine", "user"):
            return ['setx %s "%s"%s' % (args[0], args[1].replace("%", "%%"), " /M" if str(args[2]).lower() == "machine" else "")]
        return []
    stages = split(tokens, "|")
    found = []
    for at, stage in enumerate(stages):
        found += command(stage, names, source, stages[at - 1] if at else None)
    return found


def command(tokens, names, source, before):
    words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
    head = words[0]
    if QUIET.match(head) or head in ("start-service", "restart-service", "get-service", "get-itemproperty", "test-path"):
        return []
    if head in ("set-itemproperty", "new-itemproperty"):
        named, flags = parameters(tokens[1:], ("path", "name", "value"), names)
        key = registry(named.get("path"))
        kind = named.get("type") or named.get("propertytype")
        kind = KINDS[kind.lower()] if isinstance(kind, str) else None
        if key is None:
            raise ValueError("WinUtil writes a registry value swisstool cannot place: " + " ".join(str(token[1]) for token in tokens[:8]))
        line = add(key, named["name"], named.get("value"), kind)
        if line and head == "new-itemproperty" and "force" not in flags:
            return ['reg query "%s" /v "%s" >nul 2>&1 || %s' % (key, named["name"], line)]
        return [line] if line else []
    if head == "remove-itemproperty":
        named, flags = parameters(tokens[1:], ("path", "name"), names)
        key = registry(named.get("path"))
        values = named.get("name") if isinstance(named.get("name"), list) else [named.get("name")]
        if key is None or not all(isinstance(value, str) for value in values):
            raise ValueError("WinUtil deletes a registry value swisstool cannot place: " + " ".join(str(token[1]) for token in tokens[:8]))
        return ['reg delete "%s" /v "%s" /f' % (key, value) for value in values]
    if head == "new-item":
        named, flags = parameters(tokens[1:], ("path",), names)
        key = registry(named.get("path"))
        if key is None or "value" not in named:
            return []
        if isinstance(named.get("name"), str):
            key += "\\" + named["name"]
        line = add(key, "", named["value"], "REG_SZ")
        return [line] if line else []
    if head == "remove-item":
        named, flags = parameters(tokens[1:], ("path",), names)
        key = registry(named.get("path")) or registry(named.get("literalpath"))
        return ['reg delete "%s" /f' % key] if key else []
    if head in ("set-service", "stop-service"):
        named, flags = parameters(tokens[1:], ("name",), names)
        target = named.get("name")
        if target is None and before and str(before[0][1]).lower() == "get-service":
            target = parameters(before[1:], ("name",), names)[0].get("name")
        if not isinstance(target, str):
            raise ValueError("WinUtil changes a service swisstool cannot name: " + " ".join(str(token[1]) for token in tokens[:8]))
        return [service(target, named["startuptype"] if head == "set-service" else "disabled")]
    if head and head.lower() in source:
        called = source[head.lower()]
        named, flags = parameters(tokens[1:], (), names)
        inner = {key: True for key in flags}
        inner.update(named)
        return run(called, inner, source)
    if HINT.search(" ".join(str(token[1]) for token in tokens)):
        raise ValueError("WinUtil runs a PowerShell line swisstool does not read: " + " ".join(str(token[1]) for token in tokens[:10]))
    return []


def script(code, names, source):
    return run(lex(code.replace("\r\n", "\n")), names, source)


def settings(data):
    source = text(data)
    if source is None:
        raise ValueError("this file holds no WinUtil script")
    defined = functions(source)
    tweaks, features = herestring(source, "tweaks"), herestring(source, "feature")
    found = []
    for key, item in tweaks.items():
        lines = []
        for entry in item.get("service", []):
            lines.append(service(entry["Name"], entry["StartupType"]))
        for entry in item.get("registry", []):
            path = registry(entry["Path"])
            choices = list(entry["Values"].values()) if "Values" in entry else [entry["Value"]]
            for value in choices:
                if value == REMOVE:
                    lines.append('reg delete "%s" /v "%s" /f' % (path, entry["Name"]))
                else:
                    lines.append(add(path, entry["Name"], value, KINDS[entry["Type"].lower()]))
        for code in item.get("InvokeScript", []):
            lines += script(code, {}, defined)
        if key in BUTTONS:
            called, names = BUTTONS[key]
            lines += run(defined[called.lower()], dict(names), defined)
        found.append((item["Content"], lines))
    for key, item in features.items():
        if key in SKIPPED:
            continue
        lines = []
        for code in item.get("InvokeScript", []):
            lines += script(code, {}, defined)
        if item.get("function"):
            lines += run(defined[item["function"].lower()], {}, defined)
        found.append((item["Content"], lines))
    for key in UPDATES:
        label = re.search(r'<Button Name="%s"[^>]*?Content="([^"]+)"' % key, source, re.S)
        if not label:
            raise ValueError("the WinUtil script has no %s button" % key)
        found.append((label.group(1), run(defined["invoke-" + key.lower()], {}, defined)))
    return found


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, lines in settings(data):
        for line in lines:
            if line:
                bat += [tag(name), line]
    return {"winutil.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
