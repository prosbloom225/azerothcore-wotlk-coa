import os
from pathlib import Path
import re
import shutil
import sys

DATABASE_KEYS = ('WorldDatabaseInfo', 'CharacterDatabaseInfo')
SOURCE_KEY = 'SourceDirectory'


def setting_pattern(key):
    return re.compile(r'^(?P<lead>\s*' + re.escape(key) + r'\s*=\s*)"?(?P<value>[^"\n]*)"?\s*$')


def setting(text, key):
    pattern = setting_pattern(key)
    for line in text.splitlines():
        match = pattern.match(line)
        if match:
            return match.group('value')
    return None


def fail(message):
    print(f'deploy-test: {message}', file=sys.stderr)
    sys.exit(1)


def check_config(config, start_mysql):
    port = re.search(r'--port=(\d+)', Path(start_mysql).read_text())
    if not port:
        fail(f'{start_mysql} has no --port=; cannot tell which MySQL is the test server')
    text = Path(config).read_text()
    for key in DATABASE_KEYS:
        value = setting(text, key)
        if value is None:
            fail(f'{config} has no {key}')
        fields = value.split(';')
        if len(fields) < 2 or fields[1] != port.group(1):
            fail(f'{key} in {config} is {value!r}, not on the test MySQL port {port.group(1)}')


def set_source(config, worktree):
    path = Path(config)
    resolved = os.path.realpath(worktree)
    pattern = setting_pattern(SOURCE_KEY)
    lines = path.read_text().splitlines(keepends=True)
    previous = None
    for index, line in enumerate(lines):
        match = pattern.match(line.rstrip('\n'))
        if match:
            previous = match.group('value') if previous is None else previous
            lines[index] = f'{match.group("lead")}"{resolved}"\n'
    if previous is None:
        if lines and not lines[-1].endswith('\n'):
            lines[-1] += '\n'
        lines.append(f'{SOURCE_KEY} = "{resolved}"\n')
    path.write_text(''.join(lines))
    print(f'{SOURCE_KEY}: {previous if previous is not None else "(unset)"} -> {resolved}')


def running(binary):
    target = os.path.realpath(binary)
    found = []
    for entry in Path('/proc').iterdir():
        if not entry.name.isdigit():
            continue
        try:
            executable = os.readlink(entry / 'exe')
        except OSError:
            continue
        if executable.endswith(' (deleted)'):
            executable = executable[:-len(' (deleted)')]
        if executable == target:
            found.append(entry.name)
    for pid in sorted(found, key=int):
        print(pid)
    sys.exit(1 if found else 0)


def install(built, target):
    target_path = Path(target)
    staged = target_path.with_name(target_path.name + '.new')
    shutil.copy2(built, staged)
    if target_path.exists():
        shutil.copy2(target_path, target_path.with_name(target_path.name + '.prev'))
    os.replace(staged, target_path)


COMMANDS = {
    'check-config': check_config,
    'set-source': set_source,
    'running': running,
    'install': install,
}

if __name__ == '__main__':
    COMMANDS[sys.argv[1]](*sys.argv[2:])
