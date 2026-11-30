import io
import re
import zipfile

ID = 31
NAME = "WinSlap"
SOURCE = "WinSlap-master.zip"

README = "README.md"
MARK = "Swiftly configure a fresh Windows 10 installation with useful tweaks and antispy settings."
FORM = "WinSlap/MainForm.cs"
DESIGNER = "WinSlap/MainForm.Designer.cs"
SLAPPER = "WinSlap/Slapper.cs"
PROJECT = "WinSlap/WinSlap.csproj"
RESOURCES = "WinSlap/Properties/Resources.resx"
HIVES = {"HKCU": "HKEY_CURRENT_USER", "HKLM": "HKEY_LOCAL_MACHINE", "HKCR": "HKEY_CLASSES_ROOT"}
BASES = {"CurrentUser": "HKEY_CURRENT_USER", "LocalMachine": "HKEY_LOCAL_MACHINE", "ClassesRoot": "HKEY_CLASSES_ROOT"}
KINDS = {"DWord": "REG_DWORD", "String": "REG_SZ", "ExpandString": "REG_EXPAND_SZ", "Binary": "REG_BINARY"}
SHELL_KINDS = {"String": "REG_SZ", "ExpandString": "REG_EXPAND_SZ", "DWord": "REG_DWORD"}
LIMIT = 8191
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
LONG = GUESS + "the program imports this value with regedit, and written as one reg add command it is longer than the 8191 characters cmd can run"
BROKEN = TAG + "the program's start layout file breaks this key over two lines, so its name stops at curatedtilecollection. instead of curatedtilecollection.group"
DRIVE = TAG + "the program builds its HKCR drive with a broken New-PSDrive line, so PowerShell finds no such drive and deletes nothing"
NOTES = [
    (r'\\Session Manager\\Power" /v "HiberbootEnabled" /t REG_DWORD /d "1"', "HiberbootEnabled 1 turns fast startup on, the opposite of the setting name"),
    (r'\\Policies\\Microsoft\\Windows" /v "AllowgameDVR"', "Windows reads AllowGameDVR from the GameDVR key under this one, not from this key"),
    (r'\\Control Panel\\Mouse" /v "(MouseSpeed|MouseThreshold1|MouseThreshold2)" /t REG_DWORD', "Windows keeps {0} as text (REG_SZ), and the program writes it as a number (REG_DWORD)"),
    (r'\\SmartGlass" /v "PenWorkspaceAppSuggestionsEnabled"', "Windows reads PenWorkspaceAppSuggestionsEnabled from the PenWorkspace key, not from the SmartGlass key"),
]
NAMED = {
    ("Disable Application Compatibility Engine", "DisablePCA"): "the program runs its Program Compatibility Assistant code for this setting, so it sets DisablePCA instead of DisableEngine",
    ("Disable App Diagnostics", "TailoredExperiencesWithDiagnosticDataEnabled"): "TailoredExperiencesWithDiagnosticDataEnabled turns off tailored experiences, not app diagnostics",
}
QUIET = re.compile("^(" + "|".join([
    r"\{", r"\}", r"ps\.Invoke\(\);", r"using \(PowerShell ps = PowerShell\.Create\(\)\)",
    r"Process process = new Process\(\);", r"ProcessStartInfo startInfo = new ProcessStartInfo\(\);",
    r"startInfo\.WindowStyle = ProcessWindowStyle\.Hidden;", r'startInfo\.FileName = "cmd\.exe";',
    r"process\.StartInfo = startInfo;", r"process\.Start\(\);", r"process\.WaitForExit\(\);", r"if \(process\.ExitCode != 0\)",
    r'string caption = ".*";', r'string errorMessage = \$?".*";', r"MessageBox\.Show\(.*\);",
    r"if \(File\.Exists\(file1\)\)", r"else if \(File\.Exists\(file2\)\)", r"Process cmd = Process\.Start\(cmdsi\);", r"cmd\.WaitForExit\(\);",
    r"regeditProcess\.WaitForExit\(\);", r"foreach \(var process in processes\)", r"Directory\.CreateDirectory\(.*\);", r"string tempfolder = .*;",
    r"string desktoppath = Environment\.GetFolderPath\(Environment\.SpecialFolder\.CommonDesktopDirectory\);",
]) + ")$")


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
    if SLAPPER not in found or MARK not in found.get(README, b"").decode("utf-8", "replace"):
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16").replace("\r\n", "\n")
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


def stripped(source):
    out, at, size = [], 0, len(source)
    while at < size:
        if source.startswith("//", at):
            at = source.find("\n", at)
            at = size if at < 0 else at
        elif source.startswith("/*", at):
            at = source.index("*/", at) + 2
        elif source.startswith('@"', at):
            end = at + 2
            while True:
                end = source.index('"', end)
                if source[end + 1:end + 2] == '"':
                    end += 2
                    continue
                break
            out.append(source[at:end + 1])
            at = end + 1
        elif source[at] in "\"'":
            end = at + 1
            while source[end] != source[at]:
                end += 2 if source[end] == "\\" else 1
            out.append(source[at:end + 1])
            at = end + 1
        else:
            out.append(source[at])
            at += 1
    return "".join(out)


def literal(token):
    if token.startswith('@"'):
        return token[2:-1].replace('""', '"')
    escapes = {"n": "\n", "t": "\t", "\\": "\\", '"': '"', "'": "'", "0": "\0"}
    return re.sub(r"\\(.)", lambda found: escapes[found.group(1)], token[1:-1])


STRING = r'(@"(?:[^"]|"")*"|"(?:[^"\\]|\\.)*")'


def items(designer):
    found = []
    for block in re.finditer(r"this\.checkedListBox\w+\.Items\.AddRange\(new object\[\] \{(.*?)\}\);", designer, re.S):
        for token in re.findall(STRING, block.group(1)):
            if literal(token) not in found:
                found.append(literal(token))
    if not found:
        raise ValueError("WinSlap shows no settings swisstool can read")
    return found


def cases(form):
    found = {}
    for name, method in re.findall(r'case ' + STRING + r':\s*await Task\.Run\(\(\) => Slapper\.(\w+)\(\)\);', form):
        found[literal(name)] = method
    return found


def methods(source):
    found = {}
    for head in re.finditer(r"public static void (\w+)\(([^)]*)\)\s*\{", source):
        depth, at = 1, head.end()
        while depth:
            depth += {"{": 1, "}": -1}.get(source[at], 0)
            at += 1
        found[head.group(1)] = (head.group(2), source[head.end():at - 1])
    return found


def view(project):
    group = re.search(r"<PropertyGroup Condition=\" '\$\(Configuration\)\|\$\(Platform\)' == 'Release\|AnyCPU' \">(.*?)</PropertyGroup>", project, re.S)
    if not group or "<PlatformTarget>AnyCPU</PlatformTarget>" not in group.group(1) or "<Prefer32Bit>false</Prefer32Bit>" in group.group(1):
        raise ValueError("WinSlap is built for a platform swisstool does not read")
    if "<OutputType>WinExe</OutputType>" not in project or "<TargetFrameworkVersion>v4.8</TargetFrameworkVersion>" not in project:
        raise ValueError("WinSlap is built as a program swisstool does not read")
    return "/reg:32"


def data(text):
    return text.replace("%", "%%").replace('"', '\\"')


def note(line, setting):
    found = []
    for pattern, text in NOTES:
        match = re.search(pattern, line)
        if match:
            found.append(TAG + text.format(*match.groups()))
    value = re.search(r'/v "([^"]+)"', line)
    if value and (setting, value.group(1)) in NAMED:
        found.append(TAG + NAMED[(setting, value.group(1))])
    return found


def ps_text(token, names):
    value = token
    if value.startswith('$(') and value.endswith(')'):
        value = value[2:-1]
    if value.startswith('"') and value.endswith('"'):
        value = value[1:-1]
        value = re.sub(r"\$(\w+)", lambda found: names[found.group(1)], value)
        value = value.replace('`"', '"').replace("``", "`")
    return value


def ps_args(line):
    found, rest = {}, line
    for name, token in re.findall(r'(?<!\S)-(\w+)\s+(?!-)(\$\("(?:[^"`]|`.)*"\)|"(?:[^"`]|`.)*"|[^\s"]+)', rest):
        found[name.lower()] = token
    return found


def ps_key(path, drive):
    if not path.upper().startswith("HKCR:\\"):
        raise ValueError("WinSlap writes a PowerShell registry path swisstool does not read: " + path[:80])
    return "HKEY_CLASSES_ROOT\\" + path[6:], drive


def powershell(script, names, regview, drive=False):
    out, lines = [], [line.strip() for line in script.replace("\t", " ").split("\n")]
    at = 0
    while at < len(lines):
        line = lines[at]
        at += 1
        if not line or line.startswith("#"):
            continue
        loop = re.match(r'^ForEach \(\$(\w+) in @\((.*)\)\) \{$', line, re.I)
        if loop:
            body = []
            while lines[at] != "}":
                body.append(lines[at])
                at += 1
            at += 1
            for value in re.findall(r'"([^"]*)"', loop.group(2)):
                out += powershell("\n".join(body), dict(names, **{loop.group(1): value}), regview, drive)
            continue
        if re.match(r"(?i)^New-PSDrive -Name HKCR -PSProvider Registry -Root HKEY_CLASSES_ROOT\b", line):
            drive = True
        args = ps_args(line)
        verb = line.split()[0].lower()
        if verb == "new-item" and "path" in args:
            key, ok = ps_key(ps_text(args["path"], names), drive)
            out.append(('reg add "%s" /f %s' % (key, regview), [] if ok else [DRIVE]))
        elif verb == "set-itemproperty" and "path" in args:
            key, ok = ps_key(ps_text(args["path"], names), drive)
            name, kind, value = ps_text(args["name"], names), args["type"], ps_text(args["value"], names)
            if kind not in SHELL_KINDS:
                raise ValueError("WinSlap writes a PowerShell registry type swisstool does not read: " + kind)
            target = "/ve" if name.lower() == "(default)" else '/v "%s"' % name
            out.append(('reg add "%s" %s /t %s /d "%s" /f %s' % (key, target, SHELL_KINDS[kind], data(value), regview), [] if ok else [DRIVE]))
        elif verb == "remove-item" and ("path" in args or "literalpath" in args):
            key, ok = ps_key(ps_text(args.get("literalpath", args.get("path")), names), drive)
            out.append(('reg delete "%s" /f %s' % (key, regview), [] if ok else [DRIVE]))
        else:
            out.append(("powershell -NoProfile -Command " + line, []))
    return out


def reg_file(text):
    joined = []
    for raw in text.split("\n"):
        if joined and joined[-1].endswith("\\"):
            joined[-1] = joined[-1][:-1] + raw.strip()
        else:
            joined.append(raw.strip())
    out, key = [], None
    for line in joined:
        if not line or line == "Windows Registry Editor Version 5.00" or line == "]":
            continue
        if line.startswith("[") and line.endswith("]") and not line.startswith("[-"):
            key = line[1:-1]
            out.append(('reg add "%s" /f' % key, []))
            continue
        if line.startswith("[") and not line.endswith("]"):
            key = None
            out.append(('reg add "%s" /f' % line[1:], [BROKEN]))
            continue
        found = re.fullmatch(r'"([^"]+)"=(dword:([0-9a-f]{8})|hex:([0-9a-f]{2}(?:,[0-9a-f]{2})*))', line)
        if not found or key is None:
            raise ValueError("WinSlap has a start layout line swisstool does not read: " + line[:80])
        if found.group(3):
            out.append(('reg add "%s" /v "%s" /t REG_DWORD /d "%d" /f' % (key, found.group(1), int(found.group(3), 16)), []))
        else:
            command = 'reg add "%s" /v "%s" /t REG_BINARY /d "%s" /f' % (key, found.group(1), found.group(4).replace(",", ""))
            out.append((command, [LONG] if len(command) > LIMIT else []))
    keys = [re.match(r'reg \w+ "([^"]+)"', line).group(1).lower() for line, notes in out]
    return [(line, notes) for at, (line, notes) in enumerate(out) if not (re.fullmatch(r'reg add "[^"]+" /f', line) and not notes and any(other == keys[at] or other.startswith(keys[at] + "\\") for spot, other in enumerate(keys) if spot != at))]


class Slapper:
    def __init__(self, found):
        self.found = found
        self.code = methods(stripped(decoded(found[SLAPPER])))
        self.view = view(decoded(found[PROJECT]))
        self.resources = {}
        for name, path in re.findall(r'<data name="(\w+)" type="System\.Resources\.ResXFileRef, System\.Windows\.Forms">\s*<value>\.\.\\Resources\\([^;]+);System\.Byte\[\]', decoded(found[RESOURCES])):
            self.resources[name] = found["WinSlap/Resources/" + path]

    def run(self, method, names=None):
        params, body = self.code[method]
        names = dict(names or {})
        out, key, binary, written, arguments = [], None, None, None, None
        for raw in body.split("\n"):
            line = raw.strip()
            if not line or QUIET.match(line):
                continue
            found = re.match(r"UpdateRegistryKey\(RegistryHive\.(\w+), " + STRING + ", " + STRING + ", " + STRING + r", RegistryValueKind\.(\w+)\);$", line)
            if found:
                path, value, content, kind = literal(found.group(2)), literal(found.group(3)), literal(found.group(4)), KINDS[found.group(5)]
                if kind == "REG_DWORD":
                    content = str(int(content))
                out.append(('reg add "%s\\%s" /v "%s" /t %s /d "%s" /f %s' % (HIVES[found.group(1)], path, value, kind, data(content), self.view), []))
                continue
            found = re.match(r"Registry\.(\w+)\.DeleteSubKey\(" + STRING + r", false\);$", line)
            if found:
                out.append(('reg delete "%s\\%s" /f %s' % (BASES[found.group(1)], literal(found.group(2)), self.view), []))
                continue
            found = re.match(r"RegistryKey key = Registry\.(\w+)\.OpenSubKey\(" + STRING + r", true\);$", line)
            if found:
                key = BASES[found.group(1)] + "\\" + literal(found.group(2))
                continue
            found = re.match(r"key\.DeleteValue\(" + STRING + r", false\);$", line)
            if found:
                out.append(('reg delete "%s" /v "%s" /f %s' % (key, literal(found.group(1)), self.view), []))
                continue
            found = re.match(r"byte\[\] data = new byte\[\] \{ ((?:0x[0-9A-Fa-f]{2}(?:, )?)+) \};$", line)
            if found:
                binary = "".join(part[2:].lower() for part in found.group(1).split(", "))
                continue
            found = re.match(r"key\.SetValue\(" + STRING + r", data, RegistryValueKind\.Binary\);$", line)
            if found:
                out.append(('reg add "%s" /v "%s" /t REG_BINARY /d "%s" /f %s' % (key, literal(found.group(1)), binary, self.view), []))
                continue
            found = re.match(r"string commands = Encoding\.UTF8\.GetString\(Resources\.(\w+)\);$", line)
            if found:
                names["commands"] = decoded(self.resources[found.group(1)])
                continue
            found = re.match(r"ps\.AddScript\((" + STRING + r"|commands)\);$", line)
            if found:
                script = names["commands"] if found.group(1) == "commands" else literal(found.group(1))
                out += powershell(script, {}, self.view, names.get("drive", False))
                continue
            found = re.match(r"ps\.AddScript\((@\"Import-StartLayout .*)\);$", line)
            if found:
                out.append(("powershell -NoProfile -Command Import-StartLayout -LayoutPath \"%APPDATA%\\WinSlap\\StartMenuLayout.xml\" -MountPath C:\\", []))
                continue
            found = re.match(r'startInfo\.Arguments = "/C ((?:[^"\\]|\\.)*)"( \+ (\w+))?;$', line)
            if found:
                command = literal('"' + found.group(1) + '"') + (names[found.group(3)] if found.group(3) else "")
                out.append((command, []))
                continue
            found = re.match(r"WinGetInstall\(" + STRING + r"\);$", line)
            if found:
                out += self.run("WinGetInstall", {"packageid": literal(found.group(1))})
                continue
            found = re.match(r"string (file\d) = (.+);$", line)
            if found:
                names[found.group(1)] = re.sub(r'Environment\.GetFolderPath\(Environment\.SpecialFolder\.ApplicationData\) \+ ', "%APPDATA%", found.group(2)).replace('@"', "").replace('"', "")
                continue
            found = re.match(r'ProcessStartInfo cmdsi = new ProcessStartInfo\((file\d), "/uninstall"\);$', line)
            if found:
                out.append(('"%s" /uninstall' % names[found.group(1)], []))
                continue
            found = re.match(r"File\.WriteAllBytes\(tempfolder \+ \"startlayout\.reg\", Resources\.(\w+)\);$", line)
            if found:
                written = decoded(self.resources[found.group(1)])
                continue
            if re.match(r'Process regeditProcess = Process\.Start\("regedit\.exe", "/s " \+ tempfolder \+ "startlayout\.reg"\);$', line):
                out += reg_file(written)
                continue
            if line == 'var processes = Process.GetProcessesByName("explorer");':
                continue
            if line == "process.Kill();":
                out.append(("taskkill /f /im explorer.exe", []))
                continue
            if line in ('string edgepath = desktoppath + @"\\Microsoft Edge.lnk";', "File.Delete(edgepath);"):
                if line.startswith("File."):
                    out.append(('del "%PUBLIC%\\Desktop\\Microsoft Edge.lnk"', []))
                continue
            if re.match(r'File\.WriteAllBytes\(Environment\.GetFolderPath\(Environment\.SpecialFolder\.ApplicationData\) \+ @"\\WinSlap\\" \+ "StartMenuLayout\.xml", Resources\.StartMenuLayout\);$', line):
                continue
            raise ValueError("WinSlap runs a line swisstool does not read in %s: %s" % (method, line[:80]))
        return out


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no WinSlap project")
    shown = items(decoded(found[DESIGNER]))
    wired = cases(stripped(decoded(found[FORM])))
    slapper = Slapper(found)
    out = []
    for name in shown:
        if name not in wired:
            continue
        for line, marks in slapper.run(wired[name]):
            out.append((name, line.rstrip(), marks + note(line, name)))
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, marks in settings(data):
        bat += [tag(name), line] + marks
    return {"winslap.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
