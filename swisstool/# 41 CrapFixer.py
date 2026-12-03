import io
import json
import re
import zipfile

ID = 41
NAME = "CrapFixer"
SOURCE = "Crapfixer-main.zip"

DATABASE = "Wintweak2.ini"
LANGUAGE = "CrapFixer/Localization/en.json"
MARK = "; wintweak2.ini - Windows Registry Tweaks Database for CrapFixer"
TYPES = {"DWORD": "REG_DWORD", "QWORD": "REG_QWORD", "EXPANDSTRING": "REG_EXPAND_SZ", "BINARY": "REG_BINARY", "STRING": "REG_SZ"}
HIVES = {"HKCU": "HKEY_CURRENT_USER", "HKLM": "HKEY_LOCAL_MACHINE", "HKCR": "HKEY_CLASSES_ROOT", "HKU": "HKEY_USERS"}
FIELDS = ("PATH", "VALUENAME", "VALUETYPE", "RECOMMENDEDVALUE", "DEFAULTVALUE")
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
UNTYPED = GUESS + "the program gives no type here, and CrapFixer writes a value with no type as REG_SZ"
NOTES = {
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\Explorer", "ShowOrHideMostUsedApps", "2"):
        TAG + "2 hides the Most used list in Start, though Show Most Used Apps in Start Menu means to show it, which 1 would do",
}


def files(data):
    if data[:2] != b"PK":
        return None
    try:
        with zipfile.ZipFile(io.BytesIO(data)) as archive:
            names = archive.namelist()
            found = [name for name in names if name.split("/", 1)[-1] == DATABASE]
            language = [name for name in names if name.split("/", 1)[-1] == LANGUAGE]
            if len(found) != 1 or len(language) > 1:
                return None
            database = archive.read(found[0]).decode("utf-8-sig")
            words = json.loads(archive.read(language[0]).decode("utf-8-sig")) if language else {}
    except (zipfile.BadZipFile, UnicodeDecodeError, ValueError):
        return None
    return (database, words) if database.startswith(MARK) else None


def detect(data):
    return files(data) is not None


def strip(value):
    cut = value.find(" ;")
    return value if cut < 0 else value[:cut].strip()


def split(path):
    cut = path.find("\\")
    if cut <= 0:
        return path.rstrip(":"), ""
    return path[:cut].rstrip(":"), path[cut + 1:]


def tweaks(text):
    found, current = {}, None

    def finish():
        if current is not None and current["entries"][0].get("key"):
            found.pop(current["name"].lower(), None)
            found[current["name"].lower()] = current

    for raw in text.splitlines():
        line = raw.strip()
        if not line or line.startswith(";"):
            continue
        if line.startswith("[") and line.endswith("]"):
            finish()
            current = {"name": line[1:-1].strip(), "entries": [{}]}
            continue
        if current is None or line.find("=") < 1:
            continue
        key, value = line.split("=", 1)
        key, value = key.strip().upper(), strip(value.strip())
        number = 1
        for field in FIELDS:
            if key.startswith(field) and key != field:
                tail = key[len(field):]
                if tail.isdigit() and int(tail) >= 2:
                    key, number = field, int(tail)
                break
        if key not in FIELDS:
            continue
        while len(current["entries"]) < number:
            current["entries"].append({})
        entry = current["entries"][number - 1]
        if key == "PATH":
            entry["hive"], entry["key"] = split(value)
        else:
            entry[key] = value
    finish()
    return list(found.values())


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def number(value, top):
    hexadecimal = value.lower().startswith("0x")
    digits = value[2:] if hexadecimal else value
    if not re.fullmatch(r"[0-9A-Fa-f]+" if hexadecimal else r"[0-9]+", digits) or int(digits, 16 if hexadecimal else 10) > top:
        raise ValueError("CrapFixer cannot write this number: " + value)
    return value


def command(entry):
    hive = HIVES.get(entry.get("hive", "").upper(), entry.get("hive", "").upper())
    if hive not in HIVES.values() or not entry.get("key"):
        raise ValueError("a CrapFixer value has a key swisstool does not read: %r" % entry)
    path = hive + "\\" + entry["key"]
    name = entry.get("VALUENAME", "")
    kind = entry.get("VALUETYPE", "")
    data = entry.get("RECOMMENDEDVALUE", "")
    notes = []
    if not kind:
        typ = "REG_SZ"
        notes.append(UNTYPED)
    elif kind.upper() in TYPES:
        typ = TYPES[kind.upper()]
    else:
        raise ValueError("a CrapFixer value has a type swisstool does not know: " + kind)
    if typ == "REG_DWORD":
        data = number(data, 0xFFFFFFFF)
    elif typ == "REG_QWORD":
        data = number(data, 0xFFFFFFFFFFFFFFFF)
    elif typ == "REG_BINARY":
        data = data.replace(" ", "").replace(",", "").replace("-", "")
        if len(data) % 2 or not re.fullmatch(r"[0-9A-Fa-f]*", data):
            raise ValueError("CrapFixer cannot write these bytes: " + entry.get("RECOMMENDEDVALUE", ""))
    if re.search(r'["\r\n]', path + name + data):
        raise ValueError("a CrapFixer value swisstool cannot quote: %r" % entry)
    where = "/ve" if name == "(Default)" else '/v "%s"' % name
    note = NOTES.get((path, name, data))
    return ['reg add "%s" %s /t %s /d "%s" /f' % (path, where, typ, data)] + notes + ([note] if note else [])


def extract(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no CrapFixer tweak database")
    database, words = found
    bat = ["chcp 65001 >nul"]
    for tweak in tweaks(database):
        label = tag(words.get("Tweak_Name_" + tweak["name"], tweak["name"]))
        for entry in tweak["entries"]:
            bat += [label] + command(entry)
    return {"crapfixer.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
