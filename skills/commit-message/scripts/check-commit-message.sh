#!/usr/bin/env bash
set -euo pipefail

file="${1:?usage: check-commit-message.sh <message-file>}"
[ -f "$file" ] || { echo "error: $file not found" >&2; exit 2; }

errors=0
fail() { echo "error: $1" >&2; errors=$((errors + 1)); }

codes='rewind|boom|lock|bug|sparkles|zap|recycle|white_check_mark|memo|green_heart|construction_worker|arrow_up|heavy_plus_sign|heavy_minus_sign|package|hammer|wrench|truck|fire|art|alembic|bookmark'
pattern="^:(${codes}):(\\([a-z0-9._/-]+\\):)? .+"

subject="$(sed -n '1p' "$file")"

if [[ ! "$subject" =~ $pattern ]]; then
  fail "subject must look like ':sparkles:(scope): text' or ':sparkles: text' using an emoji from references/gitmoji.md, got: $subject"
fi

text="$(printf '%s' "$subject" | sed -E "s/^:[a-z_]+:(\\([^)]*\\):)? ?//")"
[ "${#text}" -le 50 ] || fail "subject text is ${#text} characters, the limit is 50"
[[ "$subject" != *. ]] || fail "subject must not end with a period"

if [ "$(wc -l < "$file")" -gt 1 ]; then
  second="$(sed -n '2p' "$file")"
  [ -z "$second" ] || fail "line 2 must be blank"
fi

awk 'NR > 2 && length($0) > 72 { exit 1 }' "$file" || fail "body lines must wrap at 72 columns"

if [ "$errors" -gt 0 ]; then
  exit 1
fi
echo "ok"
