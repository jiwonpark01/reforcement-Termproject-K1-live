#!/usr/bin/env bash
set -eo pipefail
demo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
course="${K1_COURSE_ROOT:-$HOME/kw_rl_termprj_2026}"
source "$course/activate.sh"
export PYTHONPATH="$demo"
export MUJOCO_GL=glfw
for arg in "$@"; do
  if [[ "$arg" == --no-viewer ]]; then export MUJOCO_GL=egl; fi
done
mkdir -p "$demo/logs"
exec python scripts/run_course.py --policy k1_live:make_policy --driver k1_live:make_driver --spawn-noise 0 --csv "$demo/logs/live04.csv" "$@"
