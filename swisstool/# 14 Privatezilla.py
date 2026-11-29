import io
import re
import xml.etree.ElementTree as ElementTree
import zipfile

ID = 14
NAME = "Privatezilla"
SOURCE = "privatezilla-0.60.0.zip"

SETTINGS = "src/Privatezilla/Settings/"
LOCALE = "src/Privatezilla/Locales/Locale.resx"
SCRIPTS = "scripts/"
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
KINDS = {"DWORD": "REG_DWORD", "QWORD": "REG_QWORD", "STRING": "REG_SZ", "EXPANDSTRING": "REG_EXPAND_SZ", "MULTISTRING": "REG_MULTI_SZ", "BINARY": "REG_BINARY"}
STARTS = {"disabled": 4, "manual": 3, "automatic": 2, "boot": 0, "system": 1}
DRIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS", "HKCC": "HKEY_CURRENT_CONFIG"}
DEBLOATER = "Run Windows10Debloater (Community)"
APPLY = ("Protect-Privacy", "DisableCortana", "CheckDMWService", "Remove3dObjects", "Stop-EdgePDF", "UninstallOneDrive")
SETS_AND_TAKES_BACK = ("Unpin Startmenu Tiles",)
IGNORED = re.compile(r"(?i)^(New-Item|mkdir|force-mkdir|New-PSDrive|Remove-PSDrive|Takeown-Registry|Takeown-Folder|Get-ChildItem|"
                     r"Write-Output|Write-Host|Start-Sleep|Start-Process|Stop-Process|taskkill|Import-Module|Get-ScheduledTask|"
                     r"Disable-ScheduledTask|Start-Service|Remove-item\s+env:|do\s*\{\}|&)")
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
UNTYPED = GUESS + "the Privatezilla script gives no type here, and PowerShell only writes %s when the value does not exist yet"
NOTES = {
    ("HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows\\Windows Search", "BingSearchEnabled"): "Windows reads BingSearchEnabled from HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Search, not from this policy key",
    ("HKEY_LOCAL_MACHINE\\Software\\Policies\\Microsoft\\Windows\\OneDrive", "OneDrive"): "the program writes a value named OneDrive holding the text DisableFileSyncNGSC, while the policy needs DisableFileSyncNGSC set to 1",
    ("HKEY_LOCAL_MACHINE\\Software\\Piriform\\CCleaner", "(Cfg)GetIpmForTrial"): "PowerShell reads (Cfg) here as a command, so the program's script fails on this line instead of writing the value",
    ("HKEY_LOCAL_MACHINE\\Software\\Piriform\\CCleaner", "(Cfg)SoftwareUpdater"): "PowerShell reads (Cfg) here as a command, so the program's script fails on this line instead of writing the value",
    ("HKEY_LOCAL_MACHINE\\Software\\Piriform\\CCleaner", "(Cfg)SoftwareUpdaterIpm"): "PowerShell reads (Cfg) here as a command, so the program's script fails on this line instead of writing the value",
}


def members(data):
    if data[:2] != b"PK":
        return None
    try:
        with zipfile.ZipFile(io.BytesIO(data)) as archive:
            found = {}
            for name in archive.namelist():
                cut = name.find(SETTINGS) if SETTINGS in name else name.find(LOCALE) if name.endswith(LOCALE) else name.find(SCRIPTS) if "/" + SCRIPTS in name else -1
                if cut >= 0 and not name.endswith("/"):
                    found[name[cut:]] = archive.read(name)
    except zipfile.BadZipFile:
        return None
    if LOCALE not in found or not any(name.startswith(SETTINGS) for name in found):
        return None
    return found


def detect(data):
    return members(data) is not None


def strings(blob):
    root = ElementTree.fromstring(blob)
    return {item.get("name"): item.findtext("value") or "" for item in root.findall("data")}


def literal(token, consts):
    token = token.strip()
    verbatim = re.fullmatch(r'@"((?:[^"]|"")*)"', token, re.S)
    if verbatim:
        return verbatim.group(1).replace('""', '"')
    plain = re.fullmatch(r'"((?:[^"\\]|\\.)*)"', token)
    if plain:
        return re.sub(r"\\(.)", r"\1", plain.group(1))
    if re.fullmatch(r"-?\d+", token):
        return int(token)
    if token in consts:
        return consts[token]
    raise ValueError("Privatezilla uses a value swisstool does not know: " + token[:80])


def arguments(text):
    found, current, quote, verbatim = [], "", False, False
    at = 0
    while at < len(text):
        char = text[at]
        if quote:
            current += char
            if char == '"':
                if verbatim and text[at + 1:at + 2] == '"':
                    current += '"'
                    at += 1
                elif verbatim or current[-2:-1] != "\\":
                    quote = False
        elif char == '"':
            quote, verbatim = True, current.endswith("@")
            current += char
        elif char == ",":
            found.append(current.strip())
            current = ""
        else:
            current += char
        at += 1
    if current.strip():
        found.append(current.strip())
    return found


def data(value):
    return str(value).replace("%", "%%").replace('"', '\\"')


def add(key, name, value, kind):
    flag = "/ve" if name == "" else '/v "%s"' % name
    return 'reg add "%s" %s /t %s /d "%s" /f' % (key, flag, kind, data(value))


def setting(source, english):
    consts = {}
    for match in re.finditer(r"const\s+(?:string|int)\s+(\w+)\s*=\s*(@?\"(?:[^\"]|\"\")*\"|-?\d+)\s*;", source):
        consts[match.group(1)] = literal(match.group(2), consts)
    name = re.search(r"public override string ID\(\)\s*\{\s*return\s+Locale\.(\w+)\s*;", source)
    body = re.search(r"public override bool DoSetting\(\)\s*\{(.*?)\n        \}\n", source, re.S)
    if not name or not body:
        if "DoSetting" in source:
            raise ValueError("a Privatezilla setting swisstool does not read")
        return None, []
    found = []
    for call in re.findall(r"Registry\.SetValue\((.*?)\);", body.group(1), re.S):
        parts = arguments(call)
        if len(parts) != 4 or not parts[3].startswith("RegistryValueKind."):
            raise ValueError("Privatezilla writes a value swisstool does not read: " + call[:80])
        if re.search(r"\w\(", parts[2]):
            continue
        found.append(add(literal(parts[0], consts), literal(parts[1], consts), literal(parts[2], consts), KINDS[parts[3].split(".")[1].upper()]))
    return english[name.group(1)], found


def uncomment(line):
    out, quote = "", None
    for char in line:
        if quote:
            if char == quote:
                quote = None
        elif char in "'\"":
            quote = char
        elif char == "#":
            break
        out += char
    return out.strip()


def tokens(line, names):
    found = []
    for match in re.finditer(r'"((?:[^"`]|`.)*)"|\'((?:[^\']|\'\')*)\'|(\S+)', line):
        if match.group(1) is not None:
            found.append(("text", re.sub(r"\$(\w+)", lambda m: names.get(m.group(1), m.group(0)), match.group(1))))
        elif match.group(2) is not None:
            found.append(("text", match.group(2).replace("''", "'")))
        else:
            word = match.group(3)
            found.append(("text", names[word[1:]]) if word.startswith("$") and word[1:] in names else ("word", word))
    return found


def registry(path):
    match = re.match(r"(?i)^(?:Registry::)?(HKLM|HKCU|HKCR|HKU|HKCC|HKEY_[A-Z_]+):?\\?(.*)$", path)
    if not match:
        return None
    hive = DRIVES.get(match.group(1).upper(), match.group(1).upper())
    return hive + ("\\" + match.group(2) if match.group(2) else "")


def parameters(items, order):
    named, loose, switches = {}, [], set()
    at = 0
    while at < len(items):
        kind, text = items[at]
        if kind == "word" and text.startswith("-") and len(text) > 1 and not re.fullmatch(r"-?\d+", text):
            key = text[1:].lower()
            if key in ("force", "recurse") or key.startswith("ea") or key.startswith("erroraction"):
                switches.add(key)
                at += 1 if key in ("force", "recurse") else 2
                continue
            named[key] = items[at + 1] if at + 1 < len(items) else None
            at += 2
            continue
        loose.append(items[at])
        at += 1
    for key in order:
        if key not in named and loose:
            named[key] = loose.pop(0)
    return named, switches


def value(item, kind):
    if item is None:
        return "", kind or "REG_SZ"
    if kind:
        return item[1], kind
    if item[0] == "word" and re.fullmatch(r"-?\d+", item[1]):
        return item[1], "REG_DWORD"
    return item[1], "REG_SZ"


def statement(line, names, loaded, guarded):
    items = tokens(line, names)
    if not items:
        return []
    verb = items[0][1].lower()
    rest = items[1:]
    if verb in ("set-itemproperty", "new-itemproperty"):
        named, switches = parameters(rest, ("path", "name", "value"))
        key = registry(named["path"][1])
        kind = named.get("type") or named.get("propertytype")
        kind = KINDS[kind[1].upper()] if kind else None
        stated = kind is not None
        data_text, kind = value(named.get("value"), kind)
        command = add(key, named["name"][1], data_text, kind)
        marks = [] if stated else [UNTYPED % kind]
        if verb == "new-itemproperty" and "force" not in switches:
            return ['reg query "%s" /v "%s" >nul 2>&1 || %s' % (key, named["name"][1], command)] + marks
        return [command] + marks
    if verb == "remove-itemproperty":
        named, switches = parameters(rest, ("path", "name"))
        return ['reg delete "%s" /v "%s" /f' % (registry(named["path"][1]), named["name"][1])]
    if verb == "set-item":
        named, switches = parameters(rest, ("path", "value"))
        return [add(registry(named["path"][1]), "", named.get("value", ("text", ""))[1], "REG_SZ")]
    if verb == "remove-item":
        named, switches = parameters(rest, ("path",))
        key = registry(named["path"][1])
        return ['reg delete "%s" /f' % key] if key else []
    if verb in ("set-service", "stop-service"):
        named, switches = parameters(rest, ("name",))
        start = STARTS[named["startuptype"][1].lower()] if verb == "set-service" else 4
        return ['reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, named["name"][1], start)]
    if verb == "get-service" and "|" in [text for kind, text in items]:
        cut = [text for kind, text in items].index("|")
        named, switches = parameters(items[1:cut], ("name",))
        return statement("Set-Service %s %s" % (named["name"][1], " ".join(text for kind, text in items[cut + 2:])), names, loaded, guarded)
    if verb == "reg":
        action = rest[0][1].lower()
        if action == "load":
            loaded.add(rest[1][1].lower().replace("hku\\", "hkey_users\\"))
            return []
        if action == "unload":
            return []
        if any(rest[1][1].lower().startswith(spot) for spot in loaded):
            return []
        return ["reg " + " ".join('"%s"' % text if kind == "text" else text for kind, text in rest)]
    if IGNORED.match(line) or verb in ("if", "}", "{", "foreach") or re.match(r"(?i)^if\s*\(", line):
        return []
    if re.search(r"(?i)\bHK(LM|CU|CR|U|CC)\b:|ItemProperty|-Service\b", line):
        raise ValueError("Privatezilla runs a PowerShell line swisstool does not read: " + line[:80])
    return []


def blocks(lines):
    found, depth, current = [], 0, []
    for line in lines:
        current.append(line)
        depth += line.count("{") - line.count("}")
        if depth <= 0:
            found.append(current)
            current, depth = [], 0
    if current:
        found.append(current)
    return found


def script(lines, names, loaded):
    found, at = [], 0
    while at < len(lines):
        line = lines[at]
        assigned = re.match(r"^\$(\w+)\s*=\s*(\"(?:[^\"]*)\"|'(?:[^']*)')\s*$", line)
        listed = re.match(r"^\$(\w+)\s*=\s*@\(\s*$", line)
        looped = re.match(r"(?i)^foreach\s*\(\s*\$(\w+)\s+in\s+\$(\w+)\s*\)\s*\{\s*$", line)
        if assigned:
            names[assigned.group(1)] = tokens(assigned.group(2), names)[0][1]
        elif listed:
            items = []
            at += 1
            while not lines[at].startswith(")"):
                items += [text for kind, text in tokens(lines[at], names)]
                at += 1
            names[listed.group(1)] = items
        elif looped and isinstance(names.get(looped.group(2)), list):
            depth, body = 1, []
            at += 1
            while True:
                depth += lines[at].count("{") - lines[at].count("}")
                if depth <= 0:
                    break
                body.append(lines[at])
                at += 1
            for item in names[looped.group(2)]:
                found += script(body, dict(names, **{looped.group(1): item}), loaded)
        else:
            inner = re.match(r"(?i)^if\s*\(.*\)\s*\{\s*(.+?)\s*\}?\s*$", line)
            found += statement(inner.group(1) if inner and not inner.group(1).startswith("}") else line, names, loaded, False)
        at += 1
    return found


def functions(text):
    found = {}
    for match in re.finditer(r"(?m)^Function\s+([\w-]+)\s*\{", text):
        depth, at = 1, match.end()
        while depth:
            depth += (text[at] == "{") - (text[at] == "}")
            at += 1
        found[match.group(1)] = text[match.end():at - 1]
    return found


def commands(name, text):
    if name in SETS_AND_TAKES_BACK:
        return []
    if name == DEBLOATER:
        bodies = functions(text)
        text = "\n".join(bodies[part] for part in APPLY)
    lines = [uncomment(line) for line in text.replace("\r\n", "\n").split("\n")]
    return script([line for line in lines if line], {}, set())


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    found = members(data)
    if found is None:
        raise ValueError("this file holds no Privatezilla rule set")
    english = strings(found[LOCALE])
    bat = ["chcp 65001 >nul"]
    for path in sorted(found):
        if path.startswith(SETTINGS) and path.endswith(".cs"):
            name, written = setting(found[path].decode("utf-8-sig").replace("\r\n", "\n"), english)
        elif path.startswith(SCRIPTS) and path.endswith(".ps1"):
            name = path[len(SCRIPTS):-4]
            written = commands(name, found[path].decode("utf-8-sig"))
        else:
            continue
        for command in written:
            if command.startswith(GUESS):
                bat.append(command)
                continue
            bat += [tag(name), command]
            match = re.match(r'reg add "([^"]+)" /v "([^"]+)"', command)
            note = NOTES.get((match.group(1), match.group(2))) if match else None
            bat += [TAG + note] if note else []
    return {"privatezilla.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
