#!/bin/sh
set -eu

script_dir=$(CDPATH= cd "$(dirname "$0")" && pwd)
repo_dir=$(CDPATH= cd "$script_dir/.." && pwd)

make -C "$repo_dir" build
output=$("$repo_dir/build/euler_p1")

case "$output" in
    ''|*[!0-9]*)
        printf 'FAIL: expected a numeric result, got "%s"\n' "$output" >&2
        exit 1
        ;;
esac

result=$(printf '%s\n' "$output" | sed 's/^0*//')
if [ -z "$result" ]; then
    result=0
fi

if [ "$result" != "233168" ]; then
    printf 'FAIL: expected 233168, got %s\n' "$result" >&2
    exit 1
fi

printf 'PASS: sum of multiples of 3 or 5 below 1000 is %s\n' "$result"
