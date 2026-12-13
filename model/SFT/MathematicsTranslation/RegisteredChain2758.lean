import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2758
open DerivationSteps
def steps : List Step := [
  ⟨"code-census", "dependency_composition", [], [], ["SFT-MATH-COMB-CODING-PACKING-010", "SFT-MATH-LIMIT-CONTINUUM-002"], "every generated binary code is covered by the exact packing census"⟩,
  ⟨"rate-enclosures", "dependency_composition", [], [], ["SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"], "binary combined and MRRW rates have coherent exact enclosures"⟩,
  ⟨"projection-bound", "universal_successor", ["code-census", "rate-enclosures"], ["length-successor"], [], "binaryRate is at most the combined variational rate for arbitrary admissible distance"⟩,
  ⟨"strict-separation", "exact_construction", ["rate-enclosures"], [], [], "combined variational rate is strictly below MRRW with positive rational separation"⟩,
  ⟨"transitive-bound", "order_transitivity", ["projection-bound", "strict-separation"], ["strict-chain", "implication"], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-MATH-COMB-CODING-PACKING-010", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LIMIT-CONTINUUM-002"] ["strict-chain", "implication", "length-successor"] steps
end SFT.MathematicsTranslation.RegisteredChain2758
