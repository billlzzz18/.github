#!/bin/sh
# รัน: sh configs/hooks/test.sh
h="$(dirname "$0")/block-local-cargo.sh"; bad=0
t() { printf '{"tool_name":"Bash","tool_input":{"command":"%s"}}' "$2" | sh "$h" 2>/dev/null; r=$?; [ "$r" = "$1" ] || { echo "FAIL want=$1 got=$r: $2"; bad=1; }; }
t 2 'cargo build --release'
t 2 'cd app && cargo test'
t 2 'cargo +nightly check'
t 2 'cargo clippy'
t 0 'cargo fmt --all'
t 0 'git commit -m add-cargo-build-docs'
t 0 'rg cargo build.rs'
t 0 'cargo build-docs-helper'
[ $bad = 0 ] && echo ok
exit $bad
