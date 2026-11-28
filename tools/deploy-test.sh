#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)

usage() {
    cat <<'EOF'
Usage: tools/deploy-test.sh [options]

Builds the current worktree's worldserver incrementally, points the test
server's SourceDirectory at the worktree and installs the binary into the
test server's bin/. It never starts MySQL, the worldserver or the authserver.

Options:
  --test-server DIR  test server (default: $COA_TEST_SERVER, else ~/coa-test-server)
  --build NAME       build directory in the worktree (default: build-main)
  --jobs N           parallel build jobs (default: 2)
  --yes              build and deploy without asking
  --ignore-running   continue while other builds are running
  -h, --help         show this help

The build must install to the test server (tools/seed-worktree.sh sets that up).
The test server's etc/worldserver.conf must keep its world and characters
databases on the MySQL port in bin/start-mysql and leave login database
updates off in Updates.EnableDatabases.
EOF
}

die() { echo "deploy-test: $*" >&2; exit 1; }
step() { echo "==> $*"; }
helper() { python3 -B "$script_dir/deploy_test.py" "$@"; }

test_server="${COA_TEST_SERVER:-$HOME/coa-test-server}"
build_name="build-main"
jobs=2
assume_yes=0
ignore_running=0

while [ $# -gt 0 ]; do
    case "$1" in
        --test-server) test_server="$2"; shift 2 ;;
        --build) build_name="$2"; shift 2 ;;
        --jobs) jobs="$2"; shift 2 ;;
        --yes) assume_yes=1; shift ;;
        --ignore-running) ignore_running=1; shift ;;
        -h|--help) usage; exit 0 ;;
        *) die "unknown argument $1 (see --help)" ;;
    esac
done

[[ "$jobs" =~ ^[1-9][0-9]*$ ]] || die "--jobs must be a positive number"
worktree=$(git rev-parse --show-toplevel 2>/dev/null) || die "run this inside a worktree"
worktree=$(cd "$worktree" && pwd -P)
[ -d "$test_server" ] || die "test server $test_server not found"
test_server=$(cd "$test_server" && pwd -P)
build="$worktree/$build_name"
config="$test_server/etc/worldserver.conf"
start_mysql="$test_server/bin/start-mysql"
deployed="$test_server/bin/worldserver"

[ -f "$build/build.ninja" ] || die "$build is not a Ninja build directory"
[ -f "$config" ] || die "$config not found"
[ -f "$start_mysql" ] || die "$start_mysql not found"
for tool in git ninja python3; do command -v "$tool" >/dev/null || die "$tool not found"; done

step "checking that $build installs to the test server"
prefix=$(sed -n 's/^CMAKE_INSTALL_PREFIX:[A-Z]*=//p' "$build/CMakeCache.txt")
if [ "$(realpath -m -- "$prefix")" != "$test_server" ]; then
    die "$build installs to $prefix, not the test server $test_server; reseed the worktree with" \
        "tools/seed-worktree.sh or reconfigure it with -DCMAKE_INSTALL_PREFIX=$test_server"
fi

check_not_running() {
    local pids
    if ! pids=$(helper running "$deployed"); then
        die "the test worldserver is running (pid $(echo $pids | tr ' ' ',')); stop it before deploying"
    fi
}

step "checking that no worldserver runs from $deployed"
check_not_running

running=$( (pgrep -a -x 'ninja|cc1plus|cc1|make'; pgrep -af 'cmake --build') || true)
if [ -n "$running" ]; then
    echo "$running" >&2
    [ "$ignore_running" -eq 1 ] || die "builds are running (see above); rerun with --ignore-running to continue"
fi

step "checking $config"
helper check-config "$config" "$start_mysql"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

step "planning the worldserver build in $build"
cp "$build/build.ninja" "$work/plan.ninja"
ninja -C "$build" -f "$work/plan.ninja" -n worldserver > "$work/plan.txt" 2> "$work/plan.err" || {
    cat "$work/plan.err" >&2
    die "dry run failed"
}
grep -E 'Building CXX object|Building C object' "$work/plan.txt" | sed -E 's/.*Building C(XX)? object /  /' || true
count=$(grep -c -E 'Building CXX object|Building C object' "$work/plan.txt" || true)
echo "compiles:      $count"

if [ "$assume_yes" -eq 0 ]; then
    [ -t 0 ] || die "not a terminal; rerun with --yes to build and deploy"
    read -r -p "Build $count files with $jobs jobs and deploy to $test_server? [y/N] " answer
    [[ "$answer" =~ ^[Yy]$ ]] || die "cancelled"
fi

step "building worldserver"
ninja -C "$build" -j "$jobs" worldserver

built=$(ninja -C "$build" -t query worldserver | awk '/input: phony/{getline; print $1; exit}')
built="$build/${built:-worldserver}"
[ -x "$built" ] || die "built worldserver not found at $built"

step "checking that $built reads its default configuration from $test_server/etc"
helper check-conf-dir "$built" "$test_server"

check_not_running

step "pointing the test server at $worktree"
helper set-source "$config" "$worktree"

step "installing $built"
helper install "$built" "$deployed"

revision=$(git -C "$worktree" rev-parse --short HEAD)
[ -n "$(git -C "$worktree" status --porcelain --untracked-files=no)" ] && revision+=" (with uncommitted changes)"
echo
echo "deployed:      $revision from $worktree"
echo "binary:        $deployed (previous: $deployed.prev)"
echo "config:        $config"
echo
echo "Starting the worldserver applies the worktree's pending SQL to the test databases permanently."
echo "Start the test server with:"
echo "  $start_mysql"
echo "  cd $test_server/bin && ./worldserver"
echo "Roll back with: mv $deployed.prev $deployed"
