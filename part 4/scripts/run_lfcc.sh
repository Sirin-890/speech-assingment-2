#!/bin/sh
set -eu

VENV_PY="/home/sirin/.venv/bin/python"
ROOT="/home/sirin/.su/assignment2"
PART="$ROOT/part_4.1"

MANIFEST="$PART/manifests/lfcc_manifest.csv"
OUTDIR="$PART/checkpoints/lfcc_cm_v1"

mkdir -p "$PART/manifests" "$PART/checkpoints"

env PYTHONUNBUFFERED=1 "$VENV_PY" -u "$PART/scripts/build_lfcc_manifest.py" \
  --bona-wav "$ROOT/part_3.1/audi_60s_exact60.wav" \
  --spoof-wav "$ROOT/part_3.3/final_audio/mms_fluent.wav" \
  --out-csv "$MANIFEST" \
  --window-sec 2.0 \
  --stride-sec 2.0

env PYTHONUNBUFFERED=1 PYTHONPATH="$PART/src" "$VENV_PY" -u "$PART/scripts/train_lfcc_cm.py" \
  --manifest-csv "$MANIFEST" \
  --outdir "$OUTDIR" \
  --epochs 20 \
  --batch-size 8 \
  --lr 1e-3 \
  --device "${DEVICE:-cpu}"
