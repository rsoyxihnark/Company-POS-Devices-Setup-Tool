import base64
import io
import logging
import re
import struct
import zipfile
import zlib

from autoit_ripper import autoit_unpack

ID = 2
NAME = "W10Privacy.de"
SOURCE = "W10Privacy.zip"

logging.getLogger("autoit_ripper").setLevel(logging.CRITICAL)

NSIS = b"\xef\xbe\xad\xdeNullsoftInst"
TOKEN = re.compile(r'\s+|"(?:[^"]|"")*"|\'(?:[^\']|\'\')*\'|\[|\]|\(|\)|,|[^\s\[\](),"\']+')
MACROS = {
    "@WindowsDir": "%SystemRoot%",
    "@SystemDir": "%SystemRoot%\\System32",
    "@AppDataCommonDir": "%ProgramData%",
    "@TempDir": "%TEMP%",
    "@LocalAppDataDir": "%LOCALAPPDATA%",
    "@AppDataDir": "%APPDATA%",
    "@UserProfileDir": "%USERPROFILE%",
}
CACHE = {}


def nrv2e(src, pos):
    out = bytearray()
    bits = 0
    count = 0
    last = 1
    size = len(src)

    def bit():
        nonlocal bits, count, pos
        if count == 0:
            if pos + 4 > size:
                raise ValueError("UPX data ends early")
            bits = int.from_bytes(src[pos:pos + 4], "little")
            pos += 4
            count = 32
        count -= 1
        return (bits >> count) & 1

    while True:
        while bit():
            out.append(src[pos])
            pos += 1
        off = 1
        while True:
            off = off * 2 + bit()
            if bit():
                break
            off = (off - 1) * 2 + bit()
        if off == 2:
            off = last
            length = bit()
        else:
            off = (off - 3) * 256 + src[pos]
            pos += 1
            if off == 0xFFFFFFFF:
                break
            length = (off ^ 0xFFFFFFFF) & 1
            off >>= 1
            off += 1
            last = off
        if length:
            length = 1 + bit()
        elif bit():
            length = 3 + bit()
        else:
            length += 1
            while True:
                length = length * 2 + bit()
                if bit():
                    break
            length += 3
        length += off > 0x500
        length += 1
        if off > len(out):
            raise ValueError("UPX data points before its start")
        start = len(out) - off
        if off >= length:
            out += out[start:start + length]
        else:
            for index in range(length):
                out.append(out[start + index])
    return bytes(out)


def unupx(exe):
    if exe[:2] != b"MZ":
        return exe
    head = struct.unpack_from("<I", exe, 0x3C)[0]
    count = struct.unpack_from("<H", exe, head + 6)[0]
    table = head + 24 + struct.unpack_from("<H", exe, head + 20)[0]
    for number in range(count):
        entry = table + number * 40
        if exe[entry:entry + 8].rstrip(b"\0") == b"UPX1":
            return nrv2e(exe, struct.unpack_from("<I", exe, entry + 20)[0])
    return exe


def nsis(exe):
    at = exe.find(NSIS)
    if at < 4:
        return []
    total = struct.unpack_from("<I", exe, at + 20)[0]
    end = min(len(exe), at - 4 + total)
    pos = at + 24
    blocks = []
    while pos + 4 <= end:
        size = struct.unpack_from("<I", exe, pos)[0]
        pos += 4
        packed = size & 0x80000000
        size &= 0x7FFFFFFF
        chunk = exe[pos:pos + size]
        pos += size
        if len(chunk) < size:
            break
        if packed:
            try:
                chunk = zlib.decompressobj(-15).decompress(chunk)
            except zlib.error:
                continue
        blocks.append(chunk)
    return blocks


def embedded(exe):
    try:
        files = autoit_unpack.unpack_ea05(exe if autoit_unpack.EA05_MAGIC in exe else unupx(exe))
    except (ValueError, IndexError, struct.error):
        return None
    if not files:
        return None
    files = {name: content for name, content in files}
    script = files.get("script.au3", b"")
    return files if b"$AACTIONDEFINITIONS" in script else None


def unpack(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    candidates = []
    if data[:2] == b"PK":
        try:
            with zipfile.ZipFile(io.BytesIO(data)) as archive:
                candidates = [archive.read(item) for item in archive.infolist() if item.filename.lower().endswith(".exe")]
        except zipfile.BadZipFile:
            candidates = []
    elif data[:2] == b"MZ":
        candidates = [data]
    for exe in candidates:
        for blob in [exe] + [block for block in nsis(exe) if block[:2] == b"MZ"]:
            found = embedded(blob)
            if found:
                break
        if found:
            break
    CACHE[data] = found
    return found


def detect(data):
    return unpack(data) is not None


def tokens(text):
    return [part for part in TOKEN.findall(text) if not part.isspace()]


def literal(text):
    parts = tokens(text)
    pos = 0

    def value():
        nonlocal pos
        if parts[pos] == "[":
            pos += 1
            items = []
            while parts[pos] != "]":
                items.append(value())
                if parts[pos] == ",":
                    pos += 1
            pos += 1
            return items
        found = []
        depth = 0
        while pos < len(parts):
            part = parts[pos]
            if depth == 0 and part in (",", "]"):
                break
            depth += (part == "(") - (part == ")")
            found.append(part)
            pos += 1
        if len(found) == 1 and found[0][0] in "\"'":
            return found[0][1:-1].replace(found[0][0] * 2, found[0][0])
        return ("EXPR", found)

    return value()


def evaluate(value):
    if isinstance(value, str):
        return value.replace("%", "%%")
    out = ""
    for part in value[1]:
        if part == "&":
            continue
        if part[0] in "\"'":
            out += part[1:-1].replace(part[0] * 2, part[0]).replace("%", "%%")
        elif part in MACROS:
            out += MACROS[part]
        else:
            raise ValueError("unknown AutoIt value: " + " ".join(value[1]))
    return out


def table(script, head):
    for line in script.split("\r\n"):
        if line.lstrip().startswith(head):
            return literal(line.split("=", 1)[1])
    raise ValueError("the W10Privacy script has no table starting " + head)


def constant(script, name):
    found = re.search(r"Global Const \$%s = (\S.*?)\r?$" % re.escape(name), script, re.M)
    if not found:
        raise ValueError("the W10Privacy script has no constant " + name)
    return literal(found.group(1))


def english(files):
    raw = files["Languages\\lang_en.ini"]
    text = raw.decode("utf-16") if raw[:2] in (b"\xff\xfe", b"\xfe\xff") else raw.decode("utf-8")
    strings = {}
    for line in text.splitlines():
        if "=" in line and not line.startswith((";", "[")):
            key, value = line.split("=", 1)
            strings.setdefault(key.strip(), value)
    return strings


def tag(names):
    lines = []
    for name in names:
        line = "# " + name
        if re.search(r"[%&|<>^\r\n]", line) or len(line) > 248:
            raise ValueError("setting name cannot be written as a comment: " + line)
        lines.append(line)
    return lines


def safe(text):
    if re.search(r'[&|<>^"\r\n]', text):
        raise ValueError("value cannot be written to a batch file: " + repr(text))
    return text


def view(key):
    root, _, rest = key.partition("\\")
    roots = {"HKLM": "HKEY_LOCAL_MACHINE", "HKCU": "HKEY_CURRENT_USER", "HKLM64": "HKEY_LOCAL_MACHINE", "HKCU64": "HKEY_CURRENT_USER"}
    return roots.get(root, root) + "\\" + rest.strip("\\"), "/reg:64" if root.endswith("64") else "/reg:32"


def options(script, strings):
    found = {}
    for row in table(script, "Local $AOPTIONDEFINITIONS [ ] [ 10 ] ="):
        key = [part[1:-1] for part in row[2][1] if part[0] == '"'][0]
        found[row[1]] = (strings[key], row[6][1][0].replace("$ICOLOR", "").capitalize())
    body = script[script.index("Func _BUILDOPTIONDEFINITIONS"):]
    body = body[:body.index("\r\nEndFunc")]
    dynamic, current = [], None
    for line in body.split("\r\n"):
        named = re.search(r'\[ 1 \] = "([^"]+)"( & StringFormat)?', line)
        if named:
            current = {"id": named.group(1), "chunked": bool(named.group(2))}
            dynamic.append(current)
        text = re.search(r'\[ 2 \] = _GETLANGTEXT \( "([^"]+)" \)(.*)$', line)
        if text and current:
            current["text"] = strings[text.group(1)]
            if text.group(2) and '" (Block "' not in text.group(2):
                raise ValueError("unknown W10Privacy setting name: " + line.strip())
        colour = re.search(r"\[ 6 \] = \$ICOLOR(\w+)", line)
        if colour and current:
            current["color"] = colour.group(1).capitalize()
    return found, dynamic


def extract(data):
    files = unpack(data)
    if not files:
        raise ValueError("this file holds no W10Privacy rule set")
    script = files["script.au3"].decode("utf-8", "replace")
    strings = english(files)
    known, dynamic = options(script, strings)
    actions = table(script, "Global $AACTIONDEFINITIONS [ ] [ 11 ] =")
    for entry in dynamic:
        if not entry["chunked"]:
            known[entry["id"]] = (entry["text"], entry["color"])

    def label(row):
        return known[row[0]][0]

    registry, tasks, steps = {}, {}, []

    def put(store, key, lines, row):
        if key not in store:
            store[key] = [lines, []]
        if label(row) not in store[key][1]:
            store[key][1].append(label(row))

    base = constant(script, "NETSHARE_BASEVALUE")[1][0]
    for row in actions:
        kind = row[3]
        if kind in ("REG", "REGSEARCH", "NETSHARE"):
            key, flag = view(evaluate(row[4]))
            name, typ = safe(row[5]), row[6]
            value = base if kind == "NETSHARE" else row[7]
            if value == "":
                continue
            if value == "DELETE":
                target = 'reg delete "@KEY@" /v "%s" /f %s' % (name, flag)
            else:
                data = evaluate(value)
                if re.search(r"[&|<>^\r\n]", data):
                    raise ValueError("value cannot be written to a batch file: " + repr(data))
                data = data.replace('"', '\\"')
                if typ == "REG_BINARY" and data.lower().startswith("0x"):
                    data = data[2:]
                if data.endswith("\\"):
                    data += "\\"
                target = 'reg add "@KEY@" /v "%s" /t %s /d "%s" /f %s' % (name, typ, data, flag)
            if kind == "REGSEARCH":
                search = """for /f "delims=" %%%%K in ('reg query "%s" /k /f "%s" %s 2^>nul ^| findstr /b /i "HKEY_"') do """ % (safe(key), safe(row[9]), flag)
                line = search + target.replace("@KEY@", "%%K")
                sort = (key.lower(), row[9].lower(), name.lower())
            elif "$user_sid" in key:
                line = """for /f "tokens=2 delims=," %%S in ('whoami /user /fo csv /nh') do """ + target.replace("@KEY@", key.replace("$user_sid", "%%~S"))
                sort = (key.lower(), "", name.lower())
            else:
                line = target.replace("@KEY@", safe(key))
                sort = (key.lower(), "", name.lower())
            put(registry, sort + (line,), [line], row)
        elif kind == "REGKEY":
            key, flag = view(evaluate(row[4]))
            full = safe(key + "\\" + row[5])
            if row[7] == "DELETE":
                put(registry, (full.lower(), "", "", "delete"), ['reg delete "%s" /f %s' % (full, flag)], row)
            elif row[7] == "1":
                put(registry, (full.lower(), "", "", "add"), ['reg add "%s" /f %s' % (full, flag)], row)
        elif kind == "Service":
            service = safe(row[4].rstrip("*"))
            key = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\" + service
            put(registry, (key.lower(), "", "start", ""), ['reg add "%s" /v "Start" /t REG_DWORD /d "4" /f' % key], row)
        elif kind == "Tasks":
            task, path = safe(row[4]), safe(row[5])
            lines = []
            if task.startswith("MicrosoftEdgeUpdateTaskMachine"):
                lines.append("taskkill /f /im MicrosoftEdgeUpdate.exe")
            if "*" in task:
                lines.append("""powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ScheduledTask -TaskName '%s' -TaskPath '%s\\' | Disable-ScheduledTask\"""" % (task, path))
            else:
                lines.append('schtasks /Change /TN "%s\\%s" /Disable' % (path, task))
            put(tasks, (path + "\\" + task).lower(), lines, row)
        elif kind in ("Firewall", "IpBlock", "UserApp", "SystemApp", "HostsBlock", "Uninstall", "OneDriveHardUninstall", "OneDriveHardUninstallUser"):
            continue
        elif kind in ("FOLDER", "PS"):
            steps.append((kind, row))
        else:
            raise ValueError("unknown W10Privacy action " + kind)

    bat = ["chcp 65001 >nul"]
    for store in (registry, tasks):
        for key in sorted(store):
            lines, names = store[key]
            for line in lines:
                bat += tag(names)
                bat.append(line)
        bat.append("")
    for kind, row in sorted(steps, key=lambda step: label(step[1]).lower()):
        bat += procedure(kind, row, files, label(row), script)
    while bat[-1] == "":
        bat.pop()
    return {"w10privacy.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}


def procedure(kind, row, files, name, script):
    out = []

    def say(line):
        out.extend(tag([name]))
        out.append(line)

    if kind == "FOLDER":
        if row[4] != ("EXPR", ["@DesktopDir"]):
            raise ValueError("W10Privacy folder action outside the desktop: " + repr(row[4]))
        folder = safe(row[5]).replace("'", "''")
        if row[7] == "1":
            say("""powershell -NoProfile -ExecutionPolicy Bypass -Command "New-Item -ItemType Directory -Force -Path (Join-Path ([Environment]::GetFolderPath('Desktop')) '%s') | Out-Null\"""" % folder)
        elif row[7] == "DELETE":
            say("""powershell -NoProfile -ExecutionPolicy Bypass -Command "Remove-Item -LiteralPath (Join-Path ([Environment]::GetFolderPath('Desktop')) '%s') -Recurse -Force\"""" % folder)
    elif kind == "PS":
        command = evaluate(row[9])
        if not command:
            return []
        icon = None
        if row[0] == "Explorer_011":
            source = re.search(r'FileInstall \( "([^"]+)" , \$STEMPICONPATH , 1 \)', script).group(1)
            icon = re.search(r'Local \$STEMPICONPATH = @TempDir & "\\([^"]+)"', script).group(1)
            coded = base64.b64encode(files[source]).decode("ascii")
            for start in range(0, len(coded), 64):
                say('%s"%%TEMP%%\\%s.b64" echo %s' % (">" if start == 0 else ">>", icon, coded[start:start + 64]))
            say('certutil -f -decode "%%TEMP%%\\%s.b64" "%%TEMP%%\\%s" >nul' % (icon, icon))
            say('del "%%TEMP%%\\%s.b64"' % icon)
        if '"' in command or re.search(r"[&<>^]", command):
            raise ValueError("PowerShell command cannot be written to a batch file: " + command)
        say('powershell -NoProfile -ExecutionPolicy Bypass -Command "%s"' % command)
        if icon:
            say('del "%%TEMP%%\\%s"' % icon)
    out.append("")
    return out
