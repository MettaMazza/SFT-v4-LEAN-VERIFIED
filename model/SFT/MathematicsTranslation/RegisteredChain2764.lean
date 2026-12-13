import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2764
open DerivationSteps
def steps : List Step := [
  ⟨"lattice-carrier", "dependency_composition", [], [], ["SFT-MATH-GEOM-DISCRETE-LATTICE-POLYTOPE-006", "SFT-COMP-CPLXX-REDUCTION-COMPLETE-PROBLEM-021"], "integer lattice instances and squared distances have exact encodings"⟩,
  ⟨"reduction-law", "dependency_composition", [], [], ["SFT-MATH-GEOM-EUCLIDEAN-DISTANCE-002", "SFT-COMP-CPLXX-APPROXIMATION-RATIO-026"], "NP witnesses transport through total verdict-preserving maps with explicit overhead"⟩,
  ⟨"binary-encoding", "exact_construction", ["lattice-carrier"], ["bit-roundtrip", "factor"], [], "GapCVP400 instances round-trip through the generated bit-list encoding"⟩,
  ⟨"promise-map", "exact_construction", ["binary-encoding", "reduction-law"], [], [], "the generated map preserves every YES input and every NO input"⟩,
  ⟨"np-hardness", "universal_successor", ["promise-map"], ["reduction-fields"], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-MATH-GEOM-DISCRETE-LATTICE-POLYTOPE-006", "SFT-MATH-GEOM-EUCLIDEAN-DISTANCE-002", "SFT-COMP-CPLXX-REDUCTION-COMPLETE-PROBLEM-021", "SFT-COMP-CPLXX-APPROXIMATION-RATIO-026"] ["bit-roundtrip", "factor", "reduction-fields"] steps
end SFT.MathematicsTranslation.RegisteredChain2764
