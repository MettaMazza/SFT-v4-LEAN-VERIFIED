import SFT.MathematicsTranslation.FormalComputationCommon
import SFT.MathematicsTranslation.FormalMachineOperations
namespace SFT.MathematicsTranslation.FormalComputation.Entry018
def group := "FORMX"
def slug := "sequential-and-combinational-process-correspondence"
def observed : Bool := FormalMachineOperations.observe 18
def spec : LawSpec where
  claimId := "SFT-COMP-FORMX-SEQUENTIAL-COMBINATIONAL-018"
  title := "Sequential and combinational process correspondence"
  statement := "A combinational process depends only on its declared input support; a sequential process additionally retains state, and finite unrolling produces an equivalent acyclic circuit only with every state record preserved."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORM-OPERATIONAL-PROCESS-001", "SFT-COMP-FORMX-CIRCUIT-ACYCLIC-EVALUATION-017"]
  generationRule := "Generate the complete eight-axis FORMX-018 product before observation access."
  grammarBoundary := "Every positive finite FORMX-018 configuration, relation, trace, composition and registered successor boundary."
  dimensions := dimensions "state-retained-sequential-unrolling"
  exactResult := "FORMX-018 uniquely retains state-retained-sequential-unrolling, complete execution custody, root forcing, post-registry observation and no extra rule."
  laws := ["A combinational process depends only on its declared input support; a sequential process additionally retains state, and finite unrolling produces an equivalent acyclic circuit only with every state record preserved.", "sequential_combinational_correspondence"]
  inductionBase := "The least process contains one canonical configuration and one retained source-bound operation or terminal classification."
  inductionStep := "Adding one generated state, symbol, rule, gate, process or description preserves prior traces and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported machine model, theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, selected branch, omitted parse, unregistered oracle or stochastic cause", "no failed route retires an obligation or changes the protected engine or verification authority"]
  witnesses := [⟨"exact-execution","sequential_combinational_correspondence",observed⟩, ⟨"complete-formal-census","Every declared state, transition, trace, parse, gate and model translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns sequential and combinational process correspondence and forbids omission or duplicate ownership."
  derivation := "A combinational process depends only on its declared input support; a sequential process additionally retains state, and finite unrolling produces an equivalent acyclic circuit only with every state record preserved."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared positive finite formal-computation grammar; physical realization and quantum dynamics remain with their owning branches."
  correspondenceTerms := ["sequential and combinational process correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FormalComputation.Entry018
