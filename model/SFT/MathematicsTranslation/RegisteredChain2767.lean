import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2767
open DerivationSteps
def steps : List Step := [
  ⟨"family-census", "dependency_composition", [], [], ["SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007", "SFT-MATH-GRAPH-MATCHING-COVERING-PACKING-007", "SFT-MATH-GRAPH-COLOURING-CONSTRAINT-006", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LIMIT-CONTINUUM-002"], "the complete proposed forbidden family and every finite host graph are generated"⟩,
  ⟨"graph-geometry", "exact_construction", ["family-census"], [], [], "every family member is connected bipartite and cyclic"⟩,
  ⟨"uniform-lower", "exact_construction", ["family-census"], [], [], "one positive exact c supplies the uniform member lower bound"⟩,
  ⟨"host-bound", "universal_successor", ["family-census"], [], [], "every family-free host and every size satisfy the sixteenth-power bound"⟩,
  ⟨"noncompactness", "exhaustive_negation", ["uniform-lower", "host-bound"], [], [], "the compactness predicate and the complete conjecture statement are both refuted"⟩,
  ⟨"compactness-witness", "existential_witness", ["graph-geometry", "uniform-lower", "host-bound", "noncompactness"], ["exponent-identity", "gap-positive", "family-fields"], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007", "SFT-MATH-GRAPH-MATCHING-COVERING-PACKING-007", "SFT-MATH-GRAPH-COLOURING-CONSTRAINT-006", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LIMIT-CONTINUUM-002"] ["exponent-identity", "gap-positive", "family-fields"] steps
end SFT.MathematicsTranslation.RegisteredChain2767
