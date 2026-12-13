import SFT.MathematicsTranslation.ComputabilityFormsCommon
import SFT.MathematicsTranslation.ComputabilityOperations
namespace SFT.MathematicsTranslation.ComputabilityForms.Entry008
def group := "CBLX"
def slug := "many-one-reduction-and-composition"
def observed : Bool := ComputabilityOperations.observation 8
def spec : LawSpec where
  claimId := "SFT-COMP-CBLX-MANY-ONE-REDUCTION-008"
  title := "Many-one reduction and composition"
  statement := "A many-one Fold reduction is one total source-to-target map preserving and reflecting the terminal verdict for every generated instance; reductions compose by exact map composition and trace concatenation."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORMX-COMPLETENESS-022", "SFT-COMP-CBL-REDUCTION-001", "SFT-COMP-CBLX-SEMANTIC-PROPERTY-UNDECIDABILITY-007"]
  generationRule := "Generate the complete eight-axis CBLX-008 product before observation access."
  grammarBoundary := "Every positive finite CBLX-008 description, execution, self-application, reduction, oracle record and registered theorem boundary."
  dimensions := dimensions "total-verdict-preserving-map"
  exactResult := "CBLX-008 uniquely retains total-verdict-preserving-map, complete self-application custody, root forcing, post-registry execution and no extra rule."
  laws := ["A many-one Fold reduction is one total source-to-target map preserving and reflecting the terminal verdict for every generated instance; reductions compose by exact map composition and trace concatenation.", "many_one_reduction"]
  inductionBase := "The least domain contains one generated description, one retained execution relation and its terminal or explicit recurrent classification."
  inductionStep := "Adding one description, trace step, reduction row, oracle record or proof form preserves prior witnesses and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported computability theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, unregistered oracle, selected branch or stochastic cause", "bounded exhaustion is not relabelled as an unrestricted negative result", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-execution","many_one_reduction",observed⟩, ⟨"complete-computability-census","Every declared description, self-input, trace, reduction and boundary is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns many-one reduction and composition and forbids omission or duplicate ownership."
  derivation := "A many-one Fold reduction is one total source-to-target map preserving and reflecting the terminal verdict for every generated instance; reductions compose by exact map composition and trace concatenation."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes its declared generated description grammar; conventional correspondence and physical implementation retain explicit boundaries."
  correspondenceTerms := ["many-one reduction and composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputabilityForms.Entry008
