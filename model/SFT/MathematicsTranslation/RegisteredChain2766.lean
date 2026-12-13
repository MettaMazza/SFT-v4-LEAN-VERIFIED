import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2766
open DerivationSteps
def steps : List Step := [
  ⟨"colouring-census", "dependency_composition", [], ["k6-colourings"], ["SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-COLOURING-CONSTRAINT-006", "SFT-MATH-LIMIT-CONTINUUM-002"], "every declared edge colouring is generated exactly once"⟩,
  ⟨"palette-packing", "dependency_composition", [], [], ["SFT-MATH-COMB-CODING-PACKING-010", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"], "separated palette codes retain every colour and word"⟩,
  ⟨"quantitative-bound", "universal_successor", ["colouring-census", "palette-packing"], ["constant-positive", "colour-successor"], [], "the explicit lower bound holds for every generated colour count at least two"⟩,
  ⟨"divergence-modulus", "exact_construction", ["quantitative-bound"], [], [], "every supplied exact bound yields a generated threshold beyond which the Ramsey root exceeds it"⟩,
  ⟨"ramsey-conjunction", "record_assembly", ["quantitative-bound", "divergence-modulus"], [], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-COMB-CODING-PACKING-010", "SFT-MATH-GRAPH-COLOURING-CONSTRAINT-006", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LIMIT-CONTINUUM-002"] ["k6-colourings", "constant-positive", "colour-successor"] steps
end SFT.MathematicsTranslation.RegisteredChain2766
