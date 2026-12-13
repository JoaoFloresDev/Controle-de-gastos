#!/bin/zsh
# capture_all.sh <app path> <out root> <lang...>
# One launch per screen (debug build): MG_SHOT_START picks the tab, MG_SHOT_CALENDAR the
# calendar view, MG_SHOT_AMOUNT/DESC prefill the add form. No click or key is injected.
HERE="${0:A:h}"
APP="$1"; OUTR="$2"; shift 2
BIN="$APP/Contents/MacOS/My expenses"
typeset -A AL
AL=(pt pt-BR en en-US es es-ES fr fr-FR de de-DE it it-IT ja ja-JP ko ko-KR zh zh-Hans ar ar-SA id id-ID tr tr-TR)
shoot() { # lang name start calendar
  local lang=$1 name=$2 start=$3 cal=$4
  pkill -f "My expenses.app/Contents/MacOS" 2>/dev/null; /bin/sleep 1
  local envs=()
  if [ "$name" = add ]; then
    local vals=("${(@f)$(/usr/local/bin/python3 "$HERE/seed.py" --prefill $lang)}")
    envs=(MG_SHOT_AMOUNT="${vals[1]}" MG_SHOT_DESC="${vals[2]}")
  fi
  env "${envs[@]}" MG_SHOT_SEED="$SEED" MG_SHOT_MODE=1 MG_SHOT_INTERVAL=999 MG_SHOT_SIZE=1180x740 MG_SHOT_START=$start MG_SHOT_CALENDAR=$cal \
    "$BIN" -AppleLanguages "(${AL[$lang]})" > "$OUTR/$lang/run_$name.log" 2>&1 &
  local pid=$!
  local win=""
  for i in $(seq 1 40); do win=$("$HERE/winpid" $pid | awk '$2>1000{print $1}'); [ -n "$win" ] && break; /bin/sleep 0.5; done
  [ -z "$win" ] && { echo "$lang $name: no window"; kill $pid; return 1; }
  /bin/sleep 7
  screencapture -x -o -l "$win" "$OUTR/$lang/$name.png"
  kill $pid 2>/dev/null; wait $pid 2>/dev/null
  echo "$lang $name ok"
}
for lang in "$@"; do
  mkdir -p "$OUTR/$lang"
  SEED=$(/usr/local/bin/python3 "$HERE/seed.py" $lang)
  shoot $lang add 0 0
  shoot $lang list 1 0
  shoot $lang charts 2 0
  shoot $lang budget 3 0
  shoot $lang calendar 1 1
done
