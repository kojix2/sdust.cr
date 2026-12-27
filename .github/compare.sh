#!/usr/bin/env bash
set -eu
make -C sdust CFLAGS="-O2 -std=gnu99"
./sdust/sdust -t 8 -w 20 spec/fixtures/moo.fa.gz > original_sdust.out
./bin/sdust -t 8 -w 20 spec/fixtures/moo.fa.gz > crystal_sdust.out
diff -u <(tr -d '\r' < original_sdust.out) <(tr -d '\r' < crystal_sdust.out)
