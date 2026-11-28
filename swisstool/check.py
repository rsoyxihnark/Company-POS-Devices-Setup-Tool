import argparse
import os
import re
import subprocess
import sys
import tempfile

import swisstool

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LEFT_OUT = re.compile(r'(?i)(netsh\s+advfirewall|NetFirewallRule|FirewallPolicy\\FirewallRules|^route\s|\\drivers\\etc|>>\s*"?hosts\b|Remove-AppxPackage|Remove-AppxProvisionedPackage|Remove-ProvisionedAppxPackage'
                      r'|/uninstall\b|--uninstall|--force-uninstall|msiexec(\.exe)?\s+/x|Uninstall-Package|geekuninstaller|install_wim_tweak|OneDriveSetup\.exe|^(rd|rmdir|del)\s.*onedrive)')
PROCESS = re.compile(r'(?i)(^|[\s&|(;"])((taskkill|tskill)(\.exe)?\s+/|(ren|rename)\s)|Stop-Process|Rename-Item|\.Kill\(\)')
TASK = re.compile(r'(?i)((^|[\s&|(;"])schtasks(\.exe)?\s|ScheduledTask|\\(System32|SysNative)\\Tasks\\)')
SHORT = re.compile(r'(?i)(?<![A-Za-z0-9_])(HKLM|HKCU|HKCR|HKU|HKCC)(?=[\\:])')
BARE = re.compile(r'(?i)^\s*reg(\.exe)?\s+(add|delete)\s+((?=[^\s"])|.*\s/[vd]\s+(?=[^\s"/]))')
FILES = re.compile(r'(?i)\b(powershell|pwsh)(\.exe)?\b|\.ps1\b|%te?mp%|\$env:te?mp\b|certutil|\\Shell Icons\b|>>?\s*"[^"]+"\s*echo\b'
                   r'|(^|[&|(]\s*|\bdo\s+|^if\s+(not\s+)?exist\s+("[^"]*"|\S+)\s+)(del|erase|rd|rmdir)\s')
SERVICE = re.compile(r'(?i)(^|[\s&|(;"])(sc(\.exe)?\s+(stop|start|config|delete|create|failure|sdset|pause)\b|net\s+(stop|start)\b|(Stop|Start|Set|Remove|New|Suspend)-Service\b)')


def read(path):
    with open(path, "rb") as source:
        return source.read()


def left_out(content, pattern=LEFT_OUT):
    return [line for line in content.decode("utf-8").split("\r\n") if not line.startswith("#") and pattern.search(line)]


def unsorted(content):
    spots, after = [], False
    for line in content.decode("utf-8").split("\r\n"):
        if not line or line.startswith("#") or line.lower().startswith("chcp "):
            continue
        spot = swisstool.place(line)
        if spot is None:
            after = True
        elif after or (spots and spot < spots[-1]):
            return line
        else:
            spots.append(spot)
    return None


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--exe")
    args = parser.parse_args()
    problems = []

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
            found = left_out(content)
            if found:
                problems.append("%s/%s touches the firewall, IP routes, the hosts file, app packages or an uninstall in %d line(s), such as: %s" % (swisstool.folder(client), name, len(found), found[0][:100]))
            found = left_out(content, PROCESS)
            if found:
                problems.append("%s/%s closes a process or renames a file in %d line(s), such as: %s" % (swisstool.folder(client), name, len(found), found[0][:120]))
            stray = unsorted(content)
            if stray:
                problems.append("%s/%s does not list its registry commands by full key path, first out of place: %s" % (swisstool.folder(client), name, stray[:120]))
            found = left_out(content, TASK)
            if found:
                problems.append("%s/%s touches scheduled tasks in %d line(s), such as: %s" % (swisstool.folder(client), name, len(found), found[0][:120]))
            found = left_out(content, SHORT)
            if found:
                problems.append("%s/%s shortens a registry hive in %d line(s), such as: %s" % (swisstool.folder(client), name, len(found), found[0][:120]))
            found = left_out(content, BARE)
            if found:
                problems.append("%s/%s writes a registry key, value name or value without quotes in %d line(s), such as: %s" % (swisstool.folder(client), name, len(found), found[0][:100]))
            found = left_out(content, FILES)
            if found:
                problems.append("%s/%s deletes files, runs PowerShell, uses the temporary folder or an icon file in %d line(s), such as: %s" % (swisstool.folder(client), name, len(found), found[0][:80]))
            found = left_out(content, SERVICE)
            if found:
                problems.append("%s/%s runs %d service command(s) instead of going through the registry, such as: %s" % (swisstool.folder(client), name, len(found), found[0][:120]))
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
