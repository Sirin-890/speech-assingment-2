#!/bin/sh
set -eu

VENV_PY="/home/sirin/.venv/bin/python"
ROOT="/home/sirin/.su/assignment2"
PART="$ROOT/part_3.3"

FLUENT_CSV="$PART/manifests/mai_trans.csv"
TTS_CSV="$PART/manifests/mai_tts.csv"
CHUNK_DIR="$PART/synth_chunks/lexmodi_mms_fluent"
MANIFEST_CSV="$PART/manifests/mms_manifest.csv"
OUTPUT_WAV="$PART/final_audio/mms_fluent.wav"

mkdir -p "$PART/final_audio" "$CHUNK_DIR" "$PART/manifests"

if [ ! -f "$FLUENT_CSV" ]; then
  echo "Missing fluent translation manifest: $FLUENT_CSV" >&2
  echo "This cleaned repo keeps the finalized fluent Maithili translations, not the Gemini generation step." >&2
  exit 1
fi

env PYTHONUNBUFFERED=1 "$VENV_PY" -u "$PART/src/prepare_duration_aware_tts_input.py" \
  --translation-csv "$FLUENT_CSV" \
  --utterances-csv "$ROOT/part_1.1/manifests/utterances.csv" \
  --output-csv "$TTS_CSV" \
  --text-column target_maithili_fluent \
  --source-text-column source_text

DEVICE="${DEVICE:-cpu}"
env PYTHONUNBUFFERED=1 "$VENV_PY" -u "$PART/src/synthesize_mms_maithili_batch.py" \
  --input-csv "$TTS_CSV" \
  --output-dir "$CHUNK_DIR" \
  --manifest-csv "$MANIFEST_CSV" \
  --device "$DEVICE" \
  --skip-existing

env PYTHONUNBUFFERED=1 "$VENV_PY" -u "$PART/src/stitch_synth_chunks.py" \
  --manifest-csv "$MANIFEST_CSV" \
  --output-wav "$OUTPUT_WAV" \
  --target-sr 22050 \
  --gap-ms 0 \
  --match-target-durations
