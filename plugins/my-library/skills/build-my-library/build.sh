#!/bin/sh
# puts the page together; needs nothing but a shell. A skill without a data file gets a short card made from its own description
HERE=$(cd "$(dirname "$0")" && pwd); L=my-library; T=$(printf '\t'); bad=0; n=0; m=0
KEY='sk-(ant|proj|svcacct|or)-[A-Za-z0-9_-]{16,}|sk-[A-Za-z0-9]{20,}|[sr]k_(live|test)_[A-Za-z0-9]{16,}|ghp_[A-Za-z0-9]{20,}|AIza[A-Za-z0-9_-]{30,}|EAA[A-Za-z0-9]{24,}|shp[a-z]{2}_[a-f0-9]{16,}|xox[a-z]-[A-Za-z0-9-]{10,}'
[ -s "$L/list.txt" ] || { echo "No list. Run find.sh first."; exit 1; }
B="$L/.body"; : > "$B"; : > "$L/.in"; : > "$L/.light"
while IFS="$T" read -r id path kind pack; do
  j="$L/data/$id.json"; [ "$kind" = kit ] && j="$HERE/fixed/$id.json"; [ "$kind" = gift ] && j="${path%/SKILL.md}/library.json"
  if [ ! -f "$j" ]; then
    if [ "$kind" = own ] || [ "$kind" = plug ]; then printf '%s\t%s\t%s\t%s\n' "$id" "$path" "$kind" "$pack" >> "$L/.light"; m=$((m+1)); else echo "MISSING $j"; bad=1; fi
    continue
  fi
  printf '%s\t%s\t%s\n' "$id" "$path" "$kind" >> "$L/.in"
  if grep -Eq "$KEY" "$j"; then echo "SECRET in $j: take it out"; bad=1; fi
  if grep -Eq "$KEY" "$path"; then echo "HIDDEN a key or password in $path (hidden on the page, still in the skill: tell them to take it out)"; fi
  { printf '<script type="application/json" class="sk" data-kind="%s" data-id="%s" data-pack="%s">' "$kind" "$id" "$pack"; sed 's/<\//<\\\//g' "$j"; printf '</script>\n<script type="text/plain" class="gd" data-id="%s">' "$id"
    sed -E "s/$KEY/[hidden]/g" "$path" | base64 | tr -d '\r\n'; printf '</script>\n'; } >> "$B"
  n=$((n+1))
done < "$L/list.txt"
if [ $m -gt 0 ]; then
  [ -f "$L/short.txt" ] || : > "$L/short.txt"
  { printf '<script type="application/json" id="light">[\n'
    LC_ALL=C awk -F"$T" 'function q(s){gsub(/\r/,"",s);gsub(/\\/,"\\\\",s);gsub(/"/,"\\\"",s);gsub(/</,"\\u003c",s);gsub(/[\001-\037]/," ",s);return "\"" s "\""}
     FNR==1{file++} file==1&&FILENAME==ARGV[1]{if(NF>=4)sh[$1]=$0;next}
     {id=$1;p=$2;d="";st=0;ln=0
      while((getline x < p)>0&&ln<80){ln++;sub(/\r$/,"",x);if(ln==1&&x!~/^(\357\273\277)?---/)break;if(ln>1&&x~/^---/)break
       if(x~/^description:/){st=1;sub(/^description: */,"",x);if(x!~/^[>|][+-]?[0-9]? *$/)d=x;continue}
       if(st&&x~/^[ \t]/){sub(/^[ \t]+/,"",x);d=d (d==""?"":" ") x}else st=0}
      close(p);split((id in sh)?sh[id]:"",a,"\t");printf "%s{\"id\":%s,\"kind\":%s,\"pack\":%s,\"desc\":%s,\"area\":%s,\"object\":%s,\"line\":%s,\"when\":%s}\n",(c++?",":""),q(id),q($3),q($4),q(substr(d,1,1500)),q(a[2]),q(a[3]),q(a[4]),q(a[5])}' "$L/short.txt" "$L/.light" | sed -E "s/$KEY/[hidden]/g"
    printf ']</script>\n'; } >> "$B"
fi
if [ -s "$L/lang.txt" ]; then
  { printf '<script type="text/plain" id="lang">'; sed 's/<\//<\\\//g' "$L/lang.txt"; printf '</script>\n'; } >> "$B"
  awk -F"$T" 'FILENAME==ARGV[1]{h[$1]=1;next} !($0 in h){if(c++<8)print "NOT TRANSLATED: " $0} END{if(c)print "NOT TRANSLATED IN ALL: " c}' "$L/lang.txt" "$HERE/words.txt"
fi
cat "$HERE/page/1-head.html" "$B" "$HERE/page/2-end.html" > "$L/my-library.html"; rm -f "$B"
# check the data with whatever this computer has
if command -v osascript >/dev/null 2>&1; then osascript -l JavaScript "$HERE/check.js" "$(pwd)/$L" || bad=1
elif command -v node >/dev/null 2>&1; then node "$HERE/check.js" "$(pwd)/$L" || bad=1
else echo "(data not checked on this computer: open the page and look)"; fi
[ $bad = 0 ] && echo "READY $((n+m)) skills, $n with details and $m with a short card, $L/my-library.html" || { echo "NOT READY: fix the lines above and run again"; exit 1; }
