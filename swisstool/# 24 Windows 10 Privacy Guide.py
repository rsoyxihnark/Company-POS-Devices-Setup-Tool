import html
import re

ID = 24
NAME = "Windows 10 Privacy Guide"
SOURCE = "index_1903.html"

MARK = '<meta property="og:title" content="Windows 10 Privacy Guide - May 2019 Update" />'
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services"
BLOCK = re.compile(r'<h3>(.*?)</h3>|<h6>(.*?)</h6>|<div class="code (cmd|ps)">(.*?)</div>|<p>(.*?)</p>', re.S)
KEYS = re.compile(r"Here we need to locate the follwing keys:(.*?)These keys have messed up permissions", re.S)
CMD = ("reg", "sc", "schtasks", "install_wim_tweak", "for", "del")
PS = ("get-appxpackage", "get-windowspackage", "taskkill", "mv", "disable-computerrestore", "vssadmin", "schtasks")
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
BY_HAND = GUESS + "the guide deletes this key by hand in regedit after taking ownership of it, so the command was worked out from those steps"


def detect(data):
    try:
        return MARK in data.decode("utf-8")
    except UnicodeDecodeError:
        return False


def text(fragment):
    return re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", "", fragment))).strip()


def lines(fragment):
    return [text(line) for line in re.split(r"<br\s*/?>", fragment) if text(line)]


def cmd(line):
    head = line.split()[0].lower()
    if head not in CMD:
        raise ValueError("the Windows 10 Privacy Guide gives a command swisstool does not read: " + line[:80])
    if head == "for":
        line = re.sub(r"%([A-Za-z])\b", r"%%\1", line)
    return line


def ps(line):
    head = line.split()[0].lower()
    if head == "reg":
        return line.replace("%", "%%")
    if head not in PS:
        raise ValueError("the Windows 10 Privacy Guide gives a PowerShell command swisstool does not read: " + line[:80])
    return None


def settings(data):
    page = data.decode("utf-8")
    if MARK not in page:
        raise ValueError("this file holds no Windows 10 Privacy Guide page")
    out, section, name = [], None, None
    for found in BLOCK.finditer(page[page.find("<h2>"):]):
        heading, sub, kind, code, paragraph = found.groups()
        if heading is not None:
            section = name = text(heading)
        elif sub is not None:
            name = text(sub)
        elif kind == "cmd":
            out += [(name, cmd(line), []) for line in lines(code)]
        elif kind == "ps":
            out += [(name, line, []) for line in map(ps, lines(code)) if line]
        elif "Here we need to locate the follwing keys:" in paragraph:
            keys = KEYS.search(page)
            if not keys:
                raise ValueError("the Windows 10 Privacy Guide lists service keys swisstool cannot read")
            for key in re.findall(r"<li>(.*?)</li>", keys.group(1), re.S):
                out.append((section, 'reg delete "%s\\%s" /f' % (SERVICES, text(key)), [BY_HAND]))
    return out


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def extract(data):
    bat = ["chcp 65001 >nul"]
    for name, line, notes in settings(data):
        if name is None:
            raise ValueError("the Windows 10 Privacy Guide gives a command with no heading above it: " + line[:80])
        bat += [tag(name), line] + notes
    return {"windows_10_privacy_guide.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
