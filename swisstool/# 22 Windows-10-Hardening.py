import io
import re
import zipfile

ID = 22
NAME = "Windows-10-Hardening"
SOURCE = "Windows-10-Hardening-master.zip"

MARK = "# Windows-10-Hardening"
README = "README.md"
SCRIPT = "all.bat"
PARTS = ("services", "group_policy", "firewall", "scheduled_tasks", "misc")
COMMAND = re.compile(r"(?i)^(reg|sc|net|netsh|schtasks|w32tm)(\.exe)?\s")
HEADING = re.compile(r"^[A-Z ]+$")
PLACE = re.compile(r'(?i)^reg add "([^"]+)" /v "([^"]+)"')
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
CONNECT = "Windows reads %s from HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\Connect, not from the CloudContent key, so this value does nothing"
NOTES = {
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\CloudContent", "AllowProjectionToPC"): TAG + CONNECT % "AllowProjectionToPC",
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\CloudContent", "RequirePinForPairing"): TAG + CONNECT % "RequirePinForPairing",
    ("HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\OneDrive", "DisableLibrariesDefaultSaveToOneDrive"): TAG + "0 lets Windows save documents to OneDrive by default, though Disable OneDrive for file storage means to stop it, which 1 would do",
}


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
    if SCRIPT not in found or not all("components/%s.bat" % part in found for part in PARTS):
        return None
    if not found.get(README, b"").decode("utf-8", "replace").startswith(MARK):
        return None
    return found


def detect(data):
    return files(data) is not None


def text(raw):
    return raw.decode("utf-8-sig").replace("\r\n", "\n").split("\n")


def commands(lines):
    return [re.sub(r"^::\s*", ":: ", line.strip()) for line in lines if line.strip()]


def settings(data):
    found = files(data)
    if found is None:
        raise ValueError("this file holds no Windows-10-Hardening project")
    lines = text(found[SCRIPT])
    parts = [line for part in PARTS for line in text(found["components/%s.bat" % part])]
    if commands(lines) != commands(parts):
        raise ValueError("Windows-10-Hardening holds components that differ from all.bat, which swisstool does not read")
    out, name = [], None
    for raw in lines:
        line = raw.strip()
        if not line:
            name = None
            continue
        if line.startswith("::"):
            rest = line[2:].strip()
            if COMMAND.match(rest):
                line = rest
            elif HEADING.match(rest):
                name = None
                continue
            else:
                name = rest
                continue
        if not COMMAND.match(line):
            raise ValueError("Windows-10-Hardening runs a line swisstool does not read: " + line[:80])
        if name is None:
            raise ValueError("Windows-10-Hardening runs a command with no setting name above it: " + line[:80])
        out.append((name, line))
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def notes(line):
    found = PLACE.match(line)
    return [NOTES[found.groups()]] if found and found.groups() in NOTES else []


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line in settings(data):
        bat += [tag(name), line] + notes(line)
    return {"windows_10_hardening.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
