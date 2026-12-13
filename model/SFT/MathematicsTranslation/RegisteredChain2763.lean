import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2763
open DerivationSteps
def steps : List Step := [
  ⟨"game-support", "dependency_composition", [], [], ["SFT-QUANTUM-ENTANGLEMENT-001", "SFT-QUANTUM-QCPLXX-REDUCTION-018"], "all finite questions answers and strategies are retained exactly"⟩,
  ⟨"parallel-ledger", "dependency_composition", [], [], ["SFT-QUANTUM-QCPLXX-PARALLEL-016", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"], "parallel repetition preserves the complete work depth support and communication ledger"⟩,
  ⟨"rounding", "exact_construction", ["game-support", "parallel-ledger"], [], [], "postselected repeated strategies round to one-game strategies with exact loss accounting"⟩,
  ⟨"uniform-constant", "existential_witness", ["rounding"], ["positive-c", "answer-product"], [], "one positive game-independent rational enclosure c satisfies the rounding inequality"⟩,
  ⟨"exponential-induction", "universal_successor", ["uniform-constant", "parallel-ledger"], ["repetition-successor"], [], "the registered exponential upper bound holds for every positive repetition count"⟩,
  ⟨"quantum-theorem", "record_assembly", ["uniform-constant", "exponential-induction"], [], [], "REGISTERED_NATIVE_PROPOSITION"⟩]
def check := validate .reconstruction ["contradiction", "dependency_composition", "exact_arithmetic", "exact_construction", "exhaustive_negation", "existential_witness", "implication", "order_transitivity", "record_assembly", "universal_successor"]
  ["SFT-QUANTUM-ENTANGLEMENT-001", "SFT-QUANTUM-QCPLXX-PARALLEL-016", "SFT-QUANTUM-QCPLXX-REDUCTION-018", "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"] ["positive-c", "answer-product", "repetition-successor"] steps
end SFT.MathematicsTranslation.RegisteredChain2763
