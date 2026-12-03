import io
import re
import zipfile

ID = 34
NAME = "Windows-On-Reins"
SOURCE = "Windows-On-Reins-master.zip"

SCRIPT = "wor.ps1"
README = "README.md"
MARK = "# Windows On Reins - Windows 10 Ameliorated, Bloatware removal, privacy fix and performance optimization"
HIVES = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKCR": "HKEY_CLASSES_ROOT"}
KINDS = {"dword": "REG_DWORD", "qword": "REG_QWORD", "string": "REG_SZ", "expandstring": "REG_EXPAND_SZ", "multistring": "REG_MULTI_SZ", "binary": "REG_BINARY"}
STARTS = {"automatic": 2, "manual": 3, "disabled": 4}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
LOOP = "for /f \"delims=\" %%%%%s in ('reg query \"%s\" /k /f \"%s\" 2^>nul ^| findstr /b /i \"HKEY_\"') do "
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
UNTYPED = GUESS + "the program gives no type here, and PowerShell only writes REG_SZ when the value does not exist yet"
TEXT_KEPT = "Windows keeps %s as text (REG_SZ), and the program writes it as a number (REG_DWORD)"
NOTES = {
    ("HKEY_CURRENT_USER\\Control Panel\\Mouse", "MouseSpeed"): TAG + TEXT_KEPT % "MouseSpeed",
    ("HKEY_CURRENT_USER\\Control Panel\\Mouse", "MouseThreshold1"): TAG + TEXT_KEPT % "MouseThreshold1",
    ("HKEY_CURRENT_USER\\Control Panel\\Mouse", "MouseThreshold2"): TAG + TEXT_KEPT % "MouseThreshold2",
    ("HKEY_CURRENT_USER\\Control Panel\\Accessibility\\StickyKeys", "Flags"): TAG + TEXT_KEPT % "Flags",
    ("HKEY_LOCAL_MACHINE\\Software\\Microsoft\\Windows\\CurrentVersion\\Policies\\Attachments", "SaveZoneInformation"): TAG + "SaveZoneInformation 2 keeps the zone information that locks a saved attachment, the opposite of the setting name",
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Defender\\DisableCatchupFullScan", "value"): TAG + "the program writes 0 for every Defender policy, and DisableCatchupFullScan 0 leaves catch-up full scans on",
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Defender\\DisableCatchupQuickScan", "value"): TAG + "the program writes 0 for every Defender policy, and DisableCatchupQuickScan 0 leaves catch-up quick scans on",
}
SKIPPED = TAG + "the program means to leave Cortana out, but -ne compares each key name with Microsoft.Windows.Cortana* letter for letter, so no key is left out"
HELPERS = {
    "Set-ProtectedRegistryValue": "Set-ItemProperty -Path $normalizedPath -Name $Name -Value $Value -Type $Type -ErrorAction Stop",
    "Set-RegistryValue": "Set-ItemProperty -Path $normalizedPath -Name $Name -Value $Value -Type $Type -ErrorAction Stop",
    "Remove-RegistryValue": "Remove-Item -Path $normalizedPath -Recurse -Force -ErrorAction Stop",
    "Set-ServiceConfiguration": "Set-Service -Name $Name -StartupType $StartupType -ErrorAction Stop",
    "Set-ServiceConfigurationWithScExe": "-ArgumentList \"config `\"$Name`\" start= $scStartupType\"",
}
QUIET = {"write-logmessage", "write-host", "start-operation", "complete-operation", "return", "exit", "param", "start-sleep", "show-finalsummary", "set-strictmode"}
STATIC = {"[ Net.ServicePointManager ; ] ::SecurityProtocol = [ Net.SecurityProtocolType ; ] ::Tls12"}
LEFT = {
    "stop-processsafely": "closing a process",
    "stop-process": "closing a process",
    "remove-directory": "deleting files or folders",
    "remove-file": "deleting files or folders",
    "remove-item": "deleting files or folders",
    "start-process": "starting a program",
    "disable-scheduledtask": "a scheduled task",
    "unregister-scheduledtask": "a scheduled task",
    "powercfg": "power settings",
    "vssadmin": "restore points and shadow copies",
    "set-content": "the hosts file",
    "disable-windowsoptionalfeature": "dism",
    "set-acl": "file permissions",
    "takeown": "file permissions",
    "set-executionpolicy": "PowerShell",
    "invoke-expression": "downloading",
    "new-psdrive": "PowerShell",
    "set-smbserverconfiguration": "PowerShell",
    "disable-netadapterbinding": "PowerShell",
    "restart-computer": "PowerShell",
    "disable-windowsfirewallservice": "the firewall",
    "disable-windowsfirewallprofiles": "the firewall",
}
PIPED = {
    "get-appxpackage": "app package removal",
    "get-scheduledtask": "a scheduled task",
    "get-netconnectionprofile": "PowerShell",
    "get-netfirewallprofile": "the firewall",
}
METHODS = {"addaccessrule": "file permissions", "setdnsserversearchorder": "IP addresses or routes"}
READS = re.compile(r"(?i)^(get-\w+|test-\w+|read-host|new-object)$")
FIREWALL = re.compile(r"(?i)MpsSvc|WindowsFirewall|advfirewall|NetFirewallProfile")


class Unknown:
    pass


UNKNOWN = Unknown()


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
    if SCRIPT not in found or MARK not in found.get(README, b"").decode("utf-8", "replace"):
        return None
    return found


def detect(data):
    return files(data) is not None


def decoded(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16").replace("\r\n", "\n")
    return raw.decode("utf-8-sig").replace("\r\n", "\n")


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


def lex(source):
    found, at, size = [], 0, len(source)
    while at < size:
        char = source[at]
        if char in " \t\r":
            at += 1
        elif char == "`" and source[at + 1:at + 2] == "\n":
            at += 2
        elif char == "\n":
            found.append(("nl", "\n"))
            at += 1
        elif source.startswith("<#", at):
            at = source.index("#>", at) + 2
        elif char == "#":
            end = source.find("\n", at)
            at = size if end < 0 else end
        elif source.startswith("@'\n", at) or source.startswith('@"\n', at):
            close = "\n" + source[at + 1] + "@"
            end = source.index(close, at + 3)
            found.append(("str", source[at + 3:end]))
            at = end + len(close)
        elif char == "'":
            end = at + 1
            while True:
                end = source.index("'", end)
                if source[end + 1:end + 2] != "'":
                    break
                end += 2
            found.append(("str", source[at + 1:end].replace("''", "'")))
            at = end + 1
        elif char == '"':
            end = quoted(source, at + 1)
            found.append(("xstr", source[at + 1:end]))
            at = end + 1
        elif source.startswith(("@(", "@{", "$("), at):
            found.append(("open", source[at:at + 2]))
            at += 2
        elif char in "([{":
            found.append(("open", char))
            at += 1
        elif char in ")]}":
            found.append(("close", char))
            at += 1
        elif source.startswith("+=", at):
            found.append(("punct", "+="))
            at += 2
        elif char in ",;|=!":
            found.append(("punct", char))
            at += 1
        elif char == "$":
            match = re.match(r"\$\{([^}]+)\}|\$((?:[\w?]+:)?\w+(?:\.\w+)*)", source[at:])
            if not match:
                raise ValueError("Windows-On-Reins holds a $ swisstool does not read: " + source[at:at + 40])
            found.append(("var", match.group(1) or match.group(2)))
            at += match.end()
        else:
            match = re.match(r"(?:`.|[^\s(){}\[\],;|=!'\"`$])+", source[at:])
            found.append(("word", re.sub(r"`(.)", r"\1", match.group(0))))
            at += match.end()
    return found


class Group:
    def __init__(self, opener, body):
        self.opener = opener
        self.body = body


def word(node):
    return node[1].lower() if isinstance(node, tuple) and node[0] == "word" else None


def joins(current, tokens, at):
    last = current[-1]
    if isinstance(last, tuple) and last[0] == "punct" and last[1] in ("|", ",", "=", "+="):
        return True
    ahead = next((token for token in tokens[at:] if token[0] != "nl"), None)
    if ahead and ahead[0] == "word" and ahead[1].lower() in ("else", "elseif", "catch", "finally"):
        return True
    return bool(ahead and ahead[0] == "punct" and ahead[1] == "|")


def block(tokens, at, closer):
    statements, current = [], []
    while at < len(tokens):
        kind, text = tokens[at]
        if kind == "close":
            if closer is None or {"(": ")", "@(": ")", "$(": ")", "{": "}", "@{": "}", "[": "]"}[closer] != text:
                raise ValueError("Windows-On-Reins has a bracket swisstool cannot match")
            if current:
                statements.append(current)
            return statements, at + 1
        if kind == "open":
            body, at = block(tokens, at + 1, text)
            current.append(Group(text, body))
            continue
        if kind == "nl" or (kind == "punct" and text == ";"):
            if current and joins(current, tokens, at + 1):
                at += 1
                continue
            if current:
                statements.append(current)
            current = []
            at += 1
            continue
        current.append(tokens[at])
        at += 1
    if closer is not None:
        raise ValueError("Windows-On-Reins has a bracket that is never closed")
    if current:
        statements.append(current)
    return statements, at


def flat(nodes):
    found = []
    for node in nodes:
        if isinstance(node, Group):
            found.append(("open", node.opener))
            for statement in node.body:
                found += flat(statement) + [("punct", ";")]
            found.append(("close", {"(": ")", "@(": ")", "$(": ")", "{": "}", "@{": "}", "[": "]"}[node.opener]))
        else:
            found.append(node)
    return found


def shown(token):
    kind, text = token
    if kind == "var":
        return "$" + text
    if kind == "str":
        return "'" + text + "'"
    if kind == "xstr":
        return '"' + text + '"'
    return text


def text_of(nodes):
    return " ".join(shown(token) for token in flat(nodes))


def raw(node, env):
    if isinstance(node, tuple) and node[0] == "word":
        return node[1]
    return single([node], env)


def configured(test):
    return any(token[0] == "var" and token[1].split(".")[0].lower() == "config" for token in flat(test))


def split(nodes, mark):
    parts, current = [], []
    for node in nodes:
        if node == ("punct", mark):
            parts.append(current)
            current = []
        else:
            current.append(node)
    return parts + [current]


def member(value, path):
    for part in path:
        if isinstance(value, dict):
            found = [item for key, item in value.items() if key.lower() == part.lower()]
            if not found:
                return UNKNOWN
            value = found[0]
        else:
            return UNKNOWN
    return value


def lookup(name, env):
    parts = name.split(".")
    base = parts[0].lower()
    if base in ("true", "false", "null") and len(parts) == 1:
        return {"true": True, "false": False, "null": None}[base]
    if base not in env:
        return UNKNOWN
    return member(env[base], parts[1:])


def expand(raw, env):
    out, at = [], 0
    while at < len(raw):
        if raw.startswith("$(", at):
            end = inner(raw, at + 2)
            value = evaluate(block(lex(raw[at + 2:end]), 0, None)[0], env)
            at = end + 1
        elif raw[at] == "$":
            found = re.match(r"\$((?:\w+:)?\w+)", raw[at:])
            if not found:
                out.append("$")
                at += 1
                continue
            value = lookup(found.group(1), env)
            at += found.end()
        elif raw[at] == "`":
            out.append({"n": "\n", "t": "\t", "0": "\x00"}.get(raw[at + 1], raw[at + 1]))
            at += 2
            continue
        else:
            out.append(raw[at])
            at += 1
            continue
        if not isinstance(value, (str, int)) or isinstance(value, bool):
            return UNKNOWN
        out.append(str(value))
    return "".join(out)


def evaluate(statements, env):
    values = []
    for statement in statements:
        for part in split(statement, ","):
            value = single(part, env)
            if isinstance(value, Unknown):
                return UNKNOWN
            values.append(value)
    return values[0] if len(values) == 1 and len(statements) == 1 and len(split(statements[0], ",")) == 1 else values


def single(nodes, env):
    if len(nodes) == 1:
        node = nodes[0]
        if isinstance(node, Group):
            if node.opener == "@(":
                found = []
                for statement in node.body:
                    for part in split(statement, ","):
                        value = single(part, env)
                        if isinstance(value, Unknown):
                            return UNKNOWN
                        found += value if isinstance(value, list) else [value]
                return found
            if node.opener == "@{":
                found = {}
                for statement in node.body:
                    if len(statement) < 3 or statement[1] != ("punct", "=") or not isinstance(statement[0], tuple) or statement[0][0] != "word":
                        return UNKNOWN
                    found[statement[0][1]] = single(statement[2:], env)
                return found
            if node.opener in ("(", "$(") and len(node.body) == 1:
                return single(node.body[0], env)
            return UNKNOWN
        kind, text = node
        if kind == "str":
            return text
        if kind == "xstr":
            return expand(text, env)
        if kind == "var":
            return lookup(text, env)
        if kind == "word" and re.fullmatch(r"-?\d+", text):
            return int(text)
        return UNKNOWN
    if word(nodes[0]) == "if":
        return choose(nodes, env, value=True)
    if len(nodes) == 3 and word(nodes[1]) in ("-like", "-in", "-eq", "-ne", "-le"):
        left, right = single(nodes[:1], env), single(nodes[2:], env)
        if isinstance(left, Unknown) or isinstance(right, Unknown):
            return UNKNOWN
        test = word(nodes[1])
        if test == "-like":
            return isinstance(left, str) and isinstance(right, str) and re.fullmatch(re.escape(right).replace("\\*", ".*"), left, re.I) is not None
        if test == "-in":
            return left in (right if isinstance(right, list) else [right])
        if test == "-le":
            return left <= right
        same = left.lower() == right.lower() if isinstance(left, str) and isinstance(right, str) else left == right
        return same if test == "-eq" else not same
    return UNKNOWN


def choose(nodes, env, value=False):
    branches, at = [], 0
    while at < len(nodes):
        head = word(nodes[at])
        if head in ("if", "elseif"):
            branches.append((nodes[at + 1], nodes[at + 2]))
            at += 3
        elif head == "else":
            branches.append((None, nodes[at + 1]))
            at += 2
        else:
            raise ValueError("Windows-On-Reins writes an if swisstool does not read: " + text_of(nodes)[:80])
    for test, body in branches:
        if not isinstance(body, Group) or body.opener != "{" or (test is not None and (not isinstance(test, Group) or test.opener != "(")):
            raise ValueError("Windows-On-Reins writes an if swisstool does not read: " + text_of(nodes)[:80])
    if value:
        for test, body in branches:
            verdict = True if test is None else single(test.body[0], env) if len(test.body) == 1 else UNKNOWN
            if isinstance(verdict, Unknown):
                return UNKNOWN
            if verdict:
                return evaluate(body.body, env)
        return None
    return branches


def arguments(nodes, env, order=()):
    named, at, place = {}, 0, 0
    while at < len(nodes):
        token = nodes[at]
        if isinstance(token, tuple) and token[0] == "word" and token[1].startswith("-") and not re.fullmatch(r"-\d+", token[1]):
            name = token[1][1:].lower()
            if at + 1 < len(nodes) and not (isinstance(nodes[at + 1], tuple) and nodes[at + 1][0] == "word" and nodes[at + 1][1].startswith("-")):
                named[name] = single([nodes[at + 1]], env)
                at += 2
            else:
                named[name] = True
                at += 1
        else:
            if place >= len(order):
                raise ValueError("Windows-On-Reins passes an argument swisstool does not read: " + text_of(nodes)[:80])
            named[order[place]] = single([token], env)
            place += 1
            at += 1
    return named


def key_of(path):
    if not isinstance(path, str):
        raise ValueError("Windows-On-Reins works out a registry path as it runs, which swisstool does not read")
    found = re.match(r"^(HKLM|HKCU|HKCR):\\?(.*)$", path, re.I)
    if not found:
        raise ValueError("Windows-On-Reins writes to a registry path swisstool does not read: " + path[:80])
    return HIVES[found.group(1).upper()] + "\\" + re.sub(r"\\+", r"\\", found.group(2)).strip("\\")


def written(data):
    return data.replace("%", "%%").replace('"', '\\"')


class Reader:
    def __init__(self, script):
        self.statements = block(lex(script), 0, None)[0]
        self.functions = {}
        self.out = []
        self.env = {}
        for statement in self.statements:
            if word(statement[0]) == "function":
                if len(statement) != 3 or not isinstance(statement[2], Group):
                    raise ValueError("Windows-On-Reins defines a function swisstool does not read: " + text_of(statement)[:80])
                self.functions[statement[1][1].lower()] = statement[2].body
        for name, line in HELPERS.items():
            found = re.search(r"(?ms)^function " + re.escape(name) + r" \{\n(.*?)^\}$", script)
            if name.lower() not in self.functions or not found or line not in found.group(1):
                raise ValueError("Windows-On-Reins changes the registry in %s in a way swisstool does not read" % name)
        for name in ("disable-windowsfirewallservice", "disable-windowsfirewallprofiles"):
            body = text_of([Group("{", self.functions.get(name, []))])
            touched = re.findall(r"(?i)HK(?:LM|CU|CR)\\?:?\\[^\"\s`]+|-Name\s+\S+", body)
            if not body or not all(FIREWALL.search(part) for part in touched):
                raise ValueError("Windows-On-Reins changes something besides the firewall in " + name)

    def emit(self, name, line, marks=()):
        if not isinstance(name, str) or not name.strip():
            raise ValueError("Windows-On-Reins names a setting in a way swisstool does not read: " + line[:80])
        self.out.append((name.strip(), line, list(marks)))

    def settings(self):
        self.run(self.statements, self.env, top=True)
        return self.out

    def run(self, statements, env, top=False):
        for statement in statements:
            self.statement(statement, env, top)

    def statement(self, nodes, env, top):
        head = word(nodes[0])
        if head == "function" and top:
            return
        if head in QUIET:
            return
        if head == "if":
            for test, body in choose(nodes, env):
                verdict = UNKNOWN
                if test is None:
                    verdict = True
                elif len(test.body) == 1 and not configured(test.body[0]):
                    verdict = single(test.body[0], env)
                if verdict is not False:
                    self.run(body.body, env)
                if verdict is True:
                    break
            return
        if head == "try":
            self.run(nodes[1].body, env)
            at = 2
            while at < len(nodes):
                if word(nodes[at]) == "catch" and isinstance(nodes[at + 1], Group):
                    self.quiet(nodes[at + 1].body)
                    at += 2
                elif word(nodes[at]) == "finally" and isinstance(nodes[at + 1], Group):
                    at += 2
                else:
                    raise ValueError("Windows-On-Reins writes a try swisstool does not read: " + text_of(nodes)[:80])
            return
        if head == "foreach":
            self.loop(nodes, env)
            return
        if head == "for":
            self.counted(nodes, env)
            return
        if isinstance(nodes[0], tuple) and nodes[0][0] == "var":
            self.assign(nodes, env)
            return
        if head is None:
            if text_of(nodes) in STATIC:
                return
            raise ValueError("Windows-On-Reins runs a line swisstool does not read: " + text_of(nodes)[:80])
        stages = split(nodes, "|")
        first = word(stages[0][0])
        if len(stages) > 1:
            self.pipeline(stages, env)
            return
        if first in LEFT:
            return
        if first in ("set-protectedregistryvalue", "set-registryvalue"):
            self.set_value(arguments(nodes[1:], env), "dword" if first == "set-protectedregistryvalue" else "string")
            return
        if first == "remove-registryvalue":
            found = arguments(nodes[1:], env)
            key = key_of(found.get("path"))
            if found.get("name"):
                self.emit(found.get("description"), 'reg delete "%s" /v "%s" /f' % (key, found["name"]))
            else:
                self.emit(found.get("description"), 'reg delete "%s" /f' % key)
            return
        if first in ("set-serviceconfiguration", "set-serviceconfigurationwithscexe"):
            found = arguments(nodes[1:], env)
            service, start = found.get("name"), str(found.get("startuptype")).lower()
            if not isinstance(service, str) or not re.fullmatch(r"[\w.-]+", service) or start not in STARTS:
                raise ValueError("Windows-On-Reins changes a service swisstool cannot read: " + text_of(nodes)[:80])
            line = 'reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, service, STARTS[start])
            if first == "set-serviceconfiguration":
                line = 'reg query "%s%s" >nul 2>&1 && %s' % (SERVICES, service, line)
            self.emit(found.get("description"), line)
            return
        if first == "reg":
            words = [raw(node, env) for node in nodes[1:]]
            if words and str(words[0]).lower() in ("load", "unload", "delete") and re.match(r"(?i)^(hku|HKEY_USERS)\\Default\b", str(words[1])):
                return
            raise ValueError("Windows-On-Reins runs a reg command swisstool does not read: " + text_of(nodes)[:80])
        if first in self.functions:
            self.call(first, nodes[1:], env)
            return
        raise ValueError("Windows-On-Reins runs a line swisstool does not read: " + text_of(nodes)[:80])

    def quiet(self, statements):
        for statement in statements:
            if word(statement[0]) not in ("write-logmessage", "write-host", "return", "start-sleep", "exit"):
                raise ValueError("Windows-On-Reins does more than log when something fails: " + text_of(statement)[:80])

    def call(self, name, nodes, env):
        body = self.functions[name]
        local = dict((key, value) for key, value in env.items() if key == "config")
        if body and word(body[0][0]) == "param":
            names = [node[1].lower() for node in flat(body[0][1:]) if node[0] == "var"]
            local.update(arguments(nodes, env, names))
            for key in names:
                local.setdefault(key, UNKNOWN)
            body = body[1:]
        elif nodes:
            raise ValueError("Windows-On-Reins passes arguments to %s, which takes none" % name)
        self.run(body, local)

    def assign(self, nodes, env):
        if len(nodes) < 3 or nodes[1] not in (("punct", "="), ("punct", "+=")):
            if len(nodes) >= 2 and isinstance(nodes[1], Group) and nodes[1].opener == "(":
                return self.method(nodes, env)
            stages = split(nodes, "|")
            if len(stages) > 1 and nodes[0][0] == "var":
                return self.method(stages[0], env)
            raise ValueError("Windows-On-Reins runs a line swisstool does not read: " + text_of(nodes)[:80])
        name = nodes[0][1].lower()
        right = nodes[2:]
        head = word(right[0])
        if "." in name:
            parent = lookup(name.rsplit(".", 1)[0], env)
            field = name.rsplit(".", 1)[1]
            value = single(right, env)
            keys = [key for key in parent if key.lower() == field] if isinstance(parent, dict) else []
            if not keys or nodes[1] != ("punct", "+=") or not isinstance(parent[keys[0]], list) or isinstance(value, Unknown):
                raise ValueError("Windows-On-Reins changes its settings in a way swisstool does not read: " + text_of(nodes)[:80])
            parent[keys[0]] = parent[keys[0]] + (value if isinstance(value, list) else [value])
            return
        if head in self.functions or head in ("set-protectedregistryvalue", "set-serviceconfiguration", "set-serviceconfigurationwithscexe"):
            raise ValueError("Windows-On-Reins keeps the result of a change swisstool does not read: " + text_of(nodes)[:80])
        if head in LEFT or (head is not None and head in PIPED):
            env[name] = UNKNOWN
            return
        if head is not None and not READS.match(head) and head != "if" and not re.fullmatch(r"-?\d+", head):
            raise ValueError("Windows-On-Reins works out a value with a command swisstool does not read: " + text_of(nodes)[:80])
        value = single(right, env) if head == "if" or len(split(right, ",")) == 1 else evaluate([right], env)
        if nodes[1] == ("punct", "+="):
            before = env.get(name, UNKNOWN)
            if isinstance(before, list) and not isinstance(value, Unknown):
                value = before + (value if isinstance(value, list) else [value])
            else:
                value = UNKNOWN
        env[name] = value

    def method(self, nodes, env):
        found = re.match(r"^\w+\.(\w+)$", nodes[0][1])
        if not found or found.group(1).lower() not in METHODS:
            raise ValueError("Windows-On-Reins calls a method swisstool does not read: " + text_of(nodes)[:80])

    def loop(self, nodes, env):
        if len(nodes) != 3 or not isinstance(nodes[1], Group) or not isinstance(nodes[2], Group):
            raise ValueError("Windows-On-Reins writes a foreach swisstool does not read: " + text_of(nodes)[:80])
        head = nodes[1].body[0]
        if len(head) < 3 or head[0][0] != "var" or word(head[1]) != "in":
            raise ValueError("Windows-On-Reins writes a foreach swisstool does not read: " + text_of(nodes)[:80])
        items = single(head[2:], env)
        for item in [UNKNOWN] if isinstance(items, Unknown) else items if isinstance(items, list) else [items]:
            local = dict(env)
            local[head[0][1].lower()] = item
            self.run(nodes[2].body, local)

    def counted(self, nodes, env):
        parts = nodes[1].body if len(nodes) == 3 and isinstance(nodes[1], Group) else []
        if len(parts) != 3 or len(parts[0]) != 3 or parts[0][1] != ("punct", "=") or len(parts[1]) != 3 or word(parts[1][1]) != "-le" or text_of(parts[2]) != "$" + parts[0][0][1] + " ++":
            raise ValueError("Windows-On-Reins writes a for loop swisstool does not read: " + text_of(nodes)[:80])
        name = parts[0][0][1].lower()
        start, end = single(parts[0][2:], env), single(parts[1][2:], env)
        if not isinstance(start, int) or not isinstance(end, int) or parts[1][0] != parts[0][0]:
            raise ValueError("Windows-On-Reins writes a for loop swisstool does not read: " + text_of(nodes)[:80])
        body = nodes[2].body
        if len(body) == 1 and word(body[0][0]) == "if":
            branches = choose(body[0], env)
            test = branches[0][0].body if len(branches) == 1 and branches[0][0] is not None else []
            if len(test) == 1 and len(test[0]) == 3 and test[0][0] == parts[0][0] and word(test[0][1]) == "-in":
                pool = single(test[0][2:], env)
                if isinstance(pool, list) and all(isinstance(number, int) and not isinstance(number, bool) for number in pool):
                    for number in sorted(number for number in set(pool) if start <= number <= end):
                        local = dict(env)
                        local[name] = number
                        self.run(branches[0][1].body, local)
                    return
        if end - start > 1000:
            raise ValueError("Windows-On-Reins counts through a range swisstool does not read: " + text_of(nodes)[:80])
        for number in range(start, end + 1):
            local = dict(env)
            local[name] = number
            self.run(body, local)

    def set_value(self, found, kind):
        name = found.get("name")
        kind = str(found.get("type", kind)).lower()
        value = found.get("value")
        path = found.get("path")
        if kind not in KINDS or not isinstance(name, str) or isinstance(value, (Unknown, bool)) or value is None:
            raise ValueError("Windows-On-Reins writes a registry value swisstool cannot read: %s %s" % (path, name))
        data = str(value)
        if isinstance(path, str) and path.endswith("*"):
            key = key_of(path[:-1])
            parent, pattern = key.rsplit("\\", 1)
            line = LOOP % ("K", parent, pattern) + 'reg add "%%%%K" /v "%s" /t %s /d "%s" /f' % (name, KINDS[kind], written(data))
            self.emit(found.get("description"), line)
            return
        key = key_of(path)
        target = '/ve' if name.lower() == "(default)" else '/v "%s"' % name
        line = 'reg add "%s" %s /t %s /d "%s" /f' % (key, target, KINDS[kind], written(data))
        self.emit(found.get("description"), line, [NOTES[(key, name)]] if (key, name) in NOTES else [])

    def pipeline(self, stages, env):
        heads = [word(stage[0]) for stage in stages]
        text = " | ".join(text_of(stage) for stage in stages)
        if heads[0] in PIPED or heads[0] in LEFT:
            return
        if heads[0] == "ipconfig" and heads[1:] == ["out-null"] and text_of(stages[0]) == "ipconfig /flushdns":
            self.emit("Flushed DNS cache", "ipconfig /flushdns")
            return
        if heads[0] == "get-childitem" and heads[-1] == "remove-item":
            path = arguments(stages[0][1:], env, ("path",)).get("path")
            if isinstance(path, str) and re.match(r"(?i)^HK", path):
                raise ValueError("Windows-On-Reins deletes registry keys in a way swisstool does not read: " + text[:80])
            return
        if heads[0] == "get-childitem" and heads[1:] == ["where-object", "foreach-object"]:
            path = arguments(stages[0][1:], env, ("path",)).get("path")
            test = text_of(stages[1][1:])
            work = stages[2][1].body if isinstance(stages[2][1], Group) else []
            names = [arguments(line[1:], env) for line in work]
            if test == '{ $_.PSChildName -ne "Microsoft.Windows.Cortana*" ; }' and all(word(line[0]) == "set-protectedregistryvalue" for line in work) and all(found.get("path") is UNKNOWN for found in names):
                key = key_of(path)
                for found in names:
                    kind = str(found.get("type", "dword")).lower()
                    line = LOOP % ("K", key, "*") + 'reg add "%%%%K" /v "%s" /t %s /d "%s" /f' % (found["name"], KINDS[kind], written(str(found["value"])))
                    self.emit("Disabling background app", line, [SKIPPED])
                return
        if heads == ["get-childitem", "get-childitem", "get-childitem", "where-object", "set-itemproperty"]:
            path = arguments(stages[0][1:], env, ("path",)).get("path")
            test = text_of(stages[3][1:])
            found = arguments(stages[4][1:], env)
            if test == '{ $_.PSChildName -eq ".Current" ; }' and len(stages[1]) == len(stages[2]) == 1 and set(found) == {"name", "value"} and str(found["name"]).lower() == "(default)":
                key = key_of(path)
                line = LOOP % ("K", key, "*") + "(" + LOOP % ("L", "%%K", "*") + '(reg query "%%L\\.Current" >nul 2>&1 && reg add "%%L\\.Current" /ve /t REG_SZ /d "' + written(found["value"]) + '" /f))'
                self.emit("Disabled Windows sound effects", line, [UNTYPED])
                return
        raise ValueError("Windows-On-Reins runs a pipeline swisstool does not read: " + text[:80])


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Windows-On-Reins project")
    return Reader(decoded(found[SCRIPT])).settings()


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line[:120])
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, marks in settings(data):
        bat += [tag(name), line] + marks
    return {"windows_on_reins.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
