#!/bin/zsh
# render.sh rough DIR NAME SEED [W H FRAMES]   DIR holds start.png, end.png, prompt.txt
# render.sh full  DIR NAME SEED [W H FRAMES]   same arguments; doubles the size and keeps the rough take's motion
# W and H are the rough size (multiples of 64, default 768 512). FRAMES is 8n+1 at 24 fps (default 121, 5 s).
set -eu
here=${0:A:h} D=$HOME/.local/share/product-video
mode=$1 dir=${2:A} name=$3 seed=$4 w=${5:-768} h=${6:-512} f=${7:-121}
export HF_HUB_OFFLINE=1 LTX2_COMPUTE_DTYPE=float16
latent=$dir/$name.safetensors
case $mode in
  rough) export SAVE_LATENT=$latent; out=$name-rough; extra=() ;;
  full) export LOAD_LATENT=$latent; out=$name-full; w=$((w*2)) h=$((h*2)); extra=(--low-ram) ;;
  *) echo "rough or full"; exit 1 ;;
esac
cd $dir
run() {
  $D/ltx-2-mlx/.venv/bin/python $here/take.py generate --distilled -m $D/models/ltx --gemma $D/models/gemma \
    -p "$(<prompt.txt)" --image start.png 0 1.0 --image end.png last 1.0 -W $w -H $h -f $f --frame-rate 24 \
    -s $seed -o $out.mp4 --no-audio $extra > $out.log 2>&1
}
# macOS sometimes resets the GPU mid-render; one retry covers it
run || run || { tail -c 1500 $out.log; exit 1 }
echo $dir/$out.mp4
