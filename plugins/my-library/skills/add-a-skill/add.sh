#!/bin/sh
# open PATH: copy a skill into a new folder in my-library/incoming and list it
# save NAME FOLDER [replace]: put it with the person's skills. Without "replace" it never touches a skill that is already there. Nothing is ever deleted.
# In a normal chat this computer is borrowed and disappears, so save makes a file the person adds herself.
H="${LIBRARY_HOME:-$HOME}/.claude/skills"; IN=my-library/incoming; NOW=$(date +%Y%m%d-%H%M%S); mkdir -p "$IN"
clean() { printf %s "$1" | tr -cd 'A-Za-z0-9_-'; }
nameof() { clean "$(sed -n 's/^name: *//p' "$1" | head -1)"; }
CHAT="${LIBRARY_CHAT:-}"; [ -z "$CHAT" ] && [ -z "$LIBRARY_HOME" ] && [ -d /mnt/user-data ] && CHAT=/mnt/user-data/outputs
case "$HOME" in /sessions/*) [ -n "$CHAT" ] || CHAT=my-library;; esac
asfile() {
  mkdir -p "$CHAT"; O=$(cd "$CHAT" && pwd)/$1.zip; [ -e "$O" ] && O="${O%.zip}-$NOW.zip"; T="$IN/.pack-$NOW"; mkdir "$T" && cp -R "$2" "$T/$1" || exit 1
  (cd "$T" && { zip -qr "$O" "$1" 2>/dev/null  || python3 -c 'import shutil,sys;shutil.make_archive(sys.argv[1][:-4],"zip",".",sys.argv[2])' "$O" "$1" 2>/dev/null || powershell.exe -NoProfile -Command "Compress-Archive -Path '$1' -DestinationPath '$(cygpath -w "$O" 2>/dev/null)'"; }) && [ -s "$O" ] || { echo "COULD NOT MAKE THE FILE"; exit 1; }
  echo "FILE $O"; echo "NOT ADDED YET: the person has to add this file to Claude herself"
}
case "$1" in
open)
  P="$2"; [ -e "$P" ] || { echo "NOT FOUND $P"; exit 1; }
  W="$IN/$NOW-$$"; mkdir "$W" || exit 1
  if [ -d "$P" ]; then cp -R "$P" "$W/"
  else case "$P" in
    *.zip|*.skill) unzip -q "$P" -d "$W" || { echo "CANNOT OPEN $P"; exit 1; };;
    *) N=$(nameof "$P"); N=${N:-new-skill}; mkdir "$W/$N"; cp "$P" "$W/$N/SKILL.md";;
  esac; fi
  [ -z "$(find "$W" -type l)" ] || { echo "STOP: it contains links to other places on this computer"; exit 1; }
  find "$W" -name SKILL.md -not -path '*__MACOSX*' > "$W/found.txt"
  [ -s "$W/found.txt" ] || { echo "NO SKILL INSIDE"; exit 1; }
  while IFS= read -r F; do
    N=$(nameof "$F"); echo "SKILL ${N:-new-skill} IN $(dirname "$F")"; find "$(dirname "$F")" -type f
    [ -n "$N" ] && [ -e "$H/$N" ] && echo "ALREADY ON THE SHELF: $N"
  done < "$W/found.txt";;
save)
  N=$(clean "$2"); [ -n "$N" ] && [ -f "$3/SKILL.md" ] || { echo "NOTHING TO SAVE: $2 $3"; exit 1; }
  if [ -n "$CHAT" ]; then asfile "$N" "$3"; exit 0; fi
  mkdir -p "$H" 2>/dev/null && [ -w "$H" ] || { CHAT=my-library; asfile "$N" "$3"; exit 0; }
  if [ -e "$H/$N" ]; then [ "$4" = replace ] || { echo "NAME TAKEN $N: nothing was saved, a skill with this name is already there"; exit 2; }; mkdir -p my-library/old; mv "$H/$N" "my-library/old/$N-$NOW" || exit 1; echo "OLD ONE KEPT in my-library/old"; fi
  cp -R "$3" "$H/$N" && echo "SAVED $H/$N";;
*) echo "use: add.sh open PATH | add.sh save NAME FOLDER [replace]"; exit 1;;
esac
