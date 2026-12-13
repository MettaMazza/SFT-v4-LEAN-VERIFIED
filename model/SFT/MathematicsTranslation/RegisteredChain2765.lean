import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2765
open DerivationSteps
def steps : List Step := [
  ⟨"body-generator", "dependency_composition", [], [], ["SFT-MATH-GEOM-CONVEX-HULL-SEPARATION-005", "SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010"], "every admissible body is generated with convex compact interior and barycenter certificates"⟩,
  ⟨"lattice-support", "dependency_composition", [], [], ["SFT-MATH-GEOM-DISCRETE-LATTICE-POLYTOPE-006", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"], "the complete interior lattice support contains only the centered point"⟩,
  ⟨"moment-convergence", "dependency_composition", [], [], ["SFT-MATH-MEAS-FINITE-SUPPORT-INTEGRATION-005"], "finite-support moment sums have an exact rational convergence modulus"⟩,
  ⟨"centered-body", "record_assembly", ["body-generator", "lattice-support"], ["body-fields"], [], "the source hypotheses form a generated centered body"⟩,
  ⟨"sharp-bound", "universal_successor", ["centered-body", "moment-convergence"], ["factorials", "dimension-successor"], [], "normalized volume is bounded by the exact (n+One)^n over n-factorial enclosure"⟩,
  ⟨"ehrhart-theorem", "implication", ["sharp-bound"], [], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-MATH-GEOM-CONVEX-HULL-SEPARATION-005", "SFT-MATH-GEOM-DISCRETE-LATTICE-POLYTOPE-006", "SFT-MATH-MEAS-FINITE-SUPPORT-INTEGRATION-005", "SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"] ["factorials", "body-fields", "dimension-successor"] steps
end SFT.MathematicsTranslation.RegisteredChain2765
