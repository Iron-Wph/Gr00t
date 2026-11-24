#!/usr/bin/env bash
set -euo pipefail
p=/project_c20250301/260401022
cd "$p/codes/Isaac-GR00T"
a="$p/codes/rbench-gr00t-mvp"
d="$p/runs/gr00t-n17-franka-relative-mvp/W-U01"
r="$p/runs/gr00t-n17-franka-relative-mvp"
export PATH="$p/envs/gr00t-n17/bin:$PATH" PYTHONPATH="$PWD:$a" HF_HOME="$p/models/gr00t-hf-cache" HF_HUB_OFFLINE=1
fflibs="$p/envs/gr00t-ffmpeg/root/usr/lib/x86_64-linux-gnu"
export LD_LIBRARY_PATH="/usr/local/cuda/compat:$fflibs:$fflibs/pulseaudio:$fflibs/lapack:$fflibs/blas:${LD_LIBRARY_PATH:-}"
export GROOT_HF_LOCAL_FIRST=1 GROOT_PATCH_MISTRAL=1 WANDB_MODE=disabled OMP_NUM_THREADS=2 TOKENIZERS_PARALLELISM=false
