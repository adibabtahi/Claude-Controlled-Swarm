#!/usr/bin/env bash
# save | list | diff <name> | restore <name>
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

save() {
  local label name tmp tree commit parent=()
  label=$(printf '%s' "${1:-manual}" | tr -c 'A-Za-z0-9_-' '-')
  name="$(date +%Y%m%d-%H%M%S)-$$-$RANDOM-$label"
  tmp=$(mktemp -d)
  # a throwaway index, so the real staging area is never touched
  cp "$(git rev-parse --git-path index)" "$tmp/index" 2>/dev/null || true
  GIT_INDEX_FILE="$tmp/index" git add -A
  tree=$(GIT_INDEX_FILE="$tmp/index" git write-tree)
  rm -rf "$tmp"
  if git rev-parse -q --verify HEAD >/dev/null; then parent=(-p HEAD); fi
  commit=$(git -c user.name=checkpoint -c user.email=checkpoint@local \
    commit-tree "$tree" ${parent[@]+"${parent[@]}"} -m "$label")
  git update-ref "refs/checkpoints/$name" "$commit"
  echo "saved $name"
}

need() {
  git rev-parse -q --verify "refs/checkpoints/${1:?name required}" >/dev/null ||
    { echo "no checkpoint named $1" >&2; exit 1; }
}

case "${1:-}" in
  save) save "${2:-}" ;;
  list) git for-each-ref --sort=-creatordate --format='%(refname:lstrip=2)' refs/checkpoints ;;
  diff)
    need "${2:-}"
    now=$(save diff-temp | awk '{print $2}')
    git diff --stat "refs/checkpoints/$2" "refs/checkpoints/$now"
    git update-ref -d "refs/checkpoints/$now" ;;
  restore)
    need "${2:-}"
    save before-restore
    git restore --source="refs/checkpoints/$2" --worktree -- .
    echo "restored $2" ;;
  *) echo "usage: checkpoint.sh save [label] | list | diff <name> | restore <name>" >&2; exit 2 ;;
esac
