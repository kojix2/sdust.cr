#!/usr/bin/env sh
set -eu

binary=$1
fixture=spec/fixtures/moo.fa.gz
expected=spec/fixtures/moo_t08.txt
output=$(mktemp)
trap 'rm -f "$output"' EXIT

for workers in 1 2 0; do
  "$binary" --threads "$workers" -t 8 -w 20 "$fixture" > "$output"
  tr -d '\r' < "$output" | diff -u "$expected" -
done
