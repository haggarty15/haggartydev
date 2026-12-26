#!/usr/bin/env bash
# PreToolUse hook: exit 2 blocks the command and shows the reason to Claude.
# A guard against accidents, not a security boundary.
command=$(python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))') || exit 0

block() { echo "Blocked by validate-bash.sh: $1" >&2; exit 2; }

grep -Eq 'git[[:space:]]+push[^;&|]*[[:space:]](--force|-f)([[:space:]]|$)' <<<"$command" && block "force push (use --force-with-lease)"
grep -Eq 'git[[:space:]]+reset[^;&|]*--hard' <<<"$command" && block "git reset --hard discards uncommitted work"
grep -Eq 'rm[[:space:]]+-(rf|fr)[[:space:]]+(/|~|\.)/?([[:space:]]|$)' <<<"$command" && block "recursive delete of /, ~ or ."
exit 0
