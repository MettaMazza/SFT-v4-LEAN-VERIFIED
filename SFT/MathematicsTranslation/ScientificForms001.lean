import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry001
def group := "SCIX"
def slug := "exact-and-approximate-result-distinction"
def observed : Bool := ScientificObservations.observation 1
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-EXACT-APPROXIMATE-001"
  title := "Exact and approximate result distinction"
  statement := "An exact result is one canonical finite Fold expression; an approximate result is an explicit rational enclosure containing it, with representation, residual and stopping evidence retained."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-EXACT-APPROXIMATE-001"]
  generationRule := "Generate the complete eight-axis SCIX-001 product before observation access."
  grammarBoundary := "Every positive finite SCIX-001 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "exact-value-or-explicit-enclosure"
  exactResult := "SCIX-001 uniquely retains exact-value-or-explicit-enclosure, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["An exact result is one canonical finite Fold expression; an approximate result is an explicit rational enclosure containing it, with representation, residual and stopping evidence retained.", "exact_approximate"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","exact_approximate",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns exact and approximate result distinction and forbids omission or duplicate ownership."
  derivation := "An exact result is one canonical finite Fold expression; an approximate result is an explicit rational enclosure containing it, with representation, residual and stopping evidence retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["exact and approximate result distinction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry001
