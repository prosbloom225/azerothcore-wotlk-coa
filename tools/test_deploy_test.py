import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import time
import unittest

TOOLS = Path(__file__).resolve().parent
HELPER = TOOLS / 'deploy_test.py'

CONFIG = '''#    SourceDirectory
#        Default:     ""
SourceDirectory = "/old/worktree"
LoginDatabaseInfo     = "127.0.0.1;3306;acore;acore;acore_auth"
WorldDatabaseInfo = "127.0.0.1;58709;root;;acore_world"
CharacterDatabaseInfo = "127.0.0.1;58709;root;;acore_characters"
'''
START_MYSQL = 'nohup /usr/sbin/mysqld --no-defaults --port=58709 --bind-address=127.0.0.1 &\n'


def helper(*arguments):
    return subprocess.run([sys.executable, '-B', str(HELPER), *map(str, arguments)], capture_output=True, text=True)


class HelperCase(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.root)
        self.config = self.root / 'worldserver.conf'
        self.config.write_text(CONFIG)
        self.start_mysql = self.root / 'start-mysql'
        self.start_mysql.write_text(START_MYSQL)


class CheckConfigTests(HelperCase):
    def test_world_and_character_databases_on_the_private_port_pass(self):
        result = helper('check-config', self.config, self.start_mysql)
        self.assertEqual(result.returncode, 0, result.stderr)

    def test_a_world_database_on_another_port_is_refused(self):
        self.config.write_text(CONFIG.replace('127.0.0.1;58709;root;;acore_world', '127.0.0.1;3306;acore;acore;w'))
        result = helper('check-config', self.config, self.start_mysql)
        self.assertEqual(result.returncode, 1)
        self.assertIn('WorldDatabaseInfo', result.stderr)
        self.assertIn('58709', result.stderr)

    def test_a_character_database_on_another_port_is_refused(self):
        self.config.write_text(CONFIG.replace('58709;root;;acore_characters', '3306;acore;acore;acore_characters'))
        result = helper('check-config', self.config, self.start_mysql)
        self.assertEqual(result.returncode, 1)
        self.assertIn('CharacterDatabaseInfo', result.stderr)

    def test_a_missing_database_setting_is_refused(self):
        self.config.write_text(CONFIG.replace('WorldDatabaseInfo', '#WorldDatabaseInfo'))
        result = helper('check-config', self.config, self.start_mysql)
        self.assertEqual(result.returncode, 1)
        self.assertIn('WorldDatabaseInfo', result.stderr)

    def test_a_start_script_without_a_port_is_refused(self):
        self.start_mysql.write_text('nohup /usr/sbin/mysqld --no-defaults &\n')
        result = helper('check-config', self.config, self.start_mysql)
        self.assertEqual(result.returncode, 1)
        self.assertIn('--port=', result.stderr)


class SetSourceTests(HelperCase):
    def test_the_active_line_is_replaced_and_other_lines_are_kept(self):
        worktree = self.root / 'wt'
        worktree.mkdir()
        result = helper('set-source', self.config, worktree)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(self.config.read_text(),
                         CONFIG.replace('SourceDirectory = "/old/worktree"', f'SourceDirectory = "{worktree}"'))
        self.assertIn(f'SourceDirectory: /old/worktree -> {worktree}', result.stdout)

    def test_padded_keys_keep_their_spacing(self):
        self.config.write_text(CONFIG.replace('SourceDirectory = "/old/worktree"',
                                              'SourceDirectory   =   "/old/worktree"'))
        worktree = self.root / 'wt'
        worktree.mkdir()
        helper('set-source', self.config, worktree)
        self.assertIn(f'SourceDirectory   =   "{worktree}"\n', self.config.read_text())

    def test_a_missing_setting_is_appended(self):
        self.config.write_text(CONFIG.replace('SourceDirectory = "/old/worktree"\n', ''))
        worktree = self.root / 'wt'
        worktree.mkdir()
        result = helper('set-source', self.config, worktree)
        self.assertEqual(result.returncode, 0, result.stderr)
        text = self.config.read_text()
        self.assertTrue(text.endswith(f'SourceDirectory = "{worktree}"\n'))
        self.assertIn('#    SourceDirectory\n', text)
        self.assertIn(f'SourceDirectory: (unset) -> {worktree}', result.stdout)

    def test_the_worktree_path_is_resolved(self):
        worktree = self.root / 'wt'
        worktree.mkdir()
        link = self.root / 'link'
        link.symlink_to(worktree)
        helper('set-source', self.config, f'{link}/')
        self.assertIn(f'SourceDirectory = "{worktree}"\n', self.config.read_text())


class RunningTests(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.root)
        self.binary = self.root / 'bin' / 'worldserver'
        self.binary.parent.mkdir()
        shutil.copy2(shutil.which('sleep'), self.binary)

    def start(self, path):
        process = subprocess.Popen([str(path), '30'])
        self.addCleanup(process.wait)
        self.addCleanup(process.kill)
        time.sleep(0.2)
        return process

    def test_no_process_runs_from_an_idle_binary(self):
        result = helper('running', self.binary)
        self.assertEqual(result.returncode, 0)
        self.assertEqual(result.stdout, '')

    def test_a_process_running_from_the_binary_is_reported(self):
        process = self.start(self.binary)
        result = helper('running', self.binary)
        self.assertEqual(result.returncode, 1)
        self.assertIn(str(process.pid), result.stdout)

    def test_a_process_started_through_a_symlink_is_reported(self):
        link = self.root / 'link-worldserver'
        link.symlink_to(self.binary)
        process = self.start(link)
        result = helper('running', f'{self.root}/bin/../bin/worldserver')
        self.assertEqual(result.returncode, 1)
        self.assertIn(str(process.pid), result.stdout)

    def test_a_process_whose_binary_was_replaced_is_still_reported(self):
        process = self.start(self.binary)
        replacement = self.root / 'bin' / 'worldserver.new'
        shutil.copy2(self.binary, replacement)
        os.replace(replacement, self.binary)
        result = helper('running', self.binary)
        self.assertEqual(result.returncode, 1)
        self.assertIn(str(process.pid), result.stdout)


class InstallTests(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.root)
        self.built = self.root / 'build' / 'worldserver'
        self.built.parent.mkdir()
        self.built.write_text('new binary\n')
        self.built.chmod(0o755)
        self.target = self.root / 'bin' / 'worldserver'
        self.target.parent.mkdir()

    def test_the_previous_binary_is_kept_and_the_new_one_is_executable(self):
        self.target.write_text('old binary\n')
        self.target.chmod(0o755)
        result = helper('install', self.built, self.target)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(self.target.read_text(), 'new binary\n')
        self.assertTrue(os.access(self.target, os.X_OK))
        self.assertEqual(self.target.with_name('worldserver.prev').read_text(), 'old binary\n')
        self.assertFalse(self.target.with_name('worldserver.new').exists())

    def test_a_first_install_needs_no_previous_binary(self):
        result = helper('install', self.built, self.target)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(self.target.read_text(), 'new binary\n')
        self.assertFalse(self.target.with_name('worldserver.prev').exists())


if __name__ == '__main__':
    unittest.main()
