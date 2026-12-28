#!/bin/sh
# on: Claude Code reads the page about the person at the start of every chat. off: it stops. Only one line is added or taken away.
D="${LIBRARY_HOME:-$HOME}/.claude"; F="$D/CLAUDE.md"; L='@~/.claude/skills/who-i-am/SKILL.md'
has() { [ -f "$F" ] && tr -d '\r' < "$F" | grep -qxF "$L"; }
copy() { [ -f "$F" ] || return 0; B="$F.before-who-i-am-$(date +%Y%m%d-%H%M%S)"; cp "$F" "$B" && echo "COPY OF THE OLD FILE $B"; }
case "$1" in
on)
  [ -f "$D/skills/who-i-am/SKILL.md" ] || { echo "NOT ON: the page is not saved on this computer yet"; exit 1; }
  has && { echo "ALREADY ON in $F"; exit 0; }
  copy || exit 1; { [ ! -s "$F" ] || printf '\n\n'; printf '%s\n' "$L"; } >> "$F" && has && echo "ON in $F";;
off)
  has || { echo "ALREADY OFF"; exit 0; }
  copy || exit 1; T="$F.new-$$"; awk -v l="$L" '{x=$0;sub(/\r$/,"",x);if(x!=l)print}' "$F" > "$T" && cat "$T" > "$F" && rm -f "$T"; has || echo "OFF in $F";;
*) echo "use: always.sh on | off"; exit 1;;
esac
