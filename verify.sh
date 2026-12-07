#!/bin/sh
set -eu
version=$(cat version.txt)
test "$(cat changed.txt)" = "changed-$version"
case "$version" in
  v1) test "$(cat removed.txt)" = "removed-v1"; test ! -e added.txt ;;
  v2) test "$(cat added.txt)" = "added-v2"; test ! -e removed.txt ;;
  *) exit 1 ;;
esac
grep -F "fixture-$version" index.html >/dev/null
printf 'GHA_1205_SNAPSHOT_%s_OK\n' "$version"

test "$(cat webhook-proof.txt)" = "bound-main-03"
printf "GHA_WEBHOOK_20261207_bound-main-03_OK\n"
