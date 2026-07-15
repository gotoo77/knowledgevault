#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE_DIR="$REPO_ROOT/vault-templates"
TARGET="${1:-Knowledge}"

log() {
  printf '%s\n' "$*"
}

warn() {
  printf 'warning: %s\n' "$*" >&2
}

fail() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

copy_if_missing() {
  local source="$1"
  local destination="$2"

  if [[ -e "$destination" ]]; then
    log "kept existing $destination"
    return 0
  fi

  mkdir -p "$(dirname "$destination")"
  cp "$source" "$destination"
  log "created $destination"
}

if [[ ! -d "$SOURCE_DIR" ]]; then
  fail "template directory not found: $SOURCE_DIR"
fi

if [[ -e "$TARGET" && ! -d "$TARGET" ]]; then
  fail "target exists and is not a directory: $TARGET"
fi

mkdir -p "$TARGET"

directories=(
  "00 Inbox"
  "01 Journal"
  "02 Projects"
  "03 Concepts"
  "04 Playbooks"
  "05 Decisions"
  "06 Observatory"
  "07 References"
  "09 Archive"
  "99 Templates"
)

for directory in "${directories[@]}"; do
  mkdir -p "$TARGET/$directory"
done

copy_if_missing "$SOURCE_DIR/README.md" "$TARGET/README.md"
copy_if_missing "$SOURCE_DIR/index.md" "$TARGET/index.md"
copy_if_missing "$SOURCE_DIR/.gitignore" "$TARGET/.gitignore"
copy_if_missing "$SOURCE_DIR/.knowledge-vault.yml" "$TARGET/.knowledge-vault.yml"

while IFS= read -r -d '' template; do
  relative="${template#"$SOURCE_DIR/"}"
  copy_if_missing "$template" "$TARGET/$relative"
done < <(find "$SOURCE_DIR/99 Templates" -type f -print0)

if [[ -d "$TARGET/.git" ]]; then
  log "git already initialized in $TARGET"
elif command -v git >/dev/null 2>&1; then
  git -C "$TARGET" init -q >/dev/null
  log "initialized git in $TARGET"
else
  warn "git command not found; vault created without git repository"
fi

log "vault ready: $TARGET"
