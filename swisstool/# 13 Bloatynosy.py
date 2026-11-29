import io
import re
import zipfile

ID = 13
NAME = "Bloatynosy"
SOURCE = "Bloatynosy-1.01.120.zip"

CATALOGUE = "Data/WinRules.ini"
PACKS = "Plugins/Packs/"
MARK = "; WinRules.ini, the change catalogue of Bloatynosy"
TYPES = {"DWORD": "REG_DWORD", "QWORD": "REG_QWORD", "STRING": "REG_SZ", "EXPANDSTRING": "REG_EXPAND_SZ", "BINARY": "REG_BINARY"}
COMMENT = re.compile(r"\s;.*$")


def files(data):
    if data[:2] == b"PK":
        try:
            with zipfile.ZipFile(io.BytesIO(data)) as archive:
                names = archive.namelist()
                main = [name for name in names if name.endswith(CATALOGUE)]
                if len(main) != 1:
                    return None
                packs = sorted(name for name in names if PACKS in name and name.lower().endswith(".ini"))
                found = [archive.read(main[0])] + [archive.read(name) for name in packs]
        except zipfile.BadZipFile:
            return None
    else:
        found = [data]
    try:
        found = [content.decode("utf-8-sig") for content in found]
    except UnicodeDecodeError:
        return None
    return found if found[0].startswith(MARK) else None


def detect(data):
    return files(data) is not None


def sections(text, found):
    current = None
    for raw in text.replace("\r\n", "\n").split("\n"):
        line = raw.strip()
        if not line or line.startswith(";"):
            continue
        heading = re.fullmatch(r"\[(.+)\]", line)
        if heading:
            current = {}
            found[heading.group(1).strip()] = current
            continue
        if current is None or "=" not in line:
            raise ValueError("a line swisstool does not read in the Bloatynosy rule set: " + line[:80])
        key, value = line.split("=", 1)
        current[key.strip()] = COMMENT.sub("", value).strip()
    return found


def entries(setting):
    found, number = [], 1
    while True:
        suffix = "" if number == 1 else str(number)
        if "ValueName" + suffix not in setting:
            return found
        found.append({
            "path": setting.get("Path" + suffix, setting.get("Path")),
            "name": setting["ValueName" + suffix],
            "type": setting.get("ValueType" + suffix, setting.get("ValueType", "DWORD")),
            "data": setting.get("RecommendedValue" + suffix),
        })
        number += 1


def command(entry):
    if not entry["path"] or entry["data"] is None:
        raise ValueError("a Bloatynosy value has no key or no value to write: %r" % entry)
    name = "/ve" if entry["name"].lower() == "(default)" else '/v "%s"' % entry["name"]
    if entry["data"] == "<delete>":
        return 'reg delete "%s" /f' % entry["path"]
    if entry["data"] == "<deletevalue>":
        return 'reg delete "%s" %s /f' % (entry["path"], name)
    kind = TYPES.get(entry["type"].upper())
    if kind is None:
        raise ValueError("a Bloatynosy value has a type swisstool does not know: " + entry["type"])
    data = entry["data"].replace(" ", "").replace(",", "") if kind == "REG_BINARY" else entry["data"]
    if '"' in data:
        raise ValueError("a Bloatynosy value swisstool cannot quote: " + data[:80])
    return 'reg add "%s" %s /t %s /d "%s" /f' % (entry["path"], name, kind, data)


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Bloatynosy rule set")
    settings = {}
    for text in found:
        sections(text, settings)
    bat = ["chcp 65001 >nul"]
    for name, setting in settings.items():
        items = entries(setting)
        if not items:
            raise ValueError("Bloatynosy setting %s writes nothing" % name)
        for entry in items:
            bat += [tag(name), command(entry)]
    return {"bloatynosy.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
