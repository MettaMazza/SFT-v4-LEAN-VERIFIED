import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2768
open DerivationSteps
def steps : List Step := [
  ⟨"pair-graph", "dependency_composition", [], [], ["SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007", "SFT-MATH-GRAPH-MATCHING-COVERING-PACKING-007", "SFT-MATH-LIMIT-CONTINUUM-002"], "the generated pair graph retains every vertex and edge"⟩,
  ⟨"structural-properties", "exact_construction", ["pair-graph"], [], [], "the pair graph is connected bipartite and two-degenerate"⟩,
  ⟨"colour-degree", "exhaustive_negation", ["pair-graph"], [], [], "every two-colouring and both sides have maximum degree greater than two"⟩,
  ⟨"extremal-subsequence", "dependency_composition", ["pair-graph"], [], ["SFT-MATH-GRAPH-COLOURING-CONSTRAINT-006", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"], "the retained-word census supplies a positive exponent gain on a cofinal size sequence"⟩,
  ⟨"all-large-sizes", "universal_successor", ["extremal-subsequence"], ["size-successor"], [], "the doubling bracket transports the lower bound to every sufficiently large generated size"⟩,
  ⟨"two-degenerate-witness", "existential_witness", ["structural-properties", "colour-degree", "all-large-sizes"], ["epsilon-positive", "exponent-gain", "graph-fields"], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007", "SFT-MATH-GRAPH-COLOURING-CONSTRAINT-006", "SFT-MATH-GRAPH-MATCHING-COVERING-PACKING-007", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LIMIT-CONTINUUM-002"] ["epsilon-positive", "exponent-gain", "graph-fields", "size-successor"] steps
end SFT.MathematicsTranslation.RegisteredChain2768
