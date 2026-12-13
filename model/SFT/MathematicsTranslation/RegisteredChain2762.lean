import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2762
open DerivationSteps
def steps : List Step := [
  ⟨"formula-syntax", "dependency_composition", [], [], ["SFT-MATH-SYMB-CANONICAL-EXPRESSION-001", "SFT-COMP-CPLXX-ARBITRARY-FOLD-CIRCUIT-LOWER-024"], "every admissible rational formula has a canonical syntax and exact evaluation trace"⟩,
  ⟨"permanent-support", "dependency_composition", [], [], ["SFT-COMP-CPLXX-FORMULA-BRANCHING-CIRCUIT-014", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"], "the permanent expression retains every permutation monomial"⟩,
  ⟨"matching-certificate", "exact_construction", ["formula-syntax", "permanent-support"], [], [], "cyclic matching blocks force the fourth-power transcendence lower bound"⟩,
  ⟨"resource-conversion", "exact_arithmetic", ["matching-certificate"], ["constant-conversion", "thresholds"], [], "the fourth-power bound converts to the 192 log-base-two variable-leaf bound"⟩,
  ⟨"formula-theorem", "universal_successor", ["formula-syntax", "resource-conversion"], ["formula-fields"], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-MATH-SYMB-CANONICAL-EXPRESSION-001", "SFT-COMP-CPLXX-FORMULA-BRANCHING-CIRCUIT-014", "SFT-COMP-CPLXX-ARBITRARY-FOLD-CIRCUIT-LOWER-024", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"] ["constant-conversion", "thresholds", "formula-fields"] steps
end SFT.MathematicsTranslation.RegisteredChain2762
