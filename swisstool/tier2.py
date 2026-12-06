import os
import re
import sys
from collections import namedtuple

import merge
import swisstool

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
ORIGINALS = "Tier2-Originals"
MERGED = "T2-MERGED.bat"
CONFLICTS = "T2-Conflicts.bat"
ADDITIONALS = "T2-ADDITIONALS.bat"
STOP = ["# Every command below would overrule a value the Tier 2 script sets or is marked INSANITY, so this file stops here until each one is settled by hand", "exit /b 1"]
COMMENT = re.compile(r"(?i)^(?:#+|::|rem(?=\s|$))\s*")
REGISTRY = re.compile(r"(?i)^reg(?:\.exe)?\s+(?:add|delete|copy)\s")
WHOLE = re.compile(r'(?i)^reg(?:\.exe)?\s+(?:add|delete|copy)\s+"?HKEY_\S.*\s/f\b')
USER = re.compile(r"(?i)\bHKEY_USERS\\S-1-5-21-\d+-\d+-\d+-100\d(_Classes)?(?=[\\\"\s]|$)")
SWITCH = re.compile(r"(?i)^(bcdedit(?:\.exe)?\s+)-(?=\w)")
ENTRY = re.compile(r"(?i)^(bcdedit(?:\.exe)?\s+/(?:set|deletevalue)\s+)(?!\{)")
NATIVE = ("bcdedit", "fsutil", "reagentc", "auditpol")
COPY = re.compile(r'(?i)^reg(?:\.exe)?\s+copy\s+("[^"]+"|\S+)\s+("[^"]+"|\S+)')
ASSOC = re.compile(r"(?i)^assoc\s+(\.[^=\s]+)\s*=\s*(.*)$")
FTYPE = re.compile(r"(?i)^ftype\s+([^=\s]+)\s*=\s*(.*)$")
STOPPED = re.compile(r'(?i)^(?:sc(?:\.exe)?|net)\s+stop\s+"?([^"]+?)"?$')
CONFIGURED = re.compile(r'(?i)^sc(?:\.exe)?\s+config\s+"?\s*([^"\s]+)')
QUIET = re.compile(r"(?:\s+\d?>(?:&\d|\s*nul))+$")
ALL_VALUES = re.compile(r"(?i)\s/va\b")
VIEW_32 = re.compile(r"(?i)\s/reg:32\b")
VARIABLE = re.compile(r"^%%~?(\w)$")
LOOP = re.compile(r"(?i)%%~?(\w)\s+in\s+\(\s*'\s*reg(?:\.exe)?\s+query\s+\"([^\"]+)\"([^']*)'")
FILTER = re.compile(r'(?i)\s/f\s+"([^"]*)"')
DEEP = re.compile(r"(?i)\s/s\b")
HIVE = re.compile(r"^(?:hkey_local_machine|hkey_current_user|hkey_current_config|hkey_users\\[^\\]+)(?=\\|$)")
MIRROR = [
    (re.compile(r"^(\\software\\policies\\.+?)\\recommended(?=\\|$)"), r"\1"),
    (re.compile(r"^\\software\\policies(?=\\)"), r"\\software"),
    (re.compile(r"^\\software\\microsoft\\windows\\currentversion\\policies(?=\\)"), r"\\software\\microsoft\\windows"),
    (re.compile(r"^\\software\\microsoft\\windows\\currentversion(?=\\)"), r"\\software\\microsoft\\windows"),
]
Item = namedtuple("Item", "key value effect view kind")
Dynamic = namedtuple("Dynamic", "pattern value effect kind")
KEPT, DUPLICATE, CONFLICT, COMMENTED, LEFT_OUT = "kept", "duplicate", "conflict", "commented", "left out"
INSANE = [
    (re.compile(r'^reg delete "HKEY_(LOCAL_MACHINE|CURRENT_USER)\\SOFTWARE\\(WOW6432Node\\)?Microsoft\\Windows\\CurrentVersion\\(Run|RunOnce|RunOnceEx|RunServices|RunServicesOnce)" /f$', re.I), "deletes every program set to start with Windows, such as the POS software, payment device tools and remote support agents"),
    (re.compile(r'\\Control\\TimeZoneInformation"', re.I), "sets one time zone for every POS wherever it stands, so receipts and records can carry the wrong time"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(Schedule)" /v "Start" /t REG_DWORD /d "4"', re.I), "turns off Task Scheduler, which Windows Update, maintenance and many programs need in order to run"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(AudioEndpointBuilder|Audiosrv)" /v "Start" /t REG_DWORD /d "4"', re.I), "turns off Windows audio, so the POS makes no sound at all"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(netprofm|NlaSvc)" /v "Start" /t REG_DWORD /d "4"', re.I), "turns off network awareness, so Windows and apps can lose track of the network and act as if there were no internet"),
    (re.compile(r'^reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\NetworkList\\(Profiles|Signatures\\Managed|Signatures\\Unmanaged)" /f$', re.I), "deletes every saved network, so known networks fall back to Public and their firewall and sharing settings stop applying"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(WlanSvc)" /v "Start" /t REG_DWORD /d "4"', re.I), "turns off Wi-Fi, so a POS on a wireless network loses its connection"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(RasMan)" /v "Start" /t REG_DWORD /d "4"', re.I), "turns off the VPN service, so a POS that reaches head office over VPN loses that link"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(AssignedAccessManagerSvc)" /v "Start" /t REG_DWORD /d "4"', re.I), "turns off kiosk mode (Assigned Access), which POS devices often run in"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(TokenBroker)" /v "Start" /t REG_DWORD /d "4"', re.I), "breaks work and Microsoft account sign-in for apps such as Office, OneDrive and the Store"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(wsappx)" /v "Start" /t REG_DWORD /d "4"', re.I), "turns off the service that installs and updates Store apps, which can break built-in apps and new user profiles"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(ClipSVC)" /v "Start" /t REG_DWORD /d "4"', re.I), "turns off Store app licensing, so Store apps can stop opening"),
    (re.compile(r'\\CapabilityAccessManager\\ConsentStore\\usb" /v "Value" /t REG_SZ /d "Deny"', re.I), "stops apps from reaching USB devices, which can cut a POS app off from its scanner or printer"),
    (re.compile(r'/v "DisableRegistryTools" /t REG_DWORD /d "[12]"', re.I), "blocks the Registry Editor for the user, so support staff cannot fix the POS by hand"),
    (re.compile(r'^regsvr32(\.exe)?\s.*/u\s+zipfldr\.dll|^reg delete "(HKEY_CLASSES_ROOT|HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes)\\(CABFolder|CompressedFolder|SystemFileAssociations\\\.zip|SystemFileAssociations\\\.cab)\\CLSID" /f$', re.I), "removes the ZIP and CAB folder support built into Windows, so compressed files no longer open in File Explorer"),
    (re.compile(r'\\WMI\\Autologger\\EventLog-(Security|System|Application)" /v "(Start|Enabled)" /t REG_DWORD /d "0"', re.I), "turns off a Windows event log that PCI DSS requires a POS to keep"),
    (re.compile(r'^reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\(Control\\Session Manager\\AppCompatCache|Enum\\USBSTOR|Control\\usbflags)" /f$', re.I), "wipes a record of what ran on or was plugged into the POS, which an investigation after an incident relies on"),
    (re.compile(r'\\Winlogon" /v "AutoAdminLogon" /t \S+ /d "1"', re.I), "signs in to Windows automatically, so anyone at the POS is let in without a password"),
    (re.compile(r'\\CurrentVersion\\(Run|RunOnce)" /v "[^"]*" /t REG_(EXPAND_)?SZ /d "(cmd|reg|sc|net|powershell|schtasks)(\.exe)?\s', re.I), "hides a command in a Run or RunOnce value, which runs at sign-in out of sight of every check"),
    (re.compile(r'^reg delete "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(UsoSvc|wuauserv|WaaSMedicSvc|BITS)" /f$', re.I), "deletes a Windows Update service outright, so updates stop for good and cannot be turned back on"),
    (re.compile(r'/v "(PauseUpdatesExpiryTime|PauseFeatureUpdatesEndTime|PauseQualityUpdatesEndTime)" /t REG_SZ /d "(2[1-9]\d\d|[3-9]\d\d\d)-', re.I), "pauses Windows Update for centuries, so the POS never gets security fixes"),
    (re.compile(r'\\Image File Execution Options\\(upfc|WaaSMedicAgent)\.exe" /v "Debugger"', re.I), "stops a Windows Update repair program from ever starting, so Windows Update cannot mend itself"),
    (re.compile(r'^reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\Microsoft\.WaaSMedic(\.1)?" /f$', re.I), "deletes the registration of the Windows Update repair service, so Windows Update cannot mend itself"),
    (re.compile(r'\\Image File Execution Options\\MicrosoftEdgeUpdate\.exe" /v "Debugger"|\\EdgeUpdate" /v "Update(Default|\{[^}]+\})" /t REG_DWORD /d "0"', re.I), "stops Edge from ever updating, so the browser on the POS keeps every security hole it has"),
    (re.compile(r'\\Internet Settings" /v "EnableNegotiate" /t REG_DWORD /d "0"', re.I), "turns off Windows sign-in for websites and apps that use it, which in-house systems often rely on"),
    (re.compile(r'^w32tm(\.exe)?\s.*/syncfromflags:manual|\\W32time\\Parameters" /v "Type" /t REG_SZ /d "NTP"', re.I), "takes the clock off the domain and onto public time servers, so a POS in a domain can drift and fail to sign in"),
    (re.compile(r'\\Image File Execution Options\\SecurityHealth(Service|Host)\.exe" /v "Debugger"|^reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\WindowsRuntime\\Server\\wscsvc" /f$', re.I), "stops the Windows Security service from ever starting, so the POS can no longer report its own security state"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\Setup" /v "CmdLine" ', re.I), "sets a Windows Setup command meant for an installation image, so a POS that ever enters setup mode tries to start setup from a drive it does not have"),
    (re.compile(r'^reg (add|delete) "HKEY_LOCAL_MACHINE\\COMPONENTS\\', re.I), "writes into the Windows component store that updates are installed from, which can leave the POS unable to install updates"),
    (re.compile(r'\\PolicyManager\\default\\Update\\AllowUpdateService" /v "value" /t REG_DWORD /d "0"', re.I), "cuts the POS off from Windows Update, WSUS and the Store, so it never gets security fixes"),
    (re.compile(r'\\PolicyManager\\default\\Update\\AllowAutoUpdate" /v "value" /t REG_DWORD /d "5"', re.I), "turns off automatic Windows updates, so the POS stops getting security fixes"),
    (re.compile(r'\\PolicyManager\\default\\Update\\(Pause|PauseFeatureUpdates|PauseQualityUpdates)" /v "value" /t REG_DWORD /d "1"', re.I), "pauses Windows Update, so the POS goes without security fixes"),
    (re.compile(r'\\Policies\\Microsoft\\Windows\\WindowsUpdate" /v "(Pause|PauseDeferrals|PauseFeatureUpdates|PauseQualityUpdates)" /t REG_DWORD /d "1"', re.I), "pauses Windows Update, so the POS goes without security fixes"),
    (re.compile(r'\\Policies\\Microsoft\\Windows\\WindowsUpdate" /v "PauseFeatureUpdatesPeriodInDays" /t REG_DWORD /d "[1-9]', re.I), "pauses Windows Update, so the POS goes without security fixes"),
    (re.compile(r'\\WindowsUpdate\\UpdatePolicy\\(PolicyState" /v "(DeferFeatureUpdates|DeferQualityUpdates|FeatureUpdatesPaused|QualityUpdatesPaused)|Settings" /v "Paused(Feature|Quality)Status)" /t REG_DWORD /d "1"', re.I), "writes in Windows Update's own records that updates are deferred and paused, so they stay stopped and cannot be resumed from Settings"),
    (re.compile(r'\\EdgeUpdate" /v "(AutoUpdateCheckPeriodMinutes" /t REG_DWORD /d "0"|UpdatesSuppressed(DurationMin|StartHour|StartMin)")', re.I), "keeps Edge from checking for or installing updates at any hour, so the browser on the POS keeps every security hole it has"),
    (re.compile(r'\\CapabilityAccessManager\\ConsentStore\\(serialCommunication|humanInterfaceDevice)" /v "Value" /t REG_SZ /d "Deny"', re.I), "stops apps from reaching serial ports and HID devices, which can cut a POS app off from its payment terminal, scanner, printer or cash drawer"),
    (re.compile(r'\\Policies\\Microsoft\\Windows\\AppCompat" /v "DisableEngine" /t REG_DWORD /d "1"', re.I), "turns off the compatibility fixes Windows applies to older programs, which many POS programs and their drivers rely on"),
    (re.compile(r'^reg delete "(HKEY_CLASSES_ROOT|HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes)\\wscAPI\.', re.I), "deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all"),
    (re.compile(r'^reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\WindowsRuntime\\ActivatableClassId\\Windows\.(SecurityCenter\.|UI\.Shell\.SecurityAppManager")', re.I), "deletes what Windows Security uses to report the security state of the POS, so Windows and compliance scans can see no antivirus at all"),
    (re.compile(r'\\Policies\\Microsoft\\Windows NT\\Terminal Services" /v "Allow(Signed|Unsigned)Files" /t REG_DWORD /d "0"', re.I), "blocks every Remote Desktop (.rdp) file, so a POS that runs its till program as a RemoteApp cannot start it"),
    (re.compile(r'\\Policies\\Microsoft\\Windows\\CurrentVersion\\MDM" /v "DisableRegistration" /t REG_DWORD /d "1"', re.I), "blocks the POS from enrolling in Intune or any other device management, so it cannot be managed remotely"),
    (re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SYSTEM\\(CurrentControlSet|ControlSet00\d)\\Services\\(AppMgmt)" /v "Start" /t REG_DWORD /d "4"', re.I), "turns off Application Management, so programs deployed through Group Policy are no longer installed on the POS"),
    (re.compile(r'^reg add "HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\CloudStore("|\\)', re.I), "writes ready-made Start menu, Night light and Focus assist data into the POS user profile, which can break the Start menu"),
]

UNWANTED = [
    re.compile(r'^reg delete "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\NetworkList\\Nla\\Cache\\Intranet" /f$', re.I),
    re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\PolicyManager\\default\\Update\\DeferFeatureUpdatesPeriodInDays" /v "value" /t REG_DWORD /d "365" /f$', re.I),
    re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\EdgeUpdate" /v "Install\{0D50BFEC-CD6A-4F9A-964C-C7416E3ACB10\}" /t REG_DWORD /d "0" /f$', re.I),
    re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\W32time\\TimeProviders\\NtpClient" /v "(CrossSiteSyncFlags" /t REG_DWORD /d "2|EventLogFlags" /t REG_DWORD /d "0)" /f$', re.I),
    re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\W32time\\TimeProviders\\NtpClient" /v "(ResolvePeerBackoffMaxTimes" /t REG_DWORD /d "7|ResolvePeerBackoffMinutes" /t REG_DWORD /d "15)" /f$', re.I),
    re.compile(r'^reg add "HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\Microsoft\\W32time\\TimeProviders\\NtpClient" /v "SpecialPollInterval" /t REG_DWORD /d "1024" /f$', re.I),
    re.compile(r'^w32tm(\.exe)?\s+(/config\s+/update|/resync)$', re.I),
    re.compile(r'\\Image File Execution Options\\(ConfigSecurityPolicy|MpCopyAccelerator|MpDefenderCoreService|MpDlpCmd|MpDlpService)\.exe" /v "Debugger" /t REG_SZ /d "%(SYSTEMROOT|windir)%\\System32\\taskkill\.exe" /f$', re.I),
    re.compile(r'\\Image File Execution Options\\(MsMpEng|NisSrv|SecHealthUI|SgrmBroker|SgrmLpac)\.exe" /v "Debugger" /t REG_SZ /d "%(SYSTEMROOT|windir)%\\System32\\taskkill\.exe" /f$', re.I),
    re.compile(r'^reg delete "HKEY_(LOCAL_MACHINE\\SOFTWARE\\Classes|CLASSES_ROOT)\\(WOW6432Node\\)?(AppID|Interface|TypeLib)\\\{[0-9A-F-]+\}" /f$', re.I),
    re.compile(r'\\SCHANNEL\\Hashes\\SHA" /v "Enabled" /t REG_DWORD /d "0" /f$', re.I),
    re.compile(r'\\Internet Settings\\Zones\\3" /v "(1001|1004|1200|1201|1400|1402|1405|1407)" /t REG_DWORD /d "3" /f$', re.I),
    re.compile(r'\\Control\\Session Manager\\kernel" /v "MitigationOptions" /t REG_BINARY /d "00010100000000000000000000000000" /f$', re.I),
    re.compile(r'\\Services\\(defragsvc|camsvc|DevQueryBroker)" /v "Start" /t REG_DWORD /d "4" /f$', re.I),
]


def unify(key):
    return merge.target('reg add "%s" /f' % key.rstrip("\\"))[0]


def view(command, key):
    key = key.lower()
    if "\\wow6432node\\" in key + "\\":
        return "32"
    if VIEW_32.search(command) and swisstool.redirected(key):
        return "32"
    return "64"


def normal(line):
    line = swisstool.standard(line.strip())
    line = USER.sub(lambda found: "HKEY_CURRENT_USER" + ("\\Software\\Classes" if found.group(1) else ""), line)
    line = SWITCH.sub(r"\1/", line)
    return ENTRY.sub(r"\1{current} ", line)


def kind(spot, value, text):
    if spot[0] == "delete" and value is None:
        return "values" if ALL_VALUES.search(text) else "key"
    return "value"


def items(line):
    text = normal(line)
    found = COPY.match(text)
    if found:
        target = found.group(2).strip('"')
        return [Item(unify(target), None, ("copy",), view(text, target), "key")]
    found = ASSOC.match(text)
    if found:
        return [Item(unify("HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\" + found.group(1)), "", ("assoc", found.group(2).strip().lower()), "64", "value")]
    found = FTYPE.match(text)
    if found:
        return [Item(unify("HKEY_LOCAL_MACHINE\\SOFTWARE\\Classes\\" + found.group(1) + "\\shell\\open\\command"), "", ("ftype", found.group(2).strip()), "64", "value")]
    found = STOPPED.match(text)
    if found:
        return [Item(unify(swisstool.SERVICES + found.group(1).strip()), "start", ("stop",), "64", "value")]
    try:
        text = swisstool.service(text)
    except ValueError:
        found = CONFIGURED.match(text)
        return [Item(unify(swisstool.SERVICES + found.group(1)), "start", ("service", text.lower()), "64", "value")] if found else []
    if text is None:
        return []
    spot = swisstool.place(text)
    target = merge.target(text)
    effect = merge.effect(text)
    if spot is None or not target[0].startswith("hkey_"):
        if target[0] == "command":
            target = ("command", QUIET.sub("", target[1]))
        elif target[0] in NATIVE:
            effect = tuple(part.lower() for part in effect)
        return [Item(target[0], target[1], effect, "", "other")]
    return [Item(target[0], target[1], effect, view(text, spot[1]), kind(spot, target[1], text))]


def components(key, loops, depth=0):
    parts = key.split("\\")
    index = 0
    while index < len(parts) and "%%" not in parts[index]:
        index += 1
    found = [("lit", part) for part in unify("\\".join(parts[:index])).split("\\")] if index else []
    for part in parts[index:]:
        variable = VARIABLE.match(part)
        if variable and variable.group(1) in loops and depth < 4:
            base, options = loops[variable.group(1)]
            found += components(base, loops, depth + 1)
            wanted = FILTER.search(options)
            wanted = wanted.group(1).lower() if wanted and wanted.group(1) not in ("", "*") else None
            found.append(("many" if DEEP.search(options) else "one", wanted))
        elif "%%" in part:
            found.append(("one", None))
        elif part:
            found.append(("lit", part.lower()))
    return found


def ours(command):
    text = normal(command)
    found = swisstool.COMMAND.search(text)
    if found and "%%" in found.group(2):
        loops = {match.group(1): (match.group(2), match.group(3)) for match in LOOP.finditer(text)}
        spot = swisstool.place(text)
        return Dynamic(components(found.group(2), loops), spot[2], merge.effect(text), kind(spot, spot[2], text))
    found = items(text)
    return found[0] if found else None


def walk(pattern, parts):
    seen = {(0, 0)}
    frontier = [(0, 0)]
    while frontier:
        step, place = frontier.pop()
        if step == len(pattern) or place == len(parts):
            continue
        sort, text = pattern[step]
        part = parts[place]
        moves = []
        if sort == "lit":
            if part == text:
                moves.append((step + 1, place + 1))
        else:
            if text is None or text in part:
                moves.append((step + 1, place + 1))
            if sort == "many":
                moves.append((step, place + 1))
        for move in moves:
            if move not in seen:
                seen.add(move)
                frontier.append(move)
    return seen


def exact(pattern, parts):
    return (len(pattern), len(parts)) in walk(pattern, parts)


def covers(pattern, parts):
    return any(step == len(pattern) for step, place in walk(pattern, parts))


def within(pattern, parts):
    return any(place == len(parts) for step, place in walk(pattern, parts))


def mirror(key):
    found = HIVE.sub("", key, count=1)
    for pattern, replacement in MIRROR:
        found = pattern.sub(replacement, found, count=1)
    return found


def ancestors(key):
    parts = key.split("\\")
    return ["\\".join(parts[:count]) for count in range(1, len(parts) + 1)]


def writes(item):
    return (item.kind == "value" and item.effect[0] != "delete") or (item.kind == "key" and item.effect == ("copy",))


def compatible(theirs, mine):
    return theirs.effect == ("stop",) and mine.effect == ("add", "REG_DWORD", "4")


def agrees(final, mine):
    if final.kind == "key":
        return final.effect != ("copy",) and mine.effect[0] == "delete"
    if final.kind == "values":
        return mine.effect[0] == "delete"
    return final.effect == mine.effect or compatible(final, mine)


class Script:
    def __init__(self, found):
        self.values, self.keys, self.under, self.other, self.mirrors, self.registry = {}, {}, {}, {}, {}, []
        for position, item in enumerate(found):
            event = (position, item)
            if item.kind == "other":
                self.other.setdefault((item.key, item.value), []).append(event)
                continue
            self.registry.append(event)
            if item.kind == "value":
                self.values.setdefault((item.key, item.value), []).append(event)
                self.mirrors.setdefault((mirror(item.key), item.value), set()).add(item.key)
            else:
                self.keys.setdefault(item.key, []).append(event)
            for parent in ancestors(item.key):
                self.under.setdefault(parent, []).append(event)

    def last(self, key, value, side=None):
        events = list(self.values.get((key, value), []))
        for parent in ancestors(key):
            events += [event for event in self.keys.get(parent, []) if event[1].kind == "key"]
        if value is not None:
            events += [event for event in self.keys.get(key, []) if event[1].kind == "values"]
        events = [event for event in events if side is None or event[1].view == side]
        return max(events)[1] if events else None

    def finals(self, key, value):
        return [final for final in (self.last(key, value, side) for side in ("32", "64")) if final is not None]

    def opposed(self, mine):
        if not writes(mine):
            return False
        for key in self.mirrors.get((mirror(mine.key), mine.value), ()):
            if key != mine.key and any(writes(final) and not agrees(final, mine) for final in self.finals(key, mine.value)):
                return True
        return False

    def touches(self, mine):
        if isinstance(mine, Dynamic):
            return any(self.near(mine, item) for position, item in self.registry)
        if mine.kind == "other":
            return (mine.key, mine.value) in self.other
        if (mine.key, mine.value) in self.values or any(parent in self.keys for parent in ancestors(mine.key)):
            return True
        if mine.kind == "key":
            return mine.key in self.under
        if mine.kind == "values":
            return any(item.kind == "value" and item.key == mine.key and item.value is not None for position, item in self.under.get(mine.key, []))
        return False

    def near(self, mine, item):
        parts = item.key.split("\\")
        if mine.kind == "value":
            if item.kind == "value":
                return item.value == mine.value and exact(mine.pattern, parts)
            if item.kind == "key":
                return within(mine.pattern, parts)
            return mine.value is not None and exact(mine.pattern, parts)
        if mine.kind == "key":
            return covers(mine.pattern, parts)
        return item.kind == "value" and item.value is not None and exact(mine.pattern, parts)

    def judge(self, mine):
        if isinstance(mine, Dynamic):
            return self.judge_dynamic(mine)
        if mine.kind == "other":
            events = self.other.get((mine.key, mine.value))
            if not events:
                return None
            return DUPLICATE if max(events)[1].effect == mine.effect else CONFLICT
        if mine.kind == "key":
            return self.judge_key(mine)
        if mine.kind == "values":
            spots = {(item.key, item.value, item.view) for position, item in self.under.get(mine.key, []) if item.kind == "value" and item.key == mine.key and item.value is not None}
            if any(writes(self.last(*spot)) for spot in spots):
                return CONFLICT
            return DUPLICATE if self.gone(mine) else None
        finals = self.finals(mine.key, mine.value)
        if not all(agrees(final, mine) for final in finals):
            return CONFLICT
        same = self.last(mine.key, mine.value, mine.view)
        if same is not None and not compatible(same, mine):
            return DUPLICATE
        return CONFLICT if self.opposed(mine) else None

    def gone(self, mine):
        events = [event for parent in ancestors(mine.key) for event in self.keys.get(parent, []) if event[1].view == mine.view and (event[1].kind == "key" or event[1].key == mine.key)]
        return bool(events) and max(events)[1].effect == ("delete",) and (mine.kind == "values" or max(events)[1].kind == "key")

    def judge_key(self, mine):
        below = self.under.get(mine.key, [])
        if any(item.kind == "key" and item.effect == ("copy",) for position, item in below):
            return CONFLICT
        spots = {(item.key, item.value, item.view) for position, item in below if item.kind == "value"}
        if any(writes(self.last(*spot)) for spot in spots):
            return CONFLICT
        return DUPLICATE if self.gone(mine) else None

    def judge_dynamic(self, mine):
        for position, item in self.registry:
            if not self.near(mine, item):
                continue
            if mine.kind == "value" and item.kind == "value":
                if item.effect != mine.effect and not compatible(item, mine):
                    return CONFLICT
            elif mine.kind == "value" and item.kind == "key":
                if mine.effect[0] != "delete" or item.effect == ("copy",):
                    return CONFLICT
            elif mine.kind == "value":
                if mine.effect[0] != "delete":
                    return CONFLICT
            elif writes(item):
                return CONFLICT
        return None


def text_of(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16")
    return raw.decode("utf-8-sig", errors="replace")


def parse(raw):
    active, commented = [], []
    for line in text_of(raw).splitlines():
        line = line.strip()
        if not line:
            continue
        found = COMMENT.match(line)
        if found is None:
            active += items(line)
            continue
        body = line[found.end():].strip()
        if body and (WHOLE.match(body) or not REGISTRY.match(body)):
            commented += items(body)
    return Script(active), Script(commented)


def insanity(command):
    return [swisstool.INSANITY + reason for pattern, reason in INSANE if pattern.search(command)]


def unwanted(command):
    return any(pattern.search(command) for pattern in UNWANTED)


def classify(merged, original):
    active, commented = parse(original)
    found = []
    for labels, command, notes in swisstool.units(merged):
        mine = ours(command)
        verdict = None if mine is None else active.judge(mine)
        if verdict is None:
            verdict = COMMENTED if mine is not None and commented.touches(mine) else KEPT
        if verdict in (KEPT, CONFLICT) and unwanted(command):
            verdict = LEFT_OUT
        mad = insanity(command)
        if mad and verdict in (KEPT, CONFLICT):
            verdict, notes = CONFLICT, notes + [note for note in mad if note not in notes]
        found.append((labels, command, notes, verdict))
    return found


def written(units):
    lines = [swisstool.CODE_PAGE]
    for labels, command, notes in units:
        lines += labels + [command] + notes
    return swisstool.enforce(("\r\n".join(lines) + "\r\n").encode("utf-8"))


def joined(original):
    return original if original.endswith(b"\n") or not original else original + b"\r\n"


def build(merged, source=None):
    name, original = source if source is not None else load()
    found = classify(merged, original)
    mine = written([unit[:3] for unit in found if unit[3] == KEPT])
    against = [unit[:3] for unit in found if unit[3] == CONFLICT]
    lines = [swisstool.CODE_PAGE] + STOP
    if against:
        lines += [""] + written(against).decode("utf-8").split("\r\n")[1:-1]
    return {
        MERGED: joined(original) + mine,
        ADDITIONALS: mine,
        CONFLICTS: ("\r\n".join(lines) + "\r\n").encode("utf-8"),
    }


def load():
    place = os.path.join(ROOT, ORIGINALS)
    found = sorted(name for name in os.listdir(place) if name.lower().endswith(".bat")) if os.path.isdir(place) else []
    if len(found) != 1:
        raise ValueError("%s must hold one .bat file, not %d" % (ORIGINALS, len(found)))
    with open(os.path.join(place, found[0]), "rb") as source:
        return found[0], source.read()


def counts(merged):
    found = {}
    for unit in classify(merged, load()[1]):
        found[unit[3]] = found.get(unit[3], 0) + 1
    return found


def main():
    with open(os.path.join(HERE, merge.MERGED), "rb") as source:
        merged = source.read()
    try:
        files = build(merged)
    except ValueError as error:
        print(error, file=sys.stderr)
        return 1
    for name, content in files.items():
        with open(os.path.join(HERE, name), "wb") as target:
            target.write(content)
        print("Wrote " + os.path.join(HERE, name))
    print(", ".join("%d %s" % (count, verdict) for verdict, count in sorted(counts(merged).items())))
    return 0


if __name__ == "__main__":
    sys.exit(main())
