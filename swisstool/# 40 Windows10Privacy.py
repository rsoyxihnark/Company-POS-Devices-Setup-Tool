import io
import re
import zipfile

ID = 40
NAME = "Windows10Privacy"
SOURCE = "Windows10Privacy-master.zip"

README = "README.md"
MARK = "# Windows10Privacy\n"
PROJECT = "Windows 10 Privacy Utility.csproj"
FORM = "MainForm.cs"
DESIGNER = "MainForm.Designer.cs"
RESOURCES = "EmbResources.resx"
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
UNTYPED = GUESS + "the program gives no type here, and .NET writes a whole number into the registry as REG_DWORD"
FOUND = GUESS + "the program looks this start menu cache key up by part of its name as it runs, so the command looks it up the same way and deletes every key it finds"
NOTES = {
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\Windows Search", "DeviceHistoryEnabled"): "Windows reads DeviceHistoryEnabled under HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Search, and no policy uses it under this key",
}
KINDS = {"DWord": "REG_DWORD", "String": "REG_SZ"}
BASES = {"LocalMachine": "HKEY_LOCAL_MACHINE", "CurrentUser": "HKEY_CURRENT_USER"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
PRESET = "btnMinimal_Click"
APPLY = "btnApplyChanges_Click"
READ = {"btnApplyChanges_Click", "btnResPhotoV_Click", "ApplyRegistry", "btnUnPin_Click", "btnResStart_Click", "StartManagement", "btnQuickAccessEn_Click", "btnQuickAccessDis_Click", "LoadFromXml", "btnMinimal_Click"}
LEFT = {
    "btnUninstOneDrive_Click": "OneDriveSetup.exe",
    "btnUnPhotoV_Click": "EmbResources.Undo_Restore_Windows_Photo_Viewer_ALL_USERS",
    "btnUninstEdge_Click": "Directory.Move",
    "btnUninstall_Click": "RunAppUninstaller",
    "RunAppUninstaller": "remove-appxpackage",
    "btnPUninstall_Click": "RunPAppUninstaller",
    "RunPAppUninstaller": "remove-appxProvisionedpackage",
    "gitURL_LinkClicked": "Process.Start",
}
QUIET = {
    "MainForm", "CheckAdmin", "btnRefresh_Click", "btnMvRight_Click", "btnMvLeft_Click", "btnMvAllRight_Click", "btnMvAllLeft_Click", "UpdInstallCount",
    "ShowHiddenApps_CheckedChanged", "UpdateHiddenList", "Apps_Enter", "btnClearAppsRem_Click", "btnPRefresh_Click", "btnPClearAppsRem_Click",
    "btnPMvRight_Click", "btnPMvLeft_Click", "btnPMvAllRight_Click", "btnPMvAllLeft_Click", "ProvisionedApps_Enter", "PShowHiddenApps_CheckedChanged",
    "PUpdInstallCount", "btnProvInfo_Click", "Form1_FormClosing", "btnSelectAll_Click", "UncheckAll", "Privacy_Enter", "btnRefreshPriv_Click",
    "Tools_Enter", "checkBox2_CheckedChanged", "btnSaveConfig_Click", "btnLoadConfig_Click", "SelectButtonName", "SelectButtonText",
    "btnRecommend_Click", "btnRemAll_Click", "btnAutoSet_Click", "Serialize", "Deserialize",
}
WRITES = re.compile(r"\.(SetValue|DeleteValue|DeleteSubKey|DeleteSubKeyTree|CreateSubKey|Stop|Start|Kill)\(|StartInfo")
TOKEN = re.compile("|".join((
    r"(?P<space>\s+)",
    r"(?P<comment>//[^\n]*|/\*.*?\*/)",
    r'(?P<verbatim>@"(?:[^"]|"")*")',
    r'(?P<string>"(?:[^"\\\n]|\\.)*")',
    r"(?P<char>'(?:[^'\\\n]|\\.)')",
    r"(?P<number>\d+)",
    r"(?P<word>[A-Za-z_]\w*)",
    r"(?P<op>==|!=|\+=|&&|\|\||=>|<=|>=|\+\+|--|[{}()\[\];:,.=!<>+\-*/?&|])",
)), re.S)
ESCAPES = {"n": "\n", "r": "\r", "t": "\t", "\\": "\\", '"': '"', "'": "'", "0": "\0"}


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
    if any(name not in found for name in (PROJECT, FORM, DESIGNER, RESOURCES)):
        return None
    if not found.get(README, b"").decode("utf-8", "replace").replace("\r\n", "\n").startswith(MARK):
        return None
    return found


def detect(data):
    return files(data) is not None


def text(raw):
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


def unescape(body):
    out, at = [], 0
    while at < len(body):
        if body[at] == "\\":
            if body[at + 1] not in ESCAPES:
                raise ValueError("Windows10Privacy writes a text escape swisstool does not read: " + body[at:at + 2])
            out.append(ESCAPES[body[at + 1]])
            at += 2
        else:
            out.append(body[at])
            at += 1
    return "".join(out)


def tokens(source):
    out, at = [], 0
    while at < len(source):
        found = TOKEN.match(source, at)
        if not found:
            raise ValueError("Windows10Privacy has code swisstool cannot read: " + source[at:at + 40])
        at = found.end()
        kind = found.lastgroup
        if kind in ("space", "comment"):
            continue
        if kind == "verbatim":
            out.append(("string", found.group()[2:-1].replace('""', '"')))
        elif kind == "string":
            out.append(("string", unescape(found.group()[1:-1])))
        else:
            out.append((kind, found.group()))
    return out


def methods(source):
    found, depth, at = {}, 0, 0
    items = tokens(source)
    while at < len(items):
        kind, value = items[at]
        if value == "{":
            depth += 1
        elif value == "}":
            depth -= 1
        elif kind == "word" and at + 2 < len(items) and items[at + 1][0] == "word" and items[at + 2][1] == "(" and value in ("void", "bool", "string") or kind == "word" and value == "MainForm" and items[at - 1][1] == "public" and items[at + 1][1] == "(":
            name = items[at + 1][1] if value != "MainForm" else value
            close = at + 1
            while items[close][1] != ")":
                close += 1
            if items[close + 1][1] == "{":
                end, level = close + 1, 0
                while True:
                    if items[end][1] == "{":
                        level += 1
                    elif items[end][1] == "}":
                        level -= 1
                        if level == 0:
                            break
                    end += 1
                if name in found:
                    name = name + "#" + str(sum(1 for other in found if other.split("#")[0] == name))
                found[name] = items[close + 2:end]
                at = end + 1
                continue
        at += 1
    return found


def flat(items):
    strings, parts = [], []
    for kind, value in items:
        if kind == "string":
            parts.append("S%d" % len(strings))
            strings.append(value)
        elif parts and kind in ("word", "number") and re.match(r"\w", parts[-1][-1]):
            parts.append(" " + value)
        else:
            parts.append(value)
    return "".join(parts), strings


class Parser:
    def __init__(self, items):
        self.items = items
        self.at = 0

    def peek(self):
        return self.items[self.at][1] if self.at < len(self.items) else None

    def take(self, value=None):
        item = self.items[self.at]
        if value is not None and item[1] != value:
            raise ValueError("Windows10Privacy has code swisstool cannot read near: " + flat(self.items[self.at:self.at + 8])[0])
        self.at += 1
        return item

    def group(self):
        self.take("(")
        start, level = self.at, 1
        while level:
            value = self.take()[1]
            level += {"(": 1, ")": -1}.get(value, 0)
        return self.items[start:self.at - 1]

    def block(self):
        out = []
        while self.peek() is not None:
            out.append(self.statement())
        return out

    def statement(self):
        word = self.peek()
        if word == "{":
            self.take("{")
            out = []
            while self.peek() != "}":
                out.append(self.statement())
            self.take("}")
            return ("block", out)
        if word == "if":
            self.take()
            condition = self.group()
            then = self.statement()
            other = None
            if self.peek() == "else":
                self.take()
                other = self.statement()
            return ("if", condition, then, other)
        if word in ("for", "foreach"):
            self.take()
            head = self.group()
            return (word, head, self.statement())
        if word == "switch":
            self.take()
            head = self.group()
            self.take("{")
            cases, current = {}, None
            while self.peek() != "}":
                if self.peek() == "case":
                    self.take()
                    current = int(self.take()[1])
                    self.take(":")
                    cases[current] = []
                    continue
                if current is None:
                    raise ValueError("Windows10Privacy has a switch swisstool cannot read")
                cases[current].append(self.statement())
            self.take("}")
            return ("switch", head, cases)
        if word == "break":
            self.take()
            self.take(";")
            return ("break",)
        start, level = self.at, 0
        while True:
            value = self.take()[1]
            if value in ("(", "{", "["):
                level += 1
            elif value in (")", "}", "]"):
                level -= 1
            elif value == ";" and level == 0:
                break
        return ("simple", self.items[start:self.at - 1])


class Stop(Exception):
    pass


def designer_texts(source):
    texts = {name: unescape(value) for name, value in re.findall(r'this\.(\w+)\.Text = "((?:[^"\\]|\\.)*)";', source)}
    lists = {}
    for name, body in re.findall(r"this\.(checkedListBox\d+)\.Items\.AddRange\(new object\[\] \{(.*?)\}\);", source, re.S):
        lists[name] = [unescape(item) for item in re.findall(r'"((?:[^"\\]|\\.)*)"', body)]
    groups = {child: parent for parent, child in re.findall(r"this\.(\w+)\.Controls\.Add\(this\.(radioButton\d+)\);", source)}
    return texts, lists, groups


def shown(name):
    return re.sub(r"\s+", " ", name).strip()


def data(value):
    value = value.replace("%", "%%").replace('"', '\\"')
    return value + ("\\" if value.endswith("\\") else "")


def resource(found, name):
    source = text(found[RESOURCES])
    match = re.search(r'<data name="' + re.escape(name) + r'" type="System\.Resources\.ResXFileRef, System\.Windows\.Forms">\s*<value>([^;<]+);System\.String, [^<]*;([\w-]+)</value>', source)
    if not match:
        raise ValueError("Windows10Privacy names a resource swisstool cannot find: " + name)
    raw = found[match.group(1).replace("\\", "/")]
    encoding = {"utf-16": "utf-16", "windows-1252": "cp1252"}.get(match.group(2).lower())
    if encoding is None:
        raise ValueError("Windows10Privacy stores a resource in a way swisstool does not read: " + match.group(2))
    content = raw.decode(encoding)
    return content.lstrip("﻿").replace("\r\n", "\n")


class Program:
    def __init__(self, found):
        self.found = found
        self.code = methods(text(found[FORM]))
        self.texts, self.lists, self.groups = designer_texts(text(found[DESIGNER]))
        self.out = []
        self.check()
        self.preset = self.load()

    def check(self):
        for name, body in self.code.items():
            base = name.split("#")[0]
            content, strings = flat(body)
            if base in LEFT:
                if LEFT[base] not in content and not any(LEFT[base] in item for item in strings):
                    raise ValueError("Windows10Privacy changed what " + base + " does, so swisstool no longer knows to leave it out")
            elif base in QUIET:
                if WRITES.search(content) or "REG" in strings:
                    raise ValueError("Windows10Privacy makes a change in " + base + ", which swisstool does not read")
            elif base not in READ:
                raise ValueError("Windows10Privacy has a method swisstool does not know: " + base)

    def load(self):
        content, strings = flat(self.code[PRESET])
        found = re.search(r"sW\.Write\(EmbResources\.(\w+)\)", content)
        if not found or "LoadFromXml(tempPath)" not in content:
            raise ValueError("Windows10Privacy loads its Keep Minimal settings in a way swisstool does not read")
        values = [int(item) for item in re.findall(r"<int>(\d+)</int>", resource(self.found, found.group(1)))]
        loader = flat(self.code["LoadFromXml"])[0]
        state = {}
        for start, end, box, offset in re.findall(r"for\(int i=(\d+);i<(\d+);i\+\+\)\{if\(checkBoxList\[i\]==1\)\{(checkedListBox\d+)\.SetItemChecked\(i(?:-(\d+))?,true\);\}\}", loader):
            if int(offset or 0) != int(start):
                raise ValueError("Windows10Privacy loads " + box + " in a way swisstool does not read")
            for spot in range(int(start), int(end)):
                state[(box, spot - int(start))] = values[spot] == 1
        for spot, control in re.findall(r"if\(checkBoxList\[(\d+)\]==1\)\{((?:checkBox|radioButton)\d+)\.Checked=true;\}", loader):
            state[control] = values[int(spot)] == 1
        if len(values) != 32 or len(state) != sum(len(items) for items in self.lists.values()) + 5:
            raise ValueError("Windows10Privacy keeps its Keep Minimal settings in a way swisstool does not read")
        return state

    def run(self):
        self.apply()
        self.tools()
        return self.out

    def apply(self):
        body = Parser(self.code[APPLY]).block()
        self.env = {"bases": {}, "name": None, "guard": None, "made": [], "stopped": set()}
        self.walk(body)
        written = [line for name, line, notes in self.out]
        for key in self.env["made"]:
            if not any(('"' + key.lower() + "\\") in line.lower() or ('"' + key.lower() + '"') in line.lower() for line in written):
                raise ValueError("Windows10Privacy creates a key swisstool writes no value under: " + key)
        for service in self.env["stopped"]:
            if not any((SERVICES + service + '" /v "Start" /t REG_DWORD /d "4"').lower() in line.lower() for line in written):
                raise ValueError("Windows10Privacy stops a service swisstool does not turn off: " + service)

    def walk(self, statements):
        for statement in statements:
            self.step(statement)

    def step(self, statement):
        kind = statement[0]
        if kind == "block":
            self.walk(statement[1])
        elif kind == "if":
            self.branch(statement)
        elif kind == "for":
            content = flat(statement[1])[0]
            found = re.fullmatch(r"int i=0;i<(checkedListBox\d+)\.Items\.Count;i\+\+", content)
            if not found:
                raise ValueError("Windows10Privacy loops in a way swisstool does not read: " + content)
            for spot in range(len(self.lists[found.group(1)])):
                self.env["i"] = spot
                try:
                    self.step(statement[2])
                except Stop:
                    pass
        elif kind == "foreach":
            content = flat(statement[1])[0]
            found = re.fullmatch(r"string (\w+) in (\w+)", content)
            if not found:
                raise ValueError("Windows10Privacy loops in a way swisstool does not read: " + content)
            for item in self.env[found.group(2)]:
                self.env[found.group(1)] = item
                self.step(statement[2])
        elif kind == "switch":
            if flat(statement[1])[0] != "i":
                raise ValueError("Windows10Privacy switches in a way swisstool does not read")
            try:
                self.walk(statement[2].get(self.env["i"], []))
            except Stop:
                pass
        elif kind == "break":
            raise Stop()
        else:
            self.simple(statement[1])

    def branch(self, statement):
        content, strings = flat(statement[1])
        name, guard, taken = self.env["name"], self.env["guard"], None
        found = re.fullmatch(r"(checkBox\d+|radioButton\d+)\.Checked==true", content)
        if content == "itmChk":
            taken = self.env["itmChk"]
        elif found:
            control = found.group(1)
            taken = self.preset[control]
            self.env["name"] = self.texts[self.groups.get(control, control)]
        elif re.fullmatch(r"!keyList\.Contains\(subkey\)|!\w+\.OpenSubKey\(key\)\.GetSubKeyNames\(\)\.Contains\(subkey\)|\w+\.OpenSubKey\(S0\)==null|Environment\.Is64BitOperatingSystem|service\.Status!=ServiceControllerStatus\.Stopped", content):
            taken = True
        elif content == "service!=null":
            taken = True
            self.env["guard"] = SERVICES + self.env["service"]
        else:
            raise ValueError("Windows10Privacy checks a condition swisstool does not read: " + content)
        if taken:
            self.step(statement[2])
        elif statement[3] is not None:
            self.step(statement[3])
        self.env["name"], self.env["guard"] = name, guard

    def value(self, expression, strings):
        out = ""
        for part in expression.split("+"):
            found = re.fullmatch(r"S(\d+)", part)
            if found:
                out += strings[int(found.group(1))]
            elif part in ("key", "subkey", "k"):
                if self.env.get(part) is None:
                    raise ValueError("Windows10Privacy uses " + part + " before it is set")
                out += self.env[part]
            else:
                raise ValueError("Windows10Privacy builds a value in a way swisstool does not read: " + expression)
        return out

    def base(self, variable):
        if variable not in self.env["bases"]:
            raise ValueError("Windows10Privacy writes through a registry handle swisstool does not know: " + variable)
        return self.env["bases"][variable]

    def simple(self, items):
        content, strings = flat(items)
        env = self.env
        found = re.fullmatch(r"RegistryKey (\w+)=Registry\.(LocalMachine|CurrentUser)", content)
        if found:
            env["bases"][found.group(1)] = (BASES[found.group(2)], "")
            return
        found = re.fullmatch(r"(\w+)=RegistryKey\.OpenBaseKey\(RegistryHive\.(LocalMachine|CurrentUser),RegistryView\.Registry64\)", content)
        if found:
            env["bases"][found.group(1)] = (BASES[found.group(2)], " /reg:64")
            return
        found = re.fullmatch(r"RegistryKey (\w+)=(\w+)", content)
        if found:
            env["bases"][found.group(1)] = self.base(found.group(2))
            return
        found = re.fullmatch(r"bool itmChk=(checkedListBox\d+)\.GetItemChecked\(i\)", content)
        if found:
            env["itmChk"] = self.preset[(found.group(1), env["i"])]
            env["name"] = self.lists[found.group(1)][env["i"]]
            return
        found = re.fullmatch(r"(?:string )?(key|subkey)(=|\+=)(null|[\w+]+)", content)
        if found:
            current = None if found.group(3) == "null" else self.value(found.group(3), strings)
            env[found.group(1)] = (env[found.group(1)] + current) if found.group(2) == "+=" else current
            return
        found = re.fullmatch(r"string\[\] ?(\w+)=\{(S\d+(?:,S\d+)*)\}", content)
        if found:
            env[found.group(1)] = [self.value(part, strings) for part in found.group(2).split(",")]
            return
        if re.fullmatch(r"(?:string\[\] ?)?(keyList|vals)=\w+\.OpenSubKey\([\w+]+\)\.Get(SubKey|Value)Names\(\)", content):
            return
        found = re.fullmatch(r"(\w+)\.CreateSubKey\(([\w+]+)\)", content)
        if found:
            hive, view = self.base(found.group(1))
            env["made"].append(hive + "\\" + self.clean(self.value(found.group(2), strings)))
            return
        found = re.fullmatch(r"(\w+)\.OpenSubKey\(([\w+]+),true\)\.SetValue\((S\d+|k),(\d+|S\d+),RegistryValueKind\.(\w+)\)", content)
        if found:
            hive, view = self.base(found.group(1))
            key = hive + "\\" + self.clean(self.value(found.group(2), strings))
            name = self.value(found.group(3), strings)
            kind = KINDS.get(found.group(5))
            if kind is None or (kind == "REG_DWORD") != found.group(4).isdigit():
                raise ValueError("Windows10Privacy writes a type swisstool does not read: " + content)
            value = found.group(4) if kind == "REG_DWORD" else self.value(found.group(4), strings)
            line = 'reg add "%s" /v "%s" /t %s /d "%s" /f%s' % (key, name, kind, data(value), view)
            if env["guard"]:
                if not key.lower().startswith(env["guard"].lower()):
                    raise ValueError("Windows10Privacy writes outside the service it checks for: " + key)
                line = 'reg query "%s" >nul 2>&1 && %s' % (env["guard"], line)
            self.emit(env["name"], line, [TAG + NOTES[(key, name)]] if (key, name) in NOTES else [])
            return
        found = re.fullmatch(r"ServiceController service=ServiceController\.GetServices\(\)\.FirstOrDefault\(s=>s\.ServiceName==(S\d+)\)", content)
        if found:
            env["service"] = self.value(found.group(1), strings)
            return
        if content in ("service.Stop()", "service.WaitForStatus(ServiceControllerStatus.Stopped)"):
            env["stopped"].add(env["service"])
            return
        if re.fullmatch(r"MessageBox\.Show\(.*\)|btnRefreshPriv_Click\(sender,e\)", content):
            return
        raise ValueError("Windows10Privacy runs a line swisstool does not read: " + content[:120])

    def clean(self, key):
        return re.sub(r"\\+", r"\\", key).strip("\\")

    def emit(self, name, line, notes):
        if not name:
            raise ValueError("Windows10Privacy makes a change outside any setting: " + line[:80])
        self.out.append((shown(name), line, notes))

    def tools(self):
        applier, strings = flat(self.code["ApplyRegistry"])
        found = re.search(r"proc\.StartInfo\.FileName=S(\d+);proc\.StartInfo\.Arguments=S(\d+)\+tempPath\+S\d+;if\(Environment\.Is64BitOperatingSystem\)proc\.StartInfo\.Arguments\+=S(\d+);", applier)
        if not found or strings[int(found.group(1))] != "REG" or strings[int(found.group(2))] != 'IMPORT "' or strings[int(found.group(3))] != " /reg:64":
            raise ValueError("Windows10Privacy imports registry files in a way swisstool does not read")
        view = " /reg:64"
        content, strings = flat(self.code["btnResPhotoV_Click"])
        found = re.match(r"ApplyRegistry\(EmbResources\.(\w+)\);", content)
        if not found:
            raise ValueError("Windows10Privacy restores Windows Photo Viewer in a way swisstool does not read")
        for line in reg_file(resource(self.found, found.group(1)), view):
            self.emit(self.texts["btnResPhotoV"], line, [])
        manager, strings = flat(self.code["StartManagement"])
        found = re.search(r"string regpath=(S\d+);string\[\] ?regvals=Registry\.CurrentUser\.OpenSubKey\(regpath\)\.GetSubKeyNames\(\);string key=null;string matchKey=(S\d+);foreach\(string s in regvals\)\{if\(s\.Contains\(matchKey\)\)key=s;\}", manager)
        if not found or "regKey.DeleteSubKeyTree(key);" not in manager or manager.count("DeleteSubKeyTree") != 1 or "SetValue" in manager:
            raise ValueError("Windows10Privacy clears the start menu in a way swisstool does not read")
        parent = "HKEY_CURRENT_USER\\" + self.clean(strings[int(found.group(1)[1:])])
        part = strings[int(found.group(2)[1:])]
        loop = "for /f \"delims=\" %%K in ('reg query \"" + parent + "\" /k /f \"" + part + "\" 2^>nul ^| findstr /b /i \"HKEY_\"') do reg delete \"%%K\" /f"
        for button, call in (("btnUnPin", "StartManagement()"), ("btnResStart", "StartManagement(false)")):
            if call not in flat(self.code[button + "_Click"])[0]:
                raise ValueError("Windows10Privacy clears the start menu in a way swisstool does not read")
            self.emit(self.texts[button], loop, [FOUND])
        for button in ("btnQuickAccessEn", "btnQuickAccessDis"):
            content, strings = flat(self.code[button + "_Click"])
            found = re.match(r"RegistryKey registry=Registry\.CurrentUser\.OpenSubKey\((S\d+),true\);registry\.SetValue\((S\d+),(\d+)\);registry\.Close\(\);MessageBox\.Show\(S\d+\);$", content)
            if not found:
                raise ValueError("Windows10Privacy sets the Explorer home in a way swisstool does not read")
            key = "HKEY_CURRENT_USER\\" + self.clean(strings[int(found.group(1)[1:])])
            line = 'reg add "%s" /v "%s" /t REG_DWORD /d "%s" /f' % (key, strings[int(found.group(2)[1:])], found.group(3))
            self.emit(self.texts[button], line, [UNTYPED])


def reg_text(body):
    out, at = [], 0
    while at < len(body):
        if body[at] == "\\":
            if body[at + 1] not in '\\"':
                raise ValueError("Windows10Privacy has a registry file text swisstool does not read: " + body)
            out.append(body[at + 1])
            at += 2
        else:
            out.append(body[at])
            at += 1
    return "".join(out)


def reg_file(content, view):
    lines, out, key = [], [], None
    for raw in content.split("\n"):
        line = raw.rstrip()
        if lines and lines[-1].endswith("\\"):
            lines[-1] = lines[-1][:-1] + line.strip()
        else:
            lines.append(line)
    for line in lines:
        if not line or line.startswith(";") or line == "Windows Registry Editor Version 5.00":
            continue
        found = re.fullmatch(r"\[([^\]-][^\]]*)\]", line)
        if found:
            key = found.group(1)
            continue
        found = re.fullmatch(r'(@|"((?:[^"\\]|\\.)*)")=("((?:[^"\\]|\\.)*)"|dword:([0-9a-fA-F]{8})|hex\(2\):((?:[0-9a-fA-F]{2},)*[0-9a-fA-F]{2}))', line)
        if not found or key is None:
            raise ValueError("Windows10Privacy has a registry file line swisstool does not read: " + line[:80])
        name = "/ve" if found.group(1) == "@" else '/v "%s"' % reg_text(found.group(2))
        if found.group(4) is not None:
            kind, value = "REG_SZ", reg_text(found.group(4))
        elif found.group(5) is not None:
            kind, value = "REG_DWORD", str(int(found.group(5), 16))
        else:
            kind, value = "REG_EXPAND_SZ", bytes(int(part, 16) for part in found.group(6).split(",")).decode("utf-16-le").rstrip("\0")
        out.append('reg add "%s" %s /t %s /d "%s" /f%s' % (key, name, kind, data(value), view))
    return out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Windows10Privacy project")
    return Program(found).run()


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line[:120])
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, notes in settings(data):
        bat += [tag(name), line] + notes
    return {"windows10privacy.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
