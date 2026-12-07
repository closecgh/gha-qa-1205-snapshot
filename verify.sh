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
test "$(cat full-proof.txt)" = "reconnected-main"
printf 'GHA_FULL_20261207_reconnected-main_%s_OK\n' "$version"
