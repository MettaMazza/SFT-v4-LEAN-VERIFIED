import SFT.MathematicsTranslation.CausalAttentionParts
import SFT.MathematicsTranslation.FormalKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AIXAttention
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def group := "AIX"
def slug := "causal-attention-transformer"
def dimensions : List Dimension := [
  binaryDimension "support" "complete ordered token-position support?" "sampled-token-context" "A sampled context cannot establish the architecture carrier." "complete-ordered-token-position-support" "Every token and position retains one exact identity.",
  binaryDimension "projection" "exact source-bound query, key and value projections?" "opaque-attention-score" "An opaque score cannot reconstruct attention." "exact-source-bound-q-k-v-projections" "Every projection and contraction is exact and retained.",
  binaryDimension "causality" "future positions excluded structurally?" "numerical-future-mask" "A numerical sentinel introduces a non-SFT proof value and may leak future support." "structural-predecessor-only-support" "Only generated causal predecessors enter each partition.",
  binaryDimension "partition" "complete exact attention partition?" "sampled-or-truncated-attention" "Truncation removes lawful predecessor parts." "complete-exact-causal-attention-partition" "All lawful score parts compose exactly to One.",
  binaryDimension "heads" "head identities and contraction retained?" "collapsed-or-unidentified-heads" "Collapsed heads cannot be independently reconstructed." "identity-retaining-multihead-contraction" "Every head and source contraction remains addressable.",
  binaryDimension "block" "complete normalization, residual and gate block trace?" "result-only-layer" "A terminal layer value cannot establish its operation sequence." "exact-normalize-residual-gate-block-trace" "Every block operation and interface is retained.",
  binaryDimension "successor" "causality preserved when one position or layer is appended?" "fixed-context-demonstration" "A fixed demonstration does not close generalized depth." "append-position-and-layer-successor" "The base and append successor preserve every prior causal output.",
  binaryDimension "boundary" "architecture free of imported runtime, weights and target selection?" "imported-transformer-runtime-or-weights" "Imported machinery would replace the SFT architecture proof." "no-imported-runtime-weight-or-target-selector" "The architecture is generated wholly inside the declared exact carrier."]
def specFromChecks (checks : List Bool) : LawSpec := {
    claimId := "SFT-COMP-AIX-CAUSAL-ATTENTION-TRANSFORMER-001"
    title := "Exact SFT causal attention-transformer assembly"
    statement := "An SFT causal attention-transformer is the finite composition of exact source-bound token and position carriers, query-key-value projections, predecessor-only attention partitions, identity-retaining multihead value contractions, exact normalization, residual and oriented complement-gate blocks, and a complete output-support projection. Future positions are structural absence rather than numerical masks; every intermediate part, rounding or enclosure and causal edge is retained; a one-position base and append-position/layer successor preserve all prior causal outputs; no imported transformer runtime, pretrained weight or target result selects the architecture."
    dependencies := ["SFT-COMP-FORM-STATE-TRANSITION-001", "SFT-COMP-FORM-COMPOSITION-001", "SFT-COMP-ALG-STRINGS-SEQUENCES-001", "SFT-COMP-SCIX-FINITE-PRECISION-002", "SFT-MATH-GRAPH-DIRECTED-CAUSAL-REACHABILITY-008", "SFT-MATH-LINEAR-VECTOR-COORDINATE-CARRIERS-001", "SFT-MATH-LINEAR-MAP-COMPOSITION-002", "SFT-MATH-LINEAR-INNER-PRODUCT-METRIC-008", "SFT-MATH-LINEAR-TENSOR-CONTRACTION-012", "SFT-MATH-PROB-FINITE-DISTRIBUTION-006", "SFT-MATH-NUM-EXACT-REPRESENTATION-ROUNDING-001"]
    generationRule := "Generate the literal product of token support, projection, causality, partition, head assembly, block trace, successor and import-boundary coordinates before any UnisonFold result is opened."
    grammarBoundary := "Every finite exact causal self-attention network assembled from generated token/position supports, declared layer/head/coordinate carriers, exact oriented rational or registered finite-grid parameters, structurally predecessor-only score supports, complete attention partitions, exact block traces and complete output support."
    dimensions := dimensions
    exactResult := "The unique exact SFT causal attention-transformer retains complete token-position support, source-bound Q/K/V projections, structural predecessor-only causality, a complete exact attention partition, identity-retaining multihead contraction, exact normalization/residual/gate traces, append-position and append-layer successors, and no imported runtime, weights or target selector."
    laws := ["For target position i, only positions generated at or before i enter its attention support; later positions are structural absence.", "Each causal score family is translated monotonically to exact positive parts that compose to One over the complete lawful predecessor support.", "Normalization is an exact declared map with structural constant-carrier handling; residuals and the two-Fibre complement gate retain orientation and complete traces.", "Appending one token position or one architecture-compatible layer preserves the causal outputs already computed on every earlier prefix."]
    inductionBase := "One held token-position carrier generates one Q/K/V row, one causal source, one attention part equal to One, one retained head output and one complete output-support trace."
    inductionStep := "Appending one position generates only its complete predecessor score/part/value ledger and cannot alter earlier ledgers; appending one compatible layer consumes the prior exact interface and preserves all token identities and causal edges."
    boundaryExclusions := ["no numerical negative infinity or numerical mask value", "no floating, irrational, imaginary or completed-infinite proof scalar", "no hidden attention row, dropped predecessor, collapsed head or unretained rounding", "no pretrained parameter, external transformer runtime or target answer as an architectural premise", "no conversational-quality, optimization, physical-speed or quantum-computation conclusion"]
    witnesses := checks.zipIdx.map (fun (b,i) => ⟨"exact-attention-witness-" ++ toString (i+1),"Independent finite carrier check for causal partition, prefix preservation, head identity, exact block composition or structural absence.",b⟩)
    why := "Existing exact arithmetic, linear, causal, finite-distribution and composition laws supply every primitive but do not own the transformer-specific assembly invariant."
    derivation := "Generate the eight-axis architecture grammar, eliminate every form missing one necessary carrier or boundary, execute the exact base carrier and prove the append-position/layer successor."
    check := "Regenerate all 256 candidates independently; replay exact causal partitions and prefix invariance; reject numerical masks, incomplete supports, collapsed heads and imported machinery."
    limitations := "This is an architecture and execution law. It does not assert that any parameter state has learned, generalized, conversed acceptably or outperformed another model."
    correspondenceTerms := ["causal self-attention", "multihead transformer", "autoregressive transformer"]
  }
def specification : Except String LawSpec := do
  let some checks := CausalAttentionParts.witnesses | throw "attention witness evaluation failed"
  return specFromChecks checks
end SFT.MathematicsTranslation.AIXAttention
