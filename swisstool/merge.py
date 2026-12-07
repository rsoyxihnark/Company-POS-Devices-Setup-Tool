import os
import re
import sys
from collections import namedtuple

import swisstool
from merged_names import NAMES

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
MERGED = "PosCompliance-MERGED.bat"
CONFLICTS = "PosCompliance-Conflicts.bat"
STOP = ["# Every value below is one the programs disagree on, so this file stops here until each one is settled by hand", "exit /b 1"]
DATA = re.compile(r'(?i)\s/t\s+(\S+)\s+/d\s+"([^"]*)"')
SETX = re.compile(r'(?i)^\s*setx\s+"?([^"\s]+)"?\s*(.*)$')
ENVIRONMENT = ("hkey_local_machine\\system\\currentcontrolset\\control\\session manager\\environment", "hkey_current_user\\environment")
NATIVE = (
    (re.compile(r"(?i)\bbcdedit(?:\.exe)?\s+/set\s+(\S+)\s+(\S+)\s+(.+?)\s*$"), lambda found: (("bcdedit", found.group(1).lower() + " " + found.group(2).lower()), ("set", found.group(3)))),
    (re.compile(r"(?i)\bbcdedit(?:\.exe)?\s+/deletevalue\s+(\S+)\s+(\S+)\s*$"), lambda found: (("bcdedit", found.group(1).lower() + " " + found.group(2).lower()), ("delete",))),
    (re.compile(r"(?i)\breagentc(?:\.exe)?\s+/(enable|disable)\s*$"), lambda found: (("reagentc", "/enable or /disable"), (found.group(1).lower(),))),
    (re.compile(r"(?i)\bfsutil(?:\.exe)?\s+behavior\s+set\s+(\S+)\s+(\S+)\s*$"), lambda found: (("fsutil", found.group(1).lower()), ("set", found.group(2)))),
    (re.compile(r'(?i)\bauditpol(?:\.exe)?\s+/set\s+/subcategory:"?([^"]+?)"?\s+(/.+?)\s*$'), lambda found: (("auditpol", found.group(1).lower()), ("set", found.group(2).lower()))),
    (re.compile(r"(?i)\bnetsh(?:\.exe)?\s+int(?:erface)?\s+tcp\s+set\s+global\s+(\w+)\s*=\s*(\S+)\s*$"), lambda found: (("netsh tcp global", found.group(1).lower()), ("set", found.group(2).lower()))),
    (re.compile(r"(?i)\bnetsh(?:\.exe)?\s+int(?:erface)?\s+(?:teredo\s+set\s+state\s+(?:type\s*=\s*)?|ipv6\s+set\s+teredo\s+)(\S+)\s*$"), lambda found: (("netsh teredo", "state"), ("set", re.sub(r"^disable$", "disabled", found.group(1).lower())))),
    (re.compile(r'(?i)\bregsvr32(?:\.exe)?((?:\s+/[a-z]+)*)\s+"?([^"/\s][^"]*?)"?((?:\s+/[a-z]+)*)\s*$'), lambda found: (("regsvr32", found.group(2).lower()), ("unregister" if "/u" in (found.group(1) + found.group(3)).lower().split() else "register",))),
)
Row = namedtuple("Row", "program names command notes")
EXCLUDE = re.compile(r'(?i)\bfindstr((?:\s+/[a-z]+)+)\s+/c:"([^"]*)"')


def plain(label):
    return re.sub(r"\^(.)", r"\1", label[2:]).replace("%%", "%").strip()


def written(name, tail=""):
    parts = [re.sub(r"([&|<>^])", r"^\1", part).replace("%", "%%") for part in name.split(swisstool.JOIN)]
    if any(re.search(r"[\r\n]", part) for part in parts):
        raise ValueError("setting name cannot be written as a comment: " + name[:120])
    return swisstool.labelled(parts, tail)


def native(command):
    for pattern, read in NATIVE:
        found = pattern.search(command)
        if found:
            return read(found)
    return None


def target(command):
    spot = swisstool.place(command)
    if spot is None:
        found = SETX.match(command)
        if found:
            return ("setx", found.group(1).lower())
        return native(command)[0] if native(command) else ("command", re.sub(r"\s+", " ", command.strip()).lower())
    key = re.sub(r"\\+", r"\\", spot[1]).rstrip("\\") + "\\"
    key = re.sub(r"\\controlset\d{3}\\", r"\\currentcontrolset\\", key).replace("\\wow6432node\\", "\\").rstrip("\\")
    if key == "hkey_classes_root" or key.startswith("hkey_classes_root\\"):
        key = "hkey_local_machine\\software\\classes" + key[len("hkey_classes_root"):]
    if key in ENVIRONMENT and spot[2]:
        return ("setx", spot[2])
    return (key, spot[2])


def effect(command):
    spot = swisstool.place(command)
    if spot is None:
        found = SETX.match(command)
        if found:
            return ("set", found.group(2).strip())
        return native(command)[1] if native(command) else ("run",)
    found = DATA.search(command)
    if spot[0] == "delete" or not found:
        return (spot[0],)
    kind, data = found.group(1).upper(), found.group(2)
    if kind in ("REG_DWORD", "REG_QWORD"):
        try:
            data = str(int(data, 0))
        except ValueError:
            pass
    elif kind == "REG_BINARY":
        data = re.sub(r"[\s,]", "", data).lower()
    return ("add", kind, data)


def looped(command):
    import tier2
    text = tier2.normal(command)
    found = swisstool.COMMAND.search(text)
    if not found or "%%" not in found.group(2):
        return None
    bound = {match.group(1) for match in tier2.LOOP.finditer(text)}
    used = set(re.findall(r"%%~?(\w)", found.group(2)))
    if not used or not used <= bound:
        return None
    filters = [(match.group(1).lower().split(), match.group(2)) for match in EXCLUDE.finditer(text)]
    return tier2.ours(command), [(flags, wanted) for flags, wanted in filters if "/v" in flags and "/i" in flags]


def dropped(filters, key):
    for flags, wanted in filters:
        if "/r" in flags:
            try:
                if re.search(wanted, key, re.I):
                    return True
            except re.error:
                pass
            continue
        wanted = wanted.replace("\\\\", "\\").lower()
        if ("/e" in flags and key.endswith(wanted)) or ("/b" in flags and key.startswith(wanted)) or ("/e" not in flags and "/b" not in flags and wanted in key):
            return True
    return False


def covered(groups):
    import tier2
    loops = []
    for spot, group in groups.items():
        for row in group:
            found = looped(row.command)
            if found:
                loops.append((spot, row, found[0], found[1]))
    spots = {spot for spot, row, mine, filters in loops}
    parent = {}

    def root(spot):
        while parent[spot] != spot:
            spot = parent[spot]
        return spot

    for spot in groups:
        if spot in spots or not spot[0].startswith("hkey_"):
            continue
        parts = spot[0].split("\\")
        near = {}
        for place, row, mine, filters in loops:
            if mine.value == spot[1] and tier2.exact(mine.pattern, parts) and not dropped(filters, spot[0]):
                near.setdefault(place, []).append(row)
        for place, found in near.items():
            both = found + groups[spot]
            if len({effect(row.command) for row in both}) > 1 or any(swisstool.undecided(row.notes) for row in both):
                parent.setdefault(place, place)
                parent.setdefault(spot, spot)
                parent[root(spot)] = root(place)
    clusters = {}
    for spot in parent:
        clusters.setdefault(root(spot), []).append(spot)
    found = {}
    for members in clusters.values():
        members = tuple(sorted(members, key=lambda key: (key not in spots, key[0], key[1] or "")))
        for spot in members:
            found[spot] = members
    return found


def rows():
    found = []
    for client in swisstool.CLIENTS:
        place = os.path.join(ROOT, swisstool.folder(client))
        scripts = sorted(name for name in os.listdir(place) if name.lower().endswith(".bat"))
        if len(scripts) != 1:
            raise ValueError("%s must hold one .bat file, not %d" % (swisstool.folder(client), len(scripts)))
        with open(os.path.join(place, scripts[0]), "rb") as source:
            for labels, command, notes in swisstool.units(source.read()):
                found.append(Row(client.NAME, [part for label in labels for part in plain(label).split(swisstool.JOIN)], command, notes))
    return found


def clients(count):
    return "1 client" if count == 1 else "%d clients" % count


def programs(group, order):
    return sorted({row.program for row in group}, key=order.index)


def names(group, order, table, missing, used, tail=""):
    found = sorted({name for row in group for name in row.names}, key=lambda name: (name.lower(), name))
    if len(found) > 1 and (len(programs(group, order)) > 1 or len(written(swisstool.JOIN.join(found), tail)) > 1):
        key = tuple(found)
        if key not in table:
            missing.add(key)
            return "(merged name missing)"
        used.add(key)
        return table[key]
    return swisstool.JOIN.join(found)


def commands(group):
    found = {}
    for row in group:
        found.setdefault(swisstool.same(row.command.strip(), spaces=True), []).append(row)
    return [(same[0].command.rstrip(), same) for same in found.values()]


def notes(group):
    found = []
    for row in group:
        found += [note for note in row.notes if note not in found]
    return found


def build(found=None, table=None, order=None):
    found = rows() if found is None else found
    table = NAMES if table is None else table
    order = [client.NAME for client in swisstool.CLIENTS] if order is None else order
    groups = {}
    for row in found:
        groups.setdefault(target(row.command), []).append(row)
    merged, conflicts, missing, used = [swisstool.CODE_PAGE], [swisstool.CODE_PAGE] + STOP, set(), set()
    links = covered(groups)
    done = set()
    for spot in sorted(groups, key=lambda key: (key[0], key[1] or "")):
        if spot in done:
            continue
        group = groups[spot]
        effects = {}
        for row in group:
            effects.setdefault(effect(row.command), []).append(row)
        if spot not in links and len(effects) == 1 and not any(swisstool.undecided(row.notes) for row in group):
            for command, same in commands(group):
                for line in written(names(same, order, table, missing, used)):
                    merged += [line, command] + notes(same)
            continue
        conflicts.append("")
        done.update(links.get(spot, (spot,)))
        for part in links.get(spot, (spot,)):
            effects = {}
            for row in groups[part]:
                effects.setdefault(effect(row.command), []).append(row)
            for kind in sorted(effects, key=lambda key: (key[0] != "delete",) + key):
                name = names(effects[kind], order, table, missing, used, " (set by %s)" % clients(len(programs(effects[kind], order))))
                for command, same in commands(effects[kind]):
                    for line in written(name, " (set by %s)" % clients(len(programs(same, order)))):
                        conflicts += [line, command] + notes(same)
    if missing:
        raise ValueError("these setting names, from several programs or too long for one comment line, need one merged name in merged_names.py:\n" + "\n".join("    %r: \"\"," % (key,) for key in sorted(missing)))
    stale = sorted(set(table) - used)
    if stale:
        raise ValueError("merged_names.py holds names no command uses any more:\n" + "\n".join("    %r" % (key,) for key in stale))
    return {
        MERGED: swisstool.enforce(("\r\n".join(merged) + "\r\n").encode("utf-8")),
        CONFLICTS: ("\r\n".join(conflicts) + "\r\n").encode("utf-8"),
    }


def main():
    import tier2
    try:
        files = build()
        files.update(tier2.build(files[MERGED]))
    except ValueError as error:
        print(error, file=sys.stderr)
        return 1
    for name, content in files.items():
        with open(os.path.join(HERE, name), "wb") as target_file:
            target_file.write(content)
        print("Wrote " + os.path.join(HERE, name))
    print("Tier 2: " + ", ".join("%d %s" % (count, verdict) for verdict, count in sorted(tier2.counts(files[MERGED]).items())))
    return 0


if __name__ == "__main__":
    sys.exit(main())
