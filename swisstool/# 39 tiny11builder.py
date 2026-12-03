import io
import json
import re
import zipfile

ID = 39
NAME = "tiny11builder"
SOURCE = "tiny11builder-winui-preview.zip"

README = "README.md"
MARK = "# Tiny11 Builder"
CATALOG = "src/Tiny11Builder.Core/PolicyCatalog.cs"
OFFLINE = "src/Tiny11Builder.Core/OfflineRegistry.cs"
LANGUAGE = "src/Tiny11Builder.App/Languages/en.json"
MAKER = "tiny11maker.ps1"
CORE_MAKER = "tiny11Coremaker.ps1"
NEEDED = (README, CATALOG, OFFLINE, LANGUAGE, MAKER, CORE_MAKER)
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
PROFILE = GUESS + "the program writes this into the Default user profile of the Windows image it builds, so HKEY_CURRENT_USER stands in for it"
CONTROL_SET = GUESS + "the program writes this into the control set the Windows image starts with, so CurrentControlSet stands in for it"
EVERY_SET = GUESS + "the program writes this into every control set of the Windows image that holds the service, so CurrentControlSet stands in for them"
UNTYPED = GUESS + "the program gives no type here, and PowerShell writes a whole number into the registry as REG_DWORD"
APP_HIVES = {"Software": ("HKEY_LOCAL_MACHINE\\SOFTWARE\\", []), "DefaultUser": ("HKEY_CURRENT_USER\\", [PROFILE]), "System": ("HKEY_LOCAL_MACHINE\\SYSTEM\\", [])}
APP_ROOTS = {"software": "Software", "user": "DefaultUser", "system": "System"}
IMAGE_HIVES = {"zsoftware": ("HKEY_LOCAL_MACHINE\\SOFTWARE", []), "zsystem": ("HKEY_LOCAL_MACHINE\\SYSTEM", []), "zntuser": ("HKEY_CURRENT_USER", [PROFILE]), "zdefault": ("HKEY_USERS\\.DEFAULT", [])}
TYPES = {"REG_DWORD", "REG_SZ"}
LOCAL_ACCOUNT = "Text.LocalAccountSetup"
CORE = "Text.Tiny11Core"
HELPERS = (
    "        & 'reg' 'add' $path '/v' $name '/t' $type '/d' $value '/f' | Out-Null",
    "\t\t& 'reg' 'delete' $path '/f' | Out-Null",
)
MACHINE = "        void Machine(string key, string name, object value) => values.Add(new(PolicyHive.Software, key, name, value));"
USER = "        void User(string key, string name, object value) => values.Add(new(PolicyHive.DefaultUser, key, name, value));"
TYPE_RULE = "            var type = value is int ? 4 : 1;"
CONTROL_RULES = (
    "            current = select?.GetValue(\"Current\") is int c && c is > 0 and < 1000 ? c : 1;",
    "        var controlSet = $\"ControlSet{current:D3}\";",
    "        foreach (var id in recipe.SelectedOptions)",
    "                Set(value.Hive switch { PolicyHive.Software => software, PolicyHive.DefaultUser => user, _ => system },",
    "                    value.Key.Replace(\"{ControlSet}\", controlSet, StringComparison.Ordinal), value.Name, value.Value, log);",
)
ARG = r'(@"[^"]*"|"[^"]*"|\w+)'
VALUE = r'(-?\d+|"[^"]*")'
LIST = r'new\[\] \{ ((?:"[^"]+", )*"[^"]+") \}'
STATEMENTS = [
    ("loop", re.compile(r"^foreach \(var name in " + LIST + r"\) (Machine|User)\(" + ARG + r", name, " + VALUE + r"\);")),
    ("loop_add", re.compile(r"^foreach \(var name in " + LIST + r"\) values\.Add\(new\(PolicyHive\.(\w+), " + ARG + r", name, " + VALUE + r"\)\);")),
    ("call", re.compile(r"^(Machine|User)\(" + ARG + r", " + ARG + r", " + VALUE + r"\);")),
    ("add", re.compile(r"^values\.Add\(new\(PolicyHive\.(\w+), " + ARG + r", " + ARG + r", " + VALUE + r"\)\);")),
    ("break", re.compile(r"^break;")),
]
CONSTANT = re.compile(r'^\s*const string (\w+) = @"([^"]*)";$')
CASE = re.compile(r'^\s*case "([\w-]+)":$')
SET = re.compile(r'^\s*Set\((software|user|system), @"([^"]+)", "([^"]+)", (-?\d+|"[^"]*"), log\);$')
SERVICE_LOOP = re.compile(r'^\s*foreach \(var name in new\[\] \{ ((?:"[^"]+", )*"[^"]+") \}\)$')
SERVICE_SET = '                    Set(system, $@"{control}\\Services\\{name}", "Start", 4, log);'
HEADING = re.compile(r'^\s*Write-(?:Output|Host) "([^"$]+)"(:?)$')
QUOTED = re.compile(r"""\s*(?:'([^']*)'|"([^"$`]*)")""")
TAIL = re.compile(r"^\s*(\| Out-Null|>null)?\s*$")
LEFT = re.compile(r'(?i)\\Uninstall\\Microsoft Edge( Update)?$')
SERVICE_LIST = re.compile(r'^\$servicePaths = @\($')
SERVICE_ITEM = re.compile(r'^"([\w.-]+)",?$')
SERVICE_WRITE = 'Set-ItemProperty -Path "HKLM:\\zSYSTEM\\ControlSet001\\Services\\$path" -Name "Start" -Value 4'
WATCH = re.compile(r"(?i)\breg(\.exe)?'?\s|Registry|ItemProperty|HKLM|HKEY_|Set-Service|\bsc(\.exe)?\s|net\s+stop")
IGNORED = re.compile(r"(?i)^(reg (load|unload) HKLM\\z\w+\b.*|Write-(Output|Host) \".*(registry|Registry).*\"|function (Set|Remove)-RegistryValue \{|Set-ItemProperty -Path \S+ -Name IsReadOnly -Value \$false.*|# Set registry values for Windows Defender services)$")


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
            found = {name[len(root):]: archive.read(name) for name in names if name[len(root):] in NEEDED}
    except zipfile.BadZipFile:
        return None
    if any(name not in found for name in NEEDED) or not found[README].decode("utf-8", "replace").startswith(MARK):
        return None
    return {name: found[name].decode("utf-8-sig").replace("\r\n", "\n") for name in found}


def detect(data):
    return files(data) is not None


def data(text):
    text = text.replace("%", "%%").replace('"', '\\"')
    return text + ("\\" if text.endswith("\\") else "")


def command(key, name, kind, value):
    return 'reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, name, kind, data(value))


def literal(text, constants):
    if text.startswith('@"') or text.startswith('"'):
        return text[text.index('"') + 1:-1]
    if text not in constants:
        raise ValueError("tiny11builder uses a value swisstool does not read: " + text)
    return constants[text]


def typed(value):
    if re.match(r"^-?\d+$", value):
        return "REG_DWORD", value
    return "REG_SZ", value[1:-1]


def app_key(hive, key):
    root, notes = APP_HIVES[hive]
    notes = list(notes)
    if "{ControlSet}" in key:
        if hive != "System" or not key.startswith("{ControlSet}\\"):
            raise ValueError("tiny11builder names a control set swisstool does not read: " + key)
        key = key.replace("{ControlSet}", "CurrentControlSet")
        notes.append(CONTROL_SET)
    if "{" in key or "$" in key:
        raise ValueError("tiny11builder works out a key swisstool does not read: " + key)
    return root + key, notes


class App:
    def __init__(self, found):
        self.catalog = found[CATALOG].split("\n")
        self.offline = found[OFFLINE].split("\n")
        self.titles = json.loads(found[LANGUAGE])["strings"]
        self.out = []

    def title(self, key):
        if key not in self.titles:
            raise ValueError("tiny11builder shows no English name for " + key)
        return self.titles[key]

    def run(self):
        self.policies()
        self.registry()
        return self.out

    def policies(self):
        if MACHINE not in self.catalog or USER not in self.catalog:
            raise ValueError("tiny11builder no longer writes Machine and User policies the way swisstool reads them")
        constants = {}
        chunks = {}
        current = None
        inside = False
        for line in self.catalog:
            found = CONSTANT.match(line)
            if found:
                constants[found.group(1)] = found.group(2)
                continue
            if line.strip() == "switch (id)":
                inside = True
                continue
            if not inside:
                continue
            if line == "        }":
                break
            found = CASE.match(line)
            if found:
                current = found.group(1)
                chunks[current] = []
                continue
            if line.strip() == "" or (line.strip() == "{" and current is None):
                continue
            if current is None:
                raise ValueError("tiny11builder writes a policy outside any option: " + line.strip()[:80])
            chunks[current].append(line.strip())
        if not chunks:
            raise ValueError("tiny11builder has no policy options swisstool can find")
        for option, lines in chunks.items():
            name = self.title("Option.%s.Title" % option)
            text = re.sub(r"\s+", " ", " ".join(lines))
            ended = False
            while text:
                text = text.strip()
                for kind, pattern in STATEMENTS:
                    found = pattern.match(text)
                    if found:
                        break
                else:
                    raise ValueError("tiny11builder writes a policy swisstool does not read: " + text[:80])
                text = text[found.end():]
                if kind == "break":
                    ended = True
                    continue
                if ended:
                    raise ValueError("tiny11builder writes a policy after an option ends: " + found.group(0)[:80])
                if kind == "loop":
                    names, hive, key, value = re.findall(r'"([^"]+)"', found.group(1)), found.group(2), found.group(3), found.group(4)
                    hive = "Software" if hive == "Machine" else "DefaultUser"
                elif kind == "loop_add":
                    names, hive, key, value = re.findall(r'"([^"]+)"', found.group(1)), found.group(2), found.group(3), found.group(4)
                elif kind == "call":
                    hive = "Software" if found.group(1) == "Machine" else "DefaultUser"
                    key, names, value = found.group(2), [literal(found.group(3), constants)], found.group(4)
                else:
                    hive, key, names, value = found.group(1), found.group(2), [literal(found.group(3), constants)], found.group(4)
                if hive not in APP_HIVES:
                    raise ValueError("tiny11builder writes into a hive swisstool does not read: " + hive)
                where, notes = app_key(hive, literal(key, constants))
                kind_, text_value = typed(value)
                for value_name in names:
                    self.out.append((name, command(where, value_name, kind_, text_value), notes))
            if not ended:
                raise ValueError("tiny11builder leaves the %s option without a break" % option)

    def registry(self):
        lines = self.offline
        if TYPE_RULE not in lines or any(rule not in lines for rule in CONTROL_RULES):
            raise ValueError("tiny11builder no longer writes offline registry values the way swisstool reads them")
        start = lines.index("    public void Apply(string mountDirectory, BuildRecipe recipe, Action<string> log)")
        end = lines.index("    public void ApplySetupBypass(string mountDirectory, Action<string> log)")
        name = None
        services = None
        for line in lines[start:end]:
            text = line.strip()
            if line in CONTROL_RULES:
                continue
            if text == "if (recipe.PreferLocalAccount)":
                name = self.title(LOCAL_ACCOUNT)
                continue
            if text == "if (recipe.Flavor == BuildFlavor.Core)":
                name = self.title(CORE)
                continue
            found = SERVICE_LOOP.match(line)
            if found:
                services = re.findall(r'"([^"]+)"', found.group(1))
                continue
            if line == SERVICE_SET:
                if services is None or name != self.title(CORE):
                    raise ValueError("tiny11builder turns services off in a way swisstool does not read")
                for service in services:
                    key = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\" + service
                    self.out.append((name, 'reg query "%s" >nul 2>&1 && reg add "%s" /v "Start" /t REG_DWORD /d "4" /f' % (key, key), [EVERY_SET]))
                services = None
                continue
            found = SET.match(line)
            if found:
                if name is None:
                    raise ValueError("tiny11builder writes a value swisstool cannot name: " + text[:80])
                where, notes = app_key(APP_ROOTS[found.group(1)], found.group(2))
                kind, value = typed(found.group(4))
                self.out.append((name, command(where, found.group(3), kind, value), notes))
                continue
            if re.search(r"\bSet\(|SetValue|DeleteSubKey|DeleteKeyTree", text):
                raise ValueError("tiny11builder writes a value swisstool does not read: " + text[:80])
        bypass = lines[end:end + 12]
        if not any('PolicyCatalog.ForOption("hardware-bypass").Where(v => v.Hive == PolicyHive.System)' in line for line in bypass):
            raise ValueError("tiny11builder bypasses setup checks in a way swisstool does not read")


def image_key(path):
    path = re.sub(r"(?i)^(HKLM:?|HKEY_LOCAL_MACHINE)\\", "", path)
    head, _, rest = path.partition("\\")
    if head.lower() not in IMAGE_HIVES or not rest:
        raise ValueError("tiny11builder writes into a hive swisstool does not read: " + path[:80])
    root, notes = IMAGE_HIVES[head.lower()]
    return root + "\\" + rest, list(notes)


class Maker:
    def __init__(self, text, file):
        self.lines = text.split("\n")
        self.file = file
        self.out = []

    def arguments(self, text):
        found = []
        while text.strip() and not TAIL.match(text):
            match = QUOTED.match(text)
            if not match:
                raise ValueError("%s passes an argument swisstool does not read: %s" % (self.file, text.strip()[:80]))
            found.append(match.group(1) if match.group(1) is not None else match.group(2))
            text = text[match.end():]
        return found

    def run(self):
        if self.file == MAKER and any(helper not in self.lines for helper in HELPERS):
            raise ValueError("tiny11maker.ps1 no longer writes the registry the way swisstool reads it")
        name = None
        services = None
        at = 0
        while at < len(self.lines):
            text = self.lines[at].strip()
            at += 1
            if text in (helper.strip() for helper in HELPERS):
                continue
            found = HEADING.match(text)
            if found:
                name = found.group(1) + found.group(2)
                continue
            if SERVICE_LIST.match(text):
                services = []
                while self.lines[at].strip() != ")":
                    item = SERVICE_ITEM.match(self.lines[at].strip())
                    if not item:
                        raise ValueError(self.file + " lists a service swisstool does not read: " + self.lines[at].strip()[:80])
                    services.append(item.group(1))
                    at += 1
                at += 1
                continue
            if text == "foreach ($path in $servicePaths) {":
                if services is None or self.lines[at].strip() != SERVICE_WRITE or self.lines[at + 1].strip() != "}":
                    raise ValueError(self.file + " turns services off in a way swisstool does not read")
                for service in services:
                    key, notes = image_key("HKLM\\zSYSTEM\\ControlSet001\\Services\\" + service)
                    self.emit(name, 'reg query "%s" >nul 2>&1 && reg add "%s" /v "Start" /t REG_DWORD /d "4" /f' % (key, key), notes + [UNTYPED])
                at += 2
                continue
            if text.startswith("Set-RegistryValue "):
                parts = self.arguments(text[len("Set-RegistryValue"):])
                if len(parts) != 4:
                    raise ValueError(self.file + " sets a value swisstool does not read: " + text[:80])
                self.add(name, parts[0], parts[1], parts[2], parts[3])
                continue
            if text.startswith("Remove-RegistryValue "):
                parts = self.arguments(text[len("Remove-RegistryValue"):])
                if len(parts) != 1:
                    raise ValueError(self.file + " removes a key swisstool does not read: " + text[:80])
                self.delete(name, parts[0])
                continue
            if text.startswith("& 'reg' "):
                parts = self.arguments(text[1:])
                if parts[:2] == ["reg", "add"] and len(parts) == 10 and [parts[3], parts[5], parts[7], parts[9]] == ["/v", "/t", "/d", "/f"]:
                    self.add(name, parts[2], parts[4], parts[6], parts[8])
                    continue
                if parts[:2] == ["reg", "delete"] and len(parts) == 4 and parts[3] == "/f":
                    self.delete(name, parts[2])
                    continue
                raise ValueError(self.file + " runs reg in a way swisstool does not read: " + text[:80])
            if text.startswith("reg delete "):
                parts = self.arguments(text[len("reg delete"):].replace(" /f", " '/f'"))
                if len(parts) != 2 or parts[1] != "/f":
                    raise ValueError(self.file + " runs reg in a way swisstool does not read: " + text[:80])
                self.delete(name, parts[0])
                continue
            if WATCH.search(text) and not IGNORED.match(text) and not text.startswith("#"):
                raise ValueError(self.file + " touches the registry in a way swisstool does not read: " + text[:80])
        return self.out

    def add(self, name, path, value_name, kind, value):
        if kind not in TYPES:
            raise ValueError("%s writes a type swisstool does not read: %s" % (self.file, kind))
        key, notes = image_key(path)
        if kind == "REG_DWORD" and not re.match(r"^\d+$", value):
            raise ValueError("%s writes a DWORD swisstool does not read: %s" % (self.file, value))
        self.emit(name, command(key, value_name, kind, value), notes)

    def delete(self, name, path):
        if LEFT.search(path):
            return
        key, notes = image_key(path)
        self.emit(name, 'reg delete "%s" /f' % key, notes)

    def emit(self, name, line, notes):
        if name is None:
            raise ValueError(self.file + " makes a change before any heading: " + line[:80])
        self.out.append((name, line, notes))


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no tiny11builder project")
    out = App(found).run()
    for file in (MAKER, CORE_MAKER):
        out += Maker(found[file], file).run()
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
    return {"tiny11builder.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
