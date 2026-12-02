# Smithian Fold Theory (SFT v4) — Complete Human-Readable Mathematical Model & Wolfram Mathematica Suite

**Author:** Maria Smith (Ernos Labs)
**Verified Coverage:** All **1,280 / 2,781** Lean 4 verified entries across all **15** completed scientific branches (`73,501` zero-axiom theorems · `176,222` audited declarations · Lean `4.35.0` · V3 pin `76f1b34`)

## Files in This Package

| File | Description |
|---|---|
| [`SFT_FULL_MODEL_MATHEMATICS.pdf`](SFT_FULL_MODEL_MATHEMATICS.pdf) | **Publication-grade rendered PDF monograph** with KaTeX mathematical typesetting, embedded vector SVG diagrams, worked numerical examples, honest empirical boundaries, and complete branch census. |
| [`SFT_FULL_MODEL_MATHEMATICS.md`](SFT_FULL_MODEL_MATHEMATICS.md) | **Editable Markdown source** of the complete 11-chapter + 2-appendix human-readable mathematical monograph. |
| [`SFT_FullModel.wl`](SFT_FullModel.wl) | **Wolfram Language symbolic package** (`BeginPackage["SFTFullModel`"]`) implementing **122** documented, exact rational & algebraic `Root` functions across all 15 branches plus a 72-check `SFTVerifyAll[]` automated test suite. |
| [`SFT_FullModel.nb`](SFT_FullModel.nb) | **Interactive Wolfram Mathematica notebook** mirroring Chapters 1–10 with narrative explanations, live runnable inputs, exact rational tables, Fold-map & Nickel-62 plots, and one-click verification. |
| [`verify_mathematics.py`](verify_mathematics.py) | **Independent exact-rational & syntax verification script** (zero third-party dependencies) cross-checking all flagship derivations, Lean 4 source literals, `COVERAGE.json` branch totals, and `.wl`/`.nb` syntax integrity. |
| [`verification_report.json`](verification_report.json) | Machine-readable receipt recording **55 / 55** passed verification checks. |
| [`diagrams/`](diagrams/) | Three custom vector SVG diagrams: full-model architecture (`full_model_architecture.svg`), Fold map & orbits (`fold_fibre_and_orbits.svg`), and the 17-node Unified Constants graph (`unified_constants_graph.svg`). |

## Quick Verification

- **In Python (zero dependencies):**
  ```sh
  python3 verify_mathematics.py
  ```
- **In Wolfram Mathematica:** Open `SFT_FullModel.nb` (keeping `SFT_FullModel.wl` in the same folder) and run **Evaluation → Evaluate Notebook**, or evaluate:
  ```mathematica
  Get[FileNameJoin[{NotebookDirectory[], "SFT_FullModel.wl"}]];
  SFTVerifyAll[]
  ```
