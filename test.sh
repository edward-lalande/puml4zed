#!/bin/sh
# Runs the real task command with a stub `zed`. Needs plantuml and python3.
set -eu
root=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/bin" "$tmp/a dir"
printf '#!/bin/sh\nshift\nprintf "%%s\\n" "$@" > "%s/opened"\n' "$tmp" > "$tmp/bin/zed"
chmod +x "$tmp/bin/zed"
cmd=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))[0]["command"])' "$root/languages/plantuml/tasks.json")
run() { ZED_FILE="$1" ZED_DIRNAME=$(dirname "$1") ZED_STEM=$(basename "$1" .puml) TMPDIR="$tmp/out" PATH="$tmp/bin:$PATH" sh -c "$cmd"; }

{ cat "$root/example.puml"; printf '@startuml second\nA -> B\n@enduml\n'; } > "$tmp/a dir/two.puml"
run "$tmp/a dir/two.puml"
[ "$(wc -l < "$tmp/opened")" -eq 2 ]
while read -r f; do file "$f" | grep -q 'PNG image'; done < "$tmp/opened"

echo hello > "$tmp/none.puml"
! run "$tmp/none.puml" 2>/dev/null || exit 1

printf '@startuml\nA -> B\nnot valid !!\n@enduml\n' > "$tmp/bad.puml"
rm "$tmp/opened"
! run "$tmp/bad.puml" 2>/dev/null || exit 1
[ -s "$tmp/opened" ] # the error image is still shown
echo OK
