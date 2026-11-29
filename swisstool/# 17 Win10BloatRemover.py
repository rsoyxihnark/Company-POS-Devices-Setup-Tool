import io
import re
import zipfile

ID = 17
NAME = "Win10BloatRemover"
SOURCE = "Win10BloatRemover-5.0.zip"

MENU = "src/UI/MenuEntries.cs"
CONFIG = "src/AppConfiguration.cs"
PROJECT = "src/Win10BloatRemover.csproj"
OPERATIONS = "src/Operations/"
PRODUCT = "<Product>Windows 10 Bloat Remover</Product>"
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services"
HIVES = {"LocalMachine": "HKEY_LOCAL_MACHINE", "CurrentUser": "HKEY_CURRENT_USER", "ClassesRoot": "HKEY_CLASSES_ROOT", "Users": "HKEY_USERS"}
VIEWS = {"x86": "/reg:32", "x64": "/reg:64"}
KINDS = {"String": "REG_SZ", "ExpandString": "REG_EXPAND_SZ", "DWord": "REG_DWORD", "QWord": "REG_QWORD", "MultiString": "REG_MULTI_SZ", "Binary": "REG_BINARY"}
SKIPPED = ("FeaturesRemover", "ScheduledTasksDisabler", "BrowserOpener", "LicensePrinter", "AskForRebootOperation", "EdgeRemover")
REMOVAL = re.compile(r"Uninstall|Leftovers|Residual|NewUsers")
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
FOLDER = GUESS + "Win10BloatRemover works this path out from the Windows folder as it runs, so the SystemRoot variable stands in for it here"
CACHE = {}


class Unknown:
    def __init__(self, what):
        self.what = what


class Prefix:
    def __init__(self, name):
        self.name = name


class Key:
    def __init__(self, hive, path, view, default=False):
        self.hive, self.path, self.view, self.default = hive, path, view, default

    def full(self, sub=""):
        parts = [self.hive] + [part for part in (self.path, sub) if part]
        return "\\".join(part.strip("\\") for part in parts)


def files(data):
    if data[:2] != b"PK":
        return None
    try:
        with zipfile.ZipFile(io.BytesIO(data)) as archive:
            found = {}
            for name in archive.namelist():
                cut = name.find("src/")
                if cut >= 0 and name.endswith((".cs", ".csproj")):
                    found[name[cut:]] = archive.read(name).decode("utf-8-sig").replace("\r\n", "\n")
    except (zipfile.BadZipFile, UnicodeDecodeError):
        return None
    if MENU not in found or CONFIG not in found or PRODUCT not in found.get(PROJECT, ""):
        return None
    return found


def detect(data):
    return files(data) is not None


def lex(source):
    found, at, size = [], 0, len(source)
    while at < size:
        char = source[at]
        if char in " \t\n\r":
            at += 1
            continue
        if source.startswith("//", at):
            at = source.find("\n", at)
            at = size if at < 0 else at
            continue
        if source.startswith("/*", at):
            at = source.index("*/", at) + 2
            continue
        match = re.match(r'(\$*)("{3,})', source[at:])
        if match:
            close = source.index(match.group(2), at + match.end())
            found.append(("raw", source[at + match.end():close]))
            at = close + len(match.group(2))
            continue
        match = re.match(r'(\$@|@\$|@|\$)?"', source[at:])
        if match:
            prefix, end = match.group(1) or "", at + match.end()
            verbatim, text = "@" in prefix, []
            while True:
                piece = source[end]
                if verbatim and piece == '"' and source[end + 1:end + 2] == '"':
                    text.append('"')
                    end += 2
                elif piece == '"':
                    break
                elif not verbatim and piece == "\\":
                    text.append({"n": "\n", "t": "\t", "\\": "\\", '"': '"', "'": "'", "0": "\0"}.get(source[end + 1], source[end + 1]))
                    end += 2
                else:
                    text.append(piece)
                    end += 1
            found.append(("istr" if "$" in prefix else "str", "".join(text)))
            at = end + 1
            continue
        match = re.match(r"'(\\.|[^'])'", source[at:])
        if match:
            found.append(("char", match.group(1)))
            at += match.end()
            continue
        match = re.match(r"[A-Za-z_][A-Za-z0-9_]*", source[at:])
        if match:
            found.append(("name", match.group()))
            at += match.end()
            continue
        match = re.match(r"[0-9][0-9A-Fa-fxX_]*[uUlL]*", source[at:])
        if match:
            found.append(("number", match.group()))
            at += match.end()
            continue
        match = re.match(r"=>|==|!=|<=|>=|&&|\|\||\?\?|\?\.|::|\+\+|--|\+=|-=", source[at:])
        piece = match.group() if match else char
        found.append(("punct", piece))
        at += len(piece)
    return found


OPEN, CLOSE = {"(": ")", "{": "}", "[": "]"}, {")", "}", "]"}


def closing(tokens, at):
    depth = 0
    for spot in range(at, len(tokens)):
        kind, value = tokens[spot]
        if kind == "punct" and value in OPEN:
            depth += 1
        elif kind == "punct" and value in CLOSE:
            depth -= 1
            if not depth:
                return spot
    raise ValueError("the Win10BloatRemover source has a bracket that is never closed")


def split(tokens, mark=","):
    parts, current, at = [], [], 0
    while at < len(tokens):
        kind, value = tokens[at]
        if kind == "punct" and value in OPEN:
            end = closing(tokens, at)
            current += tokens[at:end + 1]
            at = end + 1
            continue
        if kind == "punct" and value == mark:
            parts.append(current)
            current = []
        else:
            current.append(tokens[at])
        at += 1
    if current:
        parts.append(current)
    return parts


def classes(source):
    tokens = lex(source)
    found, at = {}, 0
    while at < len(tokens):
        if tokens[at] == ("name", "class"):
            name = tokens[at + 1][1]
            brace = next(spot for spot in range(at, len(tokens)) if tokens[spot] == ("punct", "{"))
            end = closing(tokens, brace)
            found[name] = members(tokens[brace + 1:end])
            at = end + 1
            continue
        at += 1
    return found


def members(tokens):
    methods, fields, at = {}, {}, 0
    while at < len(tokens):
        kind, value = tokens[at]
        if kind == "name" and at + 1 < len(tokens) and tokens[at + 1] == ("punct", "(") and value not in ("new", "if", "foreach", "using", "base", "this"):
            end = closing(tokens, at + 1)
            params = tokens[at + 2:end]
            if end + 1 < len(tokens) and tokens[end + 1] == ("punct", "{"):
                stop = closing(tokens, end + 1)
                methods[value] = (params, tokens[end + 2:stop], False)
                at = stop + 1
                continue
            if end + 1 < len(tokens) and tokens[end + 1] == ("punct", "=>"):
                stop = next(spot for spot in range(end + 2, len(tokens)) if tokens[spot] == ("punct", ";") and depth(tokens, end + 2, spot) == 0)
                methods[value] = (params, tokens[end + 2:stop], True)
                at = stop + 1
                continue
        if kind == "punct" and value == "=" and at > 0 and tokens[at - 1][0] == "name":
            stop = next(spot for spot in range(at + 1, len(tokens)) if tokens[spot] == ("punct", ";") and depth(tokens, at + 1, spot) == 0)
            fields[tokens[at - 1][1]] = tokens[at + 1:stop]
            at = stop + 1
            continue
        if kind == "punct" and value in OPEN:
            at = closing(tokens, at) + 1
            continue
        at += 1
    return {"methods": methods, "fields": fields}


def depth(tokens, start, stop):
    level = 0
    for kind, value in tokens[start:stop]:
        if kind == "punct" and value in OPEN:
            level += 1
        elif kind == "punct" and value in CLOSE:
            level -= 1
    return level


class Reader:
    def __init__(self, found):
        project = found[PROJECT]
        platform = re.search(r"<PlatformTarget>(\w+)</PlatformTarget>", project)
        if not platform or platform.group(1) not in VIEWS:
            raise ValueError("Win10BloatRemover runs on a platform swisstool cannot place in one registry view")
        self.view = VIEWS[platform.group(1)]
        self.types = {}
        for path, text in found.items():
            if path.endswith(".cs"):
                self.types.update(classes(text))
        self.config = self.types["AppConfiguration"]["fields"]["Default"]

    def lookup(self, name, scope):
        if name in scope:
            return scope[name]
        fields = scope.get("__fields__", {})
        if name in fields:
            return self.value(fields[name], scope)
        return Unknown(name)

    def default(self, name):
        tokens = self.config
        inner = tokens[tokens.index(("punct", "{")) + 1:closing(tokens, tokens.index(("punct", "{")))]
        for part in split(inner):
            if len(part) > 2 and part[0] == ("name", name) and part[1] == ("punct", "="):
                return self.value(part[2:], {})
        raise ValueError("the Win10BloatRemover default configuration has no " + name)

    def value(self, tokens, scope):
        if not tokens:
            return Unknown("empty")
        kind, text = tokens[0]
        if len(tokens) == 1:
            if kind == "str":
                return text
            if kind == "istr":
                return self.interpolate(text, scope)
            if kind == "number" and re.fullmatch(r"\d+", text):
                return int(text)
            if kind == "name" and text == "null":
                return None
            if kind == "name":
                return self.lookup(text, scope)
        if [token[1] for token in tokens[:2]] == ["-", ""] or (kind == "punct" and text == "-" and len(tokens) == 2 and tokens[1][0] == "number"):
            return -int(tokens[1][1])
        if kind == "punct" and text == "{" and closing(tokens, 0) == len(tokens) - 1:
            return [self.value(part, scope) for part in split(tokens[1:-1])]
        if kind == "punct" and text == "[" and closing(tokens, 0) == len(tokens) - 1:
            return [self.value(part, scope) for part in split(tokens[1:-1])]
        if tokens[:2] == [("name", "new"), ("punct", "[")] and tokens[2] == ("punct", "]") and tokens[3] == ("punct", "{"):
            return self.value(tokens[3:], scope)
        if kind == "name" and len(tokens) == 3 and tokens[1] == ("punct", ".") and text in ("RegistryValueKind", "UwpAppGroup", "UwpAppRemovalMode"):
            return (text, tokens[2][1])
        return self.call(tokens, scope)

    def interpolate(self, text, scope):
        def piece(found):
            value = self.lookup(found.group(1).strip(), scope)
            return value if isinstance(value, str) else "\0"
        out = re.sub(r"\{([^{}]+)\}", piece, text)
        return Unknown(text) if "\0" in out else out

    def arguments(self, tokens, scope):
        values, named = [], {}
        for part in split(tokens):
            if len(part) > 2 and part[0][0] == "name" and part[1] == ("punct", ":"):
                named[part[0][1]] = self.value(part[2:], scope)
            else:
                values.append(self.value(part, scope))
        return values, named

    def call(self, tokens, scope):
        words = [value for kind, value in tokens]
        text = " ".join(str(word) for word in words)
        chain = []
        at = 0
        while at < len(tokens):
            kind, value = tokens[at]
            if kind == "punct" and value == "(":
                end = closing(tokens, at)
                chain.append(("call", tokens[at + 1:end]))
                at = end + 1
            elif kind == "name":
                chain.append(("name", value))
                at += 1
            elif kind == "punct" and value in (".", "?."):
                at += 1
            else:
                return Unknown(text)
        names = [value for kind, value in chain if kind == "name"]
        if names[:2] == ["serviceRemover", "PerformBackup"] and len(chain) == 3:
            args, named = self.arguments(chain[2][1], scope)
            listed = args[0] if len(args) == 1 and isinstance(args[0], list) else args
            return [Prefix(name) for name in listed]
        if names[:2] == ["Environment", "GetFolderPath"] or names[:2] == ["Env", "GetFolderPath"]:
            return Unknown("the Windows folder")
        if len(chain) >= 3 and chain[0] == ("name", "Registry") and chain[1][0] == "name" and chain[1][1] in HIVES:
            base = Key(HIVES[chain[1][1]], "", self.view)
            return self.member(base, chain[2:], scope, text)
        if chain[:2] == [("name", "RegistryUtils"), ("name", "LocalMachine64")]:
            return self.member(Key("HKEY_LOCAL_MACHINE", "", "/reg:64"), chain[2:], scope, text)
        if chain[:2] == [("name", "RegistryUtils"), ("name", "DefaultUser")]:
            return self.member(Key("HKEY_USERS", "_loaded_Default", self.view, True), chain[2:], scope, text)
        if names[:2] == ["RegistryKey", "OpenBaseKey"]:
            args, named = self.arguments(chain[2][1], scope)
            hive = HIVES[args[0][1]] if isinstance(args[0], tuple) else None
            view = {"Registry64": "/reg:64", "Registry32": "/reg:32"}.get(args[1][1] if isinstance(args[1], tuple) else "", self.view)
            return Key(hive, "", view)
        if len(chain) >= 2 and chain[0][0] == "name" and isinstance(scope.get(chain[0][1]), Key):
            return self.member(scope[chain[0][1]], chain[1:], scope, text)
        return Unknown(text)

    def member(self, key, chain, scope, text):
        if not chain:
            return key
        if len(chain) >= 2 and chain[0][0] == "name" and chain[1][0] == "call":
            method, args = chain[0][1], chain[1][1]
            values, named = self.arguments(args, scope)
            if method in ("CreateSubKey", "OpenSubKey", "OpenSubKeyWritable") and isinstance(values[0], str):
                return self.member(Key(key.hive, key.full(values[0])[len(key.hive) + 1:], key.view, key.default), chain[2:], scope, text)
        return Unknown(text)

    def run(self, owner, method, scope, out, args=()):
        members = self.types[owner]
        params, body, expression = members["methods"][method]
        local = dict(scope)
        parts = split(params)
        names = [[value for kind, value in part if kind == "name"][-1] for part in parts]
        args = list(args)
        if parts and parts[-1][0] == ("name", "params"):
            args = args[:len(names) - 1] + [args[len(names) - 1:]]
        if len(args) > len(names):
            raise ValueError("Win10BloatRemover calls %s with more values than it takes" % method)
        local.update(zip(names, args))
        local["__fields__"] = members["fields"]
        local["__owner__"] = owner
        if expression:
            self.statement(body, local, out)
        else:
            self.block(body, local, out)

    def block(self, tokens, scope, out):
        at = 0
        while at < len(tokens):
            kind, value = tokens[at]
            if (kind, value) in (("name", "using"), ("name", "foreach"), ("name", "if")) and tokens[at + 1] == ("punct", "("):
                end = closing(tokens, at + 1)
                body_end = closing(tokens, end + 1) + 1 if tokens[end + 1] == ("punct", "{") else next(spot for spot in range(end + 1, len(tokens)) if tokens[spot] == ("punct", ";") and depth(tokens, end + 1, spot) == 0) + 1
                head, body = tokens[at + 2:end], tokens[end + 1:body_end]
                inner = body[1:-1] if body and body[0] == ("punct", "{") else body
                if value == "using":
                    local = dict(scope)
                    self.declare(head, local)
                    self.block(inner, local, out)
                elif value == "foreach":
                    variable = head[[token[1] for token in head].index("in") - 1][1]
                    listed = self.value(head[[token[1] for token in head].index("in") + 1:], scope)
                    if not isinstance(listed, list):
                        found = []
                        self.block(inner, dict(scope, **{variable: Unknown(variable)}), found)
                        if found:
                            raise ValueError("Win10BloatRemover changes the registry in a loop swisstool cannot follow")
                        listed = []
                    for item in listed:
                        local = dict(scope)
                        local[variable] = item
                        self.block(inner, local, out)
                else:
                    found = []
                    self.block(inner, dict(scope), found)
                    if found:
                        raise ValueError("Win10BloatRemover changes the registry under a condition swisstool does not read")
                    at = body_end
                    if at < len(tokens) and tokens[at] == ("name", "else"):
                        stop = closing(tokens, at + 1) + 1 if tokens[at + 1] == ("punct", "{") else next(spot for spot in range(at + 1, len(tokens)) if tokens[spot] == ("punct", ";") and depth(tokens, at + 1, spot) == 0) + 1
                        self.block(tokens[at + 1:stop], dict(scope), found)
                        if found:
                            raise ValueError("Win10BloatRemover changes the registry under a condition swisstool does not read")
                        at = stop
                    continue
                at = body_end
                continue
            if (kind, value) in (("name", "try"), ("name", "finally")) and tokens[at + 1] == ("punct", "{"):
                end = closing(tokens, at + 1)
                self.block(tokens[at + 2:end], scope, out)
                at = end + 1
                continue
            if (kind, value) == ("name", "catch"):
                at += 1
                if tokens[at] == ("punct", "("):
                    at = closing(tokens, at) + 1
                at = closing(tokens, at) + 1
                continue
            if kind == "punct" and value == "{":
                end = closing(tokens, at)
                self.block(tokens[at + 1:end], dict(scope), out)
                at = end + 1
                continue
            stop = next((spot for spot in range(at, len(tokens)) if tokens[spot] == ("punct", ";") and depth(tokens, at, spot) == 0), len(tokens))
            self.statement(tokens[at:stop], scope, out)
            at = stop + 1

    def declare(self, tokens, scope):
        words = [value for kind, value in tokens]
        if "=" in words:
            spot = words.index("=")
            scope[words[spot - 1]] = self.value(tokens[spot + 1:], scope)

    def statement(self, tokens, scope, out):
        words = [value for kind, value in tokens]
        if not tokens or words[0] in ("return", "throw"):
            return
        if words[0] == "using":
            self.declare(tokens[1:], scope)
            return
        if "=" in words and words.index("=") > 0:
            spot = words.index("=")
            left = tokens[:spot]
            if tokens[spot - 1][0] == "name" and not any(token in (("punct", "("), ("punct", ".")) for token in left):
                scope[words[spot - 1]] = self.value(tokens[spot + 1:], scope)
                return
        text = " ".join(str(word) for word in words)
        if tokens[0][0] == "name" and len(tokens) > 1 and tokens[1] == ("punct", "(") and closing(tokens, 1) == len(tokens) - 1:
            method = words[0]
            members = self.types[scope["__owner__"]]["methods"]
            if method in members:
                if REMOVAL.search(method):
                    return
                args, named = self.arguments(tokens[2:-1], scope)
                if method == "RemoveServices":
                    out += [service(name) for name in args]
                    return
                self.run(scope["__owner__"], method, {}, out, args)
                return
        if words[:2] == ["serviceRemover", "."] and words[2] in ("BackupAndRemove", "PerformRemoval"):
            args, named = self.arguments(tokens[4:-1], scope)
            names = args[0] if len(args) == 1 and isinstance(args[0], list) else args
            out += [service(name) for name in names]
            return
        if words[:2] == ["serviceRemover", "."] and words[2] == "PerformBackup":
            return
        if words[:1] == ["Registry"] and words[2] == "SetValue":
            args, named = self.arguments(tokens[4:-1], scope)
            self.write(Key(None, "", self.view), args, named, out, text)
            return
        if words[:3] == ["RegistryUtils", ".", "SetForCurrentAndDefaultUser"]:
            args, named = self.arguments(tokens[4:-1], scope)
            if isinstance(args[0], str):
                args[0] = "HKEY_CURRENT_USER\\" + args[0]
            self.write(Key(None, "", self.view), args, named, out, text)
            return
        if tokens[-1] == ("punct", ")"):
            open_at = max(spot for spot in range(len(tokens)) if tokens[spot] == ("punct", "(") and closing(tokens, spot) == len(tokens) - 1)
            method = tokens[open_at - 1][1] if open_at >= 2 and tokens[open_at - 2] == ("punct", ".") else None
            if method in ("GrantFullControlOnSubKey", "TakeOwnershipOnSubKey", "SetAccessControl") and isinstance(self.value(tokens[:open_at - 2], scope), Key):
                return
            if method in ("SetValue", "DeleteSubKeyValue", "DeleteSubKeyTree", "DeleteValue"):
                key = self.value(tokens[:open_at - 2], scope)
                if isinstance(key, Key):
                    if key.default:
                        return
                    args, named = self.arguments(tokens[open_at + 1:-1], scope)
                    if method == "SetValue":
                        self.write(key, [key.full()] + args, named, out, text)
                    elif method == "DeleteSubKeyValue":
                        out.append('reg delete "%s" /v "%s" /f %s' % (key.full(args[0]), args[1], key.view))
                    elif method == "DeleteValue":
                        out.append('reg delete "%s" /v "%s" /f %s' % (key.full(), args[0], key.view))
                    elif isinstance(args[0], Prefix) and key.full().lower() == SERVICES.lower():
                        out.append(service(args[0].name))
                    else:
                        out.append('reg delete "%s" /f %s' % (key.full(args[0]), key.view))
                    return
        if any(kind == "name" and value in ("Registry", "RegistryUtils", "RegistryKey", "SetValue", "CreateSubKey", "DeleteSubKeyTree", "DeleteSubKeyValue", "DeleteValue", "serviceRemover") for kind, value in tokens):
            raise ValueError("Win10BloatRemover runs a line swisstool does not read: " + text[:120])

    def write(self, key, args, named, out, text):
        path = args[0]
        name = named.get("valueName", args[1] if len(args) > 1 and "valueName" not in named else None)
        rest = [value for value in args[1 if "valueName" in named else 2:]]
        data = named.get("value", rest[0] if rest else None)
        kind = rest[1] if len(rest) > 1 else named.get("valueKind")
        if not isinstance(path, str):
            raise ValueError("Win10BloatRemover writes to a key swisstool cannot read: " + text[:120])
        if isinstance(kind, tuple):
            kind = KINDS[kind[1]]
        elif isinstance(data, bool) or data is None:
            raise ValueError("Win10BloatRemover writes a value swisstool cannot read: " + text[:120])
        elif isinstance(data, int):
            kind = "REG_DWORD"
        elif isinstance(data, (str, Unknown)):
            kind = "REG_SZ"
        else:
            raise ValueError("Win10BloatRemover writes a value whose type swisstool cannot read: " + text[:120])
        marks = []
        if isinstance(data, Unknown):
            if not re.fullmatch(r"\{windowsFolder\}\\System32\\rundll32\.exe", str(text_value(data))):
                raise ValueError("Win10BloatRemover writes a value it works out as it runs: " + text[:120])
            data, marks = "%SystemRoot%\\System32\\rundll32.exe", [FOLDER]
        elif isinstance(data, str):
            data = data.replace("%", "%%")
        part = "/ve" if name is None else '/v "%s"' % name
        out.append('reg add "%s" %s /t %s /d "%s" /f %s' % (path, part, kind, data, key.view))
        out += marks


def text_value(value):
    return value.what if isinstance(value, Unknown) else value


def service(name):
    if not isinstance(name, str) or re.search(r'[\s"%^&|<>]', name):
        raise ValueError("Win10BloatRemover removes a service swisstool cannot name: %r" % (name,))
    return 'for /f "delims=" %%%%K in (\'reg query "%s" /k /f "%s" 2^>nul ^| findstr /b /c:"%s\\%s"\') do reg delete "%%%%K" /f' % (SERVICES, name, SERVICES, name)


def entries(reader, found):
    out = []
    tokens = lex(found[MENU])
    at = 0
    while at < len(tokens):
        if tokens[at] == ("name", "class") and tokens[at + 2] == ("punct", ":"):
            brace = next(spot for spot in range(at, len(tokens)) if tokens[spot] == ("punct", "{"))
            end = closing(tokens, brace)
            body = tokens[brace + 1:end]
            words = [value for kind, value in body]
            label = None
            if "FullName" in words:
                spot = words.index("FullName")
                if body[spot + 1] == ("punct", "=>") and body[spot + 2][0] == "str":
                    label = body[spot + 2][1]
            made = None
            if "CreateNewOperation" in words:
                spot = words.index("CreateNewOperation")
                rest = words[spot:]
                if "new" in rest:
                    made = rest[rest.index("new") + 1]
            if label and made:
                out.append((label, made))
            at = end + 1
            continue
        at += 1
    return out


def operation(reader, made):
    out = []
    if made in SKIPPED:
        return out
    if made == "ServiceRemovalOperation":
        return [service(name) for name in reader.default("ServicesToRemove")]
    if made == "UwpAppGroupRemover":
        groups = reader.default("UWPAppsToRemove")
        if reader.default("UWPAppsRemovalMode") != ("UwpAppRemovalMode", "AllUsers"):
            return out
        ctor = reader.types[made]["methods"][made][1]
        words = [value for kind, value in ctor]
        steps = {}
        for at, word in enumerate(words):
            if word == "UwpAppGroup" and words[at + 1] == "." and words[at + 3] == ",":
                steps[words[at + 2]] = words[at + 4]
        for group in groups:
            method = steps.get(group[1])
            if method and not REMOVAL.search(method):
                reader.run(made, method, {}, out)
        return out
    if made not in reader.types or "Run" not in reader.types[made]["methods"]:
        raise ValueError("Win10BloatRemover has an operation swisstool does not know: " + made)
    reader.run(made, "Run", {}, out)
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Win10BloatRemover source")
    reader = Reader(found)
    bat = ["chcp 65001 >nul"]
    for label, made in entries(reader, found):
        for line in operation(reader, made):
            if not line.startswith(GUESS):
                bat.append(tag(label))
            bat.append(line)
    return {"win10bloatremover.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
