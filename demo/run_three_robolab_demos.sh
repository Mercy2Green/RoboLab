#!/usr/bin/env bash
set -euo pipefail

MODE="preview"
HEADLESS=0
VIDEO_MODE="all"
NUM_STEPS=120
REMOTE_HOST="localhost"
REMOTE_PORT="8000"
POLICY="pi05"
RUNNER=""

usage() {
  cat <<'EOF'
Usage:
  bash demo/run_three_robolab_demos.sh [options]

Options:
  --mode preview|policy      preview: generate scene videos without a policy server; policy: run Pi0-family policy demos.
  --headless                 Run Isaac Sim headlessly.
  --video-mode all|viewport|sensor|none
  --num-steps N              Preview mode steps, default 120.
  --policy NAME              Policy variant for policy mode, default pi05.
  --remote-host HOST         Policy server host, default localhost.
  --remote-port PORT         Policy server port, default 8000.
  --runner "CMD ..."         Override Python runner, e.g. "python" or "uv run python".
  -h, --help                 Show this help.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode)
      MODE="$2"
      shift 2
      ;;
    --headless)
      HEADLESS=1
      shift
      ;;
    --video-mode|--video_mode)
      VIDEO_MODE="$2"
      shift 2
      ;;
    --num-steps)
      NUM_STEPS="$2"
      shift 2
      ;;
    --policy)
      POLICY="$2"
      shift 2
      ;;
    --remote-host|--remote_host)
      REMOTE_HOST="$2"
      shift 2
      ;;
    --remote-port|--remote_port)
      REMOTE_PORT="$2"
      shift 2
      ;;
    --runner)
      RUNNER="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [[ "$MODE" != "preview" && "$MODE" != "policy" ]]; then
  echo "--mode must be preview or policy, got: $MODE" >&2
  exit 2
fi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"

if [[ -d "${PARENT_DIR}/robolab" && -d "${PARENT_DIR}/examples" ]]; then
  ROBOLAB_DIR="${PARENT_DIR}"
elif [[ -d "${PARENT_DIR}/RoboLab" ]]; then
  ROBOLAB_DIR="${PARENT_DIR}/RoboLab"
else
  ROBOLAB_DIR="${PARENT_DIR}"
fi

if [[ ! -d "$ROBOLAB_DIR" ]]; then
  echo "Cannot find RoboLab directory at: $ROBOLAB_DIR" >&2
  exit 1
fi

if [[ -z "$RUNNER" ]]; then
  if command -v uv >/dev/null 2>&1; then
    RUNNER="uv run python"
  else
    RUNNER="python"
  fi
fi

TASKS=(
  "BananaInBowlTask"
  "RubiksCubeAndBananaTask"
  "AppleAndYogurtInBowlTask"
)

HEADLESS_ARGS=()
if [[ "$HEADLESS" -eq 1 ]]; then
  HEADLESS_ARGS=(--headless)
fi

export OMNI_KIT_ACCEPT_EULA="${OMNI_KIT_ACCEPT_EULA:-Y}"

echo "Tasks and language instructions:"
echo "  BananaInBowlTask: Pick up the banana and place it in the bowl"
echo "  RubiksCubeAndBananaTask: Put the cube and the banana in the bowl"
echo "  AppleAndYogurtInBowlTask: Put the apple and yogurt in the bowl"
echo

cd "$ROBOLAB_DIR"

if [[ "$MODE" == "preview" ]]; then
  echo "Running preview videos with gripper-toggle controller..."
  # shellcheck disable=SC2086
  $RUNNER examples/run_gripper_toggle.py \
    --task "${TASKS[@]}" \
    --num_envs 1 \
    --num-steps "$NUM_STEPS" \
    --video-mode "$VIDEO_MODE" \
    "${HEADLESS_ARGS[@]}"
  echo
  echo "Preview output: $ROBOLAB_DIR/output/run_gripper_toggle/"
else
  echo "Running policy demos. Make sure the policy server is reachable at ${REMOTE_HOST}:${REMOTE_PORT}."
  # shellcheck disable=SC2086
  $RUNNER policies/pi0_family/run.py \
    --policy "$POLICY" \
    --task "${TASKS[@]}" \
    --num-envs 1 \
    --num-runs 1 \
    --enable-subtask \
    --video-mode "$VIDEO_MODE" \
    --output-folder-name "demo_three_tasks_${POLICY}" \
    --remote-host "$REMOTE_HOST" \
    --remote-port "$REMOTE_PORT" \
    "${HEADLESS_ARGS[@]}"
  echo
  echo "Policy output: $ROBOLAB_DIR/output/demo_three_tasks_${POLICY}/"
fi
