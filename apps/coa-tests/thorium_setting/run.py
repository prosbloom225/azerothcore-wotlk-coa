import argparse
from pathlib import Path
import sqlite3
import struct
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from client_data import dbc_dir  # noqa: E402

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SQL = ROOT / 'data/sql/updates/pending_db_world/rev_20261207_11_coa_thorium_setting_prismatic_effect.sql'
SETTING_SPELL = 8700101
SETTING_ENCHANT = 3848
SPELL_EFFECT_ENCHANT_ITEM = 53
SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC = 156
ITEM_ENCHANTMENT_TYPE_PRISMATIC_SOCKET = 8


def enchantment_types(directory, enchant_id):
    data = (directory / 'SpellItemEnchantment.dbc').read_bytes()
    magic, count, fields, size, _ = struct.unpack_from('<4s4I', data)
    assert magic == b'WDBC' and size == fields * 4
    for row in struct.iter_unpack('<' + str(fields) + 'I', data[20:20 + count * size]):
        if row[0] == enchant_id:
            return row[2:5]
    raise AssertionError(f'SpellItemEnchantment {enchant_id} is missing')


def main():
    parser = argparse.ArgumentParser(
        description='Thorium Setting adds its socket through the prismatic enchant effect.')
    parser.add_argument('--dbc-dir', type=Path)
    args = parser.parse_args()
    args.dbc_dir = args.dbc_dir or dbc_dir()

    db = sqlite3.connect(':memory:')
    db.executescript('CREATE TABLE spell_dbc (ID INT PRIMARY KEY, Effect_1 INT, EffectMiscValue_1 INT);')
    db.execute('INSERT INTO spell_dbc VALUES (?, ?, ?)', (SETTING_SPELL, SPELL_EFFECT_ENCHANT_ITEM, SETTING_ENCHANT))
    db.execute('INSERT INTO spell_dbc VALUES (?, ?, ?)', (7418, SPELL_EFFECT_ENCHANT_ITEM, 41))
    sql = SQL.read_text(encoding='utf-8')
    db.executescript(sql)
    once = list(db.iterdump())
    db.executescript(sql)
    assert list(db.iterdump()) == once, 'the effect update must be idempotent'
    assert dict(db.execute('SELECT ID, Effect_1 FROM spell_dbc')) == {
        SETTING_SPELL: SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC,
        7418: SPELL_EFFECT_ENCHANT_ITEM,
    }, 'only Thorium Setting moves to the prismatic enchant effect'

    assert ITEM_ENCHANTMENT_TYPE_PRISMATIC_SOCKET in enchantment_types(args.dbc_dir, SETTING_ENCHANT), \
        'the prismatic enchant effect only applies enchantments that add a prismatic socket'

    effects = (ROOT / 'src/server/game/Spells/SpellEffects.cpp').read_text(encoding='utf-8')
    permanent = effects[effects.index('void Spell::EffectEnchantItemPerm('):
                        effects.index('void Spell::EffectEnchantItemPrismatic(')]
    prismatic = effects[effects.index('void Spell::EffectEnchantItemPrismatic('):]
    prismatic = prismatic[:prismatic.index('\n}\n')]
    assert 'PrismaticSetting::' not in permanent, 'the permanent enchant path must not handle Thorium Setting'
    assert 'PrismaticSetting::IsEligible' in prismatic and 'SendUpdateSockets' in prismatic
    print('thorium_setting: OK')


if __name__ == '__main__':
    main()
