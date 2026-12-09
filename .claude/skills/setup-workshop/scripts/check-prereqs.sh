#!/usr/bin/env bash
set -u

missing_required=0

version_of() {
  "$@" 2>/dev/null | head -n 1 | grep -oE '[0-9]+(\.[0-9]+){1,2}' | head -n 1
}

at_least() {
  local have="$1" want="$2"
  [ "$(printf '%s\n%s\n' "$want" "$have" | sort -V | head -n 1)" = "$want" ]
}

report() {
  printf '%-9s %-10s %-10s %s\n' "$1" "$2" "$3" "$4"
}

check() {
  local needed="$1" name="$2" minimum="$3" cmd="$4"
  shift 4
  if ! command -v "$cmd" >/dev/null 2>&1; then
    if [ "$needed" = required ]; then
      report MISSING "$name" - "required, needs $minimum or newer"
      missing_required=1
    else
      report SKIPPED "$name" - "optional, needs $minimum or newer"
    fi
    return
  fi
  local have
  have="$(version_of "$@")"
  if [ -z "$have" ]; then
    report UNKNOWN "$name" - "found $cmd but could not read its version"
    [ "$needed" = required ] && missing_required=1
    return
  fi
  if at_least "$have" "$minimum"; then
    report OK "$name" "$have" "$needed"
  else
    report OLD "$name" "$have" "$needed, needs $minimum or newer"
    [ "$needed" = required ] && missing_required=1
  fi
}

echo "System: $(uname -s) $(uname -m)"
echo "Package managers found:$(for pm in brew apt-get dnf winget choco scoop; do command -v "$pm" >/dev/null 2>&1 && printf ' %s' "$pm"; done)"
echo
report STATUS TOOL VERSION NOTE

check required git 2.0 git git --version
check required node 22.20 node node --version
check required npx 10.0 npx npx --version
check optional gh 2.90.0 gh gh --version

py=""
for candidate in python3 python; do
  command -v "$candidate" >/dev/null 2>&1 && py="$candidate" && break
done
check optional python 3.11 "${py:-python3}" "${py:-python3}" --version

echo
if [ "$missing_required" -eq 0 ]; then
  echo "All required tools are ready."
else
  echo "Some required tools are missing or too old."
  exit 1
fi
