import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2760
open DerivationSteps
def steps : List Step := [
  ⟨"group-law", "dependency_composition", [], [], ["SFT-MATH-ALG-GROUP-HELD-INVERSE-004", "SFT-MATH-LOGIC-MODEL-INTERPRETATION-006"], "generated words and held inverses define the nine-prefix group"⟩,
  ⟨"permutation-tests", "dependency_composition", [], [], ["SFT-MATH-ALG-PERMUTATION-GROUP-ACTION-005", "SFT-MATH-LIMIT-CONTINUUM-002"], "all finite test sets and permutation actions occur in the approximation grammar"⟩,
  ⟨"finite-presentation", "exact_construction", ["group-law"], [], [], "the nine-prefix group has the explicit finite presentation"⟩,
  ⟨"sofic-implies-lef", "universal_successor", ["permutation-tests"], ["finite-tests"], [], "a sofic approximation would generate an LEF model for the local prefix group"⟩,
  ⟨"not-lef", "exhaustive_negation", ["group-law", "permutation-tests"], [], [], "the complete local multiplication table obstruction refutes every LEF candidate"⟩,
  ⟨"not-sofic", "contradiction", ["sofic-implies-lef", "not-lef"], ["contradiction"], [], "the generated nine-prefix group is not sofic"⟩,
  ⟨"group-witness", "existential_witness", ["finite-presentation", "not-sofic"], ["presentation-fields"], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-MATH-ALG-GROUP-HELD-INVERSE-004", "SFT-MATH-ALG-PERMUTATION-GROUP-ACTION-005", "SFT-MATH-LOGIC-MODEL-INTERPRETATION-006", "SFT-MATH-LIMIT-CONTINUUM-002"] ["presentation-fields", "contradiction", "finite-tests"] steps
end SFT.MathematicsTranslation.RegisteredChain2760
