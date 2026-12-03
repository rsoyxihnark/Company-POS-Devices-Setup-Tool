import hashlib
import lzma
import re
import struct
import xml.etree.ElementTree
import zlib

import dnfile

ID = 44
NAME = "Abelssoft Win10PrivacyFix"
SOURCE = "Win10PrivacyFix-setup.exe"
LIBRARY = "WinPrivacyFixLibrary.WPAntiSpy"
DIGEST = "64c541f3cee1bb123707bd781e9c9c96f6d17eeb3872447aa6a21b508215488c"
LOADER = b"rDlPtS\xcd\xe6\xd7{\x0b*"
SETUP = b"Inno Setup Setup Data (6.1"
ENTRY = 74
XAML = "{http://schemas.microsoft.com/winfx/2006/xaml}Key"
TITLE = "WinPrivacyFix.Feature."
LANGUAGE = re.compile(rb'<\w+:LanguageMeta [^>]*LanguageName="en"[^>]*AssemblyName="WinPrivacyFix"')
HIVES = {"HKEY_CLASSES_ROOT": "HKEY_CLASSES_ROOT", "HKCR": "HKEY_CLASSES_ROOT", "HKEY_CURRENT_USER": "HKEY_CURRENT_USER", "HKCU": "HKEY_CURRENT_USER", "HKEY_LOCAL_MACHINE": "HKEY_LOCAL_MACHINE", "HKLM": "HKEY_LOCAL_MACHINE", "HKEY_USERS": "HKEY_USERS"}
BUILD = "for /f \"tokens=3\" %%B in ('reg query \"HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\" /v \"CurrentBuild\" 2^>nul ^| findstr \"REG_SZ\"') do "
APP = 5
LOCK = ("lockscreen", [[("LEQ", 10586)], [("GEQ", 15063)]])
REMOVE = "WinVulnerability_CVE_2022_30190"
TAG = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
WRONG = {
    ("telemetry", "hkey_local_machine\\software\\policies\\microsoft\\windows", "allowtelemetry"): TAG + "Windows reads AllowTelemetry from the DataCollection key below this one, so this value does nothing",
    ("oneDrive", "hkey_local_machine\\software\\policies\\microsoft\\windows", "allowtelemetry"): TAG + "AllowTelemetry has nothing to do with Fast access for OneDrive, and Windows reads it from the DataCollection key below this one",
    ("recognireMe", "hkey_current_user\\software\\microsoft\\inputpersonalization", "restrictimplicitinkcollection"): TAG + "RestrictImplicitInkCollection 0 lets Windows collect handwriting data, the opposite of preventing Windows from using it",
    ("recognireMe", "hkey_current_user\\software\\microsoft\\inputpersonalization", "restrictimplicittextcollection"): TAG + "RestrictImplicitTextCollection 0 lets Windows collect typing data, the opposite of preventing Windows from using it",
    ("Win11_LockScreenTips","hkey_current_user\\software\\microsoft\\windows\\currentversion\\contentdeliverymanager", "rotatinglockscreenoverlayenabled"): TAG + "RotatingLockScreenOverlayEnabled 1 turns the lock screen tips on, while SubscribedContent-338387Enabled 0 in the same setting turns them off",
}
CACHE = {}

ONE = {0x00: ("nop", 0), 0x02: ("ldarg.0", 0), 0x14: ("ldnull", 0), 0x15: ("ldc.i4.m1", 0), 0x1F: ("ldc.i4.s", 1), 0x20: ("ldc.i4", 4), 0x25: ("dup", 0), 0x28: ("call", 4), 0x2A: ("ret", 0), 0x6A: ("conv.i8", 0), 0x6F: ("callvirt", 4), 0x72: ("ldstr", 4), 0x73: ("newobj", 4), 0x7B: ("ldfld", 4), 0x7D: ("stfld", 4)}
ONE.update({0x16 + number: ("ldc.i4.%d" % number, 0) for number in range(9)})
ONE.update({0x06 + number: ("ldloc.%d" % number, 0) for number in range(4)})
ONE.update({0x0A + number: ("stloc.%d" % number, 0) for number in range(4)})
ONE.update({0x11: ("ldloc.s", 1), 0x13: ("stloc.s", 1)})
TWO = {0x06: ("ldftn", 4)}


def lzma1(raw):
    return lzma.LZMADecompressor(format=lzma.FORMAT_ALONE).decompress(raw[:5] + b"\xff" * 8 + raw[5:])


def block(data, at):
    check, size, packed = struct.unpack_from("<IIB", data, at)
    if zlib.crc32(data[at + 4:at + 9]) != check:
        raise ValueError("the Win10PrivacyFix setup has a damaged header")
    pos, raw, left = at + 9, [], size
    while left > 0:
        count = min(4096, left - 4)
        if zlib.crc32(data[pos + 4:pos + 4 + count]) != struct.unpack_from("<I", data, pos)[0]:
            raise ValueError("the Win10PrivacyFix setup has a damaged header")
        raw.append(data[pos + 4:pos + 4 + count])
        pos, left = pos + 4 + count, left - 4 - count
    raw = b"".join(raw)
    return (lzma1(raw) if packed else raw), pos


def unfilter(buffer):
    code = bytearray(buffer)
    at, end = 0, len(code) - 4
    while at < end:
        if code[at] in (0xE8, 0xE9):
            at += 1
            if code[at + 3] in (0x00, 0xFF):
                stored = code[at] | (code[at + 1] << 8) | (code[at + 2] << 16)
                relative = (stored - at - 4) & 0xFFFFFF
                if relative & 0x800000:
                    code[at + 3] ^= 0xFF
                code[at:at + 3] = relative.to_bytes(3, "little")
            at += 4
        else:
            at += 1
    return bytes(code)


def unpack(data):
    at = data.find(LOADER)
    if at < 0 or struct.unpack_from("<I", data, at + 12)[0] != 1:
        return []
    first, second = struct.unpack_from("<II", data, at + 32)
    if not data[first:first + 64].startswith(SETUP) or data[second:second + 4] != b"zlb\x1a":
        return []
    head = first + 64
    start = next(spot for spot in range(head, head + 256) if zlib.crc32(data[spot + 4:spot + 9]) == struct.unpack_from("<I", data, spot)[0])
    locations = block(data, block(data, start)[1])[0]
    solid = lzma1(data[second + 4:first])
    found = []
    for spot in range(0, len(locations) - ENTRY + 1, ENTRY):
        entry = locations[spot:spot + ENTRY]
        offset, size = struct.unpack_from("<QQ", entry, 12)
        content = solid[offset:offset + size]
        if struct.unpack_from("<H", entry, 72)[0] & 0x10:
            content = unfilter(content)
        if hashlib.sha1(content).digest() != entry[36:56]:
            raise ValueError("the Win10PrivacyFix setup holds a damaged file")
        found.append(content)
    return found


def text(value):
    return str(value.value if hasattr(value, "value") else value)


def english(content):
    found = {}
    for element in xml.etree.ElementTree.fromstring(content):
        if element.get(XAML) and element.text is not None:
            found[element.get(XAML)] = element.text
    return found


def program(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    try:
        if data[:2] == b"MZ" and LOADER in data:
            library, names = None, None
            for content in unpack(data):
                if content[:2] == b"MZ" and hashlib.sha256(content).hexdigest() == DIGEST:
                    loaded = dnfile.dnPE(data=content)
                    if loaded.net and any(text(row.TypeNamespace) + "." + text(row.TypeName) == LIBRARY for row in loaded.net.mdtables.TypeDef):
                        library = (content, loaded)
                elif LANGUAGE.search(content[:4096]):
                    names = english(content)
            if library and names:
                found = library + (names,)
    except Exception:
        found = None
    CACHE[data] = found
    return found


def detect(data):
    return program(data) is not None


def body(exe, loaded, method):
    offset = loaded.get_offset_from_rva(method.Rva)
    head = exe[offset]
    if head & 3 == 2:
        return exe[offset + 1:offset + 1 + (head >> 2)]
    flags, stack, size = struct.unpack_from("<HHI", exe, offset)
    return exe[offset + (flags >> 12) * 4:offset + (flags >> 12) * 4 + size]


def walk(code):
    pos = 0
    while pos < len(code):
        first = code[pos]
        pos += 1
        if first == 0xFE:
            name, size = TWO.get(code[pos], (None, 0))
            pos += 1
        else:
            name, size = ONE.get(first, (None, 0))
        if name is None:
            raise ValueError("the Win10PrivacyFix settings list holds an instruction swisstool cannot follow")
        value = int.from_bytes(code[pos:pos + size], "little", signed=name.startswith("ldc")) if size else None
        pos += size
        yield name, value


class Library:
    def __init__(self, exe, loaded):
        self.exe, self.loaded = exe, loaded
        tables = loaded.net.mdtables
        self.tables = tables
        self.owner, self.fields = {}, {}
        for row in tables.TypeDef:
            for method in row.MethodList:
                self.owner[method.row_index] = text(row.TypeName)
            for field in row.FieldList:
                self.fields[field.row_index] = text(row.TypeName)
        constants = {}
        for row in tables.Constant or []:
            if row.Parent.table.name == "Field":
                constants[row.Parent.row_index] = row.Value.value if hasattr(row.Value, "value") else row.Value.__data__
        self.features = {}
        for row in tables.TypeDef:
            if text(row.TypeName) == "Feature":
                for field in row.FieldList:
                    if field.row_index in constants:
                        self.features[int.from_bytes(constants[field.row_index], "little")] = text(field.row.Name)
        raw = loaded.net.user_strings.__data__
        self.raw = raw

    def string(self, index):
        first = self.raw[index]
        if first & 0x80 == 0:
            size, head = first, 1
        elif first & 0xC0 == 0x80:
            size, head = ((first & 0x3F) << 8) | self.raw[index + 1], 2
        else:
            size, head = ((first & 0x1F) << 24) | (self.raw[index + 1] << 16) | (self.raw[index + 2] << 8) | self.raw[index + 3], 4
        return self.raw[index + head:index + head + size - 1].decode("utf-16-le")

    def member(self, token):
        table, index = token >> 24, token & 0xFFFFFF
        if table == 0x06:
            return self.owner.get(index), text(self.tables.MethodDef[index - 1].Name), index
        if table == 0x0A:
            return None, text(self.tables.MemberRef[index - 1].Name), None
        if table == 0x04:
            return self.fields.get(index), text(self.tables.Field[index - 1].Name), None
        return None, None, None

    def method(self, owner, name):
        for row in self.tables.TypeDef:
            if text(row.TypeName) == owner:
                for method in row.MethodList:
                    if text(method.row.Name) == name:
                        return body(self.exe, self.loaded, method.row)
        raise ValueError("the Win10PrivacyFix library has no " + owner + "." + name)

    def run(self, code, head=False):
        stack, local, lists, objects = [], {}, {}, []
        for name, value in walk(code):
            if name == "call" and head:
                break
            if name == "ldstr":
                stack.append(self.string(value & 0xFFFFFF))
            elif name.startswith("ldc.i4"):
                stack.append(-1 if name == "ldc.i4.m1" else value if value is not None else int(name.rsplit(".", 1)[1]))
            elif name == "conv.i8" or name == "nop" or name == "ret":
                continue
            elif name == "ldnull":
                stack.append(None)
            elif name == "dup":
                stack.append(stack[-1])
            elif name == "ldarg.0":
                stack.append("this")
            elif name.startswith("stloc"):
                local[value if value is not None else int(name.rsplit(".", 1)[1])] = stack.pop()
            elif name.startswith("ldloc"):
                stack.append(local[value if value is not None else int(name.rsplit(".", 1)[1])])
            elif name == "ldfld":
                owner, field, index = self.member(value)
                target = stack.pop()
                stack.append(objects if field == "ActionObjects" else target.get(field) if isinstance(target, dict) else None)
            elif name == "stfld":
                owner, field, index = self.member(value)
                data, target = stack.pop(), stack.pop()
                if isinstance(target, dict):
                    target[field] = data
                else:
                    lists[field] = data
            elif name == "newobj":
                owner, method, index = self.member(value)
                if index is None:
                    stack.append([])
                    continue
                names = [text(param.row.Name) for param in self.tables.MethodDef[index - 1].ParamList]
                found = dict(zip(names, stack[len(stack) - len(names):]))
                del stack[len(stack) - len(names):]
                found["type"] = owner
                stack.append(found)
            elif name == "callvirt":
                owner, method, index = self.member(value)
                if method == "Add":
                    data = stack.pop()
                    stack.pop().append(data)
                elif method != "Start":
                    raise ValueError("the Win10PrivacyFix settings list calls something swisstool cannot follow: " + str(method))
            elif name == "ldftn":
                stack.append(None)
            else:
                raise ValueError("the Win10PrivacyFix settings list holds an instruction swisstool cannot follow: " + name)
        return objects, lists

    def settings(self):
        objects, lists = self.run(self.method("WPAntiSpy", "InitFeatures"))
        empty, lists = self.run(self.method("WPAntiSpy", ".ctor"), True)
        paranoid = {self.features[number] for number in lists.get("ParanoidFeatures") or []}
        found = []
        for item in objects:
            if item.get("type") != "ActionObject" or "feature" not in item:
                raise ValueError("the Win10PrivacyFix settings list holds something swisstool cannot read")
            item["feature"] = self.features[item["feature"]]
            found.append(item)
        return found, paranoid


def safe(text):
    if re.search(r'["&|<>^\r\n%]', text):
        raise ValueError("value cannot be written to a batch file: " + repr(text))
    return text


def place(path, folder):
    hive, _, rest = path.partition("\\")
    if hive.upper() not in HIVES:
        raise ValueError("the Win10PrivacyFix program writes to a hive swisstool does not know: " + path)
    parts = [part for part in (rest + "\\" + (folder or "")).split("\\") if part]
    return safe("\\".join([HIVES[hive.upper()]] + parts))


def tag(name):
    line = "# " + name
    if len(line) > 248 or re.search(r"[&|<>^%\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def title(names, feature):
    found = names.get(TITLE + feature)
    if found is None:
        close = [key for key in names if key.lower() == (TITLE + feature).lower()]
        found = names[close[0]] if len(close) == 1 else None
    if not found:
        raise ValueError("the Win10PrivacyFix setting %s has no English name" % feature)
    return found.strip()


def writes(item):
    found = []
    for value in item.get("regValues") or []:
        if value.get("IsIPBlackList"):
            continue
        folder = value.get("FolderToCreate")
        key = place(value["path"], folder)
        if value.get("onValueString") is not None:
            for view in (64, 32):
                found.append((key, value["valueName"], 'reg add "%s" /v "%s" /t REG_SZ /d "%s" /f /reg:%d' % (key, safe(value["valueName"]), safe(value["onValueString"]), view)))
        elif value.get("onValueInt") is not None and not (folder and value["onValueInt"] == -1):
            if not 0 <= value["onValueInt"] <= 0xFFFFFFFF:
                raise ValueError("the Win10PrivacyFix program writes a number swisstool cannot write as it is: %d" % value["onValueInt"])
            for view in (64, 32):
                found.append((key, value["valueName"], 'reg add "%s" /v "%s" /t REG_DWORD /d "%d" /f /reg:%d' % (key, safe(value["valueName"]), value["onValueInt"], view)))
        elif folder:
            found.append((key, None, 'reg add "%s" /f /reg:32' % key))
    return found


def guarded(tests, line):
    return BUILD + "".join("if %%%%B %s %d " % test for test in tests) + line if tests else line


def extract(data):
    found = program(data)
    if found is None:
        raise ValueError("this file holds no Win10PrivacyFix program swisstool knows")
    exe, loaded, names = found
    items, paranoid = Library(exe, loaded).settings()
    bat = ["chcp 65001 >nul"]
    for item in items:
        if item.get("category") == APP:
            continue
        feature = item["feature"]
        name = title(names, feature)
        tests = []
        if feature not in paranoid:
            tests += [("GEQ", item["minwindowsVersion"])] if item.get("minwindowsVersion") else []
            tests += [("LEQ", item["maxwindowsVersion"])] if item.get("maxwindowsVersion") else []
        if feature == REMOVE:
            first = item["regValues"][0]
            bat += [tag(name), guarded(tests, 'reg delete "%s" /f' % place(first["path"], first["FolderToCreate"]))]
            continue
        branches = [tests + extra for extra in LOCK[1]] if feature == LOCK[0] else [tests]
        for key, value, line in writes(item):
            wrong = WRONG.get((feature, key.lower(), (value or "").strip().lower()))
            for branch in branches:
                bat += [tag(name), guarded(branch, line)] + ([wrong] if wrong else [])
    return {"abelssoft_win10privacyfix.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
