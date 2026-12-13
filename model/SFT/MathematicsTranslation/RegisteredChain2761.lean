import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2761
open DerivationSteps
def steps : List Step := [
  ⟨"group-family", "dependency_composition", [], [], ["SFT-MATH-ALG-GROUP-HELD-INVERSE-004", "SFT-MATH-MEAS-FINITE-SUPPORT-INTEGRATION-005"], "Lambda and the Gamma successor family have generated finite presentations"⟩,
  ⟨"representation-gap", "dependency_composition", [], [], ["SFT-MATH-ALG-REPRESENTATION-ACTION-DECOMPOSITION-013", "SFT-MATH-LIMIT-CONTINUUM-002"], "the generated representation actions carry a uniform property-T gap"⟩,
  ⟨"operator-traces", "dependency_composition", [], [], ["SFT-MATH-ANAL-BOUNDED-COMPACT-OPERATOR-008"], "finite-support operator traces generate exact factor equivalences"⟩,
  ⟨"fg-icc-t", "universal_successor", ["group-family", "representation-gap"], ["family-successor"], [], "Lambda and every Gamma are FG ICC and property-T"⟩,
  ⟨"factor-isomorphisms", "universal_successor", ["operator-traces"], ["family-successor"], [], "every Gamma factor is isomorphic to Lambda and hence pairwise"⟩,
  ⟨"group-separation", "exhaustive_negation", ["group-family"], ["parameter-separation"], [], "distinct parameters have incompatible generated group invariants and Lambda has the excluded invariant"⟩,
  ⟨"connes-record", "existential_witness", ["fg-icc-t", "factor-isomorphisms", "group-separation"], ["family-fields"], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-MATH-ALG-GROUP-HELD-INVERSE-004", "SFT-MATH-ALG-REPRESENTATION-ACTION-DECOMPOSITION-013", "SFT-MATH-ANAL-BOUNDED-COMPACT-OPERATOR-008", "SFT-MATH-MEAS-FINITE-SUPPORT-INTEGRATION-005", "SFT-MATH-LIMIT-CONTINUUM-002"] ["family-fields", "parameter-separation", "family-successor"] steps
end SFT.MathematicsTranslation.RegisteredChain2761
