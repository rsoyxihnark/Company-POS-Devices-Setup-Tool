import io
import re
import zipfile

ID = 6
NAME = "Debotnet"
SOURCE = "debotnet.0.7.800.nupkg"

LEFT_OUT = "/ninite apps/"
IGNORED = re.compile(r"(?i)(Remove-AppxPackage|Remove-AppxProvisionedPackage|netsh\s+advfirewall|FirewallPolicy\\FirewallRules|\\drivers\\etc\\hosts|^route\s"
                     r"|/uninstall|geekuninstaller|install_wim_tweak|^(taskkill|tskill)\b|Stop-Process|^(ren|rename)\s|Rename-Item|^schtasks\b|ScheduledTask"
                     r"|\b(powershell|pwsh)(\.exe)?\b|\.ps1\b|%te?mp%|\$env:te?mp\b|certutil|^(if\s+(not\s+)?exist\s+(\"[^\"]*\"|\S+)\s+)?(del|erase|rd|rmdir)\s|\\Shell Icons\b|>>?\s*\"[^\"]+\"\s*echo\b)")
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
STARTS = {"boot": 0, "system": 1, "auto": 2, "delayed-auto": 2, "demand": 3, "disabled": 4}
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
NOTES = {
    "sc config wlidsvc start=demand": "sc needs a space after start=, so this command in Debotnet never changes the service",
    "net stop dmwappushsvc": "the service is named dmwappushservice, so no service called dmwappushsvc exists to turn off",
    "reg delete \"HKLM\\SYSTEM\\CurrentControlSet\\Services\\Sense\" /f": "this line has no Reg in front of it, so Debotnet itself never runs it",
}
CACHE = {}


HIVES = {"hklm": "HKEY_LOCAL_MACHINE", "hkcu": "HKEY_CURRENT_USER", "hkcr": "HKEY_CLASSES_ROOT", "hku": "HKEY_USERS", "hkcc": "HKEY_CURRENT_CONFIG"}


def standard(line):
    line = re.sub(r"(?i)(?<![A-Za-z0-9_])(HKLM|HKCU|HKCR|HKU|HKCC):\\", lambda found: "Registry::" + HIVES[found.group(1).lower()] + "\\", line)
    line = re.sub(r"(?i)(?<![A-Za-z0-9_:])(HKLM|HKCU|HKCR|HKU|HKCC)(?=\\)", lambda found: HIVES[found.group(1).lower()], line)
    if re.match(r"(?i)\s*reg(\.exe)?\s+(add|delete)\s", line):
        line = re.sub(r'(?i)^(\s*reg(?:\.exe)?\s+(?:add|delete)\s+)([^\s"]+)', lambda found: found.group(1) + quoted(found.group(2)), line)
        line = re.sub(r'(?i)(\s/[vd]\s+)(?!/)([^\s"]+)', lambda found: found.group(1) + quoted(found.group(2)), line)
    return line


def quoted(text):
    return '"' + text + ("\\" if text.endswith("\\") else "") + '"'


def unpack(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    try:
        archive = zipfile.ZipFile(io.BytesIO(data))
        names = archive.namelist()
        if "tools/debotnet.zip" in names:
            archive = zipfile.ZipFile(io.BytesIO(archive.read("tools/debotnet.zip")))
            names = archive.namelist()
        scripts = [name for name in names if name.lower().startswith("scripts/") and name.lower().endswith(".ds1")]
        if scripts and any(name.lower() == "debotnet.exe" for name in names):
            found = {name: archive.read(name) for name in scripts}
    except zipfile.BadZipFile:
        found = None
    CACHE[data] = found
    return found


def detect(data):
    return unpack(data) is not None


def sections(text):
    found, current = {}, None
    for line in text.splitlines():
        if line.startswith("[") and line.rstrip().endswith("]"):
            current = found.setdefault(line.strip()[1:-1].lower(), [])
        elif current is not None and "=" in line and not line.startswith(";"):
            key, value = line.split("=", 1)
            current.append((key.strip(), value))
    return found


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if re.search(r"[\r\n]", line) or len(line) > 248:
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def command(verb, rest):
    if verb == "Reg":
        return "reg " + rest
    if verb == "Run":
        service = re.match(r'(?i)sc(?:\.exe)? config "?([^"\s]+)"? start= ?(\S+)$', rest.strip())
        if service and service.group(2).lower() in STARTS:
            return 'reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, service.group(1), STARTS[service.group(2).lower()])
        stop = re.match(r'(?i)(?:sc(?:\.exe)?|net) stop "?([^"]+?)"?$', rest.strip())
        if stop:
            return 'reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, stop.group(1))
        gone = re.match(r'(?i)sc(?:\.exe)? delete "?([^"]+?)"?$', rest.strip())
        if gone:
            return 'reg delete "%s%s" /f' % (SERVICES, gone.group(1))
        return re.sub(r"%([A-Za-z])\b", r"%%\1", rest)
    if verb == "TaskKill":
        return None
    if verb == "Get":
        return 'curl.exe -L -o "%s" "%s"' % (rest.rsplit("/", 1)[-1], rest)
    if verb == "GetRaw":
        return 'curl.exe -L --create-dirs -o "third-party\\%s" "%s"' % (rest.rsplit("/", 1)[-1], rest)
    if verb in ("Start()", "Start"):
        return 'start "" "%s"' % rest
    if verb == "Url":
        return 'start "" "%s"' % rest
    if verb in ("Try", "IsInstalled"):
        return None
    if verb.lower().startswith("reg "):
        return verb
    raise ValueError("unknown Debotnet command " + verb)


def extract(data):
    scripts = unpack(data)
    if not scripts:
        raise ValueError("this file holds no Debotnet scripts")
    found = []
    for path in sorted(scripts):
        if LEFT_OUT in path.lower():
            continue
        parts = sections(scripts[path].decode("utf-8-sig", "replace"))
        info = dict(parts.get("info", []))
        values = {key.lower(): value for key, value in parts.get("variables", [])}
        lines = []
        for key, value in parts.get("code", []):
            if not re.match(r"(?i)(task|file|package)\d*$", key):
                continue
            value = re.sub(r"%([^%\s]+)%", lambda match: values.get(match.group(1).lower(), match.group(0)), value)
            pieces = value.split(",")
            verb = pieces[0]
            flags = ("STDOUT", "DEFAULT", "SHOWCLI", "WARNING", "S", "third-party")
            rest = ",".join(pieces[1:-1]) if len(pieces) > 2 and pieces[-1] in flags else ",".join(pieces[1:])
            if len(pieces) == 2 and pieces[-1] in flags and verb.lower().startswith("reg "):
                rest = ""
            line = command(verb, rest)
            if line is None or IGNORED.search(line):
                continue
            lines.append(standard(line))
            original = verb if verb.lower().startswith("reg ") else rest
            if original.strip() in NOTES:
                lines.append(TAG + NOTES[original.strip()])
        if lines:
            found.append((info.get("ID", path.rsplit("/", 1)[-1][:-4]), path, lines))
    bat = ["chcp 65001 >nul"]
    for name, path, lines in sorted(found, key=lambda item: (item[0].lower(), item[1].lower())):
        for line in lines:
            if not line.startswith(TAG):
                bat.append(tag(name))
            bat.append(line)
    return {"debotnet.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
