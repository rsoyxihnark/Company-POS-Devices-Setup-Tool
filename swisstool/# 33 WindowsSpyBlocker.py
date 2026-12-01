import io
import json
import re
import zipfile

ID = 33
NAME = "WindowsSpyBlocker"
SOURCE = "WindowsSpyBlocker-master.zip"

README = "README.md"
MARK = "**WindowsSpyBlocker** :shield: is an application written in"
MAIN = "main.go"
TELEMETRY = "app/cmds/telemetry/telemetry.go"
FIREWALL = "app/cmds/telemetry/firewall/firewall.go"
NCSI = "app/cmds/telemetry/ncsi/ncsi.go"
DATA = "app/utils/data/data.go"
CONFIG = "app/utils/config/config.go"
SETTINGS = "app/settings.json"
DEV = "> Dev       : Several tools used by WindowsSpyBlocker"
HIVES = {"LOCAL_MACHINE": "HKEY_LOCAL_MACHINE", "CURRENT_USER": "HKEY_CURRENT_USER"}
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
BREAK = GUESS + "the program ends this value with a line break, which a reg command cannot write, so it is written here without it"
STRING = r'"(?:[^"\\\n]|\\.)*"'
IPV4 = r"(?:\d{1,3}\.){3}\d{1,3}"
CHANGES = re.compile(r"\b(cmd\.Exec|exec\.Command|SetReg\w*|DeleteReg\w*|CreateKey|DeleteKey|DeleteValue|Set\w*Value|setNcsi|addRules|removeRules|addFirewallRule|removeFirewallRule|os\.(WriteFile|Remove\w*|Rename|Create))\b")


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
    if any(name not in found for name in (MAIN, NCSI, SETTINGS)) or MARK not in found.get(README, b"").decode("utf-8", "replace"):
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


def stripped(source):
    out, at, size = [], 0, len(source)
    while at < size:
        if source.startswith("//", at):
            at = source.find("\n", at)
            at = size if at < 0 else at
        elif source.startswith("/*", at):
            at = source.index("*/", at) + 2
        elif source[at] == "`":
            end = source.index("`", at + 1)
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


def masked(source):
    return re.sub(r'`[^`]*`|"(?:[^"\\\n]|\\.)*"|\'(?:[^\'\\\n]|\\.)*\'', lambda found: '"' + "x" * (len(found.group()) - 2) + '"', source)


def functions(source):
    source = stripped(source)
    hidden = masked(source)
    found = {}
    for head in re.finditer(r"(?m)^func (\w+)\([^)]*\)[^{\n]*\{", hidden):
        depth, at = 1, head.end()
        while depth:
            depth += {"{": 1, "}": -1}.get(hidden[at], 0)
            at += 1
        found[head.group(1)] = source[head.end():at - 1]
    return found


def text(token):
    if token.startswith("`"):
        return token[1:-1]
    return json.loads(token)


def menu(body):
    found = [(text(name), target) for name, target in re.findall(r"Description:\s*(" + STRING + r"),\s*Color:\s*[\w.]+,\s*Function:\s*([\w.]+),", body)]
    if not found or len(found) != body.count("Description:"):
        raise ValueError("WindowsSpyBlocker shows a menu swisstool does not read")
    return found


def fields(source, start):
    found = re.search(start + r"\s*\{(.*?)\n\s*\}", source, re.S)
    if not found:
        raise ValueError("WindowsSpyBlocker keeps its settings in a way swisstool does not read")
    return dict(re.findall(r"(\w+)\s+[\w.]+\s+`json:\"(\w+)\"`", found.group(1)))


def quiet(name, body):
    if CHANGES.search(body):
        raise ValueError("WindowsSpyBlocker changes something in %s, which swisstool does not read" % name)


def written(data):
    return data.replace("%", "%%").replace('"', '\\"')


class Reader:
    def __init__(self, found):
        self.found = found
        self.out = []

    def source(self, name):
        return decoded(self.found[name])

    def emit(self, setting, line, marks=None):
        self.out.append((setting, line, list(marks or [])))

    def settings(self):
        for name, target in menu(functions(self.source(MAIN))["main"]):
            if target == "telemetry.Menu":
                self.telemetry()
            elif target != "dev.Menu" or name != DEV:
                raise ValueError("WindowsSpyBlocker shows a menu swisstool does not read: " + name[:80])
        return self.out

    def telemetry(self):
        for name, target in menu(functions(self.source(TELEMETRY))["Menu"]):
            if target == "firewall.Menu":
                self.firewall()
            elif target == "ncsi.Menu":
                self.ncsi()
            else:
                raise ValueError("WindowsSpyBlocker shows a menu swisstool does not read: " + name[:80])

    def rules(self, rule):
        prefix = re.search(r'const PREFIX = (' + STRING + ')', stripped(self.source(FIREWALL)))
        if not prefix:
            raise ValueError("WindowsSpyBlocker names its firewall rules in a way swisstool does not read")
        lines = decoded(self.found["data/firewall/%s.txt" % rule]).split("\n")
        found = [line.strip() for line in lines if re.fullmatch(IPV4 + "(?:-" + IPV4 + ")?", line.strip())]
        return text(prefix.group(1)) + (rule[:1].upper() + rule[1:] if rule else ""), sorted(found)

    def firewall(self):
        code = functions(self.source(FIREWALL))
        constants = dict(re.findall(r"(RULES_\w+)\s*=\s*(" + STRING + ")", stripped(self.source(DATA))))
        adding = re.sub(r"\s+", " ", code["addFirewallRule"])
        if '"advfirewall", "firewall", "add", "rule", fmt.Sprintf(`name="%s-%s"`, prefix, ip), "dir=out", "protocol=any", "action=block", fmt.Sprintf(`remoteip="%s"`, ip),' not in adding:
            raise ValueError("WindowsSpyBlocker adds a firewall rule in a way swisstool does not read")
        if '"advfirewall", "firewall", "delete", "rule", fmt.Sprintf(`name="%s"`, name),' not in re.sub(r"\s+", " ", code["removeFirewallRule"]):
            raise ValueError("WindowsSpyBlocker removes a firewall rule in a way swisstool does not read")
        everything = [text(value) for value in constants.values()]
        for name, target in menu(code["Menu"]):
            body = code[target]
            found = re.fullmatch(r"\s*addRules\(data\.(RULES_\w+)\)\s*return nil\s*", body)
            if found:
                prefix, addresses = self.rules(text(constants[found.group(1)]))
                for address in addresses:
                    self.emit(name, 'netsh advfirewall firewall add rule name="%s-%s" dir=out protocol=any action=block remoteip="%s"' % (prefix, address, address))
            elif target == "removeRules":
                for rule in everything:
                    prefix, addresses = self.rules(rule)
                    for address in addresses:
                        self.emit(name, 'netsh advfirewall firewall delete rule name="%s-%s"' % (prefix, address))
            else:
                quiet(name, body)

    def ncsi(self):
        code = functions(self.source(NCSI))
        config = stripped(self.source(CONFIG))
        names, probe = fields(config, r"Reg struct"), fields(config, r"type NcsiProbe struct")
        probes = fields(config, r"Probes struct")
        settings = json.loads(self.source(SETTINGS))["ncsi"]
        body = code["setNcsi"]
        place = re.search(r"windows\.OpenRegKey\(registry\.(\w+), config\.Settings\.Ncsi\.Reg\.(\w+), registry\.WRITE\)", body)
        writes = re.findall(r"windows\.SetRegString\(key, config\.Settings\.Ncsi\.Reg\.(\w+), probe\.(\w+)\)", body)
        if not place or place.group(1) not in HIVES or not writes or len(writes) != len(re.findall(r"\bwindows\.\w+\(", body)) - 1:
            raise ValueError("WindowsSpyBlocker writes its NCSI values in a way swisstool does not read")
        key = HIVES[place.group(1)] + "\\" + settings["reg"][names[place.group(2)]]
        for name, target in menu(code["Menu"]):
            found = re.fullmatch(r"\s*defer timeu\.Track\(time\.Now\(\)\)\s*return setNcsi\(config\.Settings\.Ncsi\.Probes\.(\w+)\)\s*", code[target])
            if not found:
                quiet(name, code[target])
                continue
            chosen = settings["probes"][probes[found.group(1)]]
            for value, field in writes:
                data = chosen[probe[field]]
                marks = []
                if data.endswith("\n"):
                    data, marks = data[:-1], [BREAK]
                if re.search(r"[\x00-\x1f]", data):
                    raise ValueError("WindowsSpyBlocker writes a value swisstool cannot write as one reg command: " + data[:80])
                self.emit(name, 'reg add "%s" /v "%s" /t REG_SZ /d "%s" /f' % (key, settings["reg"][names[value]], written(data)), marks)


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no WindowsSpyBlocker project")
    return Reader(found).settings()


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, marks in settings(data):
        bat += [tag(name), line] + marks
    return {"windowsspyblocker.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
