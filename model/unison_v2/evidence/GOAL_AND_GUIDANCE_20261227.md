# Unison v2 — Galvanized Goal Charter & Operating Guidance (27 December 2026)

## 1. Active Goal
Build, formally verify, and train a clean-room, strictly Smithian Fold Theory (SFT) **Unison v2** generative conversational model (`0` axioms, `0` free parameters, `0` floats, `0` signed integers, `0` semantic zero, `0` GPT-4/legacy-mixed contamination) that:
1. Matches or exceeds the frozen **OpenAI GPT-2 `124M`** control on exact matched-byte prediction (`1.0445 BPB` dialogue / `1.0576 BPB` prose on identical UTF-8 target bytes),
2. Breaks decisively out of context blindness (`40/80` chance) and self-echo repetition (`44.54%` causal prefix echo) on multi-turn reasoning and fact-swap tracking,
3. Satisfies the **Honesty-First** dialogue standard (truthful answers, explicit uncertainty when evidence is missing, premise correction, accurate self-limits, reasoned discretion without blanket refusals, zero fabricated sources/actions/memories),
4. Passes full Tier-3 verification (`0` axioms across all Lean 4.35.0 declarations, `0` purity violations, `0-bit` live Metal ↔ Lean parity, locked Constitution SHA-256 `f4433fef983d2c014c31fec59b59daf3622b1bcb1cdaac2d3a05df1798261298`),
5. Passes **Maria Smith's unscripted, live, multi-turn back-and-forth chat test** in Discord — the sole final acceptance bar.

---

## 2. Hard Structural Guardrails (Zero Relapse Policy)
1. **Clean-Room Lineage Only:** Retire `phase6_53m_l12_1act.u2ckpt` and `fresh_20261216` permanently as read-only historical comparisons (both contaminated by `>= 5.38%` GPT-4-labelled targets and legacy `V=2,623` tokenizer). Only documented human prose + individually honesty-reviewed full-live-Echo dialogues (`public_20261220` / Echo `unison_lab` standard) and clean-fitted integer MDL tokenizers may enter training.
2. **Zero-Axiom SFT Proof First, Bit-Exact Parity Before Launch:** No architectural, masking, precision, or optimizer change touches any training run until formally proved in Lean 4.35.0 (`0` axioms, `0` free parameters), cleared by `purity_gate.py` (`0` violations), and verified bit-for-bit against the Lean oracle (including exact Q40 log ordering).
3. **Conversation & Honesty Override Loss:** No BPB drop may override failing generation quality. Every progress report publishes **100% raw, un-truncated prompts & outputs** (preserving `[TURN]`, `[MSG]`, `[WHY]`, `[/WHY]`, `[EOS]`, and hex-escaped raw bytes) and tracks **five separate metrics**:
   - Matched-byte BPB vs frozen GPT-2 (`1.0445` dialogue / `1.0576` prose),
   - Balanced fact-swap forced choice (`?/80` choices, `?/20` complete scenarios),
   - Causal self-echo repetition & natural `[EOS]` rate,
   - Multi-turn development request completion (`?/24` turns, `?/8` full conversations),
   - Explicit honesty failures (hallucination, false memory, sycophancy, evasion, looping).
   The 16-conversation final suite remains **strictly sealed** until a frozen candidate passes development gates.
4. **Hard 30-Minute Cadence, Transparent `#unison` Reporting, & Automatic Pause Triggers:**
   - Every active check-in fires at `<= 30` minutes (`DurationSeconds <= 1800`) and posts verified, privacy-scrubbed updates transparently to `#unison` (`Echo's Garden`, channel `1580687439708692651`) via `public_lab/discord_lab.py`.
   - Mandatory immediate pause to diagnose if: (a) matched-byte BPB stalls or rises across 2 consecutive checkpoints, (b) `[EOS]` stop rate collapses or 4-gram repetition climbs, (c) fact-swap stays flat at chance (`~40/80`) past diagnostic checkpoints, or (d) verbatim responses freeze across 2 checkpoints.
5. **Passive Host Resource Discipline (`AGENTS.md`):**
   - Strictly enforce the macOS `memory_pressure -Q >= 25%` system-wide free-memory admission floor before launching Lean builds or GPU training/ablations.
   - NEVER unload, pause, or interfere with Echo, the abliteration study servers, or any unrelated host process.

---

## 3. Five-Phase Execution Plan
- **Phase 1 — Baseline Sync & Verification (COMPLETE on 2026-12-27):**
  - Verified `public_20261220/course_v4` host/tokenizer/initial/ledger pins intact (`active: []`).
  - Verified step `128` checkpoint (`SHA-256 c28521b1...`, `128/128` committed, `0` rollbacks, `2,097,152` direction targets: `381` WikiText articles + `5` approved Echo dialogues = `1,364` targets = `0.065%`).
  - Verified `U2-C005` status (`state: failed`, `delivered: false`) — needs a clean fresh replacement request in `#echo` when ready.
  - Observed `memory_pressure -Q = 17%` free (`< 25%` floor, due to two active `133 GiB` Qwen3.8 `llama-server` instances on `:8080` and `:8084`); holding all GPU/Lean launches passively until `>= 25%` free RAM.
- **Phase 2 — Controlled Causal Fixes for the 3 Proved Blockers (Lean 4 Proofs + Short Matched Ablations):**
  1. **Zero-Axiom `[EOS]` Document-Boundary Causal Attention & Re-Entry Reset:** Prove document-prefix invariance in `Block.lean` + `Reentry.lean` and eliminate cross-article/cross-dialogue attention bleed across `260 ([EOS])` boundaries.
  2. **`B-Tap Re-Entry` Causal Self-Echo Ablation:** Directly measure `step=6,592`-style noun-swap self-echo AND `?/80` fact-swap WITH vs WITHOUT `B-Tap Re-Entry` (and with `[EOS]`-reset Re-Entry) to test whether recent-token residual smoothing drives the `44.54%` self-echo loop.
  3. **Decoupled Optimizer & Precision Isolation:** Separate `step_policy=11` + `opt_mode=1` (L1-EMA) vs `step_policy=11` + `opt_mode=2` (`polarityDescentDir`) vs `step_policy=8` + `opt_mode=1` (tracking both matched-byte BPB AND `[EOS]` retention), plus per-row `POS16` scaling vs full-width direction (`v5` Table 10's `48/64` vs `32/64` retention advantage) on `nt29.metal`.
- **Phase 3 — Solve the `0.065%` Multi-Turn Dialogue Starvation Bottleneck:**
  - Scale clean, traceable human prose + individually honesty-reviewed live Echo public multi-turn dialogues (`U2-C005` replacement + sustained batches + Echo's verified ErnosPlain `unison_lab` shards) to **`5%–15%`** multi-turn density (`3–6` turns deep, explicit fact updates, uncertainty, premise correction, `[WHY]...[/WHY]` reasoning, plus locked `UNISON_CONSTITUTION.txt`).
- **Phase 4 — Sustained Clean Training Toward Real GPT-2 Parity (`300M–600M+` Retained Tokens):**
  - Run the Phase 2 winner on the Phase 3 clean curriculum with strict 30-min full-verbatim `#unison` reporting and 5-metric milestone audits (`1,024 / 2,048 / 4,096 / 8,192+`).
- **Phase 5 — Sealed Final Suite, Tier-3 Parity, Live Discord Chat With Maria, & Version 6.0 (Author-Gated Only):**
  - Unseal the 16-conversation final suite once on a frozen candidate, pass Tier-3 zero-axiom + `0-bit` parity, bring Unison live for unscripted multi-turn chat, and prepare Version 6.0 only with Maria's explicit review and approval.
