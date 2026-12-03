import hashlib
import re

ID = 48
NAME = "Windows 10 Privacy Fixer"
SOURCE = "win10privacyfix.au3"
DIGEST = "8c1ccf6e88d31f0cd641ec634799e6755660f416187ddaeb8571e22d21274982"
VIEW = " /reg:32"
HIVES = {"HKCU": "HKEY_CURRENT_USER", "HKLM": "HKEY_LOCAL_MACHINE"}
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
SWITCHES = {
    "$Bfixservice": "$Gservices",
    "$Bfixad": "$Cads",
    "$Bfixtele": "$Ctelem",
    "$BfixSmartScreen": "$CSmartScreen",
    "$Bwrite": "$Cwrite",
    "$Bwebprove": "$Cwebprove",
    "$Bfixfeedback": "$Cfeedback",
    "$Bfixwindir": "$Coldwindir",
}
OTHERS = ("$GUI_EVENT_CLOSE", "$Bcheck", "$Bblog", "$Breddit", "$Lversio")
CONTROL = re.compile(r'^(\$\w+) = GUICtrlCreate(?:Group|Checkbox|Button|Label)\("([^"]*)"', re.M)
CASE = re.compile(r"^\s*Case (\$\w+)\s*$", re.M)
SHELL = re.compile(r"^Run\(@ComSpec & ' /c (.+)', '', @SW_HIDE\)$")
STOP = re.compile(r"^net stop (\w+)$")
DISABLE = re.compile(r"^sc config (\w+) start=disabled$")
REG_WRITE = re.compile(r'^RegWrite\("(HKCU|HKLM)\\([^"]+)", "([^"]+)", "REG_DWORD", "(\d+)"\)$')
REG_DELETE = re.compile(r'^RegDelete\("(HKCU|HKLM)\\([^"]+)", "([^"]+)"\)$')
LEFT_OUT = re.compile(r'(?i)^(echo "" > \S+\.etl|\$file = FileOpen\(@windowsdir & "\\system32\\drivers\\etc\\hosts", 1\)|FileWrite\(\$file, .*\)|FileClose\(\$file\)|ShellExecute\("cleanmgr"\))$')
QUIET = re.compile(r'(?i)^(msgbox\(0, "", "todo"\)|Msgbox\(0, "cleaning up windows\.old dir", .*\))$')


def text(data):
    if hashlib.sha256(data).hexdigest() != DIGEST:
        return None
    return data.decode("ascii")


def detect(data):
    return text(data) is not None


def safe(value):
    if re.search(r'["&|<>^%\r\n]', value):
        raise ValueError("value cannot be written to a batch file: " + repr(value))
    return value


def where(hive, path):
    return HIVES[hive] + "\\" + safe(re.sub(r"\\{2,}", r"\\", path).strip("\\"))


def tag(name):
    line = "# " + name
    if len(line) > 248 or re.search(r"[&|<>^%\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def command(line):
    found = SHELL.match(line)
    shell = found.group(1) if found else None
    if LEFT_OUT.match(shell or line) or QUIET.match(line):
        return []
    for pattern in (STOP, DISABLE):
        found = pattern.match(shell or "")
        if found:
            return ['reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f%s' % (SERVICES, safe(found.group(1)), VIEW)]
    found = REG_WRITE.match(line)
    if found:
        return ['reg add "%s" /v "%s" /t REG_DWORD /d "%d" /f%s' % (where(found.group(1), found.group(2)), safe(found.group(3)), int(found.group(4)), VIEW)]
    found = REG_DELETE.match(line)
    if found:
        return ['reg delete "%s" /v "%s" /f%s' % (where(found.group(1), found.group(2)), safe(found.group(3)), VIEW)]
    raise ValueError("Windows 10 Privacy Fixer runs a line swisstool does not read: " + line[:120])


def settings(script):
    controls = dict(CONTROL.findall(script))
    body = script[:script.index("EndSwitch")]
    cases = list(CASE.finditer(body))
    found = []
    for number, case in enumerate(cases):
        end = cases[number + 1].start() if number + 1 < len(cases) else len(body)
        button = case.group(1)
        if button in OTHERS:
            continue
        if button not in SWITCHES or SWITCHES[button] not in controls:
            raise ValueError("Windows 10 Privacy Fixer has a button swisstool does not read: " + button)
        name = controls[SWITCHES[button]]
        for raw in body[case.end():end].split("\n"):
            line = raw.strip()
            if line:
                found += [(name, written) for written in command(line)]
    return found


def extract(data):
    script = text(data)
    if script is None:
        raise ValueError("this file holds no Windows 10 Privacy Fixer script swisstool knows")
    bat = ["chcp 65001 >nul"]
    for name, line in settings(script):
        bat += [tag(name), line]
    return {"windows_10_privacy_fixer.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
