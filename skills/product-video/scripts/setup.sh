#!/bin/zsh
# Installs the local video model (35 GB) into ~/.local/share/product-video. Safe to re-run.
set -eu
[[ $(uname -sm) == "Darwin arm64" ]] || { echo "needs an Apple Silicon Mac"; exit 1 }
D=$HOME/.local/share/product-video
mkdir -p $D/models
[[ -d $D/ltx-2-mlx ]] || git clone -q https://github.com/dgrauet/ltx-2-mlx.git $D/ltx-2-mlx
cd $D/ltx-2-mlx
git checkout -q 8c3558bb09266fe9d3cb5599119b1740c02eb985
uv sync -q --python 3.12
hf=(.venv/bin/hf download)
$hf dgrauet/ltx-2.3-mlx-q8 --revision 69f8f11996b7b2ee54e82d0db7a5acad14b8685d --local-dir $D/models/ltx \
  --include LICENSE --include audio_vae.safetensors --include connector.safetensors --include 'spatial_upscaler_x2_v1_1*' \
  --include transformer-distilled-1.1.safetensors --include 'vae_*.safetensors' --include vocoder.safetensors
$hf mlx-community/gemma-3-12b-it-4bit --revision 86cc6a8dedbc456dd0e4af01a9d09f396f77e558 --local-dir $D/models/gemma
