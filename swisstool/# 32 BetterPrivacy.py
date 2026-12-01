import io
import json
import re
import xml.etree.ElementTree as ElementTree
import zipfile

ID = 32
NAME = "BetterPrivacy"
SOURCE = "BetterPrivacy-master.zip"

SCRIPT = "BetterPrivacy.ps1"
CONF = "conf.json"
README = "README.md"
MARK = "PowerShell script to improve your privacy on Windows 10 computers"
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
STARTS = {"automatic": 2, "manual": 3, "disabled": 4}
HIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER"}
KINDS = {"dword": "REG_DWORD", "string": "REG_SZ", "expandstring": "REG_EXPAND_SZ", "qword": "REG_QWORD", "binary": "REG_BINARY", "multistring": "REG_MULTI_SZ"}
SWITCHES = {"force", "recurse", "allusers", "online"}
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
UNTYPED = GUESS + "the program gives no type here, and PowerShell only writes %s when the value does not exist yet"
NOTES = [
    (r'\\CurrentVersion" /v "AdvertisingInfo"', "Windows reads Enabled from the AdvertisingInfo key under this one, not a value named AdvertisingInfo in this key"),
    (r'(?i)\\AppHost\\EnableWebContentEvaluation"', "Windows reads EnableWebContentEvaluation as a value in the AppHost key, not as a key of its own holding Enabled"),
]
NAMED = {
    ("disable defender antimalware service", "SpyNetReporting"): "SpyNetReporting 0 turns off Microsoft MAPS reporting, not the Defender antimalware service",
}
STRING = r'"(?:[^"`]|`.)*"'
CHECKED = re.compile(r'^if \(\$\(\$window\.(chk\w+)\.IsChecked\) -eq \$true(?: -and \$\(\$window\.(txt\w+)\.Text\.Replace\("`r`n",""\)\) -ne "")?\)$')
TEXT = re.compile(r'^\(\(\$window\.(txt\w+)\.Text\.Replace\("`r`n",","\)\)\.Split\(","\) \| Where-Object \{ \$_ -ne "" \}\) \| ForEach-Object \{ \$(\w+)\.Add\(\$_\) \}$')
QUIET = re.compile(r"^(WriteOutput\b.*|throw|\$window\.txtOutput\.Text \| Out-File \$log)$")
UI_LINE = re.compile(r'^(\$window\.\$\w+\.IsEnabled = \$(true|false)|\$i\+\+|\$\w+ = \$window\.Content\.Children\.Name -Like "\w+\*")$')
UI_HEAD = re.compile(r"^(foreach \(\$\w+ in \$\w+\)|if \(\$\(\$window\.\$\w+\.IsChecked -eq \$true\)\)|if \(\$i -eq \$null\)|if \(\[Environment\]::OSVersion\.Version\.Major -ne 10\))$")
CHECKS = re.compile(r'^if \((\$\w+|\$\w+\.Status -eq "Running"|-Not \(Select-String -Path \$\w+ -Pattern ' + STRING + r'\)|\(Test-Path ' + STRING + r' -PathType Container\) -eq \$false|Test-Path (\$\w+|' + STRING + r')(?: -PathType Leaf)?)\)$')
RAW = re.compile(r"^(Get-AppxPackage|Get-AppxProvisionedPackage|Write-Output|Remove-NetFirewallRule|New-NetFirewallRule|Set-Content)\b")


class Worked:
    pass


WORKED = Worked()
UI = Worked()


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
    if SCRIPT not in found or CONF not in found or MARK not in found.get(README, b"").decode("utf-8", "replace"):
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16").replace("\r\n", "\n")
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


def boxes(script):
    found = re.search(r"\[xml\]\$xaml = @'\n(.*?)\n'@", script, re.S)
    if not found:
        raise ValueError("BetterPrivacy shows no window swisstool can read")
    window = ElementTree.fromstring(found.group(1))
    shown = {}
    for element in window.iter():
        if element.tag.endswith("}CheckBox"):
            shown[element.get("Name")] = element.get("Content")
    if not shown:
        raise ValueError("BetterPrivacy shows no settings swisstool can read")
    return shown


def lists(script, conf):
    found = {}
    for var, field, again, box in re.findall(r"\$(\w+) = \$conf\.(\w+)\n\s*\$(\w+) \| ForEach-Object \{\n\s*\$window\.(txt\w+)\.Text \+= \$_\n", script):
        if var != again or field not in conf:
            raise ValueError("BetterPrivacy fills its %s box in a way swisstool does not read" % box)
        text = "".join(item + "\r\n" for item in conf[field])
        found[box] = [part for part in text.replace("\r\n", ",").split(",") if part != ""]
    if not found:
        raise ValueError("BetterPrivacy fills no lists swisstool can read")
    return found


def block(lines, at):
    nodes = []
    while True:
        line = lines[at]
        if line.startswith("}"):
            return nodes, at
        at += 1
        if not line:
            continue
        if line.endswith("@("):
            while lines[at] != ")":
                line += " " + lines[at]
                at += 1
            line += " )"
            at += 1
        if not line.endswith("{"):
            nodes.append(line)
            continue
        body, at = block(lines, at)
        branches = [(line[:-1].rstrip(), body)]
        while lines[at] != "}":
            found = re.match(r"^\} (else|elseif \(.*\)) \{$", lines[at])
            if not found:
                raise ValueError("BetterPrivacy closes a block in a way swisstool does not read: " + lines[at][:80])
            body, at = block(lines, at + 1)
            branches.append((found.group(1), body))
        nodes.append(branches)
        at += 1


def handler(script):
    lines = [line.strip() for line in script.split("\n")]
    start = lines.index("$window.btnRun.add_Click(")
    if lines[start + 1] != "{" or lines[start + 2] != "try {":
        raise ValueError("BetterPrivacy runs its settings in a way swisstool does not read")
    nodes, at = block(lines, start + 3)
    if lines[at] != "}" or not lines[at + 1].startswith("catch"):
        raise ValueError("BetterPrivacy runs its settings in a way swisstool does not read")
    return nodes


def ui(nodes):
    for node in nodes:
        if isinstance(node, str):
            if not (QUIET.match(node) or UI_LINE.match(node)):
                return False
        elif not all((UI_HEAD.match(head) or head == "else") and ui(body) for head, body in node):
            return False
    return True


def text(token, names):
    if not re.fullmatch(STRING, token) or "`" in token:
        raise ValueError("BetterPrivacy gives a text swisstool does not read: " + token[:80])
    worked = []

    def fill(found):
        if found.group(1):
            return "%" + found.group(1) + "%"
        value = names[found.group(2) or found.group(3)]
        if value is WORKED:
            worked.append(True)
            return ""
        return str(value)

    result = re.sub(r"\$env:(\w+)|\$\((\w+)\)|\$(\w+)", fill, token[1:-1])
    return WORKED if worked else result


def value(token, names):
    if token.startswith('"'):
        return text(token, names)
    found = re.fullmatch(r"\$(\w+)(?:\[(\d+)\])?", token)
    if found:
        item = names[found.group(1)]
        return item[int(found.group(2))] if found.group(2) else item
    if re.fullmatch(r"0x[0-9A-Fa-f]+|\d+", token):
        return int(token, 0)
    raise ValueError("BetterPrivacy gives a value swisstool does not read: " + token[:80])


def array(content, names):
    tokens = re.findall(STRING + r"|0x[0-9A-Fa-f]+|\d+|[(),]", content)
    if re.sub(STRING + r"|0x[0-9A-Fa-f]+|\d+|[(),]", "", content).strip():
        raise ValueError("BetterPrivacy builds a list swisstool does not read: " + content[:80])
    found, group = [], None
    for token in tokens:
        if token == "(":
            group = []
        elif token == ")":
            found.append(group[0] if len(group) == 1 else tuple(group))
            group = None
        elif token != ",":
            (found if group is None else group).append(value(token, names))
    return found


def arguments(line):
    tokens = re.findall(STRING + r"|\S+", line)[1:]
    found, loose, at = {}, [], 0
    while at < len(tokens):
        token = tokens[at]
        if re.fullmatch(r"-[A-Za-z]\w*", token):
            name = token[1:].lower()
            if name in SWITCHES or at + 1 == len(tokens) or tokens[at + 1].startswith("-"):
                found[name] = True
                at += 1
            else:
                found[name] = tokens[at + 1]
                at += 2
        else:
            loose.append(token)
            at += 1
    return found, loose


def written(data):
    return str(data).replace("%", "%%").replace('"', '\\"')


class Reader:
    def __init__(self, found):
        self.script = decoded(found[SCRIPT])
        self.shown = boxes(self.script)
        self.lists = lists(self.script, json.loads(decoded(found[CONF])))
        self.drives = {}
        self.out = []

    def settings(self):
        self.run(handler(self.script), {}, None)
        return self.out

    def emit(self, setting, line, marks=None):
        if setting is None:
            raise ValueError("BetterPrivacy makes a change outside its settings: " + line[:80])
        self.out.append((setting, line, list(marks or [])))

    def run(self, nodes, names, setting):
        for node in nodes:
            if isinstance(node, str):
                self.statement(node, names, setting)
            elif not ui([node]):
                self.branch(node, names, setting)

    def quiet(self, branches):
        for head, body in branches:
            if not ui(body):
                raise ValueError("BetterPrivacy changes something when a setting is off, which swisstool does not read: " + head[:80])

    def branch(self, node, names, setting):
        head, body = node[0]
        found = CHECKED.match(head)
        if found:
            self.quiet(node[1:])
            if found.group(1) not in self.shown:
                raise ValueError("BetterPrivacy reads a setting it does not show: " + found.group(1))
            group = any(isinstance(item, list) and CHECKED.match(item[0][0]) for item in body)
            self.run(body, names, None if group else self.shown[found.group(1)])
            return
        found = re.match(r"^foreach \(\$(\w+) in \$(\w+)\)$", head)
        if found:
            if len(node) != 1:
                raise ValueError("BetterPrivacy loops in a way swisstool does not read: " + head[:80])
            for item in names[found.group(2)]:
                self.run(body, dict(names, **{found.group(1): item}), setting)
            return
        if CHECKS.match(head):
            self.quiet(node[1:])
            self.run(body, names, setting)
            return
        raise ValueError("BetterPrivacy checks something swisstool does not read: " + head[:80])

    def key(self, path):
        if path is WORKED:
            return WORKED
        found = re.match(r"^(HK\w+):\\(.+)$", path)
        if not found:
            return None
        drive = found.group(1).upper()
        if drive in HIVES:
            return HIVES[drive] + "\\" + found.group(2)
        if drive in self.drives:
            return self.drives[drive] + "\\" + found.group(2)
        raise ValueError("BetterPrivacy uses a registry drive it has not made: " + path[:80])

    def statement(self, line, names, setting):
        if QUIET.match(line):
            return
        if UI_LINE.match(line):
            found = re.match(r"^\$(\w+) = \$window\.Content\b", line)
            if found:
                names[found.group(1)] = UI
            return
        found = re.match(r"^\$(\w+) = New-Object System\.Collections\.ArrayList$", line)
        if found:
            names[found.group(1)] = []
            return
        found = TEXT.match(line)
        if found:
            names[found.group(2)] += self.lists[found.group(1)]
            return
        found = re.match(r"^\$(\w+) = (Get-Service|Get-AppxPackage) -Name \$(\w+) -ErrorAction SilentlyContinue$", line)
        if found:
            names[found.group(1)] = True
            return
        found = re.match(r"^\$(\w+) = New-Object System\.Security\.Principal\.NTAccount\(\$env:UserName\)$", line)
        if found:
            names[found.group(1)] = WORKED
            return
        found = re.match(r"^\$(\w+) = \$(\w+)\.Translate\(\[System\.Security\.Principal\.SecurityIdentifier\]\)\.Value$", line)
        if found and names[found.group(2)] is WORKED:
            names[found.group(1)] = WORKED
            return
        found = re.match(r"^\$(\w+) = @\((.*)\)$", line)
        if found:
            names[found.group(1)] = array(found.group(2), names)
            return
        found = re.match(r"^\$(\w+) = (" + STRING + r")$", line)
        if found:
            names[found.group(1)] = text(found.group(2), names)
            return
        found = re.match(r"^Stop-Service -Name \$(\w+) -Force$", line)
        if found:
            self.emit(setting, 'reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, names[found.group(1)]))
            return
        found = re.match(r"^Set-Service -Name \$(\w+) -StartupType (\w+)$", line)
        if found:
            if found.group(2).lower() not in STARTS:
                raise ValueError("BetterPrivacy gives a service a start type swisstool does not read: " + found.group(2))
            self.emit(setting, 'reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, names[found.group(1)], STARTS[found.group(2).lower()]))
            return
        if re.match(r'^New-PSDrive -PSProvider Registry -Root "HKEY_CLASSES_ROOT" -Name "HKCR"$', line):
            self.drives["HKCR"] = "HKEY_CLASSES_ROOT"
            return
        if line == 'Remove-PSDrive "HKCR"':
            self.drives.pop("HKCR")
            return
        found = re.match(r"^& (" + STRING + r") (/\w+)$", line)
        if found:
            self.emit(setting, '"%s" %s' % (text(found.group(1), names), found.group(2)))
            return
        verb = line.split()[0].lower()
        if verb == "new-item":
            self.item(line, names, setting)
        elif verb == "new-itemproperty":
            self.property(line, names, setting)
        elif verb == "remove-item":
            self.remove(line, names, setting)
        elif RAW.match(line) and not re.search(r"(?i)\bHK\w*:|Registry::|ItemProperty", line):
            self.emit(setting, "powershell -NoProfile -Command " + line)
        else:
            raise ValueError("BetterPrivacy runs a line swisstool does not read: " + line[:80])

    def item(self, line, names, setting):
        found, loose = arguments(line)
        if loose or set(found) - {"path", "name", "force"}:
            raise ValueError("BetterPrivacy makes a key in a way swisstool does not read: " + line[:80])
        parent, child = self.key(value(found["path"], names)), value(found["name"], names)
        if parent is None:
            raise ValueError("BetterPrivacy makes something outside the registry: " + line[:80])
        if parent is WORKED or child is WORKED:
            return
        self.emit(setting, 'reg add "%s\\%s" /f' % (parent, child))

    def property(self, line, names, setting):
        found, loose = arguments(line)
        if loose or set(found) - {"path", "name", "value", "force", "propertytype", "type"} or "value" not in found:
            raise ValueError("BetterPrivacy writes a value in a way swisstool does not read: " + line[:80])
        place, name, data = self.key(value(found["path"], names)), value(found["name"], names), value(found["value"], names)
        if place is None:
            raise ValueError("BetterPrivacy writes a value outside the registry: " + line[:80])
        if WORKED in (place, name, data):
            return
        given = found.get("propertytype", found.get("type"))
        if given is not None:
            kind = KINDS.get(str(given).strip('"').lower())
            if kind is None:
                raise ValueError("BetterPrivacy writes a registry type swisstool does not read: " + str(given))
        elif isinstance(data, int) and -2 ** 31 <= data < 2 ** 31:
            kind = "REG_DWORD"
        elif isinstance(data, str):
            kind = "REG_SZ"
        else:
            raise ValueError("BetterPrivacy writes a value whose type swisstool cannot read: " + line[:80])
        command = 'reg add "%s" /v "%s" /t %s /d "%s" /f' % (place, name, kind, written(data))
        self.emit(setting, command, [] if given is not None else [UNTYPED % kind])

    def remove(self, line, names, setting):
        found, loose = arguments(line)
        paths = loose + ([found["path"]] if "path" in found else [])
        if len(paths) != 1 or set(found) - {"path", "recurse", "force", "erroraction"}:
            raise ValueError("BetterPrivacy deletes something in a way swisstool does not read: " + line[:80])
        place = self.key(value(paths[0], names))
        if place is WORKED:
            return
        if place is None:
            self.emit(setting, "powershell -NoProfile -Command " + line)
            return
        self.emit(setting, 'reg delete "%s" /f' % place)


def note(line, setting):
    found = []
    for pattern, words in NOTES:
        if re.search(pattern, line):
            found.append(TAG + words)
    named = re.search(r'/v "([^"]+)"', line)
    if named and (setting, named.group(1)) in NAMED:
        found.append(TAG + NAMED[(setting, named.group(1))])
    return found


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no BetterPrivacy script")
    return [(name, line.rstrip(), marks + note(line, name)) for name, line, marks in Reader(found).settings()]


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, marks in settings(data):
        bat += [tag(name), line] + marks
    return {"betterprivacy.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
