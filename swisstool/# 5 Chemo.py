import re
import struct

import dnfile

ID = 5
NAME = "Chemo"
SOURCE = "Chemo.exe"

KINDS = {1: "REG_SZ", 2: "REG_EXPAND_SZ", 3: "REG_BINARY", 4: "REG_DWORD", 7: "REG_MULTI_SZ", 11: "REG_QWORD"}
LOCALE = {0x79: "sShortTime", 0x1003: "sTimeFormat", 0x1F: "sShortDate", 0x20: "sLongDate"}
DATA = {"RegistryValue": 4, "DeletedRegistryValue": 2, "DeletedRegistryKey": 1, "ServiceStartup": 2, "MachineEnvironmentVariable": 2, "LocaleFormat": 3, "ScreenSaverParameter": 4}
SAVER = {17: "ScreenSaveActive", 15: "ScreenSaveTimeOut", 119: "ScreenSaverIsSecure"}
PS = "powershell -NoProfile -ExecutionPolicy Bypass -Command "
SPI = "Add-Type -Name W -Namespace C -MemberDefinition '[DllImport(\\\"user32.dll\\\")] public static extern bool SystemParametersInfo(int a, int b, string c, int d);'; "
CACHE = {}

ONE = {}
def op(code, name, arg):
    ONE[code] = (name, arg)
for c, n in [(0x00,"nop"),(0x01,"break"),(0x02,"ldarg.0"),(0x03,"ldarg.1"),(0x04,"ldarg.2"),(0x05,"ldarg.3"),(0x06,"ldloc.0"),(0x07,"ldloc.1"),(0x08,"ldloc.2"),(0x09,"ldloc.3"),(0x0A,"stloc.0"),(0x0B,"stloc.1"),(0x0C,"stloc.2"),(0x0D,"stloc.3"),(0x14,"ldnull"),(0x15,"ldc.i4.m1"),(0x16,"ldc.i4.0"),(0x17,"ldc.i4.1"),(0x18,"ldc.i4.2"),(0x19,"ldc.i4.3"),(0x1A,"ldc.i4.4"),(0x1B,"ldc.i4.5"),(0x1C,"ldc.i4.6"),(0x1D,"ldc.i4.7"),(0x1E,"ldc.i4.8"),(0x25,"dup"),(0x26,"pop"),(0x2A,"ret"),(0x46,"ldind.i1"),(0x51,"stind.ref"),(0x58,"add"),(0x59,"sub"),(0x5A,"mul"),(0x5F,"and"),(0x60,"or"),(0x66,"neg"),(0x67,"conv.i1"),(0x69,"conv.i4"),(0x6A,"conv.i8"),(0x6E,"conv.u8"),(0x7A,"throw"),(0x8E,"ldlen"),(0x9A,"ldelem.ref"),(0xA2,"stelem.ref"),(0xD1,"conv.u2"),(0xD2,"conv.u1"),(0xDC,"endfinally")]:
    op(c, n, 0)
for c in range(0x0E, 0x14): op(c, ["ldarg.s","ldarga.s","starg.s","ldloc.s","ldloca.s","stloc.s"][c-0x0E], 1)
op(0x1F, "ldc.i4.s", 1); op(0x20, "ldc.i4", 4); op(0x21, "ldc.i8", 8); op(0x22, "ldc.r4", 4); op(0x23, "ldc.r8", 8)
for c, n in [(0x27,"jmp"),(0x28,"call"),(0x29,"calli"),(0x6F,"callvirt"),(0x70,"cpobj"),(0x71,"ldobj"),(0x72,"ldstr"),(0x73,"newobj"),(0x74,"castclass"),(0x75,"isinst"),(0x79,"unbox"),(0x7B,"ldfld"),(0x7C,"ldflda"),(0x7D,"stfld"),(0x7E,"ldsfld"),(0x7F,"ldsflda"),(0x80,"stsfld"),(0x81,"stobj"),(0x8C,"box"),(0x8D,"newarr"),(0x8F,"ldelema"),(0xA3,"ldelem"),(0xA4,"stelem"),(0xA5,"unbox.any"),(0xC2,"refanyval"),(0xC6,"mkrefany"),(0xD0,"ldtoken")]:
    op(c, n, 4)
for c in range(0x2B, 0x38): op(c, "br.s", 1)
for c in range(0x38, 0x45): op(c, "br", 4)
op(0x45, "switch", -1); op(0xDD, "leave", 4); op(0xDE, "leave.s", 1)
for c in list(range(0x47, 0x51)) + list(range(0x52, 0x58)) + list(range(0x5B, 0x5F)) + list(range(0x61, 0x66)) + [0x68] + list(range(0x6B, 0x6E)) + list(range(0x76, 0x79)) + list(range(0x82, 0x8C)) + list(range(0x90, 0x9A)) + list(range(0x9B, 0xA2)) + list(range(0xB3, 0xBB)) + [0xC3] + list(range(0xD3, 0xD9)) + [0xD9, 0xDA, 0xDB, 0xDF, 0xE0]:
    ONE.setdefault(c, ("op%02x" % c, 0))
TWO = {0x06: ("ldftn", 4), 0x07: ("ldvirtftn", 4), 0x09: ("ldarg", 2), 0x0A: ("ldarga", 2), 0x0B: ("starg", 2), 0x0C: ("ldloc", 2), 0x0D: ("ldloca", 2), 0x0E: ("stloc", 2), 0x12: ("unaligned", 1), 0x15: ("initobj", 4), 0x16: ("constrained", 4), 0x1C: ("sizeof", 4), 0x1A: ("rethrow", 0), 0x13: ("volatile", 0), 0x14: ("tail", 0), 0x17: ("cpblk", 0), 0x18: ("initblk", 0), 0x01: ("ceq", 0), 0x02: ("cgt", 0), 0x03: ("cgt.un", 0), 0x04: ("clt", 0), 0x05: ("clt.un", 0), 0x1D: ("refanytype", 0), 0x0F: ("localloc", 0), 0x11: ("endfilter", 0), 0x00: ("arglist", 0)}



def text(value):
    return str(value.value if hasattr(value, "value") else value)


def walk(code):
    pos = 0
    while pos < len(code):
        first = code[pos]
        pos += 1
        if first == 0xFE:
            name, size = TWO.get(code[pos], ("fe%02x" % code[pos], 0))
            pos += 1
        else:
            name, size = ONE.get(first, ("op%02x" % first, 0))
        value = None
        if size == -1:
            count = struct.unpack_from("<I", code, pos)[0]
            pos += 4 + 4 * count
        elif size:
            value = int.from_bytes(code[pos:pos + size], "little", signed=name.startswith("ldc"))
            pos += size
        yield name, value


def program(data):
    if data in CACHE:
        return CACHE[data]
    found = None
    try:
        loaded = dnfile.dnPE(data=data)
        if loaded.net and any(text(row.TypeName) == "TreatmentCatalog" for row in loaded.net.mdtables.TypeDef):
            found = loaded
    except Exception:
        found = None
    CACHE[data] = found
    return found


def detect(data):
    return data[:2] == b"MZ" and program(data) is not None


def treatments(data, loaded):
    tables = loaded.net.mdtables
    heap = loaded.net.user_strings
    owners = {}
    for row in tables.TypeDef:
        for method in row.MethodList:
            owners[method.row_index] = text(row.TypeName)
    found = []
    for row in tables.TypeDef:
        if not text(row.TypeNamespace).startswith("Chemo.Treatment"):
            continue
        methods = {text(tables.MethodDef[method.row_index - 1].Name): tables.MethodDef[method.row_index - 1] for method in row.MethodList}
        if "Settings" not in methods or "get_Name" not in methods:
            continue
        entry = {"type": text(row.TypeName), "settings": [], "other": []}
        steps = [("name", methods["get_Name"])] + ([("statics", methods[".cctor"])] if ".cctor" in methods else []) + [("settings", methods["Settings"])]
        for label, method in steps:
            offset = loaded.get_offset_from_rva(method.Rva)
            head = data[offset]
            if head & 3 == 2:
                code = data[offset + 1:offset + 1 + (head >> 2)]
            else:
                flags, stack, size = struct.unpack_from("<HHI", data, offset)
                code = data[offset + (flags >> 12) * 4:offset + (flags >> 12) * 4 + size]
            args = []
            for name, value in walk(code):
                if name == "ldstr":
                    args.append(heap.get(value & 0xFFFFFF).value)
                elif name.startswith("ldc.i4"):
                    args.append(value if value is not None else (-1 if name.endswith("m1") else int(name.split(".")[-1])))
                elif name == "stsfld" and label == "statics":
                    entry.setdefault("lists", []).append([item for item in args if isinstance(item, str)])
                    args = []
                elif name == "newobj" and label in ("settings", "statics"):
                    owner = owners.get(value & 0xFFFFFF) if value >> 24 == 0x06 else None
                    if owner in DATA:
                        entry["settings"].append((owner, args[len(args) - DATA[owner]:]))
                    elif owner and label == "settings":
                        entry["settings"].append((owner, list(args)))
                    if label == "settings" or owner in DATA:
                        args = []
            if label == "name":
                entry["name"] = args[-1] if args else None
        found.append(entry)
    return found


def quote(value):
    return str(value).replace('"', '\\"').replace("%", "%%")


def safe(value):
    value = str(value)
    if re.search(r"[&|<>^\r\n]", value):
        raise ValueError("value cannot be written to a batch file: " + repr(value))
    return value


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248:
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def strings_of(args):
    return [item for item in args if isinstance(item, str)]


def packages(names, blocking, retire=True):
    lines = ['taskkill /f /im "%s.exe"' % safe(process) for process in blocking]
    for name in names:
        lines.append(PS + '"foreach ($x in @(Get-AppxPackage -AllUsers -Name \'%s\')) { if ($x.SignatureKind -eq \'System\') { ' % safe(name)
                     + "foreach ($u in $x.PackageUserInformation) { New-Item -Force -Path ('HKLM:\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Appx\\AppxAllUserStore\\EndOfLife\\' + $u.UserSecurityId.Sid + '\\' + $x.PackageFullName) | Out-Null }; "
                     + "New-Item -Force -Path ('HKLM:\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Appx\\AppxAllUserStore\\Deprovisioned\\' + $x.PackageFamilyName) | Out-Null }; "
                     + 'Remove-AppxPackage -Package $x.PackageFullName -AllUsers }"')
    return lines


def lines_for(owner, args, entry, store):
    if owner == "RegistryValue":
        key, name, value, kind = args
        data = quote(value)
        if KINDS[kind] == "REG_BINARY":
            data = data.replace(" ", "").replace("0x", "")
        return ['reg add "%s" /v "%s" /t %s /d "%s" /f' % (safe(key), safe(name), KINDS[kind], data)]
    if owner == "DeletedRegistryValue":
        return ['reg delete "%s" /v "%s" /f' % (safe(args[0]), safe(args[1]))]
    if owner == "DeletedRegistryKey":
        return ['reg delete "%s" /f' % safe(args[0])]
    if owner == "ServiceStartup":
        return ['reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\%s" /v "Start" /t REG_DWORD /d "%d" /f' % (safe(args[0]), args[1])]
    if owner == "MachineEnvironmentVariable":
        return ['setx %s "%s" /M' % (safe(args[0]), quote(args[1]))]
    if owner == "LocaleFormat":
        return ['reg add "HKEY_CURRENT_USER\\Control Panel\\International" /v "%s" /t REG_SZ /d "%s" /f' % (LOCALE[args[1]], quote(args[2]))]
    if owner == "ScreenSaverParameter":
        return ['reg add "HKEY_CURRENT_USER\\Control Panel\\Desktop" /v "%s" /t REG_SZ /d "%s" /f' % (SAVER[args[2]], args[3])]
    if owner == "AppPackagesRemoved":
        found = strings_of(args)
        names = store if entry["type"] == "RemoveStoreApps" else [name for group in entry.get("lists", []) for name in group]
        return packages(names, found[1:])
    if owner == "StoreAppsDeprovisioned":
        return [PS + "\"Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq '%s' } | Remove-AppxProvisionedPackage -Online\"" % safe(name) for name in store]
    if owner == "AllIconsPromoted":
        return ["""for /f "delims=" %%K in ('reg query "HKEY_CURRENT_USER\\Control Panel\\NotifyIconSettings" 2^>nul ^| findstr /b /i "HKEY_"') do reg add "%%K" /v "IsPromoted" /t REG_DWORD /d "1" /f"""]
    if owner == "OnlyFileExplorerPinned":
        return [PS + "\"foreach ($i in (New-Object -ComObject Shell.Application).NameSpace('shell:AppsFolder').Items()) { if ($i.Path -ne 'Microsoft.Windows.Explorer') { "
                + "foreach ($v in $i.Verbs()) { if ($v.Name.Replace('&','') -eq 'Unpin from taskbar') { $v.DoIt() } } } }\""]
    if owner == "StoreDatabaseLocked":
        folder = "%LOCALAPPDATA%\\Packages\\Microsoft.WindowsStore_8wekyb3d8bbwe\\LocalState"
        return ['if exist "%s" if not exist "%s\\store.db" type nul >"%s\\store.db"' % (folder, folder, folder), 'if exist "%s\\store.db" icacls "%s\\store.db" /deny *S-1-1-0:F' % (folder, folder)]
    if owner == "NothingPinned":
        key = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\Windows\\Explorer"
        return ['>"%ProgramData%\\Chemo-StartPins.json" echo {"applyOnce":true,"pinnedList":[{}]}',
                'reg add "%s" /v "ConfigureStartPins" /t REG_DWORD /d "1" /f' % key,
                'reg add "%s" /v "ConfigureStartPinsJSON" /t REG_EXPAND_SZ /d "{\\"applyOnce\\":true,\\"pinnedList\\":[{}]}" /f' % key,
                "timeout /t 30 /nobreak >nul",
                'reg delete "%s" /v "ConfigureStartPins" /f' % key,
                'reg delete "%s" /v "ConfigureStartPinsJSON" /f' % key,
                'del "%ProgramData%\\Chemo-StartPins.json"']
    if owner == "NoSoundsScheme":
        return ['reg add "HKEY_CURRENT_USER\\AppEvents\\Schemes" /ve /t REG_SZ /d ".None" /f',
                PS + "\"Get-ChildItem 'HKCU:\\AppEvents\\Schemes\\Apps' | Get-ChildItem | ForEach-Object { $v = ''; $n = Join-Path $_.PSPath '.None'; "
                + "if (Test-Path $n) { $v = [string](Get-Item $n).GetValue('') }; $c = Join-Path $_.PSPath '.Current'; "
                + "if (-not (Test-Path $c)) { New-Item -Path $c -Force | Out-Null }; Set-Item -Path $c -Value $v }\""]
    if owner == "HibernationOff":
        return ["powercfg.exe /hibernate off"]
    if owner == "HighPerformanceActive":
        return ["powercfg.exe /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c"]
    if owner == "ConnectedNetworksPrivate":
        return [PS + "\"Get-NetConnectionProfile | Where-Object { $_.NetworkCategory -eq 'Public' } | Set-NetConnectionProfile -NetworkCategory Private\""]
    if owner == "BlankScreenSaver":
        return ['reg add "HKEY_CURRENT_USER\\Control Panel\\Desktop" /v "SCRNSAVE.EXE" /t REG_SZ /d "%SystemRoot%\\system32\\scrnsave.scr" /f']
    if owner == "PointerPrecisionOff":
        return ['reg add "HKEY_CURRENT_USER\\Control Panel\\Mouse" /v "%s" /t REG_SZ /d "0" /f' % name for name in ("MouseSpeed", "MouseThreshold1", "MouseThreshold2")]
    if owner == "ShortcutOff":
        return [PS + "\"$k = 'HKCU:\\Control Panel\\Accessibility\\StickyKeys'; $f = [int](Get-ItemProperty -Path $k).Flags; Set-ItemProperty -Path $k -Name Flags -Value ([string]($f -band -5))\""]
    if owner == "GenericFolderViews":
        bags = "HKEY_CURRENT_USER\\Software\\Classes\\Local Settings\\Software\\Microsoft\\Windows\\Shell"
        return ['reg delete "%s\\Bags" /f' % bags, 'reg delete "%s\\BagMRU" /f' % bags, 'reg add "%s\\Bags\\AllFolders\\Shell" /v "FolderType" /t REG_SZ /d "NotSpecified" /f' % bags]
    if owner == "AppAnimationsOff":
        return [PS + '"' + SPI + "[C.W]::SystemParametersInfo(4163, 0, $null, 3) | Out-Null\""]
    if owner == "WindowAnimationsOff":
        return ['reg add "HKEY_CURRENT_USER\\Control Panel\\Desktop\\WindowMetrics" /v "MinAnimate" /t REG_SZ /d "0" /f']
    if owner == "SpotlightOff":
        return ['reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\DesktopSpotlight\\Settings" /v "EnabledState" /t REG_DWORD /d "0" /f',
                'reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Explorer\\Wallpapers" /v "BackgroundType" /t REG_DWORD /d "0" /f',
                PS + '"' + SPI + "[C.W]::SystemParametersInfo(20, 0, (Join-Path $env:SystemRoot 'Web\\Wallpaper\\Windows\\img0.jpg'), 3) | Out-Null\""]
    if owner in ("NotRunning", "Uninstalled"):
        lines = ['taskkill /f /im "OneDrive.exe"', 'taskkill /f /im "FileCoAuth.exe"']
        if owner == "Uninstalled":
            lines.append('if exist "%SystemRoot%\\System32\\OneDriveSetup.exe" "%SystemRoot%\\System32\\OneDriveSetup.exe" /uninstall')
        return lines
    if owner == "UnpinnedFromExplorer":
        return ['reg add "HKEY_CLASSES_ROOT\\CLSID\\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f']
    if owner == "LeftoversDeleted":
        return ['rd /s /q "%LOCALAPPDATA%\\Microsoft\\OneDrive"', 'rd /s /q "%ProgramData%\\Microsoft OneDrive"', 'del /f /q "%APPDATA%\\Microsoft\\Windows\\Start Menu\\Programs\\OneDrive.lnk"',
                PS + "\"$d = $env:OneDrive; if (-not $d) { $d = Join-Path $env:USERPROFILE 'OneDrive' }; "
                + "if ((Test-Path $d) -and -not (Get-ChildItem -Force $d | Where-Object { $_.Name -ne 'desktop.ini' })) { "
                + "Remove-Item -Recurse -Force $d; [Environment]::SetEnvironmentVariable('OneDrive', $null, 'User') }\""]
    raise ValueError("unknown Chemo setting " + owner)


def store_apps(data, loaded):
    tables = loaded.net.mdtables
    heap = loaded.net.user_strings
    for number, row in enumerate(tables.TypeDef, 1):
        if text(row.TypeName) != "StoreApps":
            continue
        for method in row.MethodList:
            item = tables.MethodDef[method.row_index - 1]
            if text(item.Name) != ".cctor":
                continue
            offset = loaded.get_offset_from_rva(item.Rva)
            head = data[offset]
            code = data[offset + 1:offset + 1 + (head >> 2)] if head & 3 == 2 else data[offset + (struct.unpack_from("<H", data, offset)[0] >> 12) * 4:][:struct.unpack_from("<I", data, offset + 4)[0]]
            return [heap.get(value & 0xFFFFFF).value for name, value in walk(code) if name == "ldstr"]
    raise ValueError("the Chemo program has no store app list swisstool knows")


def extract(data):
    loaded = program(data)
    if loaded is None:
        raise ValueError("this file holds no Chemo treatments")
    store = store_apps(data, loaded)
    found = [entry for entry in treatments(data, loaded) if entry.get("name")]
    bat = ["chcp 65001 >nul"]
    for entry in sorted(found, key=lambda item: item["name"].lower()):
        for owner, args in entry["settings"]:
            for line in lines_for(owner, args, entry, store):
                bat.append(tag(entry["name"]))
                bat.append(line)
    return {"chemo.bat": ("\r\n".join(bat) + "\r\n").encode("utf-8")}
