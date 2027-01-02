#!/usr/bin/env bash
set -euo pipefail

script="$(dirname "$0")/check_file.sh"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0

touch "$tmp/empty.txt"
mkdir "$tmp/folder"
echo "data" > "$tmp/my file.txt"

expect() {
	local want="$1" name="$2" rc=0
	shift 2
	"$@" > /dev/null 2>&1 || rc=$?
	if [[ "$rc" -eq "$want" ]]; then
		echo "PASS: $name"
	else
		echo "FAIL: $name (expected $want, got $rc)"
		fails=$((fails + 1))
	fi
}

expect 2 "no argument" "$script"
expect 2 "two arguments" "$script" a b
expect 1 "missing file" "$script" "$tmp/missing.txt"
expect 1 "empty file" "$script" "$tmp/empty.txt"
expect 1 "folder" "$script" "$tmp/folder"
expect 0 "file with space" "$script" "$tmp/my file.txt"

if [[ "$fails" -gt 0 ]]; then
	echo "$fails case(s) failed"
	exit 1
fi
echo "All cases passed"
