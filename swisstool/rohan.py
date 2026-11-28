import gzip
import re
import zlib
import xml.etree.ElementTree as ET

ID = 1
NAME = "Rohan"
SOURCE = "rohan.bin"

SHY = chr(0xAD)
ZWJ = chr(0x200D)
TAG = "EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
NOTES = {
    ("reg", "tele" + SHY + "metry" + SHY + "devicehealthenabled", 0): "the value name has two invisible soft hyphen characters inside Telemetry, so Windows creates a different value instead of TelemetryDeviceHealthEnabled",
    ("reg", "dontcheckdefaultbrowser", 0): "0 means Firefox still checks whether it is the default browser, the opposite of what this rule and its own macOS and Linux twin ask for",
    ("reg", "disablefirefoxstudies", 0): "0 leaves Firefox studies turned on, the opposite of what this rule and its own macOS and Linux twin ask for",
    ("reg", "toolkit.telemetry.enabled", "false"): "Firefox reads its policies from SOFTWARE\\Policies\\Mozilla\\Firefox, never from SOFTWARE\\Policies\\Firefox\\LockPref, so this value does nothing",
    ("host", "app-sj01.marketo.com" + ZWJ): "the host name ends with an invisible zero width joiner character, so this line does not block app-sj01.marketo.com",
    ("host", "26bc2-66ae2.api.pushwoosh.com\r\n"): "the host name ends with a line break, so an empty line follows this entry in the hosts file",
    ("host", "media24.pushwoosh.com\r\n"): "the host name ends with a line break, so an empty line follows this entry in the hosts file",
    ("svc", "onesyncsvc_session1"): "per user copies of OneSyncSvc are named OneSyncSvc_ plus a random suffix, so no service called OneSyncSvc_Session1 exists",
    ("ff", "browser.startup.homepage_override.mstone", "mcstRaw"): "this is a text setting but the rule gives ignore as a raw value, so Firefox stops reading rohan.cfg at this line and reports an error",
    ("ffjson", "[$localappdata]\\firefox.reg"): "Firefox never reads firefox.reg in the local app data folder, only the registry or policies.json in its own folder, so these values do nothing",
}


def load(data):
    if data[:2] == b"\x1f\x8b":
        data = gzip.decompress(data)
    return ET.fromstring(data)


def detect(data):
    try:
        return load(data).tag == "antibeacon"
    except (OSError, EOFError, zlib.error, ET.ParseError, ValueError):
        return False


def note(marker, *key):
    text = NOTES.get((key[0], key[1].lower()) + key[2:])
    if text is None:
        return []
    line = marker + " " + TAG + text
    if re.search(r'[%&|<>^"]', line) or len(line) > 248:
        raise ValueError("note cannot be written: " + line)
    return [line]


LEVELS = {"wilMinimal": "Minimal", "wilRecommended": "Recommended", "wilMaximal": "Maximal", "wilNever": "Never"}


def label(item):
    return "%s (%s)" % (item.get("title"), LEVELS.get(item.get("level"), item.get("level")))


def tags(marker, names):
    lines = []
    for name in names:
        line = marker + " " + name
        if re.search(r'[%&|<>^\r\n]', line) or len(line) > 248:
            raise ValueError("setting name cannot be written as a comment: " + line)
        lines.append(line)
    return lines


def add(store, key, entry, name):
    if key not in store:
        store[key] = [entry, []]
    if name not in store[key][1]:
        store[key][1].append(name)


def safe(text):
    if re.search(r'[%"&|<>^\r\n]', text):
        raise ValueError("value cannot be written to a batch file: " + repr(text))
    return text




def extract(data):
    root = load(data)
    items = [item for section in ("immunizers", "settings", "noai") if root.find(section) is not None for item in root.find(section)]

    def rules(tag):
        return [(item, rule) for item in items for rule in item.find("attributes") if rule.tag == tag]

    def windows(item):
        return any(system.get("id").startswith("osWindows") for system in item.findall("./operatingSystems/os"))

    regs = {}
    for item, rule in rules("registry"):
        key = rule.get("root") + "\\" + rule.get("key").strip("\\")
        kind = rule.get("type")
        if kind == "rdInteger":
            typ, value = "REG_DWORD", int(rule.get("protectedInteger")) & 0xFFFFFFFF
        elif kind == "rdBoolean":
            typ, value = "REG_DWORD", 1 if rule.get("protectedBoolean") == "true" else 0
        elif kind == "rdString":
            typ, value = "REG_SZ", rule.get("protectedString")
        else:
            raise ValueError("unknown registry type " + kind)
        add(regs, (key.lower(), rule.get("value").lower()), (safe(key), safe(rule.get("value")), typ, value), label(item))
    order = sorted(regs, key=lambda entry: (regs[entry][0][0].lower(), regs[entry][0][1].lower()))

    reg = ["Windows Registry Editor Version 5.00", ""]
    for entry in order:
        (key, name, typ, value), names = regs[entry]
        reg += tags(";", names)
        reg.append("[%s]" % key)
        reg.append('"%s"=%s' % (name, "dword:%08x" % value if typ == "REG_DWORD" else '"%s"' % value.replace("\\", "\\\\")))
        reg += note(";", "reg", name, value)
        reg.append("")

    adds = {}
    for entry in order:
        (key, name, typ, value), names = regs[entry]
        for title in names:
            add(adds, entry, (key, name, typ, value, note("#", "reg", name, value)), title)
    for item, rule in rules("libreOfficeRegistry"):
        key = safe("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\LibreOffice\\" + rule.get("group").strip("/").replace("/", "\\") + "\\" + rule.get("entry"))
        add(adds, (key.lower(), "value"), (key, "Value", "REG_SZ", safe(rule.get("protectedBoolean")), []), label(item))
    for item, rule in rules("systemService"):
        service = rule.get("service")
        key = safe("HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\" + service)
        add(adds, (key.lower(), "start"), (key, "Start", "REG_DWORD", 4, note("#", "svc", service)), label(item))

    bat = ["chcp 65001 >nul"]
    for entry in sorted(adds, key=lambda entry: (adds[entry][0][0].lower(), adds[entry][0][1].lower())):
        (key, name, typ, value, notes), names = adds[entry]
        bat += tags("#", names)
        bat.append('reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, name, typ, value))
        bat += notes
    bat.append("")

    tasks = {}
    for item, rule in rules("scheduledTask"):
        group = rule.get("group").strip("\\")
        task = safe(("\\" + group + "\\" if group else "\\") + rule.get("entry"))
        add(tasks, task.lower(), task, label(item))
    for entry in sorted(tasks):
        task, names = tasks[entry]
        bat += tags("#", names)
        if "[$USERSID]" in task:
            bat.append("""for /f "tokens=2 delims=," %%%%S in ('whoami /user /fo csv /nh') do schtasks /Change /TN "%s" /Disable""" % task.replace("[$USERSID]", "%%~S"))
        else:
            bat.append('schtasks /Change /TN "%s" /Disable' % task.replace("[$USERNAME]", "%USERNAME%"))
    bat.append("")

    walls = {}
    for item, rule in [(item, rule) for item in items for rule in item.find("attributes") if rule.tag in ("firewall", "ip")]:
        if rule.tag == "firewall":
            name = safe(rule.get("entry"))
            lines = ['netsh advfirewall firewall set rule name="%s" new enable=yes action=block' % name]
        else:
            name = safe("rohan " + item.get("title"))
            lines = [
                'netsh advfirewall firewall delete rule name="%s"' % name,
                'netsh advfirewall firewall add rule name="%s" dir=out action=block remoteip=%s' % (name, safe(rule.get("ip"))),
            ]
        add(walls, name.lower(), lines, label(item))
    for entry in sorted(walls):
        lines, names = walls[entry]
        for line in lines:
            bat += tags("#", names)
            bat.append(line)
    bat.append("")

    hosts = {}
    for item, rule in rules("hosts"):
        add(hosts, rule.get("hostname").lower(), rule.get("hostname"), label(item))
    bat.append('pushd "%SystemRoot%\\System32\\drivers\\etc"')
    bat.append("attrib -r hosts")
    lines = []
    for entry in sorted(hosts):
        host, names = hosts[entry]
        shown = host.rstrip("\r\n")
        tail = host[len(shown):]
        if tail.replace("\r\n", ""):
            raise ValueError("host name ends in a way that cannot be written: " + repr(host))
        safe(shown)
        plain = re.match(r"[\x21-\x7e]*", shown).group(0)
        test = 'findstr /i /l %s /c:"0.0.0.0 %s" hosts >nul' % ("/x" if plain == shown else "/b", plain)
        write = ">>hosts echo 0.0.0.0 %s" % shown
        if tail:
            write = "(%s%s)" % (write, "& >>hosts echo." * (len(tail) // 2))
        if not lines:
            bat.append(test + " || >>hosts echo.")
        lines += tags("#", names)
        lines.append(test + " || " + write)
        lines += note("#", "host", host)
    bat += lines
    bat.append("popd")
    bat.append("ipconfig /flushdns")
    bat.append("")

    bat.append('>"%TEMP%\\rohan.cfg" echo.')
    prefs = {}
    for item, rule in rules("firefoxGlobalConfiguration"):
        add(prefs, rule.get("value").lower(), rule, label(item))
    for entry in sorted(prefs):
        rule, names = prefs[entry]
        name = rule.get("value")
        kind = rule.get("type")
        if kind == "mcstBoolean":
            value = rule.get("protectedBoolean")
        elif kind == "mcstInteger":
            value = rule.get("protectedInteger")
        elif kind == "mcstString":
            value = '"%s"' % rule.get("protectedString")
        elif kind == "mcstRaw":
            value = rule.get("protectedRaw")
        else:
            raise ValueError("unknown Firefox setting type " + kind)
        bat += tags("#", names)
        bat.append('>>"%%TEMP%%\\rohan.cfg" echo lockPref("%s", %s);' % (safe(name), value))
        bat += note("#", "ff", name, kind)
    bat.append('>"%TEMP%\\rohan-autoconfig.js" echo pref("general.config.filename", "rohan.cfg");')
    bat.append('>>"%TEMP%\\rohan-autoconfig.js" echo pref("general.config.obscure_value", 0);')
    folders = '("%ProgramFiles%\\Mozilla Firefox" "%ProgramFiles(x86)%\\Mozilla Firefox")'
    bat.append('for %%%%D in %s do if exist "%%%%~D\\firefox.exe" copy /y "%%TEMP%%\\rohan.cfg" "%%%%~D\\rohan.cfg"' % folders)
    bat.append('for %%%%D in %s do if exist "%%%%~D\\firefox.exe" copy /y "%%TEMP%%\\rohan-autoconfig.js" "%%%%~D\\defaults\\pref\\autoconfig.js"' % folders)
    bat.append('del "%TEMP%\\rohan.cfg" "%TEMP%\\rohan-autoconfig.js"')
    bat.append("")

    pairs = {}
    for item, rule in rules("keyValuePair"):
        add(pairs, (rule.get("filename").lower(), rule.get("key").lower()), rule, label(item))
    for entry in sorted(pairs):
        rule, names = pairs[entry]
        path = '"%APPDATA%' + safe(rule.get("filename").replace("[$APPDATA]", "")) + '"'
        key, value = safe(rule.get("key")), rule.get("protectedString")
        for line in [
            'if exist %s findstr /v /i /l /b /c:"%s" %s >"%%TEMP%%\\rohan-keyvalue.ini"' % (path, key, path),
            'if exist "%%TEMP%%\\rohan-keyvalue.ini" move /y "%%TEMP%%\\rohan-keyvalue.ini" %s' % path,
            'if exist %s >>%s echo %s = %s' % (path, path, key, value),
        ]:
            bat += tags("#", names)
            bat.append(line)
    bat.append("")

    def script(name, body, notes, names):
        path = '"%%TEMP%%\\rohan-%s.ps1"' % name
        for number, (line, owners) in enumerate(body):
            if number in notes:
                bat.extend(notes[number])
            if re.search(r'[%"&|<>^]', line):
                raise ValueError("PowerShell line cannot be written to a batch file: " + line)
            bat.extend(tags("#", owners))
            bat.append("%s%s echo %s" % (">" if number == 0 else ">>", path, line))
        bat.extend(tags("#", names))
        bat.append("powershell -NoProfile -ExecutionPolicy Bypass -File %s" % path)
        bat.extend(tags("#", names))
        bat.append("del %s" % path)

    found = {}
    for item, rule in rules("json"):
        if windows(item):
            add(found, (rule.get("filename"), rule.get("key")), rule, label(item))
    firefox = [found[entry] for entry in found if entry[0] == "[$LOCALAPPDATA]\\firefox.reg"]
    vivaldi = [found[entry] for entry in found if entry[0].startswith("[$VIVALDIUSERDATA]")]
    if len(firefox) + len(vivaldi) != len(found):
        raise ValueError("a json rule points at a file this client does not know")
    if firefox:
        everyone = []
        for rule, names in firefox:
            everyone += [name for name in names if name not in everyone]
        body = [(line, []) for line in [
            "$p = Join-Path $env:LOCALAPPDATA 'firefox.reg'",
            "$j = $null; if (Test-Path -LiteralPath $p) { try { $j = ConvertFrom-Json -InputObject ([IO.File]::ReadAllText($p)) } catch { } }",
            "if (-not $j) { $j = New-Object PSObject }",
            "function S($o, [string[]]$k, $v) { $n = $k[0]; if ($k.Count -eq 1) { Add-Member -InputObject $o -Force -NotePropertyName $n -NotePropertyValue $v; return }",
            "if (-not ($o.$n -is [PSCustomObject])) { Add-Member -InputObject $o -Force -NotePropertyName $n -NotePropertyValue (New-Object PSObject) }",
            "S $o.$n @($k[1..($k.Count - 1)]) $v }",
        ]]
        for rule, names in sorted(firefox, key=lambda pair: pair[0].get("key").lower()):
            parts = ", ".join("'%s'" % safe(part) for part in rule.get("key").split("."))
            body.append(("S $j @(%s) $%s" % (parts, rule.get("protectedBoolean")), names))
        body.append(("[IO.File]::WriteAllText($p, (ConvertTo-Json -InputObject $j -Depth 20))", []))
        script("firefox", body, {1: note("#", "ffjson", firefox[0][0].get("filename"))}, [])
        bat.append("")
    for rule, names in sorted(vivaldi, key=lambda pair: (pair[0].get("filename").lower(), pair[0].get("key").lower())):
        place = safe(rule.get("filename").replace("[$VIVALDIUSERDATA]", "Vivaldi\\User Data"))
        value = rule.get("protectedBoolean")
        other = "false" if value == "true" else "true"
        script("vivaldi", [(line, names) for line in [
            "$p = Join-Path $env:LOCALAPPDATA '%s'" % place,
            "$k = [char]34 + '%s' + [char]34 + ':'" % safe(rule.get("key")),
            "if (Test-Path -LiteralPath $p) { $t = [IO.File]::ReadAllText($p) } else { $t = '' }",
            "if ($t.Contains($k)) { $t = $t.Replace($k + '%s', $k + '%s') } elseif ($t.StartsWith('{') -and $t.Length -gt 2) { $t = '{' + $k + '%s,' + $t.Substring(1) }" % (other, value, value),
            "if ($t) { [IO.File]::WriteAllText($p, $t) }",
        ]], {}, names)
    while bat[-1] == "":
        bat.pop()

    return {
        "rohan.reg": b"\xff\xfe" + ("\r\n".join(reg) + "\r\n").encode("utf-16-le"),
        "rohan.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8"),
    }
