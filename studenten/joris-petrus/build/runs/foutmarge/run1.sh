#!/bin/bash
cd "$(dirname "$0")"
v=$1; r=$2; t=$3
if [ "$v" = v2 ]; then { cat v2-head.txt; printf '\n<review>\n'; cat rev/$t.txt; printf '\n</review>\n'; } > in/$v-$t.txt
else { cat v1-head.txt; printf '\n<review>\n'; sed '2s/^/Review: /' rev/$t.txt; printf '\n</review>\n'; } > in/$v-$t.txt; fi
claude -p "$(cat in/$v-$t.txt)" --model claude-haiku-5-5 --tools "" > out/$v-r$r-$t.txt 2>&1
