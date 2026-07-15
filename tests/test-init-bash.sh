#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"
INIT_SCRIPT="$REPO_ROOT/scripts/init-vault.sh"

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

assert_dir() {
  [[ -d "$1" ]] || fail "missing directory: $1"
}

assert_file() {
  [[ -f "$1" ]] || fail "missing file: $1"
}

assert_contains() {
  local file="$1"
  local expected="$2"
  grep -Fq -- "$expected" "$file" || fail "expected '$expected' in $file"
}

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

empty="$tmp/empty"
mkdir -p "$empty"
(cd "$empty" && "$INIT_SCRIPT" >/dev/null)
assert_dir "$empty/Knowledge"
assert_file "$empty/Knowledge/README.md"
assert_file "$empty/Knowledge/index.md"

vault="$tmp/Knowledge"
"$INIT_SCRIPT" "$vault" >/dev/null

for directory in \
  "00 Inbox" \
  "01 Journal" \
  "02 Projects" \
  "03 Concepts" \
  "04 Playbooks" \
  "05 Decisions" \
  "06 Observatory" \
  "07 References" \
  "09 Archive" \
  "99 Templates"; do
  assert_dir "$vault/$directory"
done

assert_file "$vault/README.md"
assert_file "$vault/index.md"
assert_file "$vault/99 Templates/journal.md"
assert_file "$vault/99 Templates/decision.md"
assert_file "$vault/99 Templates/playbook.md"

printf 'custom readme\n' > "$vault/README.md"
printf 'custom journal\n' > "$vault/99 Templates/journal.md"
"$INIT_SCRIPT" "$vault" >/dev/null

assert_contains "$vault/README.md" "custom readme"
assert_contains "$vault/99 Templates/journal.md" "custom journal"

if command -v git >/dev/null 2>&1; then
  assert_dir "$vault/.git"
fi

bad_target="$tmp/not-a-directory"
printf 'occupied\n' > "$bad_target"
if "$INIT_SCRIPT" "$bad_target" >/tmp/knowledgevault-bash-test.out 2>/tmp/knowledgevault-bash-test.err; then
  fail "script succeeded for file target"
fi
assert_contains "/tmp/knowledgevault-bash-test.err" "target exists and is not a directory"

printf 'ok: bash init tests passed\n'
