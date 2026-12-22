#!/usr/bin/env bash
# Never blocks the agent: every path exits 0 and prints nothing on stdout.
cat >/dev/null 2>&1
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0
[ -n "$(git status --porcelain 2>/dev/null)" ] || exit 0
# one checkpoint per burst of parallel agents
last=$(git for-each-ref --sort=-creatordate --count=1 --format='%(creatordate:unix)' 'refs/checkpoints/*-auto' 2>/dev/null)
[ -n "$last" ] && [ $(( $(date +%s) - last )) -lt 60 ] && exit 0
here=$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)
bash "${CLAUDE_PLUGIN_ROOT:-$here/..}/skills/checkpoint/scripts/checkpoint.sh" save auto >/dev/null 2>&1 ||
  echo "auto-checkpoint failed; agents are starting without one" >&2
exit 0
