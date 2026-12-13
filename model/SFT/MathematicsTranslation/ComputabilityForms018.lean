import SFT.MathematicsTranslation.ComputabilityFormsCommon
import SFT.MathematicsTranslation.ComputabilityOperations
namespace SFT.MathematicsTranslation.ComputabilityForms.Entry018
def group := "CBLX"
def slug := "busy-beaver-domination-theorem"
def observed : Bool := ComputabilityOperations.observation 18
def spec : LawSpec where
  claimId := "SFT-COMP-CBLX-BUSY-BEAVER-DOMINATION-018"
  title := "Busy-Beaver domination theorem"
  statement := "For each positive finite description depth in the admitted closing-process grammar, complete enumeration has a maximum halting runtime attained by a generated description; any total function represented within a strictly smaller depth-bound is eventually exceeded within that grammar."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORMX-COMPLETENESS-022", "SFT-COMP-CBL-NATIVE-BUSY-BEAVER-002", "SFT-COMP-CBLX-INCOMPLETENESS-CONSISTENCY-BOUNDARY-017"]
  generationRule := "Generate the complete eight-axis CBLX-018 product before observation access."
  grammarBoundary := "Every positive finite CBLX-018 description, execution, self-application, reduction, oracle record and registered theorem boundary."
  dimensions := dimensions "closing-grammar-runtime-maximum"
  exactResult := "CBLX-018 uniquely retains closing-grammar-runtime-maximum, complete self-application custody, root forcing, post-registry execution and no extra rule."
  laws := ["For each positive finite description depth in the admitted closing-process grammar, complete enumeration has a maximum halting runtime attained by a generated description; any total function represented within a strictly smaller depth-bound is eventually exceeded within that grammar.", "busy_beaver_domination"]
  inductionBase := "The least domain contains one generated description, one retained execution relation and its terminal or explicit recurrent classification."
  inductionStep := "Adding one description, trace step, reduction row, oracle record or proof form preserves prior witnesses and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported computability theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, unregistered oracle, selected branch or stochastic cause", "bounded exhaustion is not relabelled as an unrestricted negative result", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-execution","busy_beaver_domination",observed⟩, ⟨"complete-computability-census","Every declared description, self-input, trace, reduction and boundary is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns busy-beaver domination theorem and forbids omission or duplicate ownership."
  derivation := "For each positive finite description depth in the admitted closing-process grammar, complete enumeration has a maximum halting runtime attained by a generated description; any total function represented within a strictly smaller depth-bound is eventually exceeded within that grammar."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes its declared generated description grammar; conventional correspondence and physical implementation retain explicit boundaries."
  correspondenceTerms := ["busy-beaver domination theorem"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputabilityForms.Entry018
