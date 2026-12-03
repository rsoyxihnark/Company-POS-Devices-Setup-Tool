import gzip
import re
import zlib
import xml.etree.ElementTree as ET

ID = 1
NAME = "Spybot Anti-Beacon"
SOURCE = "rohan.bin"

TAG = "EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
BOOLEAN = GUESS + "the Spybot Anti-Beacon rule set gives a yes or no here without a registry type, so REG_DWORD 1 or 0 is not the rule set's own choice"
LIBRE = GUESS + "the Spybot Anti-Beacon rule set gives no registry type for this LibreOffice value, so REG_SZ is not the rule set's own choice"
NOTES = {
    ("reg", "dontcheckdefaultbrowser", 0): "0 means Firefox still checks whether it is the default browser, the opposite of what this rule and its own macOS and Linux twin ask for",
    ("reg", "disablefirefoxstudies", 0): "0 leaves Firefox studies turned on, the opposite of what this rule and its own macOS and Linux twin ask for",
    ("reg", "toolkit.telemetry.enabled", "false"): "Firefox reads its policies from SOFTWARE\\Policies\\Mozilla\\Firefox, never from SOFTWARE\\Policies\\Firefox\\LockPref, so this value does nothing",
    ("svc", "onesyncsvc_session1"): "per user copies of OneSyncSvc are named OneSyncSvc_ plus a random suffix, so no service called OneSyncSvc_Session1 exists",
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


def label(item):
    return item.get("title")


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

    regs, guessed = {}, set()
    for item, rule in rules("registry"):
        key = rule.get("root") + "\\" + rule.get("key").strip("\\")
        kind = rule.get("type")
        if kind == "rdInteger":
            typ, value = "REG_DWORD", int(rule.get("protectedInteger")) & 0xFFFFFFFF
        elif kind == "rdBoolean":
            typ, value = "REG_DWORD", 1 if rule.get("protectedBoolean") == "true" else 0
            guessed.add((key.lower(), rule.get("value").lower()))
        elif kind == "rdString":
            typ, value = "REG_SZ", rule.get("protectedString")
        else:
            raise ValueError("unknown registry type " + kind)
        add(regs, (key.lower(), rule.get("value").lower()), (safe(key), safe(rule.get("value")), typ, value), label(item))
    order = sorted(regs, key=lambda entry: (regs[entry][0][0].lower(), regs[entry][0][1].lower()))

    adds = {}
    for entry in order:
        (key, name, typ, value), names = regs[entry]
        for title in names:
            add(adds, entry, (key, name, typ, value, note("#", "reg", name, value) + ([BOOLEAN] if entry in guessed else [])), title)
    for item, rule in rules("libreOfficeRegistry"):
        key = safe("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\LibreOffice\\" + rule.get("group").strip("/").replace("/", "\\") + "\\" + rule.get("entry"))
        add(adds, (key.lower(), "value"), (key, "Value", "REG_SZ", safe(rule.get("protectedBoolean")), [LIBRE]), label(item))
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

    while bat[-1] == "":
        bat.pop()

    return {
        "spybot_anti_beacon.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8"),
    }
