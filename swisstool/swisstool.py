import argparse
import importlib.util
import os
import re
import sys

VERSION = "1.6.0"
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

    files = client.extract(data)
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
