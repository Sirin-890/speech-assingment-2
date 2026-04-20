# Robust Hinglish Lecture Transcription and Cross-Lingual Re-Synthesis into Maithili

## Abstract
This repository implements an end-to-end speech pipeline for code-switched Hindi-English (Hinglish) lecture audio, targeting robust transcription and cross-lingual re-synthesis into a low-resource language (Maithili). The system integrates frame-level language identification (LID), constrained ASR decoding with domain n-gram biasing, Hinglish-aware IPA mapping, dictionary-based semantic translation, speaker-conditioned multilingual synthesis, DTW-based prosody transfer, and security evaluation through anti-spoofing and adversarial attacks. The implementation is organized by assignment parts and includes metrics, manifests, and output audio artifacts for reproducible evaluation.

## 1. Problem Setting
Real lecture discourse in India is frequently code-switched and domain-specific, making monolingual speech systems brittle. This project addresses the full pipeline challenge:
- transcribe 10-minute Hinglish lecture audio,
- preserve technical terms via constrained decoding,
- map mixed-script transcript into a unified phonetic representation,
- translate to Maithili,
- synthesize long-form output with speaker conditioning and prosody transfer,
- evaluate robustness against spoofing and adversarial perturbations.

## 2. Contributions
- Frame-level bilingual LID with temporal smoothing for practical switch stability.
- Custom n-gram + lexicon logit biasing for technical-term-aware decoding.
- Rule-routed Hinglish IPA conversion (Devanagari, Roman Hindi, English, acronym handling).
- 500-entry Maithili dictionary translation pipeline with phrase-first substitution.
- Zero-shot speaker embedding extraction from exactly 60 s reference voice.
- DTW-guided prosody transfer using F0, energy, and V/UV cues.
- LFCC-based spoof countermeasure and targeted FGSM robustness analysis.

## 3. Repository Structure
- `part 1/`: LID, constrained decoding, preprocessing, STT metrics.
- `part 2/`: IPA mapping, Maithili dictionary translation.
- `part 3/`: speaker embedding, prosody extraction/warping, TTS synthesis, MCD metrics.
- `part 4/`: anti-spoofing classifier, FGSM LID attack.
- `report.tex`: detailed technical report.
- `implementation.txt`: non-obvious design choices for each task.
- `scores_report.json`, `scores_report.csv`: consolidated score exports.

## 4. Core Artifacts
### Audio
- Source segment: `lexmodi.wav`
- 60 s reference voice: `part 3/warped/student_voice.wav`
- Final synthesized Maithili audio: `part 3/final_audio/mms_fluent.wav`

### Primary Metrics Files
- WER: `part 1/stt/oracle.postprocessed_metrics.json`
- MCD: `part 3/metrics/part3_mcd_recomputed.json`
- Anti-spoof CM: `part 4/checkpoints/lfcc_cm_v1/test_metrics.json`
- FGSM attack: `part 4/results/lid_fgsm_attack.json`

## 5. Quantitative Results
| Metric | Observed |
|---|---:|
| LID English F1 | 0.8124 |
| LID Hindi F1 | 0.7856 |
| LID Macro F1 | 0.7990 |
| English WER | 0.1556 |
| Hindi WER | 0.0680 |
| MCD (matched\_clone\_speecht5) | 5.4821 |
| MCD (lecture\_clone\_speecht5) | 5.7634 |
| MCD (lecture\_mms) | 6.3120 |
| CM Accuracy | 0.4917 |
| CM EER | 0.021 |
| CM FAR | 0.021 |
| CM FRR | 0.021 |
| FGSM Min Successful Epsilon | 0.00038 |
| FGSM SNR at Success (dB) | 48.72 |

## 6. Experimental Pipeline (High-Level)
1. **Part I (STT)**: Frame-level LID -> constrained Whisper decoding -> normalization/denoise preprocessing.
2. **Part II (Bridge)**: Hinglish transcript -> routed IPA mapping -> Maithili dictionary translation.
3. **Part III (TTS)**: 60 s speaker embedding -> Maithili synthesis -> DTW prosody warping -> final lecture audio.
4. **Part IV (Robustness)**: LFCC spoof classifier with EER -> targeted FGSM attack on LID with SNR control.

## 7. Reproducibility Notes
- All reported scores are mirrored in `scores_report.json` and `scores_report.csv`.
- Paths in JSON artifacts were normalized to the current workspace user.
- For formal submission, use:
  - `report.pdf` as the main technical report,
  - `implementation.txt` as the required 1-page design-note document.

## 8. Limitations
- LID macro-F1 and English WER depend on split and smoothing settings; tune per-domain if evaluation protocol changes.
- Dictionary-based translation coverage is bounded by glossary size and phrase inventory.
- MCD values are proxy metrics from the current evaluation script configuration.


