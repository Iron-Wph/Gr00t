#!/bin/bash
set -euo pipefail
p=/project_c20250301/260401022
rr="$p/runs/gr00t-n17-mixed-20261120"
task="$1"; phase="${2:-entry}"; node=$(hostname); log="$rr/nodes/$task/$node"
mkdir -p "$log"
if [[ "$phase" == entry ]]; then
  bash "$p/envs/wph.sh" & sshpid=$!
  trap 'kill -TERM "$sshpid" 2>/dev/null || true' EXIT
  export TMUX_TMPDIR=/tmp
  if ! command -v tmux >/dev/null; then export PATH="$rr/bin:$PATH"; fi
  command -v tmux >/dev/null
  tmux new-session -d -s groot-video "bash $rr/node.sh '$task' work >'$log/worker.log' 2>&1; echo \$? >'$log/exit-code'"
  while [[ ! -s "$log/exit-code" ]]; do sleep 5; done
  exit "$(cat "$log/exit-code")"
fi
source "$p/runs/gr00t-n17-franka-relative-mvp/env.sh"
rv="$p/envs/rlinf-v04-openpi-official-20261118-193154"
export PATH="$rv/bin:$PATH" PYTHONPATH="$rr:$PYTHONPATH" OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 RAY_USAGE_STATS_ENABLED=0
cd "$rr"
"$rv/bin/ray" start --head --node-ip-address=127.0.0.1 --port=6379 --num-cpus=16 --num-gpus=0 --object-store-memory=200000000 --include-dashboard=false --disable-usage-stats
trap '"$rv/bin/ray" stop --force >/dev/null 2>&1 || true' EXIT
"$rv/bin/python" -u "$rr/video.py" "$task" 127.0.0.1:6379
