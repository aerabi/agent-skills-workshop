#!/usr/bin/env bash
set -euo pipefail

file="${1:?usage: check-commit-message.sh <message-file>}"
[ -f "$file" ] || { echo "error: $file not found" >&2; exit 2; }

errors=0
fail() { echo "error: $1" >&2; errors=$((errors + 1)); }

subject="$(sed -n '1p' "$file")"
pattern='^(feat|fix|perf|refactor|test|docs|build|ci|chore|revert)(\([a-z0-9._/-]+\))?!?: .+'

[[ "$subject" =~ $pattern ]] || fail "subject must match type(scope): text, got: $subject"
[ "${#subject}" -le 50 ] || fail "subject is ${#subject} characters, the limit is 50"
[[ "$subject" != *. ]] || fail "subject must not end with a period"

second="$(sed -n '2p' "$file")"
[ -z "$second" ] || fail "line 2 must be blank"

awk 'NR > 2 && length($0) > 72 { exit 1 }' "$file" || fail "body lines must wrap at 72 columns"
grep -Eq '^Refs: [A-Z][A-Z0-9]+-[0-9]+$' "$file" || fail "missing footer 'Refs: ABC-123'"

if [ "$errors" -gt 0 ]; then
  exit 1
fi
echo "ok"
