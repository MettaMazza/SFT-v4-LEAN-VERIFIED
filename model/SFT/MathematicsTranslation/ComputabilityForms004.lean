import SFT.MathematicsTranslation.ComputabilityFormsCommon
import SFT.MathematicsTranslation.ComputabilityOperations
namespace SFT.MathematicsTranslation.ComputabilityForms.Entry004
def group := "CBLX"
def slug := "diagonal-language-construction"
def observed : Bool := ComputabilityOperations.observation 4
def spec : LawSpec where
  claimId := "SFT-COMP-CBLX-DIAGONAL-LANGUAGE-004"
  title := "Diagonal language construction"
  statement := "For a complete generated machine-description table, the diagonal language assigns each description the opposite terminal verdict from that machine on its own description; therefore no listed row decides the diagonal support."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORMX-COMPLETENESS-022", "SFT-COMP-CBL-UNDECIDABILITY-001", "SFT-COMP-CBLX-DOVETAIL-ENUMERATION-003"]
  generationRule := "Generate the complete eight-axis CBLX-004 product before observation access."
  grammarBoundary := "Every positive finite CBLX-004 description, execution, self-application, reduction, oracle record and registered theorem boundary."
  dimensions := dimensions "self-row-verdict-complement"
  exactResult := "CBLX-004 uniquely retains self-row-verdict-complement, complete self-application custody, root forcing, post-registry execution and no extra rule."
  laws := ["For a complete generated machine-description table, the diagonal language assigns each description the opposite terminal verdict from that machine on its own description; therefore no listed row decides the diagonal support.", "diagonal_language"]
  inductionBase := "The least domain contains one generated description, one retained execution relation and its terminal or explicit recurrent classification."
  inductionStep := "Adding one description, trace step, reduction row, oracle record or proof form preserves prior witnesses and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported computability theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, unregistered oracle, selected branch or stochastic cause", "bounded exhaustion is not relabelled as an unrestricted negative result", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-execution","diagonal_language",observed⟩, ⟨"complete-computability-census","Every declared description, self-input, trace, reduction and boundary is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns diagonal language construction and forbids omission or duplicate ownership."
  derivation := "For a complete generated machine-description table, the diagonal language assigns each description the opposite terminal verdict from that machine on its own description; therefore no listed row decides the diagonal support."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes its declared generated description grammar; conventional correspondence and physical implementation retain explicit boundaries."
  correspondenceTerms := ["diagonal language construction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputabilityForms.Entry004
