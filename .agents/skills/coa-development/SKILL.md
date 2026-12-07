---
name: coa-development
description: >-
  Development workflow for the Conquest of Azeroth (CoA) AzerothCore fork. Use for any work in this repository:
  features, bug and issue fixes, GitHub issue queues and topic batches ("fix class mechanics issues", "fix
  crashes", issue numbers, triage tables), gameplay scenarios and verify_all runs, PR titles and descriptions,
  CoA Knowledge MCP research and write-back, expected-behavior research for Ascension spells, items and classes,
  and the optional coa-server-guide tooling (server slots, Ghost e2e tests, client lab checks).
---

# CoA development

The single entry point for working on this repository. It routes to the process skill that fits the task and to
the reference that holds this repository's procedure. Creating or editing this skill does not run any workflow.

## Before anything

1. Follow `AGENTS.md` and every file in `.agents/rules/`. They override this skill and every superpowers skill.
2. Pick the process skill from `.agents/rules/workflow.md`: `superpowers:brainstorming` for features and other
   bigger changes, `superpowers:systematic-debugging` for every bug or issue fix,
   `superpowers:verification-before-completion` before any success claim. If superpowers is not installed, say so
   and follow the same phases by hand.
3. Load only the references the task needs.

## Route the task

| Task | Read |
|---|---|
| Feature, behavior change, refactor | brainstorming → `writing-plans` (plan in `.agents/plans/<task>/`), then the relevant `.agents/docs/` guide |
| Raid conversion or rescaling | [coa-raid-rescaling](../coa-raid-rescaling/SKILL.md) |
| Profession conversion or crafted-equipment rescaling | [coa-profession-rescale](../coa-profession-rescale/SKILL.md) |
| Raid-earned tokens that upgrade crafted equipment | [coa-profession-token](../coa-profession-token/SKILL.md) |
| Outdoor zone conversion or rescaling | [coa-zone-rescaling](../coa-zone-rescaling/SKILL.md) |
| Five-player dungeon conversion by zone | [coa-dungeon-rescale](../coa-dungeon-rescale/SKILL.md) |
| One reported bug or issue | `.agents/rules/defects.md`, systematic-debugging, then [gameplay-test](references/gameplay-test.md) for its regression |
| Issue queue, topic batch, triage table, resuming a batch | [issue-queue](references/issue-queue.md) and [batch-scheduling](references/batch-scheduling.md) |
| Gameplay scenario design or runtime validation | [gameplay-test](references/gameplay-test.md) |
| Expected behavior, missing values, Ascension facts | [sources](references/sources.md), [knowledge-mcp](references/knowledge-mcp.md) |
| Conformance rerun printed by the source stage | `docs/coa/class-conformance.md` 14.5, `apps/coa-gameplay-test/conformance/README.md` |
| PR title and description | [pr-description](references/pr-description.md) |
| Linux slot servers, Ghost e2e tests, client-visible symptoms | [guide-tooling](references/guide-tooling.md) |
| A change that replaces the server's Spell.dbc | "When Spell.dbc changes" below |

## Seed new worktrees from main

Create every new worktree with `tools/seed-worktree.sh`. Run it from the main checkout,
whose `build-main` it copies and relocates so the worktree builds incrementally. Do not
create worktrees, copy build directories or relocate them by hand.

```bash
tools/seed-worktree.sh --branch <type>/<short-name> origin/main ~/tmp/coa-<short-name>
tools/seed-worktree.sh <existing-branch> ~/tmp/coa-<short-name>
tools/seed-worktree.sh --help
```

- Put worktrees under `~/tmp` in a task-specific directory such as
  `~/tmp/coa-manastorm-leader-depth`.
- Start new work with `--branch <type>/<short-name> origin/main`; the script fetches
  `origin` first.
- Pass `--settings-from <main checkout settings file>` to write the worktree's
  `conf/verify-all.json` with its own build directory
  ([separate worktree settings](../../../docs/coa/verification.md#separate-worktrees)).
- The script stops when a build is running, when the main checkout's build has pending
  compiles for the target, or when it cannot validate Ninja's command hashes. Report that to
  the user and ask how to proceed; pass `--ignore-running` or `--allow-stale` only on their
  instruction.
- Its closing dry run is the build plan that "Before starting a build" requires: show the
  user the compile count and `<worktree>/build-main/seed-worktree-plan.txt`. Report a plan
  that amounts to a full rebuild before building.
- If the script fails partway, report the step and its output. Remove the partial worktree
  only with the user's approval.
- The worktree installs to the test server (`$COA_TEST_SERVER`, else `~/coa-test-server`)
  when it exists, so its worldserver reads the test server's configs and an install from the
  worktree cannot reach production. Without a test server the script warns that the worktree
  keeps the main build's install prefix; do not run `ninja install` in such a worktree.

## Deploy to the test server

For manual client testing, `tools/deploy-test.sh` (run inside the worktree) builds the
worktree's worldserver, points `SourceDirectory` in the test server's `etc/worldserver.conf`
at the worktree and installs the binary as `bin/worldserver`, keeping `bin/worldserver.prev`.
The user starts MySQL and the servers and logs in with the client; merging and production
deployment stay with the user.

- It builds, so the rules in "Before starting a build" apply: run it without `--yes` or show
  the user its plan first, and run it only when the user asks for a deployment.
- Never start the test MySQL, worldserver or authserver; the script prints the commands for
  the user. Starting the worldserver applies the worktree's pending SQL to the test
  databases permanently.
- It refuses while the test worldserver runs, while another build runs, when the build does
  not install to the test server, or when the test config's world or characters database is
  not on the test MySQL port. Report the refusal; do not work around it.
- It leaves the automated gameplay setup (`verify*.json`, `etc/modules/`) and `manual/` alone.

## When Spell.dbc changes

The optional pet spell patch (`patch-ZZZZ.MPQ`, from `modules/mod-coa-pet-battles`) is a full copy of the server's
`data/dbc/Spell.dbc` with the generated pet ability spells appended, and its marker spell names that file's sha256.
Any change that replaces the server's Spell.dbc (a CoA client update, a realm release, a DBC patch) makes it stale:
the server logs `Pet ability spells disabled: ... regenerate the pet spells`, everyone sees the borrowed spell names
again, and players with the old patch are told it is out of date. Battles and allies keep working.

After such a change, in the module repository (`client/README.md` has the details):

1. Regenerate the spells into a new module update:
   `tools/pet_data/pet_spells.py sql --defaults-file <mysql cnf> --dbc <server data>/dbc
   --out data/sql/db-world/rev_<date>_NN_coa_pet_ability_spells.sql`. Existing ids stay, new ones are appended.
2. Repackage the patch from that SQL: `tools/pet_data/package_pet_spells.py --base-dbc <server data>/dbc/Spell.dbc
   --sql <new file> --output patch-ZZZZ.MPQ`. The name must still sort after every CoA patch in the client's `Data/`
   (today `patch-ZZZLFG.MPQ`); rename it if a later CoA patch would load after it.
3. Publish the new patch with the release. Patched players also need the current
   `client/AddOns/wotlk_petbattle/Battle.lua`, which answers the server's patch check.

## Before starting a build

Cap compilation at two parallel jobs unless the user explicitly authorizes more. Pass
`--jobs 2` to `verify_all.py` when it runs the build stage, and `-j 2` to Ninja, or use a
lower job limit.

Check the build host for active builds immediately before each build launch, including a
`verify_all.py` invocation that selects the build stage. Check across worktrees and build
directories. If the shell is sandboxed, use a host-visible process check so builds outside
the sandbox are visible.

If a build is running, tell the user which build and directory you found, where identifiable,
and ask whether to wait, skip the new build, or proceed concurrently. Wait for their answer
before starting another build. Leave the existing build running unless the user asks to stop
it. The build-directory ownership rules in `.agents/rules/git-safety.md` still apply.

Before launching any build, use the build tool's dry run or equivalent to list the C++
source files scheduled for compilation for the selected worktree, build directory and
targets. Include the file count and full paths relative to the worktree. If the list is
long, share it as a file. For unity builds, identify the generated compilation units and
the original source files they include.

Show the list to the user and wait for explicit confirmation before executing that build.
If the planned files or targets change, show the updated list and request confirmation
again. If the plan cannot list the files reliably, explain why and wait for the user's
direction.

## Proof ladder

Choose the cheapest proof that can distinguish the fixed behavior from the reported failure:

1. **Gameplay scenario** (`apps/coa-gameplay-test`, run through `verify_all.py`) — the default. Proves the
   server's own numbers: damage and healing, effect values, modifiers, cast time, power cost, auras, cooldowns,
   talents, pets, loot, quest steps. Cannot see packets, movement, relogs or anything the client renders.
2. **Harness or unit test** (`apps/coa-tests`, `src/test`) through `verify_all.py --stages harness|unit`.
3. **Ghost e2e test** (guide tooling) — what a real session receives: packets, authentication, movement,
   experience, LFG, duels, area triggers, relogs, several actors.
4. **Client check** (guide tooling) — only what is displayed: tooltip text, which unit shows an aura, icons, UI
   errors. A technical failure there is inconclusive, never "not reproduced".
5. **Source and data analysis** with exact manual steps, written in the PR as not automated.

A symptom on both sides is proved on both; a disagreement between server value and client display is itself the
finding. When a needed proof tool is unavailable, report the gap instead of substituting a weaker claim.

## Delegation

For parallel work (`superpowers:dispatching-parallel-agents`, `subagent-driven-development`), the controller keeps
decisions, GitHub writes, commits, pushes, builds and `verify_all.py` runs. Each dispatch prompt names:

- the report file `.agents/plans/<task>/<issue-or-topic>.md` for full findings, and a return cap of 15 lines
  (10 for a reviewer: verdict, counts by severity, one line per important finding);
- the worktree path and branch, and that every other path is forbidden (`.agents/rules/git-safety.md`);
- that investigators never build or run `verify_all.py`;
- that the agent fixes only what the issue reports, and that `Fixes #N` belongs only on a proved commit;
- the issue text and known harness limits, because the agent starts cold.
