#!/bin/sh
# lists every skill into my-library/list.txt: id, path, kind (kit, gift, own or plug) and plugin, with tabs between
# "find.sh all" also takes plugins that the settings say are switched off
HERE=$(cd "$(dirname "$0")" && pwd); H="${LIBRARY_HOME:-$HOME}"; T=$(printf '\t'); L=my-library; me=""; mkdir -p $L/data; : > $L/.raw
KITS="about-me make-a-skill fix-my-skill clear-my-head plan-my-week write-in-my-voice check-this"
for id in $KITS; do echo "$id$T$HERE/../$id/SKILL.md${T}kit$T" >> $L/.raw; done
add() { # path, kind, plugin
  [ -f "$1" ] || return 0
  d=${1%/SKILL.md}; id=${d##*/}
  case "$id" in build-my-library|add-a-skill|my-skill-library) return 0;; esac
  [ "$id" = who-i-am ] && { me=1; return 0; }
  case " $KITS " in *" $id "*) [ "$2" = own ] && cmp -s "$1" "$HERE/../$id/SKILL.md" && return 0;; esac
  k=$2; [ -f "$d/library.json" ] && k=gift
  printf '%s\t%s\t%s\t%s\n' "$id" "$1" "$k" "$3" >> $L/.raw
}
# 0. skills from the videos: they arrive inside this library, each with its own card (library.json)
for f in "$HERE"/../*/SKILL.md; do [ -f "${f%/SKILL.md}/library.json" ] && add "$f" gift ""; done
# 1. the person's own skills
M="${LIBRARY_MNT:-/mnt/skills}"; [ -n "$LIBRARY_HOME" ] && [ -z "$LIBRARY_MNT" ] && M=/none
for d in "$H/.claude/skills" "./.claude/skills" "$M"/*; do
  [ -d "$d" ] || continue
  case "$d" in "$M/public"|"$M/examples"|"$M/private") continue;; esac
  for f in "$d"/*/SKILL.md "$d"/*/skills/*/SKILL.md; do add "$f" own ""; done
done
# 2. skills inside plugins
P="$H/.claude/plugins"; off=""; S="$H/.claude/settings.json"
{ [ -f "$P/installed_plugins.json" ] && sed -n 's/.*"installPath": *"\([^"]*\)".*/\1/p' "$P/installed_plugins.json" | sed 's/\\\\/\//g'
  for d in "$P"/synced/*/*; do [ -d "$d" ] && echo "$d"; done; } > $L/.packs 2>/dev/null
while IFS= read -r d; do
  [ -d "$d" ] || continue
  j="$d/.claude-plugin/plugin.json"; n=""; [ -f "$j" ] && n=$(tr -d '\n' < "$j" | sed -n 's/^[^"]*{ *"name": *"\([^"]*\)".*/\1/p;t
s/.*[{,] *"name": *"\([^"]*\)", *"\(version\|description\)".*/\1/p')
  if [ -z "$n" ]; then case "$d" in */cache/*) n=${d%/*}; n=${n##*/};; *) n=${d##*/};; esac; fi
  [ "$n" = my-library ] && continue
  if [ "$1" != all ] && [ -f "$S" ] && grep -Eq "\"$n@[^\"]*\": *false" "$S" && ! grep -Eq "\"$n@[^\"]*\": *true" "$S"; then case "$off " in *" $n "*) ;; *) off="$off $n";; esac; continue; fi
  c=0; for f in "$d"/skills/*/SKILL.md; do [ -f "$f" ] && c=1; add "$f" plug "$n"; done
  [ $c = 0 ] && [ -f "$d/SKILL.md" ] && printf '%s\t%s\tplug\t%s\n' "$n" "$d/SKILL.md" "$n" >> $L/.raw
done < $L/.packs
# 3. every id once; two different skills with one name both stay
awk -F"$T" -v OFS="$T" '{k=$4 SUBSEP $1; if(k in had)next; had[k]=1; id=$1
  if(id in seen){ if($4==""&&seen[id]!="kit")next; id=($4==""?"my":$4) "-" $1; if(id in seen)next; if($4=="")print "SAME NAME " $1 ": the person has their own one, it is on the page as " id > "/dev/stderr" }
  seen[id]=$3; print id,$2,$3,$4}' $L/.raw > $L/list.txt 2> $L/.same
rm -f $L/.raw $L/.packs
echo "READY-MADE (finished, leave them alone): $KITS"
n=0; w=0
while IFS="$T" read -r id f k p; do
  case $k in kit) continue;; gift) echo "READY $id (came with its own data, leave it alone)"; n=$((n+1)); continue;; esac
  j="$L/data/$id.json"; st=NEW
  if [ -f "$j" ]; then st=SAME; w=$((w+1)); [ -n "$(find "${f%/SKILL.md}" -type f -newer "$j" | head -1)" ] && st=CHANGED; fi
  [ $k = own ] && { n=$((n+1)); echo "$st $id $f"; }
  [ $k = plug ] && [ $st = CHANGED ] && echo "CHANGED $id $f"
done < $L/list.txt
cat $L/.same; rm -f $L/.same
echo "The person's own: $n"
awk -F"$T" '$3=="plug"{n[$4]++;t++}END{printf "From plugins: %d",t+0;s=": ";for(p in n){printf "%s%s %d",s,p,n[p];s=", "}print ""}' $L/list.txt
[ -z "$off" ] || echo "Switched off, left out:$off"
echo "With details already: $w"
[ -n "$me" ] || [ -f about-me.md ] && echo "Page about the person: there" || echo "Page about the person: not yet"
echo "NOW CHECK, before anything else: go through the list of skills you can use yourself. Any plugin or skill of theirs that is not in my-library/list.txt? Add a line for each one. Built-in ones of Claude don't belong here."
