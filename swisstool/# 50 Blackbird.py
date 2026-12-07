import re

ID = 50
NAME = "Blackbird"
SOURCE = "Blackbird.txt"

MARKS = ('set "bird=blackbirds" &set "blackbird_ver=', ":BlueDog_Registry", ":subswitch_MainFlow", ":Recovery_DEFAULTS_Services")
GUESS = "# NOT TAKEN AS-IS FROM THE PROGRAM, LEFT FOR THE OWNER TO DECIDE: "
NOTE = "# EVEN THOUGH THERE IS AN INCORRECTION , LEFT AS-IS. INCORRECTION: "
CHECK = GUESS + "the program makes this change only when a check it runs on the computer comes out a certain way"
FILLED = GUESS + "the program fills in the %s environment variable as it runs, so it was written here for Windows to fill in"
DELAYED = GUESS + "the program sets %s to start automatically after a delay with sc config, so the Start and DelayedAutostart values were worked out from it"
GATE = GUESS + "the program makes this change only on %s"
UNNAMED = NOTE + "the program leaves out /v before %s, so reg.exe refuses this line and writes nothing"
DEFAULT = NOTE + "reg.exe writes a value named (Default) here instead of the default value of the key, which needs /ve"
SERVICES = "HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Services\\"
HIVES = {"hklm": "HKEY_LOCAL_MACHINE", "hkcu": "HKEY_CURRENT_USER", "hkcr": "HKEY_CLASSES_ROOT", "hku": "HKEY_USERS", "hkcc": "HKEY_CURRENT_CONFIG"}
STARTS = {"boot": 0, "system": 1, "auto": 2, "demand": 3, "disabled": 4}
RUNTIME = "\x00"
MARKED = "\x01"
MISSING = None

BUILDS = ((None, 9199), (9200, 10239), (10240, 14392), (14393, 15062), (15063, 16298), (16299, 17133), (17134, 17762),
          (17763, 18361), (18362, 18362), (18363, 19040), (19041, 19045), (19046, None))
WORLDS = frozenset((system, width) for system in range(len(BUILDS)) for width in (32, 64))
SYSTEMS = {"_flag-w8": lambda system: system == 1, "_flag-w10": lambda system: system >= 2, "_flag-w10red": lambda system: 3 <= system <= 10}
SYSTEMS.update({"_flag-w10red%d" % level: (lambda low: lambda system: low <= system <= 10)(level + 2) for level in range(2, 9)})
SWITCHES = {"aslr", "smb1", "c", "l", "i", "e", "g", "b", "o", "n", "t", "a", "u", "j", "w", "x", "h", "p", "d", "m", "kc", "ke", "ks", "kf", "kl", "showhost"}
TRUE = {"_flag-v"}
FALSE = {"_debug_mode", "_dump_mode", "_flag-s", "_flag-tasks", "_flag-services", "_flag-reg", "_flag-hostblock", "_flag-updates",
         "_flag-nospeed", "_flag-nohost", "_flag-noupdate", "_birdruntimemultiflags", "_birdruntimenodeepswitch", "_flag-extbackup",
         "_flag-exthost", "_flag-extupdate", "_feed", "autologgers_iai", "_recoverydefaults_serviceiai",
         "_bird_extps", "_birdlangstring"}
BOTH = {"oshome"}
UNSET = {"_bluedog_srvkill"}
ENVIRONMENT = {"localappdata", "appdata", "systemroot", "systemdrive", "windir", "programfiles", "programdata", "allusersprofile",
               "userprofile", "username", "computername", "temp", "tmp"}
RUNTIME_CALLS = {"getdsn", "getfruit", "gettreebranch", "getlaststring", "getservicename", "getmlset"}
QUIET_CALLS = {"gui", "drawprogressbar", "initprogressbar", "drawbird", "getclean", "getisodate", "getisotime"}
MAIN = (("BlueDog_Services", "YellowDog"), ("YellowDog_GWX", "RedPanda"), ("Optimize", "Cleanup"),
        ("Recovery_DEFAULTS_Registry", "Recovery_DEFAULTS_Tasks"), ("Recovery_DEFAULTS_Services", "Recovery_BACKUP"))
SKIPPED_SWITCHES = {"mainflow", "showhost"}
STEPS = {"building local services index"}
TEST = re.compile(r'(?i)if\s+(/i\s+)?(not\s+)?(?:(defined)\s+(\S+)|(exist)\s+("[^"]*"|\S+)|("[^"]*"|\[[^\]]*\]|[^\s=]+)\s*==\s*("[^"]*"|\[[^\]]*\]|[^\s(]+)'
                  r'|(\S+)\s+(equ|neq|lss|leq|gtr|geq)\s+(\S+))\s*')
HEADER = re.compile(r'(?i)call :GUI \S+ " \[" *& *call :GUI \S+ " ([^"!%]+?) "')
PROGRESS = re.compile(r'(?i)^<nul set /p ="\.!BS!\s*-+\s+(.*)"$')
SPOKEN = re.compile(r"(?i)^echo\s+-+\s+(.*)$")
REDIRECT = re.compile(r"\s*\d?>\s*(?:nul\b|&\d)")
COMPARE = {"equ": lambda a, b: a == b, "neq": lambda a, b: a != b, "lss": lambda a, b: a < b, "leq": lambda a, b: a <= b,
           "gtr": lambda a, b: a > b, "geq": lambda a, b: a >= b}


def detect(data):
    text = data.decode("latin-1")
    return all(mark in text for mark in MARKS)


def tag(name):
    line = "# " + re.sub(r"([&|<>^])", r"^\1", name).replace("%", "%%")
    if len(line) > 248 or re.search(r"[\r\n]", line):
        raise ValueError("setting name cannot be written as a comment: " + line)
    return line


def clean(text):
    return re.sub(r"[\s.]+$", "", text).strip()


def scan(text):
    inside, level, index = False, 0, 0
    while index < len(text):
        char = text[index]
        if char == '"':
            inside = not inside
        elif not inside and char == "^":
            index += 1
        elif not inside and char == "(":
            level += 1
        elif not inside and char == ")":
            level -= 1
        yield index, char, inside, level
        index += 1


def depth(text):
    level = 0
    for index, char, inside, level in scan(text):
        pass
    return level


def matching(text):
    for index, char, inside, level in scan(text):
        if char == ")" and not inside and level == 0:
            return index
    raise ValueError("an opening bracket is never closed: " + text[:120])


def split(text, mark):
    parts, start, index, inside, level = [], 0, 0, False, 0
    while index < len(text):
        char = text[index]
        if char == '"':
            inside = not inside
        elif not inside and char == "^":
            index += 1
        elif not inside and char == "(":
            level += 1
        elif not inside and char == ")":
            level -= 1
        elif not inside and not level:
            pair = text[index:index + 2]
            if mark == "&" and char == "&" and pair != "&&" and text[index - 1:index] not in ("&", ">"):
                parts.append(text[start:index])
                start = index + 1
            elif mark == "guard" and pair in ("&&", "||"):
                return [text[:index], pair, text[index + 2:]]
        index += 1
    return parts + [text[start:]] if mark == "&" else [text]


def flip(result):
    if result is True or result is False:
        return not result
    if isinstance(result, frozenset):
        return WORLDS - result
    if isinstance(result, tuple):
        return (result[0], result[1], not result[2])
    return result


def phrase(worlds):
    systems = sorted({system for system, width in worlds})
    widths = sorted({width for system, width in worlds})
    if set(worlds) != {(system, width) for system in systems for width in widths}:
        raise ValueError("a change is made on a mix of Windows builds and widths swisstool cannot describe")
    parts = []
    if len(systems) < len(BUILDS):
        runs = []
        for system in systems:
            if runs and runs[-1][1] == system - 1:
                runs[-1][1] = system
            else:
                runs.append([system, system])
        if len(runs) > 1:
            raise ValueError("a change is made on Windows builds that are not one range")
        first, last = BUILDS[runs[0][0]][0], BUILDS[runs[0][1]][1]
        if first is None:
            parts.append("Windows build earlier than %d" % (last + 1))
        elif last is None:
            parts.append("Windows build %d or later" % first)
        else:
            parts.append("Windows build %d or later and %d or earlier" % (first, last))
    if len(widths) == 1:
        parts.append("%d-bit Windows" % widths[0])
    return ", ".join(parts)


def tokens(command):
    return re.findall(r'"[^"]*"|\S+', command)


def bare(token):
    return token[1:-1] if len(token) > 1 and token.startswith('"') and token.endswith('"') else token


def spot(command):
    found = re.match(r'(?i)reg(?:\.exe)?\s+(add|delete)\s+("[^"]*"|\S+)(.*)$', command)
    if not found:
        return None
    key = bare(found.group(2))
    hive = key.split("\\")[0]
    key = HIVES.get(hive.lower(), hive) + key[len(hive):]
    words = tokens(found.group(3))
    value, kind, data = None, None, None
    for index, word in enumerate(words):
        if word.lower() == "/v" and index + 1 < len(words):
            value = bare(words[index + 1]).strip().lower()
        elif word.lower() == "/ve":
            value = ""
        elif word.lower() == "/t" and index + 1 < len(words):
            kind = words[index + 1].upper()
        elif word.lower() == "/d" and index + 1 < len(words):
            data = bare(words[index + 1])
    if value is None and words and not words[0].startswith("/"):
        value = bare(words[0]).strip().lower()
    return (key.lower().rstrip("\\"), value), (found.group(1).lower(), kind, data)


class Block:
    def __init__(self, number, header):
        self.number, self.header, self.body, self.alt, self.kind = number, header, [], None, None


def parse(rows):
    root = Block(0, None)
    stack, last = [(root.body, root)], None
    for number, raw in rows:
        text = raw.strip()
        if not text or re.match(r"(?i)(rem|::)(\s|$)", text):
            continue
        while text.startswith(")"):
            if len(stack) == 1:
                raise ValueError("line %d closes a block that was never opened" % number)
            last = stack.pop()[1]
            text = text[1:].strip()
        if not text:
            continue
        found = re.fullmatch(r"(else|\|\|)\s*\(", text)
        if found:
            if last is None or last.alt is not None:
                raise ValueError("line %d opens a branch swisstool cannot place" % number)
            last.alt, last.kind = [], found.group(1)
            stack.append((last.alt, last))
            continue
        level = depth(text)
        if level == 0:
            stack[-1][0].append((number, text))
        elif level == 1 and text.endswith("("):
            block = Block(number, text[:-1].strip())
            stack[-1][0].append(block)
            stack.append((block.body, block))
        else:
            raise ValueError("line %d has brackets swisstool cannot follow: %s" % (number, text[:120]))
    if len(stack) != 1:
        raise ValueError("a block opened on line %d is never closed" % stack[-1][1].number)
    return root.body


class Outcome:
    def __init__(self, run, worlds, check, switch, state):
        self.run, self.worlds, self.check, self.switch, self.state = run, worlds, check, switch, state


class Reader:
    def __init__(self, text):
        self.rows = [row.rstrip("\r") for row in text.split("\n")]
        self.labels = {}
        for index, row in enumerate(self.rows):
            found = re.match(r"^:(\w+)", row)
            if found:
                self.labels.setdefault(found.group(1).lower(), index)
        self.env = {"bs": "", "linebreak": RUNTIME, "usersid": RUNTIME}
        self.seen = set(self.env) | UNSET
        self.units, self.names, self.skips, self.recorded = [], [], [], {}
        self.own, self.state, self.sandbox = None, None, False
        self.pools = self.services()

    def services(self):
        rows = self.rows[self.labels["getserviceinfo"] + 1:self.labels["getserviceinfoend"]]
        found, pending = [], None
        for row in rows:
            pool = re.match(r'if not defined (\w+) set "\1=([^"]*)"$', row.strip())
            if pool:
                pending = pool.group(2).split()
                continue
            state = re.search(r'set "__GSI_DEFAULTSTATE=([\w-]+)"', row)
            if state:
                if pending is None:
                    raise ValueError("a default service state has no list of services above it")
                found.append(([name.lower() for name in pending], state.group(1)))
                pending = None
        if len(found) != 5:
            raise ValueError("the program's list of default service states has changed")
        return found

    def read(self):
        start = next(index for index, row in enumerate(self.rows) if row.startswith('set "__BSM_SQ01='))
        end = next(index for index, row in enumerate(self.rows) if 'set "_Bird_DynamicServicePool=' in row)
        self.walk([(number + 1, self.rows[number]) for number in range(start, end + 1)], None)
        order = sorted(self.labels.items(), key=lambda item: item[1])
        for position, (label, index) in enumerate(order):
            letter = label[len("subswitch_"):]
            if label.startswith("subswitch_") and letter not in SKIPPED_SWITCHES:
                if letter not in SWITCHES:
                    raise ValueError("the program has a switch swisstool does not know: " + letter)
                self.walk([(number + 1, self.rows[number]) for number in range(index + 1, order[position + 1][1])], letter)
        for first, last in MAIN:
            first, last = self.labels[first.lower()], self.labels[last.lower()]
            self.walk([(number + 1, self.rows[number]) for number in range(first + 1, last)], None)
        return self.write()

    def walk(self, rows, own):
        self.names, self.skips, self.own, self.state = [], [], own, None
        self.run(parse(rows), (WORLDS, False), {})
        self.skips, self.own = [], None

    def run(self, nodes, cond, loop):
        for node in nodes:
            if isinstance(node, Block):
                found = self.effective(cond)
                if found:
                    self.header(node, node.header, found, loop)
            elif node[1].startswith(":"):
                label = node[1][1:].split()[0].lower()
                self.skips = [skip for skip in self.skips if skip[0] != label]
            else:
                found = self.effective(cond)
                if found:
                    self.statement(node[0], node[1], found, loop)

    def effective(self, cond):
        worlds, check = cond
        for label, skipped, checked in self.skips:
            if checked:
                check = True
            else:
                worlds = worlds - skipped
        return (worlds, check) if worlds else None

    def header(self, node, header, cond, loop):
        if re.match(r"(?i)for\s+/", header):
            return
        found = re.fullmatch(r"(?i)for\s+%%(\w)\s+in\s+\((.*)\)\s+do", header)
        if found:
            if node.alt is not None:
                raise ValueError("line %d has a loop with a second branch" % node.number)
            for item in self.expand(found.group(2), loop).split():
                inner = dict(loop)
                inner[found.group(1)] = item.lstrip(MARKED)
                self.run(node.body, (cond[0], cond[1] or item.startswith(MARKED)), inner)
            return
        if re.match(r"(?i)if\s", header):
            tests, rest = self.tests(header)
            outcome = self.combine(tests, cond, loop)
            if rest:
                if node.alt is not None:
                    raise ValueError("line %d has a second branch swisstool cannot place" % node.number)
                self.apply(outcome, lambda inner: self.header(node, rest, inner, loop))
                return
            self.apply(outcome, lambda inner: self.run(node.body, inner, loop))
            if node.alt is not None:
                if node.kind != "else" or len(tests) != 1:
                    raise ValueError("line %d has a second branch swisstool cannot place" % node.number)
                self.apply(self.combine(tests, cond, loop, True), lambda inner: self.run(node.alt, inner, loop))
            return
        found = re.fullmatch(r"(.*?)\s*(&&|\|\|)", header)
        if found:
            if node.alt is not None:
                raise ValueError("line %d has a second branch after a check" % node.number)
            inner = self.guard(found.group(1), found.group(2), cond, loop)
            if inner:
                self.run(node.body, inner, loop)
            return
        raise ValueError("line %d opens a block swisstool cannot read: %s" % (node.number, header[:120]))

    def tests(self, text):
        found = []
        while True:
            test = TEST.match(text)
            if not test:
                return found, text.strip()
            found.append(test)
            text = text[test.end():]

    def combine(self, tests, cond, loop, negate=False):
        worlds, check = cond
        run, switch, state = True, None, None
        for test in tests:
            result = self.test(test, loop)
            result = flip(result) if negate else result
            if result is True or result == "both":
                continue
            if result is False:
                run = False
            elif isinstance(result, frozenset):
                worlds = worlds & result
            elif result == "check":
                check = True
            elif result[0] == "switch":
                if result[2]:
                    switch = result[1]
            elif result[0] == "state":
                state = (result[1], result[2])
        return Outcome(run, worlds, check, switch, state)

    def test(self, test, loop):
        if test.group(3):
            result = self.defined(test.group(4).lower())
        elif test.group(5):
            result = "check"
        elif test.group(7) is not None:
            left, right = (re.sub(r'^"(.*)"$|^\[(.*)\]$', lambda part: part.group(1) or part.group(2) or "", self.expand(side, loop)).replace(MARKED, "")
                           for side in (test.group(7), test.group(8)))
            if RUNTIME in left + right:
                result = "check"
            else:
                result = left.lower() == right.lower() if test.group(1) else left == right
        else:
            left, right = (self.expand(side, loop) for side in (test.group(9), test.group(11)))
            if RUNTIME in left + right:
                result = "check"
            elif re.fullmatch(r"-?\d+", left) and re.fullmatch(r"-?\d+", right):
                result = COMPARE[test.group(10).lower()](int(left), int(right))
            else:
                raise ValueError("a comparison swisstool cannot work out: " + test.group(0))
        return flip(result) if test.group(2) else result

    def defined(self, name):
        if name in SYSTEMS:
            return frozenset(world for world in WORLDS if SYSTEMS[name](world[0]))
        if name == "os64bit":
            return frozenset(world for world in WORLDS if world[1] == 64)
        if name in TRUE:
            return True
        if name in FALSE:
            return False
        if name in BOTH:
            return "both"
        if name == "_birdnvge_installed":
            return "check"
        found = re.fullmatch(r"_flag-(\w+)", name)
        if found and found.group(1) in SWITCHES:
            if self.own is None:
                return ("switch", found.group(1), True)
            if self.own == found.group(1):
                return True
            raise ValueError("a switch reads another switch: " + name)
        found = re.fullmatch(r"_switch_(\w+)_off", name)
        if found and found.group(1) in SWITCHES:
            return ("state", found.group(1), True)
        if name == "_boot_autoupdatesoff":
            return ("state", "u", True)
        if name in self.env:
            return "check" if self.env[name] == RUNTIME else bool(self.env[name])
        if name in self.seen:
            return False
        raise ValueError("the program reads a variable swisstool does not know: " + name)

    def apply(self, outcome, action):
        if not outcome.run or not outcome.worlds:
            return
        cond = (outcome.worlds, outcome.check)
        if outcome.switch:
            if self.state is not None:
                raise ValueError("a switch block sits inside another switch block")
            key = (outcome.switch, outcome.state[1] if outcome.state else None)
            saved = (dict(self.env), self.names, self.sandbox)
            self.names, self.sandbox = self.recorded.get(key, MISSING), True
            action(cond)
            self.env, self.names, self.sandbox = saved
        elif outcome.state:
            if self.own != outcome.state[0]:
                raise ValueError("a switch state is read outside its switch: " + outcome.state[0])
            saved, self.state = self.state, outcome.state
            action(cond)
            self.state = saved
        else:
            action(cond)

    def guard(self, check, mark, cond, loop):
        result = self.probe(check, loop)
        if result == "plain":
            return cond
        if result == "check":
            return (cond[0], True)
        return cond if result == (mark == "&&") else None

    def probe(self, text, loop):
        text = REDIRECT.sub("", self.expand(text, loop)).strip()
        if re.match(r"(?i)reg(\.exe)?\s+query\b", text):
            return "plain"
        if re.match(r"(?i)(tasklist|certutil|schtasks|icacls|dir|findstr)\b", text):
            return "check"
        found = re.fullmatch(r'(?i)echo\s+(.*?)\s*\|\s*findstr\s+((?:/\S+\s+)*)"([^"]*)"', text)
        if not found:
            raise ValueError("a check swisstool cannot read: " + text[:120])
        value, options, pattern = found.group(1), found.group(2).lower(), found.group(3).replace(MARKED, "")
        if RUNTIME in value + pattern:
            return "check"
        patterns = [pattern] if "c:" in options else pattern.split()
        flags = re.IGNORECASE if "i" in options else 0
        return any(re.search(part.replace("\\<", "\\b").replace("\\>", "\\b"), value + " ", flags) for part in patterns)

    def statement(self, number, text, cond, loop):
        text = text.strip()
        if not text:
            return
        if re.match(r"(?i)if\s", text):
            tests, rest = self.tests(text)
            other = None
            if rest.startswith("("):
                end = matching(rest)
                body, tail = rest[1:end], rest[end + 1:].strip()
                if tail:
                    found = re.fullmatch(r"(?i)else\s*\((.*)\)", tail) or re.fullmatch(r"(?i)else\s+(if\s.*)", tail)
                    if not found or len(tests) != 1:
                        raise ValueError("line %d has a second branch swisstool cannot read" % number)
                    other = found.group(1)
            else:
                body = rest
            self.apply(self.combine(tests, cond, loop), lambda inner: self.statement(number, body, inner, loop))
            if other is not None:
                self.apply(self.combine(tests, cond, loop, True), lambda inner: self.statement(number, other, inner, loop))
            return
        found = HEADER.search(text)
        if found:
            self.name(clean(found.group(1)), cond)
        parts = split(text, "&")
        if len(parts) > 1:
            for part in parts:
                self.statement(number, part, cond, loop)
            return
        parts = split(text, "guard")
        if len(parts) == 3:
            inner = self.guard(parts[0], parts[1], cond, loop)
            if inner:
                self.statement(number, parts[2], inner, loop)
            return
        if text.startswith("(") and matching(text) == len(text) - 1:
            self.statement(number, text[1:-1], cond, loop)
            return
        self.simple(number, text, cond, loop)

    def simple(self, number, raw, cond, loop):
        for pattern in (PROGRESS, SPOKEN):
            found = pattern.match(raw.strip())
            if found and not re.search(r"[!%]", found.group(1)) and clean(found.group(1)):
                if clean(found.group(1)).lower() not in STEPS:
                    self.name(clean(found.group(1)), cond)
                return
        if re.match(r"(?i)(echo(\.|\s|$)|<nul\s+set\s+/p\b|set\s+/a\s|pause\b|cls$|timeout\s)", raw):
            return
        if re.match(r"(?i)for\s+/", raw):
            return
        text = self.expand(raw, loop)
        if re.match(r"(?i)set\s", text):
            self.assign(text, cond, loop)
            return
        found = re.fullmatch(r"(?i)goto\s*:?\s*(\w+)", text.strip())
        if found:
            self.jump(found.group(1).lower(), cond)
            return
        text = REDIRECT.sub("", text).strip()
        found = re.match(r"(?i)call\s+:(\w+)\s*(.*)$", text)
        if found:
            self.call(found.group(1).lower(), found.group(2), cond)
            return
        text = re.sub(r"(?i)^call\s+(?=sc(\.exe)?\s)", "", text)
        if re.match(r"(?i)sc(\.exe)?\s", text):
            self.service(text, cond)
        elif re.match(r"(?i)reg(\.exe)?\s+(add|delete)\s", text):
            self.registry(text, cond)
        elif re.match(r"(?i)(netsh|regsvr32|ipconfig|route|powercfg|schtasks|taskkill|tskill|del|rd|rmdir|takeown|icacls|attrib|ren|rename|certutil|wusa|start)\s", text):
            self.emit(text, cond)
        else:
            raise ValueError("line %d holds a command swisstool cannot read: %s" % (number, raw[:120]))

    def expand(self, text, loop):
        for letter, value in loop.items():
            text = text.replace("%%" + letter, value)
        text = re.sub(r"%([A-Za-z_][\w#.-]*)(:[^%]*)?%", lambda found: self.value(found.group(1), found.group(2)), text)
        return re.sub(r"!([^!:\s]+)(:[^!]*)?!", lambda found: self.value(found.group(1), found.group(2)), text)

    def value(self, name, change):
        key = name.lower()
        if key in ENVIRONMENT:
            if change:
                raise ValueError("the program changes the %s environment variable as it reads it" % name)
            return "%" + name + "%"
        if key not in self.env:
            return RUNTIME
        value = self.env[key]
        if not change or value == RUNTIME or RUNTIME in change:
            return RUNTIME if RUNTIME in (change or "") else value
        change = change[1:]
        found = re.fullmatch(r"~(-?\d+)(?:,(-?\d+))?", change)
        if found:
            start = int(found.group(1))
            value = value[start:] if start >= 0 else value[start:]
            if found.group(2) is not None:
                length = int(found.group(2))
                value = value[:length] if length >= 0 else value[:length]
            return value
        if "=" not in change:
            raise ValueError("the program changes a variable in a way swisstool cannot follow: " + change)
        old, new = change.split("=", 1)
        if old.startswith("*") or not old:
            raise ValueError("the program changes a variable in a way swisstool cannot follow: " + change)
        pattern = "".join(MARKED + "?" + re.escape(letter) for letter in old)
        return re.sub(pattern, lambda found: new, value, flags=re.IGNORECASE)

    def assign(self, text, cond, loop):
        found = re.fullmatch(r'(?is)set\s+"([^=]+)=(.*)"[^"]*', text) or re.fullmatch(r"(?is)set\s+([^=\s]+)=(.*)", text)
        if not found:
            raise ValueError("a set command swisstool cannot read: " + text[:120])
        name, value = found.group(1).strip().lower(), found.group(2).replace('^"', '"')
        old = self.env.get(name, "")
        if cond[1] and value != old:
            if value.startswith(old):
                value = old + re.sub(r"(\S+)", MARKED + r"\1", value[len(old):])
            elif RUNTIME in value + old:
                value = RUNTIME
            elif not loop:
                raise ValueError("the program changes %s under a check in a way swisstool cannot follow" % name)
        self.env[name] = value
        self.seen.add(name)

    def jump(self, label, cond):
        if self.sandbox:
            return
        worlds, check = cond
        if check and worlds != WORLDS:
            raise ValueError("the program jumps to %s under a check on some Windows builds only" % label)
        self.skips.append((label, worlds, check))

    def call(self, name, args, cond):
        parts = tokens(args)
        if name in QUIET_CALLS:
            return
        if name in RUNTIME_CALLS:
            for part in parts:
                if not part.startswith('"') and not part.startswith("-"):
                    self.env[part.lower()] = RUNTIME
                    self.seen.add(part.lower())
            return
        if name == "getregaddforce":
            if len(parts) != 4 or not all(part.startswith('"') for part in parts):
                raise ValueError("a GetRegAddForce call swisstool cannot read: " + args[:120])
            key, value, kind, data = (bare(part) for part in parts)
            self.registry('reg add "%s" /v "%s" /t %s /d "%s" /f' % (key, value, kind, data), cond)
            return
        if name == "getserviceinfo":
            if len(parts) != 2:
                raise ValueError("a GetServiceInfo call swisstool cannot read: " + args[:120])
            service = bare(parts[0]).replace(MARKED, "")
            state = "" if RUNTIME in service else next((state for pool, state in self.pools if service.lower() in pool), "")
            self.env[parts[1].lower()] = RUNTIME if RUNTIME in service else state
            self.seen.add(parts[1].lower())
            return
        raise ValueError("the program calls a routine swisstool does not know: " + name)

    def service(self, text, cond):
        found = re.fullmatch(r"(?i)sc(?:\.exe)?\s+config\s+(\S+)\s+start=\s*(\S+)", text)
        if found:
            name, start = found.group(1), found.group(2).lower()
            if start == "delayed-auto":
                note = DELAYED % name
                self.emit('reg add "%s%s" /v "Start" /t REG_DWORD /d "2" /f' % (SERVICES, name), cond, [note])
                self.emit('reg add "%s%s" /v "DelayedAutostart" /t REG_DWORD /d "1" /f' % (SERVICES, name), cond, [note])
            elif start in STARTS:
                self.emit('reg add "%s%s" /v "Start" /t REG_DWORD /d "%d" /f' % (SERVICES, name, STARTS[start]), cond)
            else:
                raise ValueError("a service start type swisstool does not know: " + text[:120])
            return
        found = re.fullmatch(r"(?i)sc(?:\.exe)?\s+config\s+(\S+)\s+depend=\s*(\S*)", text)
        if found:
            needs = "" if found.group(2) == "/" else found.group(2).replace("/", "\\0")
            self.emit('reg add "%s%s" /v "DependOnService" /t REG_MULTI_SZ /d "%s" /f' % (SERVICES, found.group(1), needs), cond)
            return
        found = re.fullmatch(r"(?i)sc(?:\.exe)?\s+(stop|delete|pause)\s+(\S+)", text)
        if not found:
            raise ValueError("a service command swisstool cannot read: " + text[:120])
        if found.group(1).lower() == "stop":
            self.emit('reg add "%s%s" /v "Start" /t REG_DWORD /d "4" /f' % (SERVICES, found.group(2)), cond)
        elif found.group(1).lower() == "delete":
            self.emit('reg delete "%s%s" /f' % (SERVICES, found.group(2)), cond)

    def registry(self, text, cond):
        notes = []
        words = tokens(text)
        if words[1].lower() == "add" and len(words) > 3 and not words[3].startswith("/"):
            notes.append(UNNAMED % bare(words[3]))
        if re.search(r'(?i)\s/v\s+"\(Default\)"', text):
            notes.append(DEFAULT)
        self.emit(text, cond, notes)

    def emit(self, command, cond, notes=()):
        worlds, check = cond
        if RUNTIME in command:
            return
        if MARKED in command:
            command, check = command.replace(MARKED, ""), True
        if self.names is MISSING:
            raise ValueError("a switch block runs before swisstool has read the switch's name: " + command[:120])
        named = [(name, worlds & where) for name, where in self.names if worlds & where]
        if not named or frozenset().union(*(where for name, where in named)) != worlds:
            raise ValueError("a command has no setting name above it: " + command[:120])
        notes = list(notes) + [FILLED % name for name in re.findall(r"%(\w+)%", command)]
        notes += [CHECK] if check else []
        for name, where in named:
            self.units.append((name, where, command, tuple(dict.fromkeys(notes))))

    def name(self, text, cond):
        worlds = cond[0]
        kept = [(name, where - worlds) for name, where in (self.names or []) if where - worlds]
        self.names = kept + [(text, worlds)]
        if self.own and not self.sandbox:
            self.recorded[(self.own, self.state[1] if self.state else None)] = list(self.names)

    def write(self):
        plain = {}
        for name, where, command, notes in self.units:
            if CHECK not in notes:
                plain.setdefault((name, command), set()).update(where)
        self.units = [(name, where, command, tuple(note for note in notes if note != CHECK or not where <= plain.get((name, command), set())))
                      for name, where, command, notes in self.units]
        effects = {}
        for name, where, command, notes in self.units:
            found = spot(command)
            if found:
                effects.setdefault((name, found[0]), {}).setdefault(found[1], set()).update(where)
        grouped, order = {}, []
        for name, where, command, notes in self.units:
            found = spot(command)
            extra = ()
            if found and len(effects[(name, found[0])]) > 1:
                mine = effects[(name, found[0])][found[1]]
                if mine != WORLDS:
                    extra = (GATE % phrase(mine),)
                elif any(other != WORLDS for other in effects[(name, found[0])].values()):
                    raise ValueError("%s sets a value on every Windows build and another way on some: %s" % (name, command[:120]))
            key = (command, notes + extra)
            if key not in grouped:
                grouped[key] = []
                order.append(key)
            if name not in grouped[key]:
                grouped[key].append(name)
        bat = ["chcp 65001 >nul"]
        for command, notes in order:
            bat += [tag(name) for name in grouped[(command, notes)]] + [command] + list(notes)
        return ("\r\n".join(bat) + "\r\n").encode("utf-8")


def extract(data):
    if not detect(data):
        raise ValueError("this file holds no Blackbird script")
    return {"blackbird.bat": Reader(data.decode("utf-8")).read()}
