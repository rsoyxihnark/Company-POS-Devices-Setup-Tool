import argparse
import importlib.util
import os
import re
import sys

VERSION = "1.9.4"
HERE = getattr(sys, "_MEIPASS", os.path.dirname(os.path.abspath(__file__)))
SCRIPT = re.compile(r"^# (\d+) (.+)\.py$")


def load():
    found = []
    for name in sorted(os.listdir(HERE)):
        match = SCRIPT.match(name)
        if not match:
            continue
        spec = importlib.util.spec_from_file_location("client_" + match.group(1), os.path.join(HERE, name))
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        found.append(module)
    return sorted(found, key=lambda client: client.ID)


CLIENTS = load()


def folder(client):
    return "#%d - %s" % (client.ID, client.NAME)


COMMAND = re.compile(r'(?i)\breg(?:\.exe)?\s+(?:add|delete)\s+"([^"]+)"(.*)$')
QUERY = re.compile(r'(?i)\breg\s+query\s+"([^"]+)"(?:.*?\s/f\s+"([^"]+)")?')
VALUE = re.compile(r'(?i)\s/v\s+"([^"]*)"')
NOTE = "# EVEN THOUGH THERE IS AN INCORRECTION"


def place(line):
    found = COMMAND.search(line)
    if not found or line.startswith("#"):
        return None
    key = found.group(1)
    if key.startswith("%%"):
        query = QUERY.search(line)
        if not query:
            return None
        key = query.group(1) + ("\\" + query.group(2) if query.group(2) else "") + key[3:]
    value = VALUE.search(found.group(2))
    return key.lower(), value.group(1).lower() if value else ""


def order(content):
    head, units, labels = [], [], []
    for line in content.decode("utf-8").split("\r\n"):
        if line.startswith(NOTE) and units and not labels:
            units[-1].append(line)
        elif line.startswith("# "):
            labels.append(line)
        elif not line:
            continue
        elif not units and not labels and line.lower().startswith("chcp "):
            head.append(line)
        else:
            units.append(labels + [line])
            labels = []
    if labels:
        raise ValueError("a setting name has no command below it: " + labels[0])
    keyed, rest = [], []
    for unit in units:
        spot = place(next(line for line in unit if not line.startswith("# ")))
        if spot:
            keyed.append((spot, unit))
        else:
            rest.append(unit)
    keyed.sort(key=lambda pair: pair[0])
    lines = head + [line for spot, unit in keyed for line in unit]
    if rest:
        lines += [""] + [line for unit in rest for line in unit]
    return ("\r\n".join(lines) + "\r\n").encode("utf-8")


def render(client, data):
    return {name: order(content) if name.lower().endswith(".bat") else content for name, content in client.extract(data).items()}


def find(client_id):
    for client in CLIENTS:
        if client.ID == client_id:
            return client
    return None


def main(argv=None):
    parser = argparse.ArgumentParser(prog="swisstool", description="Reads a client's rule set file and writes the client's .bat file from it.")
    parser.add_argument("file", nargs="?", help="the rule set file the client sent")
    parser.add_argument("--client", type=int, metavar="ID", help="use this client ID instead of recognising the client from the file")
    parser.add_argument("--out", metavar="FOLDER", help="write the files here instead of the client's # folder next to the rule set file")
    parser.add_argument("--list", action="store_true", help="list every client swisstool knows, with its ID")
    parser.add_argument("--version", action="version", version="swisstool " + VERSION)
    args = parser.parse_args(argv)

    if args.list:
        for client in CLIENTS:
            print("%d  %s" % (client.ID, client.NAME))
        return 0
    if not args.file:
        parser.error("give the rule set file the client sent")

    with open(args.file, "rb") as source:
        data = source.read()

    if args.client is not None:
        client = find(args.client)
        if client is None:
            print("No client has the ID %d. Run swisstool --list to see every client." % args.client, file=sys.stderr)
            return 2
    else:
        matches = [client for client in CLIENTS if client.detect(data)]
        if not matches:
            print("No client recognises %s. Pass --client ID if you know whose file it is." % args.file, file=sys.stderr)
            return 2
        if len(matches) > 1:
            print("More than one client recognises %s: %s. Pass --client ID to pick one." % (args.file, ", ".join("%d %s" % (c.ID, c.NAME) for c in matches)), file=sys.stderr)
            return 2
        client = matches[0]

    here = os.path.dirname(os.path.abspath(args.file))
    if args.out:
        out = args.out
    elif os.path.basename(here) == folder(client):
        out = here
    else:
        out = os.path.join(here, folder(client))

    files = render(client, data)
    os.makedirs(out, exist_ok=True)
    print("swisstool %s, client %d %s" % (VERSION, client.ID, client.NAME))
    for name, content in files.items():
        path = os.path.join(out, name)
        with open(path, "wb") as target:
            target.write(content)
        print("Wrote " + path)
    return 0


if __name__ == "__main__":
    sys.exit(main())
