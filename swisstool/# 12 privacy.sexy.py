import io
import re
import zipfile

ID = 12
NAME = "privacy.sexy"
SOURCE = "privacy.sexy-0.13.8.zip"
MEMBER = "src/application/collections/windows.yaml"

SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services"
MARKS = ("\nos: windows", "\nscripting:", "language: batchfile", "\nactions:", "\nfunctions:")
PIPE = r"((?:\|\s*\b[a-zA-Z]+\b\s*)*)"
SUB = re.compile(r"\{\{\s*\$([^|\s]+)\s*" + PIPE + r"\s*\}\}")
START = re.compile(r"\{\{\s*with\s+\$([^|\s]+)\s*\}\}\s*")
END = re.compile(r"\s*\{\{\s*end\s*\}\}")
CONTEXT = re.compile(r"\{\{\s*\.\s*" + PIPE + r"\s*\}\}")
KEY = re.compile(r"""^('(?:[^']|'')*'|"(?:[^"\\]|\\.)*"|[^\s'"#\-\[\]{}][^#]*?|-[^\s#][^#]*?)\s*:(?:\s+|$)(.*)$""")
REGISTRY = ("SetRegistryValue", "DeleteRegistryValue", "DeleteRegistryKey", "SoftDeleteRegistryKey", "ClearRegistryValues", "DisableServiceInRegistry", "DisableService")
REMOVAL = ("UninstallStoreApp", "UninstallNonRemovableStoreApp", "UninstallNonRemovableStoreAppWithCleanup", "UninstallCapability", "DisableWindowsFeature")
COMMENT = re.compile(r"(?i)^(::|rem(\s|$))")
FIREWALL = re.compile(r"(?i)\bfirewall\b")
LEFTOVERS = ("Remove Edge associations", "Remove Edge (Legacy) associations")
LEFTOVER_NAMES = ("Clear OneDrive environment variable",)
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
NOTES = {
    ("HKCU\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Search", "AllowSearchToUseLocation", "1"): "1 lets Windows search use the location, though Disable search's access to location means to block it",
    ("HKLM\\Software\\Policies\\Microsoft\\Windows Defender\\Windows Defender Exploit Guard\\Network Protection", "EnableNetworkProtection", "1"): "1 turns Network Protection on, so users and apps are still kept from dangerous websites, while 0 would turn it off",
}
ESCAPES = {"0": "\0", "a": "\a", "b": "\b", "t": "\t", "\t": "\t", "n": "\n", "v": "\v", "f": "\f", "r": "\r", "e": "\x1b", " ": " ", '"': '"', "/": "/", "\\": "\\", "N": "\x85", "_": "\xa0"}


class Lines:
    def __init__(self, text):
        self.rows = text.replace("\r\n", "\n").replace("\r", "\n").split("\n")

    def indent(self, at):
        row = self.rows[at]
        return len(row) - len(row.lstrip(" "))

    def blank(self, at):
        text = self.rows[at].strip()
        return not text or text.startswith("#")

    def next(self, at):
        while at < len(self.rows) and self.blank(at):
            at += 1
        return at


def plain(text):
    text = re.sub(r"\s+#.*$", "", text).strip()
    if text in ("", "~", "null", "Null", "NULL"):
        return None
    if text in ("true", "True", "TRUE"):
        return True
    if text in ("false", "False", "FALSE"):
        return False
    if re.fullmatch(r"[-+]?[0-9]+", text):
        return int(text)
    return text


def fold(parts):
    out = ""
    for at, part in enumerate(parts):
        if at == 0:
            out = part
        elif part == "":
            out += "\n"
        elif out.endswith("\n") or out == "":
            out += part
        else:
            out += " " + part
    return out


def quoted(lines, at, column):
    line = lines.rows[at][column:]
    mark, pieces, text, pos = line[0], [], "", 1
    while True:
        while pos < len(line):
            char = line[pos]
            if mark == "'" and char == "'":
                if line[pos + 1:pos + 2] == "'":
                    text += "'"
                    pos += 2
                    continue
                pieces.append((text, False))
                return fold_quoted(pieces), at, line[pos + 1:]
            if mark == '"' and char == "\\":
                code = line[pos + 1:pos + 2]
                if code == "":
                    pieces.append((text, True))
                    text, pos = None, len(line)
                    break
                if code in ("x", "u", "U"):
                    size = {"x": 2, "u": 4, "U": 8}[code]
                    text += chr(int(line[pos + 2:pos + 2 + size], 16))
                    pos += 2 + size
                    continue
                text += ESCAPES[code]
                pos += 2
                continue
            if mark == '"' and char == '"':
                pieces.append((text, False))
                return fold_quoted(pieces), at, line[pos + 1:]
            text += char
            pos += 1
        else:
            pieces.append((text, False))
        text = ""
        at += 1
        if at >= len(lines.rows):
            raise ValueError("an unclosed quoted text in the privacy.sexy rule set")
        line, pos = lines.rows[at].lstrip(" \t"), 0


def fold_quoted(pieces):
    last = len(pieces) - 1
    out, escaped, empty = "", False, 0
    for at, (piece, breaks) in enumerate(pieces):
        if at < last and not breaks:
            piece = piece.rstrip(" \t")
        if at == 0:
            out, escaped = piece, breaks
            continue
        if piece == "" and at < last:
            empty += 1
            continue
        if not escaped:
            out += "\n" * empty if empty else " "
        out += piece
        escaped, empty = breaks, 0
    return out


def block(lines, at, parent, style):
    keep, strip = style.endswith("+"), style.endswith("-")
    rows, depth = [], None
    at += 1
    while at < len(lines.rows):
        row = lines.rows[at]
        if row.strip() == "":
            rows.append(row[depth:] if depth is not None and len(row) > depth else "")
            at += 1
            continue
        width = lines.indent(at)
        if depth is None:
            if width <= parent:
                break
            depth = width
        if width < depth:
            break
        rows.append(row[depth:])
        at += 1
    tail = 0
    while rows and rows[-1].strip() == "":
        rows.pop()
        tail += 1
    if style.startswith(">"):
        text, previous, empty = "", None, 0
        for row in rows:
            if row == "":
                empty += 1
                continue
            kind = "more" if row.startswith((" ", "\t")) else "normal"
            if previous is None:
                text += "\n" * empty + row
            elif previous == "normal" and kind == "normal":
                text += ("\n" * empty if empty else " ") + row
            else:
                text += "\n" + "\n" * empty + row
            previous, empty = kind, 0
    else:
        text = "\n".join(rows)
    if rows and not strip:
        text += "\n" * (tail + 1 if keep else 1)
    return text, at


def flow(text):
    inner = text.strip()[1:-1]
    items, current, quote = [], "", None
    for char in inner:
        if quote:
            current += char
            if char == quote:
                quote = None
        elif char in "'\"":
            quote = char
            current += char
        elif char == ",":
            items.append(current)
            current = ""
        else:
            current += char
    if current.strip():
        items.append(current)
    return [scalar(item.strip()) for item in items]


def scalar(text):
    if text[:1] == "'" and text.endswith("'"):
        return text[1:-1].replace("''", "'")
    if text[:1] == '"' and text.endswith('"'):
        return quoted(Lines(text), 0, 0)[0]
    return plain(text)


def value(lines, at, column, text, parent):
    text = text.rstrip()
    style = re.match(r"^([|>][+-]?)(\s+#.*)?$", text)
    if style:
        return block(lines, at, parent, style.group(1))
    if re.match(r"^[|>][+-]?[1-9]", text):
        raise ValueError("a block with an indentation number in the privacy.sexy rule set at line %d" % at)
    if text[:1] in ("'", '"'):
        result, at, rest = quoted(lines, at, column)
        if re.sub(r"\s+#.*$", "", rest).strip():
            raise ValueError("unexpected text after a quoted value in the privacy.sexy rule set")
        return result, at + 1
    if text.startswith("["):
        if not text.endswith("]"):
            raise ValueError("a flow list over several lines in the privacy.sexy rule set")
        return flow(text), at + 1
    if text.startswith(("{", "&", "*", "!")):
        raise ValueError("a YAML form swisstool does not read in the privacy.sexy rule set")
    parts, at = [text], at + 1
    while at < len(lines.rows):
        nxt = lines.next(at)
        if nxt >= len(lines.rows) or lines.indent(nxt) <= parent or lines.rows[nxt].strip().startswith("#"):
            break
        parts += [""] * (nxt - at)
        parts.append(lines.rows[nxt].strip())
        at = nxt + 1
    if len(parts) > 1 and re.search(r"\s#", " ".join(parts)):
        raise ValueError("a comment inside a long plain value in the privacy.sexy rule set at line %d" % at)
    return plain(fold(parts)) if len(parts) > 1 else plain(text), at


def node(lines, at, indent):
    at = lines.next(at)
    if at >= len(lines.rows) or lines.indent(at) < indent:
        return None, at
    indent = lines.indent(at)
    row = lines.rows[at][indent:]
    if row == "-" or row.startswith("- "):
        return sequence(lines, at, indent)
    return mapping(lines, at, indent)


def sequence(lines, at, indent):
    items = []
    while True:
        at = lines.next(at)
        if at >= len(lines.rows) or lines.indent(at) != indent:
            return items, at
        row = lines.rows[at][indent:]
        if not (row == "-" or row.startswith("- ")):
            return items, at
        rest = row[1:].lstrip(" ")
        column = indent + len(row) - len(rest)
        if rest == "" or rest.startswith("#"):
            item, at = node(lines, at + 1, indent + 1)
        elif KEY.match(rest):
            item, at = mapping(lines, at, column, first=rest)
        else:
            item, at = value(lines, at, column, rest, indent)
        items.append(item)


def mapping(lines, at, indent, first=None):
    found = {}
    while True:
        if first is None:
            at = lines.next(at)
            if at >= len(lines.rows) or lines.indent(at) != indent:
                return found, at
            row = lines.rows[at][indent:]
            if row == "-" or row.startswith("- "):
                return found, at
        else:
            row, first = first, None
        match = KEY.match(row)
        if not match:
            raise ValueError("a line swisstool does not read in the privacy.sexy rule set: " + row[:80])
        key = scalar(match.group(1).strip())
        rest = match.group(2)
        column = indent + len(row) - len(rest)
        if rest.strip() == "" or rest.strip().startswith("#"):
            nxt = lines.next(at + 1)
            if nxt < len(lines.rows) and (lines.indent(nxt) > indent or (lines.indent(nxt) == indent and re.match(r"^-(\s|$)", lines.rows[nxt][indent:]))):
                item, at = node(lines, nxt, indent if lines.indent(nxt) == indent else indent + 1)
            else:
                item, at = None, at + 1
        else:
            item, at = value(lines, at, column, rest, indent)
        found[key] = item


def load(text):
    result, at = node(Lines(text), 0, 0)
    if Lines(text).next(at) < len(Lines(text).rows):
        raise ValueError("swisstool stopped early in the privacy.sexy rule set")
    return result


def pipe(value, pipeline):
    for name in [part.strip() for part in pipeline.strip().split("|")[1:]]:
        if name == "escapeDoubleQuotes":
            value = value.replace('"', '"^""')
        elif name == "inlinePowerShell":
            value = "; ".join(line.strip() for line in value.splitlines() if line.strip())
        else:
            raise ValueError("privacy.sexy uses a pipe swisstool does not know: " + name)
    return value


def expressions(code, args):
    found = []
    for match in SUB.finditer(code):
        name, pipeline = match.group(1), match.group(2)

        def substitute(name=name, pipeline=pipeline):
            if name not in args:
                raise ValueError("privacy.sexy calls %s without a value" % name)
            return pipe(args[name], pipeline) if pipeline else args[name]

        found.append((match.start(), match.end(), substitute))
    statements = [(m.start(), m.end(), "start", m.group(1)) for m in START.finditer(code)]
    statements += [(m.start(), m.end(), "end", None) for m in END.finditer(code)]
    statements += [(m.start(), m.end(), "context", m.group(1)) for m in CONTEXT.finditer(code)]
    open_blocks = []
    for start, end, kind, extra in sorted(statements, key=lambda item: item[0]):
        if kind == "start":
            open_blocks.append({"start": start, "end": end, "name": extra, "context": []})
        elif kind == "context":
            if not open_blocks:
                raise ValueError("privacy.sexy uses {{ . }} outside a with block")
            open_blocks[-1]["context"].append((start - open_blocks[-1]["end"], end - open_blocks[-1]["end"], extra))
        else:
            if not open_blocks:
                raise ValueError("privacy.sexy has an end without a with block")
            opened = open_blocks.pop()
            scope = code[opened["end"]:start]

            def evaluate(opened=opened, scope=scope):
                given = args.get(opened["name"])
                if not given:
                    return ""
                out, spot = "", 0
                for begin, finish, pipeline in opened["context"]:
                    out += scope[spot:begin] + (pipe(given, pipeline) if pipeline else given)
                    spot = finish
                return out + scope[spot:]

            found.append((opened["start"], end, evaluate))
    if open_blocks:
        raise ValueError("privacy.sexy has a with block without an end")
    return found


def compile_code(code, args):
    while code:
        found = expressions(code, args)
        if not found:
            return code
        outer = [item for item in found if not any(other is not item and other[0] <= item[0] and item[1] <= other[1] for other in found)]
        out, spot = "", 0
        for start, end, evaluate in sorted(outer, key=lambda item: item[0]):
            out += code[spot:start] + evaluate()
            spot = end
        code = out + code[spot:]
    return code


def text(given):
    if isinstance(given, bool):
        return "true" if given else "false"
    return str(given)


def calls(item):
    call = item.get("call")
    return [] if call is None else (call if isinstance(call, list) else [call])


def required(function):
    return [parameter["name"] for parameter in function.get("parameters") or [] if not parameter.get("optional")]


def invoke(name, args, functions, out):
    if name in REMOVAL:
        return
    if name in REGISTRY:
        out.append((name, args))
        return
    function = functions[name]
    if "code" in function:
        code = compile_code(function["code"], args)
        if code:
            out.append(("code", code))
        return
    for nested in calls(function):
        given = {}
        for key, raw in (nested.get("parameters") or {}).items():
            compiled = compile_code(text(raw), args)
            if compiled:
                given[key] = compiled
            elif key in required(functions[nested["function"]]):
                raise ValueError("privacy.sexy leaves %s empty in %s" % (key, nested["function"]))
        invoke(nested["function"], given, functions, out)


def scripts(item, found):
    if item.get("category") in LEFTOVERS:
        return
    if "children" in item:
        for child in item["children"]:
            scripts(child, found)
    elif item["name"] not in LEFTOVER_NAMES:
        found.append(item)


def depth(line):
    level, quote = 0, False
    for char in line:
        if char == '"':
            quote = not quote
        elif not quote and char == "(":
            level += 1
        elif not quote and char == ")":
            level -= 1
    return level


def statements(code):
    found, current, level = [], None, 0
    for line in code.split("\n"):
        line = line.strip()
        if not line or (current is None and COMMENT.match(line)):
            continue
        if current is None:
            current = line
        elif current.endswith("(") or line.startswith(")"):
            current += line if current.endswith("(") else " " + line if not line.startswith(")") else line
        else:
            current += " & " + line
        level += depth(line)
        if level <= 0:
            found.append(current)
            current, level = None, 0
    if current is not None:
        raise ValueError("privacy.sexy leaves a bracket open: " + current[:80])
    return found


def loop(key, pattern, command):
    return 'for /f "delims=" %%%%K in (\'reg query "%s" %s 2^>nul ^| findstr /b /i "HKEY_"\') do %s' % (key, pattern, command.replace("{key}", "%%K"))


def registry(name, args):
    if name in ("DisableService", "DisableServiceInRegistry"):
        service = args["serviceName"]
        if service.endswith("_*"):
            return [loop(SERVICES, '/k /f "%s"' % service[:-1], 'reg add "{key}" /v "Start" /t REG_DWORD /d "4" /f')]
        if "*" in service:
            raise ValueError("privacy.sexy names a service pattern swisstool does not know: " + service)
        return ['reg add "%s\\%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, service)]
    key = args["keyPath"]
    if name == "SetRegistryValue":
        if args.get("evaluateDataAsPowerShell"):
            return []
        data = args["data"]
        if '"' in data:
            raise ValueError("privacy.sexy writes a value swisstool cannot quote: " + data[:80])
        return ['reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, args["valueName"], args["dataType"], data)]
    if name == "DeleteRegistryValue":
        command = 'reg delete "%s" /v "%s" /f' % (key, args["valueName"])
        if args.get("matchDataBeforeDelete"):
            return ['reg query "%s" /v "%s" 2>nul | find "%s" >nul && %s' % (key, args["valueName"], args["matchDataBeforeDelete"], command)]
        return [command]
    if name in ("DeleteRegistryKey", "SoftDeleteRegistryKey"):
        return ['reg delete "%s" /f' % key]
    found = ['reg delete "%s" /va /f' % key]
    if args.get("deleteSubkeyValuesRecursively"):
        found.append(loop(key, '/s /k /f "*"', 'reg delete "{key}" /va /f'))
    return found


def collection(data):
    if data[:2] == b"PK":
        try:
            with zipfile.ZipFile(io.BytesIO(data)) as archive:
                names = [name for name in archive.namelist() if name.endswith(MEMBER)]
                data = archive.read(names[0]) if len(names) == 1 else b""
        except zipfile.BadZipFile:
            return None
    try:
        content = data.decode("utf-8")
    except UnicodeDecodeError:
        return None
    return content if all(mark in content for mark in MARKS) else None


def detect(data):
    return collection(data) is not None


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    content = collection(data)
    if content is None:
        raise ValueError("this file holds no privacy.sexy rule set for Windows")
    rules = load(content)
    functions = {function["name"]: function for function in rules["functions"]}
    found = []
    for action in rules["actions"]:
        scripts(action, found)
    bat = ["chcp 65001 >nul"]
    for script in found:
        if FIREWALL.search(script["name"]):
            continue
        out = [("code", script["code"])] if script.get("code") else []
        for call in calls(script):
            invoke(call["function"], {key: text(raw) for key, raw in (call.get("parameters") or {}).items()}, functions, out)
        for kind, given in out:
            commands = statements(given) if kind == "code" else registry(kind, given)
            note = NOTES.get((given.get("keyPath"), given.get("valueName"), given.get("data"))) if kind != "code" else None
            for command in commands:
                bat += [tag(script["name"]), command] + ([TAG + note] if note else [])
    return {"privacy_sexy.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
