import csv
import io
import re
import zipfile
import xml.etree.ElementTree as ElementTree

ID = 28
NAME = "private-secure-windows"
SOURCE = "private-secure-windows-main.zip"

SCRIPT = "Install.ps1"
LIST = "Lists/SettingsOverview.xlsx"
TEMPLATES = "Templates/"
MARK = "Applies a Windows privacy and security configuration baseline to local group policy."
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
POLICY_HIVES = {"machine": "HKEY_LOCAL_MACHINE", "user": "HKEY_CURRENT_USER"}
TEXT_HIVES = {"computer": "HKEY_LOCAL_MACHINE", "user": "HKEY_CURRENT_USER"}
TEMPLATE_HIVES = {"machine": "HKEY_LOCAL_MACHINE"}
SHORT_HIVES = {"HKEY_LOCAL_MACHINE": "HKLM", "HKEY_CURRENT_USER": "HKCU"}
POLICY_KINDS = {0: "REG_NONE", 1: "REG_SZ", 2: "REG_EXPAND_SZ", 3: "REG_BINARY", 4: "REG_DWORD", 7: "REG_MULTI_SZ", 11: "REG_QWORD"}
TEXT_KINDS = {"DWORD": "REG_DWORD", "QWORD": "REG_QWORD", "SZ": "REG_SZ", "EXSZ": "REG_EXPAND_SZ", "MULTISZ": "REG_MULTI_SZ", "BINARY": "REG_BINARY"}
TEMPLATE_KINDS = {1: "REG_SZ", 2: "REG_EXPAND_SZ", 3: "REG_BINARY", 4: "REG_DWORD", 7: "REG_MULTI_SZ"}
STARTS = {2, 3, 4}
ACCOUNTS = {
    "MinimumPasswordLength": "/minpwlen",
    "MaximumPasswordAge": "/maxpwage",
    "MinimumPasswordAge": "/minpwage",
    "PasswordHistorySize": "/uniquepw",
    "LockoutBadCount": "/lockoutthreshold",
    "ResetLockoutCount": "/lockoutwindow",
    "LockoutDuration": "/lockoutduration",
}
UNWRITABLE = {"LSAAnonymousNameLookup", "ClearTextPassword", "PasswordComplexity", "AllowAdministratorLockout"}
AUDITS = {0: ("disable", "disable"), 1: ("enable", "disable"), 2: ("disable", "enable"), 3: ("enable", "enable")}
BUILD = "for /f \"tokens=3\" %%B in ('reg query \"HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\" /v \"CurrentBuild\" 2^>nul ^| findstr \"REG_SZ\"') do "
TESTS = {"ge": "GEQ", "gt": "GTR", "le": "LEQ", "lt": "LSS", "eq": "EQU", "ne": "NEQ"}
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
POLICY = GUESS + "the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its registry.pol file"
TEXT = GUESS + "the program sets this through Local Group Policy with LGPO.exe, so the reg command was worked out from its LGPO text file"
TEMPLATE = GUESS + "the program sets this through a security template with LGPO.exe, so the reg command was worked out from its GptTmpl.inf file"
ACCOUNT = GUESS + "the program sets this through a security template with LGPO.exe, so the net accounts command was worked out from its GptTmpl.inf file"
AUDIT = GUESS + "the program sets this through Local Group Policy with LGPO.exe, so the auditpol command was worked out from its audit.csv file"
WRITES = re.compile(r"(?i)\b((New|Set|Remove|Clear|Rename)-ItemProperty|(New|Remove|Set)-Item|(Set|Stop|New|Remove)-Service|reg(\.exe)?\s+(add|delete|import)|bcdedit|auditpol|secedit|setx|netsh|sc\.exe|Disable-\w+|Enable-\w+)\b")
KNOWN = re.compile(r"(?i)^\s*(Get-AppxProvisionedPackage .*Remove-AppxProvisionedPackage|Get-AppxPackage .*\| Remove-AppxPackage$|Copy-Item -Force -Path \.\\Templates\\|LogA \(SCHTASKS\.EXE /Change )")
SHEET = "{http://schemas.openxmlformats.org/spreadsheetml/2006/main}"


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
    if SCRIPT not in found or LIST not in found or MARK not in found[SCRIPT].decode("utf-8", "replace"):
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16").replace("\r\n", "\n")
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


def local(tag):
    return tag.rsplit("}", 1)[-1]


def cleaned(text):
    found = []
    for line in re.sub(r"_x([0-9A-Fa-f]{4})_", lambda part: chr(int(part.group(1), 16)), text).replace("\r", "\n").split("\n"):
        name = line.split(" --> ", 1)[0].strip()
        if name and name not in found:
            found.append(name)
    return found


def column(cell):
    letters = re.match(r"[A-Z]+", cell).group(0)
    number = 0
    for letter in letters:
        number = number * 26 + ord(letter) - 64
    return number - 1


def sheets(raw):
    with zipfile.ZipFile(io.BytesIO(raw)) as book:
        shared = []
        if "xl/sharedStrings.xml" in book.namelist():
            for item in ElementTree.fromstring(book.read("xl/sharedStrings.xml")):
                shared.append("".join(part.text or "" for part in item.iter(SHEET + "t")))
        rows = []
        for name in sorted(name for name in book.namelist() if re.fullmatch(r"xl/worksheets/sheet\d+\.xml", name)):
            table = []
            for row in ElementTree.fromstring(book.read(name)).iter(SHEET + "row"):
                cells = {}
                for cell in row.iter(SHEET + "c"):
                    value = cell.find(SHEET + "v")
                    if cell.get("t") == "s" and value is not None:
                        text = shared[int(value.text)]
                    elif cell.get("t") == "inlineStr":
                        text = "".join(part.text or "" for part in cell.iter(SHEET + "t"))
                    else:
                        text = value.text if value is not None and value.text else ""
                    cells[column(cell.get("r"))] = text
                table.append([cells.get(spot, "") for spot in range(max(cells) + 1)] if cells else [])
            if not table or table[0][2:6] != ["Policy Setting Name", "Policy Type", "Policy Group or Registry Key", "Policy Setting"]:
                raise ValueError("private-secure-windows holds a settings list swisstool cannot read: " + name)
            rows += [row + [""] * (6 - len(row)) for row in table[1:]]
        return rows


def listed(found):
    names = {}
    for row in sheets(found[LIST]):
        kind, group, setting = row[3], row[4], row[5]
        if kind in SHORT_HIVES.values():
            spot = (kind, group.strip("\\").lower(), setting.lower())
        elif kind == "Security Template":
            spot = (group.lower(), setting.strip('"').lower())
        elif kind == "Audit Policy":
            spot = ("audit", setting.lower())
        else:
            raise ValueError("private-secure-windows lists a setting of a kind swisstool cannot read: " + kind)
        for name in cleaned(row[2]):
            names.setdefault(spot, [])
            if name not in names[spot]:
                names[spot].append(name)
    return names


def templates(found):
    names = {}
    for path in sorted(path for path in found if path.startswith(TEMPLATES) and path.count("/") == 1 and path.lower().endswith(".admx")):
        strings = {}
        language = TEMPLATES + "en-US/" + path[len(TEMPLATES):-5] + ".adml"
        if language not in found:
            raise ValueError("private-secure-windows holds a template with no English text: " + path)
        for item in ElementTree.fromstring(found[language]).iter():
            if local(item.tag) == "string":
                strings[item.get("id")] = item.text or ""
        for policy in ElementTree.fromstring(found[path]).iter():
            if local(policy.tag) != "policy":
                continue
            shown = re.fullmatch(r"\$\(string\.([^)]+)\)", policy.get("displayName", ""))
            if not shown or shown.group(1) not in strings:
                raise ValueError("private-secure-windows holds a policy with no English name in " + path)
            hives = {"Machine": ["HKLM"], "User": ["HKCU"], "Both": ["HKLM", "HKCU"]}[policy.get("class")]
            values = [(policy.get("key"), policy.get("valueName"))]
            values += [(part.get("key") or policy.get("key"), part.get("valueName")) for part in policy.iter() if part is not policy and part.get("valueName")]
            for hive in hives:
                for key, value in values:
                    if value:
                        names.setdefault((hive, key.strip("\\").lower(), value.lower()), [])
                        if strings[shown.group(1)] not in names[(hive, key.strip("\\").lower(), value.lower())]:
                            names[(hive, key.strip("\\").lower(), value.lower())].append(strings[shown.group(1)])
    return names


def policies(raw):
    if raw[:8] != b"PReg\x01\x00\x00\x00":
        raise ValueError("private-secure-windows holds a registry.pol file swisstool cannot read")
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
            raise ValueError("private-secure-windows holds a registry.pol file swisstool cannot read")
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
        return data.decode("utf-16-le").rstrip("\x00").split("\x00")
    if kind in ("REG_DWORD", "REG_QWORD"):
        return int.from_bytes(data, "little")
    return bytes(data)


def written(kind, data):
    if isinstance(data, bytes):
        return data.hex()
    if isinstance(data, int):
        return str(data & (0xFFFFFFFFFFFFFFFF if kind == "REG_QWORD" else 0xFFFFFFFF))
    if isinstance(data, list):
        data = "\\0".join(data)
    if "\\" + '"' in data or data.endswith("\\") or "\n" in data or "\x00" in data:
        raise ValueError("private-secure-windows writes a value swisstool cannot quote: " + data[:80])
    return data.replace("%", "%%").replace('"', '\\"')


def target(name):
    return "/ve" if name == "" else '/v "%s"' % name


def condition(tests):
    if not tests:
        return ""
    return BUILD + "".join("if %%%%B %s %d " % test for test in tests)


def frames(script):
    script = re.sub(r'(?s)@"\n.*?\n"@', '""', re.sub(r"(?s)<#.*?#>", "", script)).replace("`\n", " ")
    found, stack = [], []
    for raw in script.split("\n"):
        line = re.sub(r"\s+#.*$|^\s*#.*$", "", raw)
        pieces = re.split(r'("(?:[^"`]|`.)*"|\'[^\']*\')', line)
        flat = "".join(piece if index % 2 else re.sub(r"[{}]", lambda brace: "\x01" if brace.group() == "{" else "\x02", piece) for index, piece in enumerate(pieces))
        for part in re.split(r"([\x01\x02])", flat):
            if part == "\x01":
                stack.append(opened(found.pop() if found and found[-1][0] == "head" else ("head", "", list(stack))))
            elif part == "\x02":
                if not stack:
                    raise ValueError("private-secure-windows has a bracket in Install.ps1 that is never opened")
                stack.pop()
            elif part.strip():
                found.append(("head", part.strip(), list(stack)) if re.match(r"(?i)^(if|foreach|function|else|elseif)\b", part.strip()) else ("line", part.strip(), list(stack)))
    return [item for item in found if item[0] == "line"]


def opened(head):
    text = head[1]
    build = re.fullmatch(r"(?i)if \(\$OSVersion\.Version\.Build -(ge|gt|le|lt|eq|ne) (\d+)\)", text)
    if build:
        return ("build", (TESTS[build.group(1).lower()], int(build.group(2))))
    if re.fullmatch(r"(?i)if \(\$Level -(in|eq) .+\)", text):
        return ("level", None)
    loop = re.fullmatch(r"(?i)foreach \(\$(\w+) in \$(\w+)\)", text)
    if loop:
        return ("loop", (loop.group(1).lower(), loop.group(2).lower()))
    flag = re.fullmatch(r"(?i)if \(\$(\w+)\)", text)
    if flag:
        return ("flag", flag.group(1).lower())
    return ("other", text)


def tests(stack):
    return [frame[1] for frame in stack if frame[0] == "build"]


def plan(found):
    script = decoded(found[SCRIPT])
    paths = {name.lower(): path for name, path in re.findall(r'(?m)^\s*\$(\w+)\s*=\s*"(\.\\GPOs\\[^"]+)"\s*$', script)}
    lists, flags, steps, message = {"gpos": [], "deltas": []}, {}, [], None
    for kind, text, stack in frames(script):
        added = re.fullmatch(r"(?i)\$(GPOs|Deltas) \+= \$(\w+)", text)
        flag = re.fullmatch(r"(?i)\$(\w+) = \$true", text)
        shown = re.fullmatch(r'(?i)LogAndShowProgress "([^"]*)"(?: \$Logfile)?', text)
        run = re.fullmatch(r'(?i)RunLGPO "/v /(\w) `"\$(\w+)((?:\\[^`"]+)*)`""', text)
        if added or flag or run:
            if any(frame[0] == "other" for frame in stack):
                raise ValueError("private-secure-windows applies a policy under a check swisstool does not read: " + text[:80])
        if added:
            if added.group(2).lower() not in paths:
                raise ValueError("private-secure-windows adds a policy swisstool cannot place: " + text[:80])
            lists[added.group(1).lower()].append((paths[added.group(2).lower()], tests(stack)))
        elif flag:
            flags[flag.group(1).lower()] = tests(stack)
        elif shown:
            message = shown.group(1)
        elif run:
            steps += step(run, stack, paths, lists, flags, message)
        elif re.match(r"(?i)RunLGPO\b", text):
            if not re.fullmatch(r'(?i)RunLGPO "/v( /e \w+)+"\s*', text):
                raise ValueError("private-secure-windows runs LGPO.exe in a way swisstool does not read: " + text[:80])
        elif WRITES.search(text) and not KNOWN.match(text):
            raise ValueError("private-secure-windows changes a setting in Install.ps1 that swisstool does not read: " + text[:80])
    return steps


def step(run, stack, paths, lists, flags, message):
    option, variable, rest = run.group(1).lower(), run.group(2).lower(), run.group(3)
    loops = [frame[1] for frame in stack if frame[0] == "loop"]
    marks = [frame[1] for frame in stack if frame[0] == "flag"]
    if message is None:
        raise ValueError("private-secure-windows runs LGPO.exe before it shows any message")
    if loops and loops[-1][0] == variable and not rest:
        source = {"gpos": "gpos", "deltas": "deltas"}.get(loops[-1][1])
        if source is None:
            raise ValueError("private-secure-windows runs LGPO.exe over a list swisstool cannot place")
        return [(option, path, checks, message.replace("$" + variable, path).replace("$" + variable.upper(), path)) for path, checks in lists[source]]
    if variable not in paths:
        raise ValueError("private-secure-windows runs LGPO.exe on a file swisstool cannot place: $" + variable)
    checks = tests(stack) + [test for mark in marks for test in flags.get(mark, [])]
    if any(mark not in flags for mark in marks):
        raise ValueError("private-secure-windows runs LGPO.exe under a switch swisstool cannot place")
    path = paths[variable] + rest
    shown = re.sub(r"(?i)\$" + variable + r"\b", lambda part: paths[variable], message)
    return [(option, path, checks, shown)]


def place(path):
    return path.replace("\\", "/").lstrip("./").rstrip("/")


def lgpo_text(raw):
    lines = decoded(raw).split("\n")
    found, at, name = [], 0, None
    while at < len(lines):
        line = lines[at].strip()
        if line.startswith(";"):
            name = line[1:].strip() if at + 1 < len(lines) and lines[at + 1].strip().lower() in TEXT_HIVES else None
            at += 1
        elif not line:
            at += 1
        elif line.lower() in TEXT_HIVES and at + 3 < len(lines):
            found.append((TEXT_HIVES[line.lower()], lines[at + 1].strip(), lines[at + 2].strip(), lines[at + 3].strip(), name))
            at += 4
        else:
            raise ValueError("private-secure-windows holds an LGPO text file swisstool cannot read: " + line[:80])
    return found


def sections(raw):
    found, current = {}, None
    for line in decoded(raw).split("\n"):
        line = line.strip()
        heading = re.fullmatch(r"\[(.+)\]", line)
        if heading:
            current = found.setdefault(heading.group(1), [])
        elif line and current is not None:
            current.append(line)
    return found


class Reader:
    def __init__(self, found):
        self.found = found
        self.listed = listed(found)
        self.templates = templates(found)
        self.lower = {path.lower(): path for path in found}
        self.out = []

    def name(self, spot, message, own=None):
        if own:
            return [own]
        if spot in self.listed:
            return self.listed[spot]
        if spot in self.templates:
            return self.templates[spot]
        return [message]

    def emit(self, names, line, notes, checks):
        self.out.append((names, condition(checks) + line, notes))

    def registry(self, hive, key, name, kind, value, notes, checks, message, own=None):
        key = hive + "\\" + key.strip("\\")
        short = SHORT_HIVES[hive]
        if kind == "delete":
            spot = (short, key.split("\\", 1)[1].lower(), name.lower())
            self.emit(self.name(spot, message, own), 'reg delete "%s" %s /f' % (key, target(name)), notes, checks)
        elif kind == "delvals":
            spot = (short, key.split("\\", 1)[1].lower(), "[[[delete all values]]]")
            self.emit(self.name(spot, message, own), 'reg delete "%s" /va /f' % key, notes, checks)
        else:
            spot = (short, key.split("\\", 1)[1].lower(), name.lower())
            self.emit(self.name(spot, message, own), 'reg add "%s" %s /t %s /d "%s" /f' % (key, target(name), kind, written(kind, value)), notes, checks)

    def read(self, path):
        found = self.lower.get(path.lower())
        if found is None:
            raise ValueError("private-secure-windows applies a file it does not hold: " + path)
        return self.found[found]

    def gpo(self, folder, checks, message):
        base = place(folder).lower() + "/"
        inside = sorted(path for path in self.found if path.lower().startswith(base))
        if not inside:
            raise ValueError("private-secure-windows applies a policy folder it does not hold: " + folder)
        for path in inside:
            rest = path[len(base):].lower()
            if rest in ("machine/registry.pol", "user/registry.pol"):
                hive = POLICY_HIVES[rest.split("/")[0]]
                for key, name, kind, data in policies(self.found[path]):
                    self.policy(hive, key, name, kind, data, checks, message)
            elif rest == "machine/microsoft/windows nt/secedit/gpttmpl.inf":
                self.template(self.found[path], checks, message)
            elif rest == "machine/microsoft/windows nt/audit/audit.csv":
                self.audit(self.found[path], checks, message)
            elif rest not in ("machine/comment.cmtx", "user/comment.cmtx", "machine/machine.txt", "user/user.txt"):
                raise ValueError("private-secure-windows holds a policy file swisstool does not read: " + path)

    def policy(self, hive, key, name, kind, data, checks, message):
        if name.lower().startswith("**del."):
            return self.registry(hive, key, name[6:], "delete", None, [POLICY], checks, message)
        if name.lower() == "**delvals.":
            return self.registry(hive, key, "", "delvals", None, [POLICY], checks, message)
        if name.startswith("**"):
            raise ValueError("private-secure-windows holds a policy entry swisstool does not read: " + name)
        given = POLICY_KINDS.get(kind)
        if given is None:
            raise ValueError("private-secure-windows holds a policy type swisstool cannot read: %d" % kind)
        self.registry(hive, key, name, given, policy_data(given, data), [POLICY], checks, message)

    def text(self, raw, checks, message):
        for hive, key, name, value, own in lgpo_text(raw):
            if value == "DELETE":
                self.registry(hive, key, name, "delete", None, [TEXT], checks, message, own)
                continue
            if value == "DELETEALLVALUES":
                self.registry(hive, key, "", "delvals", None, [TEXT], checks, message, own)
                continue
            kind, _, data = value.partition(":")
            given = TEXT_KINDS.get(kind.upper())
            if given is None or not _:
                raise ValueError("private-secure-windows holds an LGPO text value swisstool cannot read: " + value[:80])
            if given in ("REG_DWORD", "REG_QWORD"):
                if not re.fullmatch(r"\d+", data):
                    raise ValueError("private-secure-windows holds an LGPO number swisstool cannot read: " + value[:80])
                data = int(data)
            elif given == "REG_MULTI_SZ":
                data = data.split("\\0")
            elif given == "REG_BINARY":
                data = bytes.fromhex(data)
            self.registry(hive, key, name, given, data, [TEXT], checks, message, own)

    def template(self, raw, checks, message):
        found = sections(raw)
        for section in found:
            if section not in ("Unicode", "Version", "System Access", "Service General Setting", "Registry Values", "Privilege Rights"):
                raise ValueError("private-secure-windows holds a security template section swisstool does not read: " + section)
        for line in found.get("System Access", []):
            setting, _, value = (part.strip() for part in line.partition("="))
            if setting in UNWRITABLE:
                continue
            if setting not in ACCOUNTS or not re.fullmatch(r"\d+", value):
                raise ValueError("private-secure-windows sets an account policy swisstool cannot write: " + line[:80])
            self.emit(self.name(("system access", setting.lower()), message), "net accounts %s:%s" % (ACCOUNTS[setting], value), [ACCOUNT], checks)
        for line in found.get("Service General Setting", []):
            parts = next(csv.reader([line]))
            if len(parts) != 3 or not parts[1].isdigit() or int(parts[1]) not in STARTS or parts[2]:
                raise ValueError("private-secure-windows sets a service in a way swisstool cannot write: " + line[:80])
            spot = ("service general setting", parts[0].lower())
            self.emit(self.name(spot, message), 'reg add "%s%s" /v "Start" /t REG_DWORD /d "%s" /f' % (SERVICES, parts[0], parts[1]), [TEMPLATE], checks)
        for line in found.get("Registry Values", []):
            path, _, value = line.partition("=")
            hive, _, rest = path.partition("\\")
            key, _, name = rest.rpartition("\\")
            kind, _, data = value.partition(",")
            given = TEMPLATE_KINDS.get(int(kind)) if kind.isdigit() else None
            if hive.lower() not in TEMPLATE_HIVES or given is None or not key:
                raise ValueError("private-secure-windows holds a security template value swisstool cannot read: " + line[:80])
            if given in ("REG_DWORD",):
                if not re.fullmatch(r"\d+", data):
                    raise ValueError("private-secure-windows holds a security template number swisstool cannot read: " + line[:80])
                data = int(data)
            elif given == "REG_MULTI_SZ":
                data = [part.strip('"') for part in next(csv.reader([data]))] if data else []
            elif given == "REG_BINARY":
                data = bytes(int(part) for part in data.split(",")) if data else b""
            else:
                if not (len(data) >= 2 and data.startswith('"') and data.endswith('"')):
                    raise ValueError("private-secure-windows holds a security template text swisstool cannot read: " + line[:80])
                data = data[1:-1]
            self.registry(TEMPLATE_HIVES[hive.lower()], key, name, given, data, [TEMPLATE], checks, message)

    def audit(self, raw, checks, message):
        rows = list(csv.reader(io.StringIO(decoded(raw))))
        if not rows or rows[0] != ["Machine Name", "Policy Target", "Subcategory", "Subcategory GUID", "Inclusion Setting", "Exclusion Setting", "Setting Value"]:
            raise ValueError("private-secure-windows holds an audit.csv file swisstool cannot read")
        for row in rows[1:]:
            if not row:
                continue
            if len(row) != 7 or row[1] != "System" or not re.fullmatch(r"\{[0-9a-fA-F-]{36}\}", row[3]) or not row[6].isdigit() or int(row[6]) not in AUDITS:
                raise ValueError("private-secure-windows holds an audit setting swisstool cannot write: " + ",".join(row)[:80])
            success, failure = AUDITS[int(row[6])]
            spot = ("audit", re.sub(r"(?i)^Audit ", "", row[2]).lower())
            self.emit(self.name(spot, message), 'auditpol /set /subcategory:"%s" /success:%s /failure:%s' % (row[3], success, failure), [AUDIT], checks)

    def run(self):
        for option, path, checks, message in plan(self.found):
            if option == "g":
                self.gpo(path, checks, message)
            elif option == "t":
                self.text(self.read(place(path)), checks, message)
            elif option == "s":
                self.template(self.read(place(path)), checks, message)
            else:
                raise ValueError("private-secure-windows runs LGPO.exe with an option swisstool does not read: /" + option)
        return self.out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no private-secure-windows project")
    return Reader(found).run()


def tag(names):
    line = "# " + "; ".join(re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%") for name in names)
    if re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line[:120])
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for names, line, notes in settings(data):
        bat += [tag(names), line] + notes
    return {"private_secure_windows.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
