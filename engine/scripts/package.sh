#!/usr/bin/env bash
source "$(dirname -- "$0")/common.sh"
[[ $# == 2 ]] || die 'usage: package.sh <identity.json> <release-directory>'
assert_clean_builder
# The build directory of the ABI the build identity records.
OUT=$(python3 -c 'import json,sys; sys.path.insert(0, sys.argv[2]); import hosts
print(hosts.android_abi(json.load(open(sys.argv[1])).get("abi", hosts.DEFAULT_ABI))["out"])' \
  "$1" "$BUILDER_REPO/engine/scripts")
python3 "$BUILDER_REPO/engine/scripts/artifacts.py" package \
  --build-dir "$ENGINE_SRC/$OUT" --identity "$1" --out "$2"
