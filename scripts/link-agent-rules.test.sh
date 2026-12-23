#!/bin/sh
# รัน: sh scripts/link-agent-rules.test.sh
set -eu
dir="$(cd "$(dirname "$0")" && pwd)"
h="$(mktemp -d)"
trap 'rm -rf "$h"' EXIT
mkdir -p "$h/.gemini" "$h/.hermes"
echo mine > "$h/.gemini/GEMINI.md"
echo soul > "$h/.hermes/SOUL.md"
run() { HOME="$h" CODEX_HOME= HERMES_HOME= sh "$dir/link-agent-rules.sh" >/dev/null; }
run
run
[ -L "$h/.claude/CLAUDE.md" ] && [ -L "$h/.codex/AGENTS.md" ]
[ -f "$h/.claude/commands/issue.md" ] && [ -f "$h/.agent-rules/docs/design.md" ]
head -1 "$h/.gemini/GEMINI.md" | grep -qx mine
[ "$(grep -c AGENTS.md "$h/.gemini/GEMINI.md")" = 1 ]
[ "$(grep -c AGENTS.md "$h/.hermes/SOUL.md")" = 1 ]
echo ok
