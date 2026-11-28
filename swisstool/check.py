import argparse
import os
import subprocess
import sys
import tempfile

import swisstool

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BROKEN = [
    'netsh advfirewall firewall add rule name="x" dir=out action=block',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\SharedAccess\\Parameters\\FirewallPolicy\\FirewallRules" /v "x" /t REG_SZ /d "x" /f',
    'route -p ADD 1.2.3.4 MASK 255.255.255.255 0.0.0.0',
    'findstr /c:"0.0.0.0 x" "%SystemRoot%\\System32\\drivers\\etc\\hosts" >nul || >>"%SystemRoot%\\System32\\drivers\\etc\\hosts" echo 0.0.0.0 x',
    'Remove-AppxPackage -Package x',
    '"%SystemRoot%\\System32\\OneDriveSetup.exe" /uninstall',
    'taskkill /f /im "x.exe"',
    'rename C:\\x y',
    'schtasks /Change /TN "\\x" /Disable',
    'del /f /q "C:\\x"',
    'rd /s /q "C:\\x"',
    'powershell -NoProfile -Command "x"',
    'copy /y "%TEMP%\\x" "C:\\x"',
    'certutil -f -decode a b',
    '>"%ProgramData%\\x.json" echo {}',
    'if not exist "C:\\x" type nul >"C:\\x"',
    'echo "" > "C:\\x"',
    'copy /y x "C:\\x"',
    'curl.exe -L -o "x.zip" "https://example.com/x.zip"',
    'start "" "x.exe"',
    'vssadmin delete shadows /all /Quiet',
    'icacls "C:\\x" /deny *S-1-1-0:F',
    'reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\Shell Icons" /v "29" /t REG_SZ /d "x.ico" /f',
    'sc delete x',
    'net stop x',
    'sc config x start= disabled',
    'reg add HKLM\\SOFTWARE\\x /v y /t REG_DWORD /d 0 /f',
    'for /f %%I in (\'reg query "HKEY_LOCAL_MACHINE\\SOFTWARE" /k /f "x"\') do (reg delete %%I /f)',
]
MISORDERED = [
    ['reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f', 'reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "y" /f'],
    ['reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f', 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f'],
    ['reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\x" /f', 'reg delete "HKEY_CURRENT_USER\\SOFTWARE\\x" /f'],
    ['reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f', 'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f'],
]
SOUND = [
    'reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\x" /f',
    'reg add "HKEY_CURRENT_USER\\SOFTWARE\\x" /v "y" /t REG_DWORD /d "1" /f',
    'reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\x" /v "Start" /t REG_DWORD /d "4" /f',
]


def sample(commands, names=None):
    names = names or ["# Sample %d" % number for number in range(len(commands))]
    lines = [swisstool.CODE_PAGE]
    for name, command in zip(names, commands):
        lines += [name, command]
    return ("\r\n".join(lines) + "\r\n").encode("utf-8")


def rules():
    problems = []
    for command in BROKEN:
        if not swisstool.breaches(sample([command])) or command in swisstool.enforce(sample([command])).decode("utf-8"):
            problems.append("the rules in swisstool.py let this line through: " + command[:120])
    for commands in MISORDERED:
        if not swisstool.breaches(sample(commands, ["# Sample"] * len(commands))):
            problems.append("the rules in swisstool.py let these lines through in this order: " + " then ".join(command[:60] for command in commands))
    shared = swisstool.enforce(sample([SOUND[1], SOUND[1]])).decode("utf-8")
    if shared.count(SOUND[1]) != 1 or "# Sample 0\r\n# Sample 1\r\n" + SOUND[1] not in shared:
        problems.append("the rules in swisstool.py do not write a command shared by two settings once, under both setting names")
    written = swisstool.enforce(sample(list(reversed(SOUND)))).decode("utf-8")
    spots = [written.find(command) for command in SOUND]
    if -1 in spots or spots != sorted(spots) or swisstool.breaches(written.encode("utf-8")):
        problems.append("the rules in swisstool.py do not keep a key delete first and the values added after it")
    return problems


def read(path):
    with open(path, "rb") as source:
        return source.read()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--exe")
    args = parser.parse_args()
    problems = rules()

    ids = [client.ID for client in swisstool.CLIENTS]
    names = [client.NAME.lower() for client in swisstool.CLIENTS]
    if len(set(ids)) != len(ids):
        problems.append("two clients share an ID")
    if len(set(names)) != len(names):
        problems.append("two clients share a name")

    for client in swisstool.CLIENTS:
        script = os.path.basename(client.__file__)
        if script != "# %d %s.py" % (client.ID, client.NAME):
            problems.append("%s holds client %d %s, so it should be named # %d %s.py" % (script, client.ID, client.NAME, client.ID, client.NAME))
        place = os.path.join(ROOT, swisstool.folder(client))
        written = sorted(name for name in os.listdir(place) if name.lower().endswith(".reg")) if os.path.isdir(place) else []
        if written:
            problems.append("%s holds .reg files, and swisstool writes .bat files only: %s" % (swisstool.folder(client), ", ".join(written)))
        source = os.path.join(place, client.SOURCE)
        if not os.path.isfile(source):
            problems.append("%s has no %s" % (swisstool.folder(client), client.SOURCE))
            continue
        data = read(source)
        claims = [other.NAME for other in swisstool.CLIENTS if other.detect(data)]
        if claims != [client.NAME]:
            problems.append("%s is recognised by %s instead of %s alone" % (client.SOURCE, claims or "no client", client.NAME))
        wanted = swisstool.render(client, data)
        for name, content in wanted.items():
            problems += ["%s/%s %s" % (swisstool.folder(client), name, problem) for problem in swisstool.breaches(content)]
            target = os.path.join(place, name)
            if not os.path.isfile(target) or read(target) != content:
                problems.append("%s/%s differs from what swisstool writes from %s" % (swisstool.folder(client), name, client.SOURCE))
        if args.exe:
            with tempfile.TemporaryDirectory() as out:
                run = subprocess.run([args.exe, source, "--out", out], capture_output=True, text=True)
                if run.returncode != 0:
                    problems.append("%s failed on %s: %s" % (args.exe, client.SOURCE, run.stderr.strip()))
                    continue
                for name, content in wanted.items():
                    written = os.path.join(out, name)
                    if not os.path.isfile(written) or read(written) != content:
                        problems.append("%s wrote a different %s from %s" % (args.exe, name, client.SOURCE))

    for problem in problems:
        print(problem)
    if problems:
        return 1
    print("%d client(s) checked" % len(swisstool.CLIENTS))
    return 0


if __name__ == "__main__":
    sys.exit(main())
