# Dedicated Classic ranked dungeon cache restoration

SQL 61 restores four scriptless HAS_LOOT containers and extends each rank-band pool with the TBC keystone
variants whose key levels fall in that band. Each of ranks 1-40 is included once, in exactly one corresponding
cache. The migration is self-contained; previous cache migrations are not prerequisites.
These four caches were outside SQL 47's historical Classic award catalogue. The selected S9-based S10 progression
now activates them through `zzzz_rev_20261025_100_manastorm_s9_classic_cache_progression.sql`. Restoration does not activate them,
change brackets or replace any current raid cache rewards. Existing/manual copies can use their loot.

## Wrath keystone ranks

The world update `rev_20261208_23_wotlk_manastorm_ranked_caches.sql` adds the Wrath keystone variants
(`coa_mythic_tbc_item` base items 10400000-10429999, 357 per rank) to the same bands: rank N joins the
reference that holds TBC rank N, 3570 rows per band and 14280 in all, under the comment
`MS WotLK ranked Mythic cache tier pool`. The counts in the table below are the Classic and TBC rows alone.

SQL 61 sorts before that update, so a fresh database applies it before the Wrath rows exist, and an unchanged
SQL 61 is never re-applied. It does not know about the Wrath rows: an edited SQL 61 that re-runs afterwards stops
at its rank mapping check (`TBC keystone rank mapping is incomplete`), because the Wrath variants share
`coa_mythic_tbc_item`. Any change to SQL 61 must limit its mapping selection and checks to
`base_item < 10400000`, allow the Wrath comment in its collision check, and exclude that comment from its
`DELETE` and post-write counts.

## Exported descriptions and selected reconstruction policy

| Cache | Exported depth | Selected gear band | Candidates |
| --- | --- | --- | --- |
| 1278059 Mythic 1-10 | 501-550 | Dungeon ranks 1-10 | 10639 |
| 1278064 Mythic 11-20 | 751-800 | Dungeon ranks 11-20 | 10640 |
| 1278073 Mythic 21-30 | 1301-1350 | Dungeon ranks 21-30 | 10640 |
| 1278082 Mythic 31-40 | 1851-1900 | Dungeon ranks 31-40 | 10640 |

Each opening selects one item from the named band, personalized by the existing stat preference. The TBC
keystone rank exactly matches the banded Classic rank (for example Mythic 10 only enters the 1-10 cache).
This is a CoA reconstruction policy. The wording 'up to' establishes a ceiling, but does not establish
original lower-tier mixing, tier probabilities, quantities or exact cache membership. No lower-band, plain Mythic, raid or Ascended items are added under this policy. Candidate metadata and rank identity
are supported by the supplied item export and the previously reviewed Classic dungeon catalogue.
Exported depths are historical evidence; see MANASTORM_CLASSIC_CACHE_UNLOCKS.md for the current selected progression.

Exact descriptions:

    1278059
    Manastorm 501 to 550
    Contains gear up to Mythic 1-10!

    1278064
    Manastorm 751 to 800
    Contains gear up to Mythic 11-20!

    1278073
    Manastorm 1301 to 1350
    Contains gear up to Mythic 21-30!

    1278082
    Manastorm 1851 to 1900
    Contains gear up to Mythic levels 31-40!

## Mapping evidence and gap

The saved Normal Dungeon mapping supplies 611 Classic dungeon equipment base identities from the
Ascension-specific AtlasLoot catalogue. Ranked variants match base name, class, subclass, equipment slot
and display model, require at most level 60, have epic quality and carry the exact advertised rank prefix.
Same-name raid and higher-level variants are excluded. Existing rank 11-40 mappings are reused from the
BWL/AQ/Naxx restorations; ranks 1-10 reuse SQL 26's identity rule and ambiguity exclusion.

One unresolved Classic identity: base 22253 Tome of the Lost at Mythic +3 has two exact-name/model/slot matches:

| Item ID | Item level | Exact description |
| --- | --- | --- |
| 8263152 | 71 | @Mythic 3@The title reads "The Brode to Nowhere" |
| 8263154 | 66 | @Mythic 3@The title reads "The Brode to Nowhere" |

Both Classic variants are excluded rather than guessing the intended one; the TBC Mythic +3 variant is unaffected.
Classic rank 3 has 610 candidates; other Classic ranks have 611. The TBC family contains 453 items at every
rank 1-40. Each candidate ID remains one selectable reward item, with the corresponding TBC rank isolated in its band.

[RANKED_DUNGEON_CACHE_CANDIDATES.csv](RANKED_DUNGEON_CACHE_CANDIDATES.csv) records all assignments,
base relationships, exact descriptions, metadata, item-export line numbers and explicit ranks.

Underlying catalogue: Szyler/AtlasLootAscension, verified 2026-10-07:

- [Items](https://github.com/Szyler/AtlasLootAscension/blob/master/AtlasLoot/Databases/Items/Classic/Instances.lua)
- [Menu](https://github.com/Szyler/AtlasLootAscension/blob/master/AtlasLoot/UI/Menus/ClassicInstances.lua)

Item-file Git blob: dd69a91b91e79c7056c78669ee1e2b8e7471d407.
Menu-file Git blob: 0be89e11d314385cc5c3a6fc0a56fdcd4f3bf5ff.
Original cache membership and odds have not been fully recovered.

| Owned reference | Family | Candidates |
| --- | --- | --- |
| 9003801 | Mythic Dungeon 1-10 | 10639 |
| 9003802 | Mythic Dungeon 11-20 | 10640 |
| 9003803 | Mythic Dungeon 21-30 | 10640 |
| 9003804 | Mythic Dungeon 31-40 | 10640 |

## Runtime and migration

Each cache has one explicit 100% root group referencing one pure gear band. The scoped OnAfterRefCount
guard preserves one selected item regardless of global reference amount rates while the module is enabled.
Existing stat preference selects within that pool. The four cache IDs are recognized outside active
brackets so already-owned or manually granted copies retain personalized opening.

SQL 61 owns roots 1278059/1278064/1278073/1278082 and references 9003801-9003804. It adds each TBC
key-level variant exactly once to the reference matching its rank band. It does not update item templates,
scripts, names/descriptions, depth brackets, progression, other loot pools or Mode 1/2 transport.
Preflight checks InnoDB loot tables, four scriptless HAS_LOOT containers, all 24439 Classic and 18120 mapped TBC item
assignments and their exact metadata, four combined Classic/TBC pool counts (10639, 10640, 10640, 10640), namespace ownership, external consumers across
all loot stores and existing loot conditions. Persistent changes are transactional and idempotent.
Each temporary table appears once per statement, avoiding MySQL 1137.

Rebuild the module, apply SQL 61 to acore_world, then restart worldserver. CREATE ROUTINE permission is
required. The migration was applied twice successfully to the isolated `coa-test-server` database on
127.0.0.1:58709; the production database was not modified. Previous cache migrations do not need rerunning.

## Validation

SQLite checks passed for all Classic and TBC SQL/CSV tuples and exact rank-band metadata, four combined Classic/TBC pool counts,
rank-band boundaries and the +3 ambiguity exclusion, four guaranteed one-item root groups, repeat
application and preservation of unrelated Naxx rows. The actual metadata predicate rejected wrong
descriptions, level-80 gear, changed display models and wrong quality. The four-container preflight was
checked. Memberships match reviewed SQL 26 and the BWL/AQ40/Naxx CSVs. Formatting and single temporary-table
references were checked.
SQL formatting, quoting, insert/delete safety and engine checks passed; the directory check flags the
intentional module base migration. C++ checks passed except for pre-existing blank-line warnings in
ManastormRewards.cpp, confirmed unchanged against HEAD.
MySQL procedure execution passed on the isolated test server, including reapplication. The matching module build passed. In-game cache openings remain untested.

Source item dump SHA-256: 3e36f8748b12b89605ec278953ad4c9c3db505757d4bc9a7294ea19c052e243e.
