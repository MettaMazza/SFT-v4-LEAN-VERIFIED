import SFT.MathematicsTranslation.ComputabilityFormsCommon
import SFT.MathematicsTranslation.ComputabilityOperations
namespace SFT.MathematicsTranslation.ComputabilityForms.Entry012
def group := "CBLX"
def slug := "jump-and-relative-computation-succession"
def observed : Bool := ComputabilityOperations.observation 12
def spec : LawSpec where
  claimId := "SFT-COMP-CBLX-JUMP-RELATIVE-SUCCESSION-012"
  title := "Jump and relative-computation succession"
  statement := "The jump of a declared oracle support is the diagonal self-halting support of machines relative to that oracle; it is recognizable with the next answer record but not decided by any machine in the prior complete enumeration."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORMX-COMPLETENESS-022", "SFT-COMP-CBL-DEGREES-001", "SFT-COMP-CBLX-DEGREE-ORDER-011"]
  generationRule := "Generate the complete eight-axis CBLX-012 product before observation access."
  grammarBoundary := "Every positive finite CBLX-012 description, execution, self-application, reduction, oracle record and registered theorem boundary."
  dimensions := dimensions "relative-self-halting-diagonal"
  exactResult := "CBLX-012 uniquely retains relative-self-halting-diagonal, complete self-application custody, root forcing, post-registry execution and no extra rule."
  laws := ["The jump of a declared oracle support is the diagonal self-halting support of machines relative to that oracle; it is recognizable with the next answer record but not decided by any machine in the prior complete enumeration.", "jump_succession"]
  inductionBase := "The least domain contains one generated description, one retained execution relation and its terminal or explicit recurrent classification."
  inductionStep := "Adding one description, trace step, reduction row, oracle record or proof form preserves prior witnesses and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported computability theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, unregistered oracle, selected branch or stochastic cause", "bounded exhaustion is not relabelled as an unrestricted negative result", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-execution","jump_succession",observed⟩, ⟨"complete-computability-census","Every declared description, self-input, trace, reduction and boundary is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns jump and relative-computation succession and forbids omission or duplicate ownership."
  derivation := "The jump of a declared oracle support is the diagonal self-halting support of machines relative to that oracle; it is recognizable with the next answer record but not decided by any machine in the prior complete enumeration."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes its declared generated description grammar; conventional correspondence and physical implementation retain explicit boundaries."
  correspondenceTerms := ["jump and relative-computation succession"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputabilityForms.Entry012
