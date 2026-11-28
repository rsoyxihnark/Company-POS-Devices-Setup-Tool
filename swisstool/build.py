import ast
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)

STAMP = "\n".join([
    "VSVersionInfo(",
    "  ffi=FixedFileInfo(filevers=({0}, {1}, {2}, 0), prodvers=({0}, {1}, {2}, 0), mask=0x3f, flags=0x0, OS=0x40004, fileType=0x1, subtype=0x0, date=(0, 0)),",
    "  kids=[",
    "    StringFileInfo([StringTable('040904B0', [",
    "      StringStruct('FileDescription', 'swisstool'),",
    "      StringStruct('FileVersion', '{3}'),",
    "      StringStruct('InternalName', 'swisstool'),",
    "      StringStruct('OriginalFilename', 'swisstool.exe'),",
    "      StringStruct('ProductName', 'swisstool'),",
    "      StringStruct('ProductVersion', '{3}')])]),",
    "    VarFileInfo([VarStruct('Translation', [1033, 1200])])",
    "  ]",
    ")",
    "",
])


def version():
    with open(os.path.join(HERE, "swisstool.py"), encoding="utf-8", newline="") as source:
        found = re.search(r'^VERSION = "(\d+)\.(\d+)\.(\d+)"\r?$', source.read(), re.M)
    if not found:
        raise SystemExit("swisstool.py has no VERSION line")
    return found.groups()


def main():
    parts = version()
    dotted = ".".join(parts)
    if sys.argv[1:] == ["--version"]:
        print(dotted)
        return
    import PyInstaller.__main__
    work = os.path.join(ROOT, "build")
    os.makedirs(work, exist_ok=True)
    stamp = os.path.join(work, "version.txt")
    with open(stamp, "w", encoding="utf-8") as target:
        target.write(STAMP.format(*parts, dotted))
    args = [
        os.path.join(HERE, "swisstool.py"),
        "--onefile",
        "--name", "swisstool",
        "--distpath", os.path.join(ROOT, "dist"),
        "--workpath", work,
        "--specpath", work,
        "--noconfirm",
        "--clean",
        "--log-level", "WARN",
    ]
    for name in sorted(os.listdir(HERE)):
        if not re.match(r"^# \d+ .+\.py$", name):
            continue
        path = os.path.join(HERE, name)
        args += ["--add-data", path + os.pathsep + "."]
        with open(path, encoding="utf-8") as source:
            tree = ast.parse(source.read())
        for node in ast.walk(tree):
            if isinstance(node, ast.Import):
                modules = [alias.name for alias in node.names]
            elif isinstance(node, ast.ImportFrom) and node.module:
                modules = [node.module]
            else:
                continue
            for module in modules:
                args += ["--hidden-import", module, "--collect-submodules", module.split(".")[0]]
    if os.name == "nt":
        args += ["--version-file", stamp]
    PyInstaller.__main__.run(args)
    print(os.path.join(ROOT, "dist", "swisstool.exe" if os.name == "nt" else "swisstool"))


if __name__ == "__main__":
    main()
