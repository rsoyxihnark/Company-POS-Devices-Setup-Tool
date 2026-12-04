import io
import json
import re
import zipfile

ID = 29
NAME = "Optimize-Offline"
SOURCE = "Optimize-Offline-master.zip"

MODULE = "Optimize-Offline.psm1"
REGISTRY = "Src/Public/Set-RegistryProperties.ps1"
STRINGS = "en-US/Optimize-Offline.strings.psd1"
REGISTRY_STRINGS = "Src/Public/en-US/Set-RegistryProperties.strings.psd1"
TEMPLATES = "Content/Additional/RegistryTemplates/"
SETUP = "Content/Additional/Setup/"
ADDITIONAL = SETUP + "Set-Additional.ps1"
SERVICE_LIST = SETUP + "Services.json"
WALKED = (
    "Removed Package Clean-up", "DeveloperMode Integration", "Windows Store Integration", "Microsoft Edge Integration",
    "Microsoft Edge Policy Integration", "Win32 Calculator Integration", "Data Deduplication Integration",
    "Apply Optimized Registry Settings", "Additional Content Integration", "Component Store Clean-up",
)
OFFLINE = {"wim_hklm_software": "HKEY_LOCAL_MACHINE\\SOFTWARE", "wim_hklm_system": "HKEY_LOCAL_MACHINE\\SYSTEM", "wim_hkcu": "HKEY_CURRENT_USER", "wim_hku_default": "HKEY_USERS\\.DEFAULT"}
DRIVES = {"hklm": "HKEY_LOCAL_MACHINE", "hkcu": "HKEY_CURRENT_USER", "hkcr": "HKEY_CLASSES_ROOT", "hku": "HKEY_USERS"}
REG_HIVES = ("HKEY_LOCAL_MACHINE", "HKEY_CURRENT_USER", "HKEY_CLASSES_ROOT", "HKEY_USERS", "HKEY_CURRENT_CONFIG")
KINDS = {"binary": "REG_BINARY", "dword": "REG_DWORD", "expandstring": "REG_EXPAND_SZ", "multistring": "REG_MULTI_SZ", "qword": "REG_QWORD", "string": "REG_SZ"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
AUTOLOGGER = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\WMI\\Autologger\\"
BUILD = "for /f \"tokens=3\" %%B in ('reg query \"HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\" /v \"CurrentBuild\" 2^>nul ^| findstr \"REG_SZ\"') do "
TESTS = {"-ge": "GEQ", "-gt": "GTR", "-le": "LEQ", "-lt": "LSS", "-eq": "EQU", "-ne": "NEQ"}
FLIPPED = {"GEQ": "LSS", "GTR": "LEQ", "LEQ": "GTR", "LSS": "GEQ", "EQU": "NEQ", "NEQ": "EQU"}
ENV = "\x03"
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
PROFILE = GUESS + "the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it"
CONDITION = GUESS + "the program makes this change only when a check it runs on the Windows image or the computer comes out a certain way"
UNTYPED = GUESS + "the program gives no type here, and PowerShell only writes %s when the value does not exist yet"
FILLED = GUESS + "the program fills in the %s environment variable as it runs, so it was written here for Windows to fill in"
LOGGER = GUESS + "the program turns this logger off with Set-AutologgerConfig, so the registry value Windows keeps it in was worked out for it"
SERVICE = GUESS + "the program turns this service off with Set-Service, so the registry value Windows keeps its start type in was worked out for it"
WILD = GUESS + "the program changes every service whose name holds %s, and only the %s service itself is written here"
FSUTIL = GUESS + "the program runs this through PowerShell, so the fsutil command was written on its own"
QUIET = (
    "reghives", "log", "start-sleep", "create", "startexe", "stop-optimize", "write-host", "write-output", "write-warning", "write-progress",
    "clear-host", "set-lockscreen", "add-content", "copy-item", "move-item", "get-childitem", "import-module", "add-type",
    "set-acl", "get-acl", "export-datafile", "import-datafile", "invoke-cleanup", "dismount-images", "restart-computer", "clear-dnsclientcache",
    "start-service", "set-executionpolicy", "remove-appxpackage", "get-appxpackage", "expand-windowsimage", "add-windowspackage",
    "add-appxprovisionedpackage", "use-windowsunattend", "remove-windowscapability", "disable-windowsoptionalfeature", "new-netfirewallrule",
    "remove-netfirewallrule", "set-windowsreservedstoragestate", "set-netadapterpowermanagement", "return", "exit", "break", "continue",
    "start-process", "select-string", "out-file", "set-dodownloadmode", "rename-item", "dism", "takeown", "icacls", "expand", "throw",
)
EXCLUDED = re.compile(r"(?i)\b(powershell|takeown|icacls|dism)(\.exe)?\b")
WRITES = re.compile(r"(?i)\b(RegKey|Set-KeyProperty|Remove-KeyProperty|Set-ItemProperty|New-ItemProperty|Remove-ItemProperty|reg(\.exe)?\s+(add|delete|import)|Set-Service|Stop-Service|Set-AutologgerConfig)\b|HKLM:\\WIM_")
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
DOUBLED = TAG + "the value carries doubled backslashes copied from .reg file syntax, which PowerShell writes as they stand"
NOTES = {
    ("HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersionStorageSense\\Parameters\\StoragePolicy", "512"): [TAG + "the key is missing the backslash between CurrentVersion and StorageSense, so Windows never reads this value"],
    ("HKEY_CURRENT_USER\\Software\\Policies\\Microsoft\\Microsoft\\Windows\\CurrentVersion\\PushNotifications", "NoCloudApplicationNotification"): [TAG + "the key repeats Microsoft, so Windows never reads this value"],
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\CLSID\\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}", "InfoTip"): [DOUBLED],
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\CLSID\\{580722FF-16A7-44C1-BF74-7E1ACD00F4F9}\\DefaultIcon", "(default)"): [DOUBLED],
}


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
    raise ValueError("an Optimize-Offline script has a bracket that is never closed")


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



class Unknown:
    def __init__(self, what=""):
        self.what = what


class Choice:
    def __init__(self, options):
        self.options = options


class Guard:
    def __init__(self, tests=(), checks=(), mark=False):
        self.tests = list(tests)
        self.checks = list(checks)
        self.mark = mark

    def plain(self):
        return not self.tests and not self.checks and not self.mark


def interpolate(raw, names):
    out, at = [], 0
    raw = raw.replace("`$", "\x01")
    while at < len(raw):
        if raw.startswith("$(", at):
            end = inner(raw, at + 2)
            value = evaluate(lex(raw[at + 2:end]), names)
            at = end + 1
        elif raw[at] == "$":
            found = re.match(r"\$\{([^}]+)\}|\$([A-Za-z_][\w:]*)", raw[at:])
            if not found:
                out.append("$")
                at += 1
                continue
            name = found.group(1) or found.group(2)
            value = ENV + name[4:] + ENV if name.lower().startswith("env:") else names.get(name.lower(), Unknown(name))
            at += found.end()
        else:
            out.append(raw[at])
            at += 1
            continue
        if isinstance(value, int) and not isinstance(value, bool):
            value = str(value)
        if not isinstance(value, str):
            return Unknown(raw)
        out.append(value)
    return re.sub(r"`(.)", lambda found: {"n": "\n", "t": "\t", "0": "\x00"}.get(found.group(1), found.group(1)), "".join(out)).replace("\x01", "$")


def split(tokens, mark):
    parts, current, at = [], [], 0
    while at < len(tokens):
        kind, value, space = tokens[at]
        if kind == "open":
            end = closing(tokens, at)
            current += tokens[at:end + 1]
            at = end + 1
            continue
        if (kind == "word" and str(value).lower() == mark) or value == mark or (mark == "," and kind == "nl"):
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


def shown(tokens):
    parts = []
    for kind, value, space in tokens:
        if kind == "var":
            parts.append("$" + str(value))
        elif kind == "str":
            parts.append("'%s'" % value)
        elif kind == "xstr":
            parts.append('"%s"' % value)
        elif kind != "nl":
            parts.append(str(value))
    return " ".join(parts)


def both(one, two):
    if one is False or two is False:
        return False
    if one is True:
        return two
    if two is True:
        return one
    return Guard(one.tests + two.tests, one.checks + two.checks, one.mark or two.mark)


def evaluate(tokens, names):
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
            return variable(value, names)
        if kind == "word" and re.fullmatch(r"-?\d+|0x[0-9A-Fa-f]+", value):
            return int(value, 16) if value.lower().startswith("0x") else int(value)
        return Unknown(value)
    if kind == "var":
        return postfix(variable(value, names), tokens[1:], names)
    if value in ("@(", "(", "$(") and closing(tokens, 0) == len(tokens) - 1:
        found = evaluate(tokens[1:-1], names)
        if value == "@(" and not isinstance(found, list):
            found = [found]
        return found
    return Unknown(text_of(tokens))


def variable(value, names):
    if value.startswith("env:"):
        return ENV + value[4:] + ENV
    return {"true": True, "false": False, "null": None}.get(value, names.get(value, Unknown(value)))


def postfix(found, rest, names):
    at = 0
    while at < len(rest):
        kind, value, space = rest[at]
        if space or kind != "word" or not value.startswith(".") or len(value) < 2:
            return Unknown("postfix")
        if at + 1 < len(rest) and rest[at + 1][1] == "(" and not rest[at + 1][2]:
            end = closing(rest, at + 1)
            given = [evaluate(part, names) for part in split(rest[at + 2:end], ",")]
            method = value[1:].lower()
            if method == "tolower" and isinstance(found, str) and not given:
                found = found.lower()
            elif method == "toupper" and isinstance(found, str) and not given:
                found = found.upper()
            else:
                return Unknown(value)
            at = end + 1
            continue
        return Unknown(value)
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
    return evaluate(group, names)


def arguments(tokens, order, names):
    found, loose, at = {}, [], 0
    groups = items([token for token in tokens if token[0] != "nl"])
    while at < len(groups):
        group = groups[at]
        word = group[0][1] if len(group) == 1 and group[0][0] == "word" else ""
        if word.startswith("-") and len(word) > 1 and not re.fullmatch(r"-\d+", word):
            key = word[1:].lower().rstrip(":")
            nxt = groups[at + 1] if at + 1 < len(groups) else None
            if nxt is None or (len(nxt) == 1 and nxt[0][0] == "word" and str(nxt[0][1]).startswith("-") and not re.fullmatch(r"-\d+", nxt[0][1])):
                found[key] = True
                at += 1
                continue
            listed = [str(nxt[0][1]) if key == "name" and len(nxt) == 1 and nxt[0][0] == "word" else bare(nxt, names)]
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


def listed(value):
    return value if isinstance(value, list) else [value]


def top(tokens):
    found, spot = [], 0
    while spot < len(tokens):
        found.append(spot)
        spot = closing(tokens, spot) + 1 if tokens[spot][0] == "open" else spot + 1
    return found


def registry(path, live):
    if not isinstance(path, str):
        return None, []
    match = re.match(r"(?i)^(HKLM|HKCU|HKCR|HKU):\\?(.*)$", path)
    if not match:
        return None, []
    rest = match.group(2).rstrip("\\")
    if not live and match.group(1).lower() == "hklm":
        head, _, tail = rest.partition("\\")
        if head.lower() not in OFFLINE:
            return Unknown(path), []
        key = OFFLINE[head.lower()] + ("\\" + tail if tail else "")
        notes = [PROFILE] if head.lower() == "wim_hkcu" else []
    else:
        key, notes = DRIVES[match.group(1).lower()] + ("\\" + rest if rest else ""), []
    if (live and ("*" in key or "?" in key)) or ENV in key or "\x00" in key:
        return Unknown(key), []
    return key, notes


def target(name):
    return "/ve" if name == "" or name.lower() == "(default)" else '/v "%s"' % name


def typed(kind, data):
    found = KINDS.get(str(kind).lower())
    if found is None:
        raise ValueError("Optimize-Offline gives a type swisstool cannot read: " + str(kind))
    if found in ("REG_DWORD", "REG_QWORD") and isinstance(data, str) and re.fullmatch(r"-?\d+", data):
        data = int(data)
    if found in ("REG_SZ", "REG_EXPAND_SZ") and isinstance(data, int) and not isinstance(data, bool):
        data = str(data)
    if found == "REG_MULTI_SZ" and isinstance(data, str):
        data = [data]
    if found == "REG_BINARY" and isinstance(data, list) and all(isinstance(item, int) and not isinstance(item, bool) for item in data):
        data = bytes(data)
    good = {
        "REG_DWORD": isinstance(data, int) and not isinstance(data, bool),
        "REG_QWORD": isinstance(data, int) and not isinstance(data, bool),
        "REG_SZ": isinstance(data, str),
        "REG_EXPAND_SZ": isinstance(data, str),
        "REG_MULTI_SZ": isinstance(data, list) and all(isinstance(item, str) for item in data),
        "REG_BINARY": isinstance(data, bytes),
    }[found]
    if not good:
        raise ValueError("Optimize-Offline writes a %s value swisstool cannot read: %r" % (found, data))
    return found, data


def written(kind, data):
    if isinstance(data, bytes):
        return data.hex(), []
    if isinstance(data, int):
        return str(data & (0xFFFFFFFFFFFFFFFF if kind == "REG_QWORD" else 0xFFFFFFFF)), []
    if isinstance(data, list):
        data = "\\0".join(data)
    if "\n" in data or "\x00" in data:
        raise ValueError("Optimize-Offline writes a value swisstool cannot quote: " + data[:80])
    notes = [FILLED % name for name in re.findall(ENV + "([A-Za-z_]+)" + ENV, data)]
    text = re.sub(r'(\\*)"', lambda found: found.group(1) * 2 + '\\"', data.replace("%", "%%"))
    text = re.sub(r"(\\+)$", lambda found: found.group(1) * 2, text)
    return re.sub(ENV + "([A-Za-z_]+)" + ENV, r"%\1%", text), notes


def strings(raw):
    text = raw.decode("utf-8-sig").replace("\r\n", "\n")
    body = re.search(r"(?s)@'\n(.*?)\n'@", text)
    if not body:
        raise ValueError("Optimize-Offline holds a strings file swisstool cannot read")
    found = {}
    for line in body.group(1).split("\n"):
        if line.strip():
            name, _, value = line.partition("=")
            found[name.strip().lower()] = value.strip()
    return found


def regions(text):
    found = {}
    for match in re.finditer(r"(?ms)^[ \t]*#region ([^\n]+?)[ \t]*\n(.*?)^[ \t]*#endregion \1[ \t]*$", text):
        found[match.group(1)] = match.group(2)
    return found


def body_of(tokens, name):
    for spot, token in enumerate(tokens):
        if token[0] == "word" and str(token[1]).lower() == "function" and spot + 1 < len(tokens) and str(tokens[spot + 1][1]).lower() == name.lower():
            start = spot + 2
            while tokens[start][1] != "{":
                start += 1
            return tokens[start + 1:closing(tokens, start)]
    raise ValueError("Optimize-Offline has no function %s for swisstool to read" % name)


def section(tokens, name):
    at = 0
    while at < len(tokens):
        if tokens[at][0] == "word" and str(tokens[at][1]).lower() == name.lower() and next_value(tokens, at + 1) == "{":
            start = at + 1
            while tokens[start][1] != "{":
                start += 1
            return tokens[start + 1:closing(tokens, start)]
        at = closing(tokens, at) + 1 if tokens[at][0] == "open" else at + 1
    raise ValueError("Optimize-Offline has no %s block for swisstool to read" % name)


def unquoted(text):
    out, at = [], 0
    while at < len(text):
        if text[at] == "\\" and at + 1 < len(text) and text[at + 1] in "\\\"":
            out.append(text[at + 1])
            at += 2
        else:
            out.append(text[at])
            at += 1
    return "".join(out)


def hexed(text):
    text = re.sub(r"[\s,\\]", "", text)
    if not re.fullmatch(r"(?i)([0-9a-f]{2})*", text):
        raise ValueError("Optimize-Offline holds a registry template value swisstool cannot read: " + text[:80])
    return bytes.fromhex(text)


def template(text):
    joined = []
    for raw in text.replace("\r\n", "\n").split("\n"):
        line = raw.strip()
        if joined and joined[-1].endswith("\\") and not joined[-1].startswith(";") and re.search(r"=hex", joined[-1]):
            joined[-1] = joined[-1][:-1] + line
        else:
            joined.append(line)
    found, key, name = [], None, None
    for line in joined:
        if not line or line.startswith("Windows Registry Editor"):
            continue
        if line.startswith(";"):
            name = line[1:].strip()
            continue
        if name is None:
            raise ValueError("Optimize-Offline holds a registry template line with no name above it: " + line[:80])
        if line.startswith("[-") and line.endswith("]"):
            found.append((name, "delete", line[2:-1], None, None, None))
            key = ""
        elif line.startswith("[") and line.endswith("]"):
            key = line[1:-1]
            found.append((name, "key", key, None, None, None))
        elif key == "" and re.match(r'^(@|"(?:[^"\\]|\\.)*")=', line):
            continue
        elif key and re.match(r'^(@|"(?:[^"\\]|\\.)*")=', line):
            match = re.match(r'^(@|"((?:[^"\\]|\\.)*)")=(.*)$', line)
            value = "" if match.group(1) == "@" else unquoted(match.group(2))
            data = match.group(3)
            if data == "-":
                found.append((name, "remove", key, value, None, None))
            elif data.startswith('"') and data.endswith('"'):
                found.append((name, "add", key, value, "REG_SZ", unquoted(data[1:-1])))
            elif re.fullmatch(r"(?i)dword:[0-9a-f]{8}", data):
                found.append((name, "add", key, value, "REG_DWORD", int(data[6:], 16)))
            elif re.match(r"(?i)hex:", data):
                found.append((name, "add", key, value, "REG_BINARY", hexed(data[4:])))
            elif re.match(r"(?i)hex\(2\):", data):
                found.append((name, "add", key, value, "REG_EXPAND_SZ", hexed(data[7:]).decode("utf-16-le").rstrip("\x00")))
            elif re.match(r"(?i)hex\(7\):", data):
                found.append((name, "add", key, value, "REG_MULTI_SZ", [part for part in hexed(data[7:]).decode("utf-16-le").rstrip("\x00").split("\x00")]))
            elif re.match(r"(?i)hex\(b\):", data):
                found.append((name, "add", key, value, "REG_QWORD", int.from_bytes(hexed(data[7:]), "little")))
            else:
                raise ValueError("Optimize-Offline holds a registry template value swisstool cannot read: " + line[:80])
        else:
            raise ValueError("Optimize-Offline holds a registry template line swisstool cannot read: " + line[:80])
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
    if MODULE not in found or REGISTRY not in found or b"Function Set-RegistryProperties" not in found[REGISTRY]:
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16").replace("\r\n", "\n")
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


class Script:
    def __init__(self, found):
        self.found = found
        self.messages = strings(found[STRINGS])
        self.registry_messages = strings(found[REGISTRY_STRINGS])
        self.label = None
        self.live = False
        self.tests, self.checks, self.marks = [], [], []
        self.made = set()
        self.skipped = []
        self.out = []

    def emit(self, op, key, value, line, notes=(), extra=None):
        tests, checks, marks = self.tests, self.checks, self.marks
        if extra is not None:
            tests, checks, marks = tests + extra.tests, checks + extra.checks, marks + ([CONDITION] if extra.mark else [])
        prefix = (BUILD + "".join("if %%%%B %s %d " % test for test in tests) if tests else "") + "".join(checks)
        notes = list(notes) + [mark for mark in marks if mark not in notes]
        if self.label is None:
            raise ValueError("Optimize-Offline changes a setting before it shows any message: " + line[:100])
        self.out.append((self.label, op, key, value, prefix + line, notes, tuple(tests), tuple(checks), tuple(marks)))

    def run(self, tokens, names):
        for part in statements(tokens):
            self.statement(part, names)

    def block(self, tokens, at):
        while at < len(tokens) and tokens[at][0] == "nl":
            at += 1
        if at >= len(tokens) or tokens[at][1] != "{":
            raise ValueError("Optimize-Offline has a block swisstool cannot read: " + text_of(tokens[:12])[:100])
        end = closing(tokens, at)
        return tokens[at + 1:end], end + 1

    def statement(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        text = text_of(tokens)
        if head in ("function", "param") or (tokens[0][1] == "[" and not WRITES.search(text)):
            return
        if head == "if":
            return self.branches(tokens, names)
        if head == "try":
            return self.attempt(tokens, names)
        if head == "foreach":
            end = closing(tokens, 1)
            inside = [token for token in tokens[2:end] if token[0] != "nl"]
            if len(inside) < 3 or inside[0][0] != "var" or str(inside[1][1]).lower() != "in":
                raise ValueError("Optimize-Offline has a ForEach swisstool cannot read: " + text[:100])
            return self.walk(self.block(tokens, end + 1)[0], names, inside[0][1], evaluate(inside[2:], names))
        if head == "switch":
            return self.switch(tokens, names)
        if tokens[0][0] == "var" and len(tokens) > 1 and tokens[1][1] == "=":
            names[tokens[0][1]] = evaluate(tokens[2:], names) if len(split(tokens[2:], "|")) == 1 else Unknown(tokens[0][1])
            return
        if tokens[0][0] == "var" and len(split(tokens, "=")) > 1:
            return
        stages = split(tokens, "|")
        while len(stages) > 1 and [str(token[1]).lower() for token in stages[-1]] == ["out-null"]:
            stages = stages[:-1]
        if len(stages) > 1:
            return self.pipeline(stages, names)
        return self.command(tokens, names)

    def condition(self, tokens, names):
        tokens = [token for token in tokens if token[0] != "nl"]
        words = [str(token[1]).lower() for token in tokens]
        if not tokens:
            raise ValueError("Optimize-Offline has an empty check")
        if words[0] in ("!", "-not") and len(split(tokens, "-and")) == 1 and len(split(tokens, "-or")) == 1:
            return self.negated(self.condition(tokens[1:], names))
        if tokens[0][1] in ("(", "$(") and closing(tokens, 0) == len(tokens) - 1:
            return self.condition(tokens[1:-1], names)
        parts = split(tokens, "-or")
        if len(parts) > 1:
            states = [self.condition(part, names) for part in parts]
            if True in states or any(isinstance(state, Guard) and state.plain() for state in states):
                return True if True in states else Guard()
            states = [state for state in states if state is not False]
            if not states:
                return False
            return states[0] if len(states) == 1 else Guard(mark=True)
        parts = split(tokens, "-and")
        if len(parts) > 1:
            states = [self.condition(part, names) for part in parts]
            if False in states:
                return False
            found = Guard()
            for state in states:
                if isinstance(state, Guard):
                    found.tests += state.tests
                    found.checks += state.checks
                    found.mark = found.mark or state.mark
            return found
        return self.term(tokens, words, names)

    def negated(self, state):
        if isinstance(state, bool):
            return not state
        if state.plain() or state.mark and not state.tests and not state.checks:
            return state
        if len(state.tests) == 1 and not state.checks:
            return Guard([(FLIPPED[state.tests[0][0]], state.tests[0][1])], (), state.mark)
        if len(state.checks) == 1 and not state.tests:
            check = state.checks[0]
            return Guard((), [check.replace(" && ", " || ") if " && " in check else check.replace(" || ", " && ")], state.mark)
        return Guard(mark=True)

    def term(self, tokens, words, names):
        text = shown(tokens)
        build = re.fullmatch(r"(?i)\$(installinfo \.Build|build) (-ge|-gt|-le|-lt|-eq|-ne) (?:'(\d+)'|(\d+))", text)
        if build:
            return Guard([(TESTS[build.group(2).lower()], int(build.group(3) or build.group(4)))])
        if words[0] == "test-path":
            path = arguments(tokens[1:], ("path",), names).get("path")
            key, notes = registry(path, self.live)
            if isinstance(key, str):
                return Guard((), ['reg query "%s" >nul 2>&1 && ' % key])
            if isinstance(path, str) and re.match(r"(?i)^HK", path) or isinstance(key, Unknown):
                raise ValueError("Optimize-Offline checks a registry key swisstool cannot place: " + text[:100])
            return Guard(mark=self.live and not (isinstance(path, str) and path.startswith(".")))
        if re.search(r"(?i)Get-ItemPropertyValue|\$DynamicParams \.LTSC\b|\$InstallInfo \.Name|Get-CimInstance|Get-Service|Invoke-Expression|\$ServicesJson|Get-ExecutionPolicy|Get-WindowsReservedStorageState|\$Memory\b", text):
            return Guard(mark=True)
        if re.search(r"(?i)\$RemovedAppxPackages|\$RemovedSystemApps|\$DynamicParams|\$Additional\b|\.IsPresent\b|\$Visibility|\$RET\b|Get-Windows|Get-Appx|\$ComponentCleanup|\$\w+ \.Exists\b", text) or not self.live and re.search(r"(?i)\bGet-ChildItem\b", text):
            return Guard()
        if len(tokens) >= 3 and words[1] in ("-in", "-notin", "-eq", "-ne"):
            one, two = evaluate(tokens[:1], names), evaluate(tokens[2:], names)
            if isinstance(one, str) and words[1] in ("-in", "-notin") and isinstance(two, list) and all(isinstance(item, str) for item in two):
                inside = one.lower() in [item.lower() for item in two]
                return inside if words[1] == "-in" else not inside
            if isinstance(one, (str, int)) and isinstance(two, (str, int)):
                same = str(one).lower() == str(two).lower()
                return same if words[1] == "-eq" else not same
        raise ValueError("Optimize-Offline has a check swisstool does not read: " + text[:100])

    def branches(self, tokens, names):
        chain, at = [], 0
        while at < len(tokens):
            word = str(tokens[at][1]).lower()
            if tokens[at][0] == "nl":
                at += 1
            elif word in ("if", "elseif") and at + 1 < len(tokens) and tokens[at + 1][1] == "(":
                end = closing(tokens, at + 1)
                condition = tokens[at + 2:end]
                body, at = self.block(tokens, end + 1)
                chain.append((condition, body))
            elif word == "else":
                body, at = self.block(tokens, at + 1)
                chain.append((None, body))
            else:
                raise ValueError("Optimize-Offline has an If swisstool cannot read: " + text_of(tokens[:12])[:100])
        earlier = []
        for condition, body in chain:
            matters = self.writes(body)
            own = True if condition is None else self.condition(condition, names) if matters else Guard()
            state = own
            for previous in earlier:
                state = both(state, self.negated(previous))
            earlier.append(own)
            if matters and state is not False:
                self.branch(body, names, state if isinstance(state, Guard) else Guard())
            if own is True:
                break

    def writes(self, body):
        text = shown(body)
        if WRITES.search(text) or re.search(r"(?i)\b(Set-RegistryProperties|Import-RegistryTemplates)\b|New-Item -Path ['\"]HK|FSUTIL BEHAVIOR SET|^\$\w+ = |[{;] \$\w+ = ", text):
            return True
        return bool(re.search(r"(?i)\bPurge\b", text) and re.search(r"(?i)HKLM:|\$psitem", text))

    def branch(self, body, names, guard):
        saved = (self.tests, self.checks, self.marks)
        self.tests = self.tests + guard.tests
        self.checks = self.checks + guard.checks
        self.marks = self.marks + ([CONDITION] if guard.mark and CONDITION not in self.marks else [])
        local = dict(names)
        self.run(body, local)
        context = (self.tests, self.checks, self.marks)
        self.tests, self.checks, self.marks = saved
        for key, value in local.items():
            if key in names and names[key] is value:
                continue
            if guard.plain():
                names[key] = value
            elif key not in names or isinstance(names[key], Choice):
                options = names[key].options if key in names else []
                names[key] = Choice(options + [(value, guard)])
            else:
                names[key] = Unknown(key)

    def attempt(self, tokens, names):
        at = 1
        while at < len(tokens):
            word = str(tokens[at][1]).lower()
            if tokens[at][1] == "{":
                body, at = self.block(tokens, at)
                self.branch(body, names, Guard())
            elif word == "catch":
                at += 1
                while at < len(tokens) and tokens[at][1] != "{":
                    at += 1
                body, at = self.block(tokens, at)
            elif word == "finally":
                body, at = self.block(tokens, at + 1)
                self.branch(body, names, Guard())
            else:
                at += 1

    def walk(self, body, names, variable, found):
        if not self.writes(body):
            return
        if isinstance(found, Unknown) or (isinstance(found, list) and any(isinstance(item, Unknown) for item in found)):
            raise ValueError("Optimize-Offline walks through a list swisstool cannot read: " + text_of(body[:12])[:100])
        for item in listed(found):
            local = dict(names)
            local[variable] = item
            self.branch(body, local, Guard())

    def switch(self, tokens, names):
        if self.writes(tokens):
            raise ValueError("Optimize-Offline changes a setting inside a Switch swisstool does not read")

    def pipeline(self, stages, names):
        first = [str(token[1]).lower() for token in stages[0]]
        last = [str(token[1]).lower() for token in stages[-1]]
        text = text_of([token for stage in stages for token in stage])
        if stages[0][0][0] == "var" and stages[0][0][1] == "registrydata" and last[0] == "out-file":
            name = str(stages[0][1][1])[1:].lower() if len(stages[0]) == 2 else ""
            if name not in self.registry_messages:
                raise ValueError("Optimize-Offline shows a message swisstool cannot find: " + text[:80])
            self.label = self.registry_messages[name]
            return
        if last[0] == "foreach-object" and len(stages) == 2:
            spot = [index for index, token in enumerate(stages[1]) if token[1] == "{"]
            body = stages[1][spot[0] + 1:closing(stages[1], spot[0])]
            return self.walk(body, names, "psitem", evaluate(stages[0], names))
        if last[0] == "purge" and len(stages) == 2:
            return self.purge(evaluate(stages[0], names), text)
        if first[0] == "get-childitem" and "set-itemproperty" in last and self.live:
            return self.wild(stages, names, text)
        if first[0] == "get-service" and last[0] == "set-service" and self.live:
            return self.listed_services(stages, names)
        if first[0] == "get-autologgerconfig" and last[0] == "set-autologgerconfig":
            found = arguments(stages[0][1:], ("name",), names).get("name")
            start = arguments(stages[1][1:], (), names).get("start")
            for logger in listed(found):
                if not isinstance(logger, str) or not isinstance(start, int):
                    raise ValueError("Optimize-Offline turns off a logger swisstool cannot read: " + text[:100])
                key = AUTOLOGGER + logger
                self.emit("add", key, "Start", 'reg add "%s" /v "Start" /t REG_DWORD /d "%d" /f' % (key, start), [LOGGER])
            return
        if WRITES.search(text) and not re.search(r"(?i)\bStart-Process -FilePath REGEDIT\b|\$RegFile\b|Get-ScheduledTask|Disable-ScheduledTask|Get-NetFirewallRule|Remove-CimInstance|Get-EtwTraceSession", text):
            raise ValueError("Optimize-Offline pipes into a command swisstool does not read: " + text[:120])

    def purge(self, found, text):
        for path in listed(found):
            key, notes = registry(path, self.live)
            if isinstance(key, str):
                self.emit("delete", key, "", 'reg delete "%s" /f' % key, notes)
            elif isinstance(key, Unknown) or (isinstance(path, Unknown) and re.search(r"(?i)HKLM:", text)):
                raise ValueError("Optimize-Offline deletes a key swisstool cannot place: " + text[:100])

    def wild(self, stages, names, text):
        parent, notes = registry(arguments(stages[0][1:], ("path",), names).get("path"), True)
        where = text_of(stages[1])
        match = re.fullmatch(r"(?i)Where-Object -Property Name -Like \*([\w.-]+)\*", where)
        if not isinstance(parent, str) or not match or len(stages) < 3:
            raise ValueError("Optimize-Offline changes keys by a pattern swisstool cannot read: " + text[:100])
        search = "reg query \"%s\" /k /f \"%s\" 2^>nul ^| findstr /b /i \"HKEY_\"" % (parent, match.group(1))
        for stage in stages[2:]:
            found = arguments(stage[1:], (), names)
            if str(stage[0][1]).lower() != "set-itemproperty" or not isinstance(found.get("name"), str) or not isinstance(found.get("value"), int) or "type" in found:
                raise ValueError("Optimize-Offline changes keys by a pattern swisstool cannot read: " + text[:100])
            line = "for /f \"delims=\" %%%%K in ('%s') do reg add \"%%%%K\" /v \"%s\" /t REG_DWORD /d \"%d\" /f" % (search, found["name"], found["value"])
            self.emit("add", parent + "\\" + match.group(1), found["name"], line, notes + [WILD % (match.group(1), match.group(1)), UNTYPED % "REG_DWORD"])

    def listed_services(self, stages, names):
        text = shown(stages[1])
        if "$servicesjson .Name" not in text:
            raise ValueError("Optimize-Offline turns off services swisstool cannot place: " + text[:100])
        start = arguments(stages[-1][1:], (), names).get("startuptype")
        if str(start).lower() != "disabled":
            raise ValueError("Optimize-Offline sets a service start type swisstool cannot write: " + str(start))
        for item in json.loads(decoded(self.found[SERVICE_LIST])):
            if item.get("SetStatus") != "Disabled":
                raise ValueError("Optimize-Offline lists a service state swisstool does not read: " + str(item.get("SetStatus")))
            key = SERVICES + item["Name"]
            self.emit("add", key, "Start", 'reg add "%s" /v "Start" /t REG_DWORD /d "4" /f' % key, [SERVICE])

    def command(self, tokens, names):
        words = [str(token[1]).lower() if token[0] == "word" else "" for token in tokens]
        head = words[0]
        text = text_of(tokens)
        if head == "log":
            return self.message(tokens, names)
        if head in ("regkey", "set-keyproperty"):
            return self.regkey(tokens, names)
        if head in ("set-itemproperty", "new-itemproperty"):
            return self.property(tokens, names)
        if head == "purge":
            return self.purge(arguments(tokens[1:], ("path",), names).get("path"), text)
        if head in ("remove-keyproperty", "remove-itemproperty"):
            found = arguments(tokens[1:], ("path", "name"), names)
            key, notes = registry(found.get("path"), self.live)
            if not isinstance(key, str) or not isinstance(found.get("name"), str):
                raise ValueError("Optimize-Offline removes a value swisstool cannot place: " + text[:100])
            return self.emit("remove", key, found["name"], 'reg delete "%s" %s /f' % (key, target(found["name"])), notes)
        if head == "new-item":
            key, notes = registry(arguments(tokens[1:], ("path",), names).get("path"), self.live)
            if isinstance(key, str):
                self.made.add(key.lower())
                self.emit("key", key, None, 'reg add "%s" /f' % key, notes)
            return
        if head == "remove-item":
            return self.purge(arguments(tokens[1:], ("path",), names).get("path"), text)
        if head == "set-registryproperties":
            return self.run(body_of(lex(decoded(self.found[REGISTRY])), "Set-RegistryProperties"), names)
        if head == "import-registrytemplates":
            return self.templates()
        if head == "invoke-expression":
            line = arguments(tokens[1:], ("command",), names).get("command")
            if isinstance(line, str) and re.match(r"(?i)^FSUTIL BEHAVIOR SET ", line):
                return self.emit("native", "fsutil", None, line, [FSUTIL])
            return
        if head == "stop-service":
            return
        if head in QUIET or head == "":
            return
        if WRITES.search(text):
            raise ValueError("Optimize-Offline runs a command swisstool does not read: " + text[:120])

    def message(self, tokens, names):
        found = arguments(tokens[1:], ("text",), names)
        if str(found.get("type", "")).lower() in ("error", "warning"):
            return
        rest = [token for token in tokens[1:] if token[0] != "nl"]
        if rest and rest[0][1] == "(":
            rest = rest[1:closing(rest, 0)]
        if not rest or rest[0][0] != "var" or rest[0][1] != "optimizedata" or len(rest) < 2:
            return
        name = str(rest[1][1])[1:].lower()
        if name not in self.messages:
            raise ValueError("Optimize-Offline shows a message swisstool cannot find: " + text_of(tokens)[:80])
        self.label = self.messages[name]

    def regkey(self, tokens, names):
        text = text_of(tokens)
        found = arguments(tokens[1:], ("path", "name", "value"), names)
        name, data, kind = found.get("name"), found.get("value", ""), found.get("type")
        for path in listed(found.get("path")):
            key, notes = registry(path, self.live)
            if not isinstance(key, str) or not isinstance(name, str):
                raise ValueError("Optimize-Offline writes a value swisstool cannot place: " + text[:100])
            options = data.options if isinstance(data, Choice) else [(data, None)]
            for value, extra in options:
                if isinstance(value, Unknown) or (isinstance(value, list) and any(isinstance(item, Unknown) for item in value)):
                    self.skipped.append((key, name))
                    continue
                given, value = typed(kind, value)
                shown, more = written(given, value)
                self.emit("add", key, name, 'reg add "%s" %s /t %s /d "%s" /f' % (key, target(name), given, shown), notes + more + NOTES.get((key, name), []), extra)

    def property(self, tokens, names):
        text = text_of(tokens)
        found = arguments(tokens[1:], ("path", "name", "value"), names)
        name, data = found.get("name"), found.get("value", "")
        kind = found.get("propertytype", found.get("type"))
        key, notes = registry(found.get("path"), self.live)
        if isinstance(key, Unknown) or isinstance(found.get("path"), Unknown) or isinstance(data, Unknown):
            self.skipped.append((str(found.get("path")), name))
            return
        if not isinstance(key, str) or not isinstance(name, str):
            raise ValueError("Optimize-Offline writes a value swisstool cannot place: " + text[:100])
        if kind is None:
            given = "REG_DWORD" if isinstance(data, int) and not isinstance(data, bool) else "REG_SZ" if isinstance(data, str) else None
            if given is None:
                raise ValueError("Optimize-Offline writes a value with no type swisstool cannot read: " + text[:100])
            notes = notes + [UNTYPED % given]
        else:
            given, data = typed(kind, data)
        shown, more = written(given, data)
        line = 'reg add "%s" %s /t %s /d "%s" /f' % (key, target(name), given, shown)
        if key.lower() not in self.made:
            line = 'reg query "%s" >nul 2>&1 && %s' % (key, line)
        self.emit("add", key, name, line, notes + more + NOTES.get((key, name), []))

    def templates(self):
        for path in sorted(path for path in self.found if path.startswith(TEMPLATES) and path.lower().endswith(".reg")):
            entries = template(decoded(self.found[path]))
            dropped = {entry[0] for entry in entries if any(EXCLUDED.search(part) for part in (entry[2], str(entry[5])))}
            for name, op, key, value, kind, data in entries:
                if name in dropped:
                    continue
                self.label = name
                notes = [PROFILE] if key.upper().startswith("HKEY_CURRENT_USER") else []
                if not key.upper().startswith(REG_HIVES):
                    raise ValueError("Optimize-Offline holds a registry template key swisstool cannot place: " + key[:80])
                if op == "delete":
                    self.emit("delete", key, "", 'reg delete "%s" /f' % key, notes)
                elif op == "key":
                    self.emit("key", key, None, 'reg add "%s" /f' % key, notes)
                elif op == "remove":
                    self.emit("remove", key, value, 'reg delete "%s" %s /f' % (key, target(value)), notes)
                elif isinstance(data, str) and re.search(r"(?i)\bpowershell\b", data):
                    continue
                else:
                    shown, more = written(kind, data)
                    self.emit("add", key, value, 'reg add "%s" %s /t %s /d "%s" /f' % (key, target(value), kind, shown), notes + more + NOTES.get((key, value), []))

    def additional(self):
        tokens = lex(decoded(self.found[ADDITIONAL]))
        shown = re.search(r'Write-Host "`n([^"`]+)`n"; Set-Additional', decoded(self.found[ADDITIONAL]))
        if not shown:
            raise ValueError("Optimize-Offline has a Set-Additional script swisstool cannot read")
        self.label, self.live, self.made = shown.group(1), True, set()
        self.run(section(body_of(tokens, "Set-Additional"), "Process"), {})
        self.live = False


def tidy(lines):
    touched = {line[2].lower() for line in lines if line[1] in ("add", "remove", "delete") and line[2]}
    out = []
    for line in lines:
        if line[1] == "key" and any(other == line[2].lower() or other.startswith(line[2].lower() + "\\") for other in touched):
            continue
        out.append(line)
    temporary = set()
    seen = {}
    for label, op, key, value, command, notes, tests, checks, marks in out:
        if op != "add" or CONDITION in notes:
            continue
        spot = (label, key.lower(), (value or "").lower(), tests, checks, marks)
        data = re.search(r'/t (\S+) /d "([^"]*)"', command).groups()
        if spot in seen and seen[spot] != data:
            temporary.add(label)
        seen.setdefault(spot, data)
    return [line for line in out if line[0] not in temporary], temporary


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Optimize-Offline project")
    script = Script(found)
    text = decoded(found[MODULE])
    parts = regions(text)
    missing = [name for name in WALKED if name not in parts]
    if missing:
        raise ValueError("Optimize-Offline has no region swisstool expects: " + ", ".join(missing))
    for name, part in parts.items():
        if name not in WALKED and re.search(r"(?i)\b(RegKey|Remove-KeyProperty|Set-RegistryProperties|Import-RegistryTemplates)\b|Set-ItemProperty -Path \"HKLM", part):
            raise ValueError("Optimize-Offline changes the registry in a region swisstool does not read: " + name)
    for name in WALKED:
        script.run(lex(parts[name]), {})
    script.additional()
    lines, temporary = tidy(script.out)
    return [(label, command, notes) for label, op, key, value, command, notes, tests, checks, marks in lines]


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line[:120])
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, notes in settings(data):
        bat += [tag(name), line] + notes
    return {"optimize_offline.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
