# Unison — Strictly Unsigned, Zero-Axiom Language Modeling in Smithian Fold Theory

**Author:** Maria Smith ([ORCID 0009-0006-4259-6932](https://orcid.org/0009-0006-4259-6932)) · **Ernos Labs**, Aberdeen, Scotland  
**Parent SFT Theory Repository:** [MettaMazza/SFT-v4-LEAN-VERIFIED](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED) · **Zenodo Concept DOI:** [10.5281/zenodo.25071740](https://doi.org/10.5281/zenodo.25071740) (Latest published Zenodo release: v5.0 [10.5281/zenodo.25459880](https://doi.org/10.5281/zenodo.25459880))

> **Status of the Record (31 December 2026):** The formal withdrawal of compliance and generalisation claims for Versions 1.0–3.0 (`10.5281/zenodo.25071741`, `25071945`, `25072119`) remains permanently in force. All Version 4.0 (`10.5281/zenodo.25215542`) and Version 5.0 (`10.5281/zenodo.25459880`) corrections and the retirement of legacy GPT-4-containing training streams are preserved intact. Stage 4A clean-room base training (`131.44M`) has completed `seg_45/96`, Stage 4B conversational annealing has not begun, the 16-conversation final suite remains sealed, and **generalised multi-turn conversation remains unestablished** pending unscripted live human evaluation.

---

## Comprehensive Research Paper & Publication Archive

- **Pre-Release Comprehensive Synthesis (Draft v6.0 — 16 A4 pages, QA-verified, NOT yet deposited on Zenodo):**
  - PDF: [`../publication/unison/v6_comprehensive_draft/Unison_Comprehensive_Paper.pdf`](../publication/unison/v6_comprehensive_draft/Unison_Comprehensive_Paper.pdf) (`SHA-256: 7e207b9a4c3000f8b7aa89b5823110e063d7daedeea2f608162a8870b5450ca3`)
  - Markdown: [`../publication/unison/v6_comprehensive_draft/Unison_Comprehensive_Paper.md`](../publication/unison/v6_comprehensive_draft/Unison_Comprehensive_Paper.md)
  - HTML (with data-driven SVG plots): [`../publication/unison/v6_comprehensive_draft/Unison_Comprehensive_Paper.html`](../publication/unison/v6_comprehensive_draft/Unison_Comprehensive_Paper.html)
- **Archived Published Zenodo Releases (`v1`–`v5`):**
  - [`../publication/unison/v5/SFT_PAPER.pdf`](../publication/unison/v5/SFT_PAPER.pdf) — Version 5.0 (`10.5281/zenodo.25459880`, 20 Dec 2026)
  - [`../publication/unison/v4/SFT_PAPER.pdf`](../publication/unison/v4/SFT_PAPER.pdf) — Version 4.0 Formal Correction (`10.5281/zenodo.25215542`, 14 Dec 2026)
  - [`../publication/unison/v1/`](../publication/unison/v1/), [`../publication/unison/v2/`](../publication/unison/v2/), [`../publication/unison/v3/`](../publication/unison/v3/) — Historical withdrawn releases retained for full public auditability.

---

## Verified Key Results (All Checked Against Disk Receipts)

| Dimension | Verified Status (31 December 2026) |
|---|---|
| **Lean 4.35.0 Formal Proofs** | **472 / 472** zero-axiom declarations across **11** mathematical modules (`DyadicCarrier` 92, `Learning` 121, `Block` 42, `Admission` 37, `Tokenizer` 35, `FoldPartition` 32, `RMSNorm` 25, `Reentry` 25, `Phase` 24, `Decode` 24, `DocIsolation` 15). Separate POSIX I/O harness `Core.Main` (`2/8`) explicitly outside proof boundary. |
| **Static Purity Audit** | **0 violations** across 13 Lean files, 3 core Metal files (`metal/`), and both live v2.1 training files (`v21_engine/phase2.metal`, `phase2_host.m`): zero IEEE-754 floats, zero signed integers, zero semantic zero, zero transcendentals, zero PRNG, zero `ε`. |
| **Parity & Verification Gates** | Foundation v2.0 (`unison_v2_kernels.metal` `f73cbae3`): **24/24 0-bit** Lean ARM64 ↔ M3 Ultra Metal diff, `0.007503` max grad rel err, **80/80** exact recall. Live v2.1 (`phase2.metal`): **0 mismatches** on RMSNorm/SwiGLU/L2-RMS Adam, **15/15** grad checks, **0** cross-doc logit leaks under `doc_iso=1` (vs **5,712** under `doc_iso=0`). Full Tier-3 live checkpoint replay reserved for Phase 5. |
| **Clean-Room Corpus (`Stream v2`)** | **503,316,480 tokens** (`402.65M` dir + `100.66M` sel, `V=2,729` integer MDL tokenizer `ead36d22...`, `94.531%` prose + `5.469%` human QA, **0.0% GPT-4/OpenAI**, **0.0% eval/withheld overlap**). |
| **131.44M Stage 4A Progress** | **Milestone #11 (`seg_44`, `184.55M` dir tok):** `found_v3_val = 1.4422` BPB (gap `0.3846` vs frozen GPT-2 `124M` `1.0576`), `clean_val = 1.4739`, `conv_val = 1.5181` (gap `0.4736` vs GPT-2 `1.0445`; `-0.2195` below v5.0 `53M`), `swap_echo = 12/24 (50.0%)`, `fact_swap = 42/80` (NLL `2.3286`). **Completed `seg_45` (`188.74M` tok):** all 3 BPB splits hit new bests — `found_v3_val = 1.4410`, `clean_val = 1.4711`, `conv_val = 1.5122` (`val_surp 3.3984 < 3.40`, `ef = 0` across all 45 segments). |
| **Quantization Discovery & Healing** | Controlled 8-arm `seg_28` study (`P0–P7`) proved single-shift `Q16` backward quantization (`pos16=1`) drove residual bloat (`x_final_rms 2.36 -> 7.200`, `L5 t=0 2,369.3`). Switching to `pos16=5` recovered **99.8%** of full 24-bit oracle descent at **2.36×** oracle speed and drove **17 consecutive segments of monotonic activation healing** (`x_final_rms 7.200 -> 6.470`, `logits_max 28.71 < 29.0`), unlocking **28/28 straight clean `k*=5` accepts** and **2.38×–2.70×** faster validation drops (`M10 -> M11` vs `M8 -> M9`), with exact quadratic curvature fit `k_opt = 5.36` at `M10`. |
| **Honest Open Gaps** | Prose gap `0.3834` / dialogue gap `0.4677` vs frozen GPT-2 `124M`; `fact_swap` accuracy still at chance (`42/80` on `seg_44`, `41/80` on `seg_45`, `0/20` all-four); `dev_eos = 12–13/24`, `rep4 = 0.328–0.383`, `zephyria` 30th miss on `seg_45` (after hitting `Lumina` on `seg_06–15`); Stage 4B conversational annealing and sealed 16-chat evaluation remain ahead. |

---

## Repository Structure

```text
.
├── lean/                   # 13 Lean 4.35.0 source files (472/472 zero-axiom decls across 11 math modules) + SHA-verified receipts
├── metal/                  # Core unsigned Apple Metal kernels & host drivers (0 purity violations)
├── v21_engine/             # Live clean-room Unison v2.1 Metal trainer (phase2.metal, phase2_host.m, eval & training drivers)
├── constitution/           # Locked neutral UNISON_CONSTITUTION.txt (SHA-256 f4433fef983d2c01...)
├── audit/                  # Static purity gate, Tier-1/Gate-2/Micro-Gate receipts, Tier-3 verifier
├── evidence/               # Clean-room Stream v2 manifest, 7M/53M/131M progress & eval JSONs, 14+ controlled A/B receipts
└── ../publication/unison/                 # Published Zenodo v1–v5 archives + QA-verified 16-page comprehensive pre-release draft (v6)
```

*(Model weight checkpoints `.u2ckpt`, multi-gigabyte binary training streams `.u32`, external GPT-2 `.safetensors` weights, credentials, and the sealed 16-conversation `withheld/` evaluation suite are intentionally excluded from public git repositories.)*

---

## License & Citation

- Manuscripts and documentation: **Creative Commons Attribution 4.0 International (CC BY 4.0)**.
- See [`CITATION.cff`](CITATION.cff) for BibTeX / citation metadata.
