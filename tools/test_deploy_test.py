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
COMPILER = shutil.which('cc') or shutil.which('c++')
SERVER_SOURCE = '#include <stdlib.h>\n#include <unistd.h>\n' \
    'int main(int argc, char** argv) { sleep(argc > 1 ? atoi(argv[1]) : 30); return 0; }\n'


def make_server_binary(path):
    subprocess.run([COMPILER, '-x', 'c', '-', '-o', str(path)], input=SERVER_SOURCE, text=True, check=True,
                   capture_output=True)

CONFIG = '''#    SourceDirectory
#        Default:     ""
SourceDirectory = "/old/worktree"
LoginDatabaseInfo     = "127.0.0.1;3306;acore;acore;acore_auth"
WorldDatabaseInfo = "127.0.0.1;58709;root;;acore_world"
CharacterDatabaseInfo = "127.0.0.1;58709;root;;acore_characters"
#        Default:     7 - (All enabled)
Updates.EnableDatabases = 6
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

    def test_login_database_updates_are_refused(self):
        self.config.write_text(CONFIG.replace('Updates.EnableDatabases = 6', 'Updates.EnableDatabases = 7'))
        result = helper('check-config', self.config, self.start_mysql)
        self.assertEqual(result.returncode, 1)
        self.assertIn('Updates.EnableDatabases', result.stderr)

    def test_a_missing_update_setting_is_refused_because_its_default_updates_the_login_database(self):
        self.config.write_text(CONFIG.replace('Updates.EnableDatabases = 6\n', ''))
        result = helper('check-config', self.config, self.start_mysql)
        self.assertEqual(result.returncode, 1)
        self.assertIn('Updates.EnableDatabases', result.stderr)

    def test_a_commented_port_in_the_start_script_is_ignored(self):
        self.start_mysql.write_text('# --port=3306\n' + START_MYSQL)
        self.config.write_text(CONFIG.replace('58709', '3306'))
        result = helper('check-config', self.config, self.start_mysql)
        self.assertEqual(result.returncode, 1)
        self.assertIn('58709', result.stderr)

    def test_a_start_script_with_conflicting_ports_is_refused(self):
        self.start_mysql.write_text(START_MYSQL + 'mysqld --port=3306 &\n')
        result = helper('check-config', self.config, self.start_mysql)
        self.assertEqual(result.returncode, 1)
        self.assertIn('--port=', result.stderr)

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


@unittest.skipUnless(COMPILER, 'needs a C compiler')
class RunningTests(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.root)
        self.binary = self.root / 'bin' / 'worldserver'
        self.binary.parent.mkdir()
        make_server_binary(self.binary)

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


class CheckConfDirTests(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.root)
        self.test_server = self.root / 'test-server'
        self.test_server.mkdir()
        self.built = self.root / 'worldserver'

    def test_a_binary_with_the_test_server_configuration_directory_passes(self):
        self.built.write_bytes(b'\x7fELF\0' + f'{self.test_server}/etc'.encode() + b'\0rest')
        result = helper('check-conf-dir', self.built, self.test_server)
        self.assertEqual(result.returncode, 0, result.stderr)

    def test_a_binary_with_the_production_configuration_directory_is_refused(self):
        self.built.write_bytes(b'\x7fELF\0' + f'{self.root}/server/etc'.encode() + b'\0rest')
        result = helper('check-conf-dir', self.built, self.test_server)
        self.assertEqual(result.returncode, 1)
        self.assertIn(f'{self.test_server}/etc', result.stderr)

    def test_a_longer_directory_with_the_same_prefix_is_refused(self):
        self.built.write_bytes(b'\0' + f'{self.test_server}/etc/modules'.encode() + b'\0')
        result = helper('check-conf-dir', self.built, self.test_server)
        self.assertEqual(result.returncode, 1)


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



def git(*arguments, cwd):
    subprocess.run(['git', *arguments], cwd=cwd, check=True, capture_output=True)


PROJECT = ('cmake_minimum_required(VERSION 3.16)\nproject(deploy CXX)\n'
           'if(NOT CONF_DIR)\n  set(CONF_DIR "${CMAKE_INSTALL_PREFIX}/etc")\nendif()\n'
           'add_executable(worldserver src/main.cpp src/a.cpp)\n'
           'set_source_files_properties(src/main.cpp PROPERTIES COMPILE_DEFINITIONS "_CONF_DIR=\\"${CONF_DIR}\\"")\n')


@unittest.skipUnless(shutil.which('ninja') and shutil.which('git') and shutil.which('cmake') and shutil.which('c++'),
                     'needs ninja, git, cmake and a C++ compiler')
class DeployScriptTests(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.root)
        self.test_server = self.root / 'test-server'
        (self.test_server / 'bin').mkdir(parents=True)
        (self.test_server / 'etc').mkdir()
        self.config = self.test_server / 'etc' / 'worldserver.conf'
        self.config.write_text(CONFIG)
        (self.test_server / 'bin' / 'start-mysql').write_text(START_MYSQL)
        self.deployed = self.test_server / 'bin' / 'worldserver'
        self.deployed.write_text('old binary\n')
        self.deployed.chmod(0o755)
        self.worktree = self.root / 'worktree'
        (self.worktree / 'src').mkdir(parents=True)
        (self.worktree / 'CMakeLists.txt').write_text(PROJECT)
        (self.worktree / 'src' / 'main.cpp').write_text(
            '#include <cstdio>\nint a();\n'
            'int main(int argc, char**) { return a() + (argc > 1 ? std::puts(_CONF_DIR) : 0); }\n')
        (self.worktree / 'src' / 'a.cpp').write_text('int a() { return 0; }\n')
        (self.worktree / '.gitignore').write_text('/build-main/\n')
        git('init', '-q', '-b', 'main', cwd=self.worktree)
        git('add', '.', cwd=self.worktree)
        git('-c', 'user.name=t', '-c', 'user.email=t@t', 'commit', '-q', '-m', 'sources', cwd=self.worktree)
        self.build = self.worktree / 'build-main'
        self.configure(self.test_server)
        subprocess.run(['ninja', '-C', str(self.build)], check=True, capture_output=True)
        (self.worktree / 'src' / 'a.cpp').write_text('int a() { return 1 - 1; }\n')

    def configure(self, prefix, *arguments):
        subprocess.run(['cmake', '-S', str(self.worktree), '-B', str(self.build), '-G', 'Ninja',
                        f'-DCMAKE_INSTALL_PREFIX={prefix}', *arguments], check=True, capture_output=True)

    def deploy(self, *arguments):
        return subprocess.run(['bash', str(TOOLS / 'deploy-test.sh'), '--test-server', f'{self.test_server}/',
                               '--ignore-running', *arguments],
                              capture_output=True, text=True, cwd=self.worktree / 'src', stdin=subprocess.DEVNULL)

    def test_a_confirmed_deploy_builds_points_the_config_and_installs_the_binary(self):
        result = self.deploy('--yes')
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn('compiles:      1', result.stdout)
        self.assertIn(f'SourceDirectory = "{self.worktree}"', self.config.read_text())
        self.assertEqual(self.deployed.read_bytes(), (self.build / 'worldserver').read_bytes())
        self.assertEqual((self.test_server / 'bin' / 'worldserver.prev').read_text(), 'old binary\n')
        self.assertIn(f'{self.test_server}/bin/start-mysql', result.stdout)
        self.assertIn('pending SQL', result.stdout)

    def test_without_a_terminal_or_yes_nothing_is_built_or_changed(self):
        result = self.deploy()
        self.assertEqual(result.returncode, 1)
        self.assertIn('--yes', result.stderr)
        self.assertEqual(self.config.read_text(), CONFIG)
        self.assertEqual(self.deployed.read_text(), 'old binary\n')
        self.assertIn('older than', subprocess.run(['ninja', '-C', str(self.build), '-n', '-d', 'explain'],
                                                   capture_output=True, text=True).stderr)

    def test_a_build_that_installs_elsewhere_is_refused(self):
        self.configure(self.root / 'production')
        result = self.deploy('--yes')
        self.assertEqual(result.returncode, 1)
        self.assertIn('not the test server', result.stderr)
        self.assertEqual(self.deployed.read_text(), 'old binary\n')

    def test_a_running_test_worldserver_is_refused(self):
        make_server_binary(self.deployed)
        process = subprocess.Popen([str(self.deployed), '30'])
        self.addCleanup(process.wait)
        self.addCleanup(process.kill)
        time.sleep(0.2)
        result = self.deploy('--yes')
        self.assertEqual(result.returncode, 1)
        self.assertIn(str(process.pid), result.stderr)
        self.assertIn('running', result.stderr)

    def test_a_server_started_during_the_build_is_refused_before_deploying(self):
        make_server_binary(self.deployed)
        shutil.copy2(self.deployed, self.root / 'server')
        (self.worktree / 'CMakeLists.txt').write_text(
            PROJECT +
            'add_custom_command(TARGET worldserver POST_BUILD\n'
            f'  COMMAND sh -c "{self.deployed} 30 >/dev/null 2>&1 &" VERBATIM)\n')
        self.configure(self.test_server)
        self.addCleanup(subprocess.run, ['pkill', '-f', f'^{self.deployed} 30$'])
        result = self.deploy('--yes')
        self.assertEqual(result.returncode, 1)
        self.assertIn('running', result.stderr)
        self.assertEqual(self.config.read_text(), CONFIG)
        self.assertEqual(self.deployed.read_bytes(), self.root.joinpath('server').read_bytes())

    def test_a_binary_defaulting_to_another_configuration_directory_is_refused(self):
        self.configure(self.test_server, f'-DCONF_DIR={self.root}/production/etc')
        result = self.deploy('--yes')
        self.assertEqual(result.returncode, 1)
        self.assertIn(f'{self.test_server}/etc', result.stderr)
        self.assertIn('Config.cpp.o', result.stderr)
        self.assertEqual(self.config.read_text(), CONFIG)
        self.assertEqual(self.deployed.read_text(), 'old binary\n')

    def test_a_config_pointing_at_another_database_is_refused(self):
        self.config.write_text(CONFIG.replace('127.0.0.1;58709;root;;acore_world', '127.0.0.1;3306;acore;acore;w'))
        result = self.deploy('--yes')
        self.assertEqual(result.returncode, 1)
        self.assertIn('WorldDatabaseInfo', result.stderr)
        self.assertEqual(self.deployed.read_text(), 'old binary\n')


if __name__ == '__main__':
    unittest.main()
