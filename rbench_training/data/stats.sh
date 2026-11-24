#!/bin/bash
set -euo pipefail
source /project_c20250301/260401022/runs/gr00t-n17-franka-relative-mvp/env.sh
r=/project_c20250301/260401022/runs/gr00t-n17-mixed-20261120
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
d="$p/datasets/lerobot/rbench-gr00t-n17-v21-mixed"
"$p/codes/openpi/.venv/bin/python" -u "$r/lowdim.py"
"$p/envs/gr00t-n17/bin/python" -m gr00t.data.stats --dataset-path "$d" --embodiment-tag NEW_EMBODIMENT --modality-config-path "$a/franka_relative.py"
"$p/envs/gr00t-n17/bin/python" "$r/audit.py"
