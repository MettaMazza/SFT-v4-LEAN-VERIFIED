import SFT.MathematicsTranslation.ComputabilityFormsCommon
import SFT.MathematicsTranslation.ComputabilityOperations
namespace SFT.MathematicsTranslation.ComputabilityForms.Entry005
def group := "CBLX"
def slug := "self-reference-and-fixed-point-construction"
def observed : Bool := ComputabilityOperations.observation 5
def spec : LawSpec where
  claimId := "SFT-COMP-CBLX-SELF-REFERENCE-FIXED-POINT-005"
  title := "Self-reference and fixed-point construction"
  statement := "A generated description can retain its own canonical code as input; composing the quoting constructor with any admitted transformation yields a process whose execution is observationally identical to applying that transformation to its own description."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORMX-COMPLETENESS-022", "SFT-COMP-CBL-UNIVERSAL-MACHINE-001", "SFT-COMP-CBLX-DIAGONAL-LANGUAGE-004"]
  generationRule := "Generate the complete eight-axis CBLX-005 product before observation access."
  grammarBoundary := "Every positive finite CBLX-005 description, execution, self-application, reduction, oracle record and registered theorem boundary."
  dimensions := dimensions "retained-description-fixed-point"
  exactResult := "CBLX-005 uniquely retains retained-description-fixed-point, complete self-application custody, root forcing, post-registry execution and no extra rule."
  laws := ["A generated description can retain its own canonical code as input; composing the quoting constructor with any admitted transformation yields a process whose execution is observationally identical to applying that transformation to its own description.", "self_reference_fixed_point"]
  inductionBase := "The least domain contains one generated description, one retained execution relation and its terminal or explicit recurrent classification."
  inductionStep := "Adding one description, trace step, reduction row, oracle record or proof form preserves prior witnesses and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported computability theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, unregistered oracle, selected branch or stochastic cause", "bounded exhaustion is not relabelled as an unrestricted negative result", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-execution","self_reference_fixed_point",observed⟩, ⟨"complete-computability-census","Every declared description, self-input, trace, reduction and boundary is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns self-reference and fixed-point construction and forbids omission or duplicate ownership."
  derivation := "A generated description can retain its own canonical code as input; composing the quoting constructor with any admitted transformation yields a process whose execution is observationally identical to applying that transformation to its own description."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes its declared generated description grammar; conventional correspondence and physical implementation retain explicit boundaries."
  correspondenceTerms := ["self-reference and fixed-point construction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputabilityForms.Entry005
