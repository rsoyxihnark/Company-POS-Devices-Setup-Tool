import re

ID = 26
NAME = "Windows 10 Privacy and Shit"
SOURCE = "K8Ww4j8z.txt"

MARKS = ("echo Edit the Hosts file to block sending Telemetry Data to Microsoft", "echo Removeing OneDrive from the Explorer Side Panel.")
REDIRECT = re.compile(r"\s*>\s*NUL\s+2>&1\s*$", re.I)
QUIET = re.compile(r"(?i)^(@echo off|cls|echo\.|pause\b.*|openfiles\b.*|exit|\)|\) else \(|if %errorlevel%==0 \(|set (x86|x64|NEWLINE)=.*|ping 127\.0\.0\.1 .*|if exist %x64% \()$")
RAW = re.compile(r"(?i)^(schtasks|taskkill|rd|FIND|IF %ERRORLEVEL% NEQ 0 ECHO|%x(86|64)% /uninstall)\b|^echo \"\" > ")
REG = re.compile(r"(?i)^reg (add|delete) ")
SERVICE = re.compile(r"(?i)^sc config \S+ start=\S+$")


def text(data):
    try:
        found = data.decode("utf-8-sig")
    except UnicodeDecodeError:
        return None
    return found.replace("\r\n", "\n") if all(mark in found for mark in MARKS) else None


def detect(data):
    return text(data) is not None


def settings(data):
    found = text(data)
    if found is None:
        raise ValueError("this file holds no Windows 10 Privacy and Shit script")
    out, name, heading = [], None, False
    for raw in found.split("\n"):
        line = raw.strip()
        if not line:
            continue
        if line.lower() == "echo.":
            heading = True
            continue
        if line.lower().startswith("echo ") and not line.startswith('echo "" > '):
            if heading:
                name = line[5:].strip()
            heading = False
            continue
        heading = False
        if QUIET.match(line):
            continue
        if REG.match(line):
            line = "reg %s%s" % (line.split()[1].lower(), REDIRECT.sub("", line)[len("reg ") + len(line.split()[1]):])
        elif not SERVICE.match(line) and not RAW.match(line):
            raise ValueError("Windows 10 Privacy and Shit runs a line swisstool does not read: " + line[:80])
        if name is None:
            raise ValueError("Windows 10 Privacy and Shit runs a command with no heading above it: " + line[:80])
        out.append((name, line))
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line in settings(data):
        bat += [tag(name), line]
    return {"windows_10_privacy_and_shit.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
