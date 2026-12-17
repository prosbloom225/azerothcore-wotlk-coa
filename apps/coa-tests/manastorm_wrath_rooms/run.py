import argparse
from pathlib import Path
import subprocess
import tempfile
import time


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
parser = argparse.ArgumentParser()
parser.add_argument('--mysql-bin', type=Path, required=True)
args = parser.parse_args()

violet = ROOT / 'src/server/scripts/Northrend/VioletHold'
boss = (violet / 'boss_lavanthor.cpp').read_text()
reset = boss.split('void Reset() override', 1)[1].split('void JustEngagedWith', 1)[0]
private = reset.split('if (me->GetMap()->IsScriptedPrivateInstance())', 1)[1].split('}', 1)[0]
assert 'SetHomePosition(BossStartMove4)' in private
assert 'NearTeleportTo(' in private and 'BossStartMove4' in private.split('NearTeleportTo(', 1)[1]
assert 'RemoveUnitFlag(UNIT_FLAG_NON_ATTACKABLE)' in private
instance = (violet / 'instance_violet_hold.cpp').read_text()
start = instance.split('case ACTION_START_INSTANCE:', 1)[1].split('_encounterStatus = IN_PROGRESS', 1)[0]
assert '!instance->IsScriptedPrivateInstance()' in start


with tempfile.TemporaryDirectory(prefix='coa-wrath-mysql-') as directory:
    scratch = Path(directory)
    data = scratch / 'data'
    socket = scratch / 'mysql.sock'
    log = (scratch / 'mysql.log').open('w')
    initialize = [str(args.mysql_bin / 'mysqld'), '--no-defaults', '--initialize-insecure',
                  '--datadir=' + str(data), '--innodb-buffer-pool-size=32M']
    subprocess.run(initialize, stdout=log, stderr=log, check=True, timeout=60)
    command = [str(args.mysql_bin / 'mysqld'), '--no-defaults', '--datadir=' + str(data),
               '--socket=' + str(socket), '--pid-file=' + str(scratch / 'mysql.pid'),
               '--skip-networking', '--mysqlx=OFF', '--skip-log-bin', '--innodb-buffer-pool-size=32M']
    server = subprocess.Popen(command, stdout=log, stderr=log)
    client = [str(args.mysql_bin / 'mysql'), '--no-defaults', '--protocol=SOCKET',
              '--socket=' + str(socket), '--user=root', '--batch', '--skip-column-names']

    def execute(sql, database=True):
        return subprocess.run(client + (['coa_test_wrath'] if database else []), input=sql,
                              text=True, stdout=subprocess.PIPE, stderr=None if database else log,
                              check=True, timeout=30).stdout.strip()

    try:
        deadline = time.monotonic() + 30
        while True:
            try:
                execute('SELECT 1;', database=False)
                break
            except subprocess.CalledProcessError:
                if server.poll() is not None or time.monotonic() >= deadline:
                    log.flush()
                    raise RuntimeError((scratch / 'mysql.log').read_text()[-6000:])
                time.sleep(0.2)
        execute('CREATE DATABASE coa_test_wrath;', database=False)

        world = ROOT / 'modules/mod-manastorm-endless/data/sql/db-world'
        snapshot = (world / 'updates/zz_manastorm_snapshot_2_world.sql').read_text()
        schema = (world / 'base/00_manastorm_schema.sql').read_text()
        tele = (ROOT / 'data/sql/base/db_world/game_tele.sql').read_text()
        execute(schema.split('CREATE TABLE IF NOT EXISTS `manastorm_segment_spawn`')[0])
        execute(tele[tele.index('CREATE TABLE'):].split(';', 1)[0] + ';')
        execute(snapshot[snapshot.index('INSERT INTO `manastorm_segment` ('):].split(';', 1)[0] + ';')
        pending = ROOT / 'data/sql/updates/pending_db_world'
        migration = (pending / 'zzzz_rev_1797174463181094754_manastorm_wrath_rooms.sql').read_text()
        expected = {
            574: 23953, 575: 26861, 576: 26794, 578: 27654, 595: 26529, 599: 27975, 600: 26630, 601: 28684,
            602: 28923, 604: 29305, 608: 29312, 619: 29309, 632: 36497, 650: 35451, 658: 36494, 668: 38112,
        }

        def segments():
            result = execute('SELECT * FROM manastorm_segment ORDER BY segment_id')
            return {row[0]: row for row in (line.split('\t') for line in result.splitlines())}

        before = segments()
        execute(migration)
        after = segments()
        changed = [key for key in before if before[key] != after[key]]
        assert before.keys() == after.keys() and len(changed) == 32
        assert len({(after[key][1], after[key][6]) for key in changed}) == 16
        for key in changed:
            old, new = before[key], after[key]
            assert old[-1] == '0' and old[2:4] == ['0', '0'] and old[7:9] == ['0', '0']
            assert old[1] == new[1] and old[4:7] == new[4:7] and old[9:13] == new[9:13]
        rooms = execute('''
            SELECT s.runtime_map_id, s.runtime_objective_creature_entry, s.difficulty
            FROM manastorm_segment s JOIN game_tele t ON t.id=s.start_game_tele_id AND t.map=s.runtime_map_id
            WHERE s.enabled=1 AND s.runtime_map_override_enabled=1 AND (s.flags&1)=1 AND s.chaotic_link_stacks=0
              AND t.name LIKE 'Manastorm_Wrath_%' AND s.weight>0 AND s.min_depth=1 AND s.max_depth=0
        ''')
        assert {tuple(map(int, line.split())) for line in rooms.splitlines()} == {
            (map_id, boss, track) for map_id, boss in expected.items() for track in (0, 2)
        }
        teleports = execute('SELECT * FROM game_tele ORDER BY id')
        assert len(teleports.splitlines()) == 16
        execute(migration)
        assert after == segments() and teleports == execute('SELECT * FROM game_tele ORDER BY id')
    finally:
        server.terminate()
        try:
            server.wait(timeout=15)
        except subprocess.TimeoutExpired:
            server.kill()
            server.wait(timeout=5)
        log.close()

print('PASS: 16 Wrath rooms on both tracks, native identities preserved, repeatable migration')
