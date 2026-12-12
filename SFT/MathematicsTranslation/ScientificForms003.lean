import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry003
def group := "SCIX"
def slug := "rounding-and-truncation-error-ledger"
def observed : Bool := ScientificObservations.observation 3
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-ROUNDING-ERROR-003"
  title := "Rounding and truncation error ledger"
  statement := "Rounding and truncation retain the exact source, represented result, oriented separation and propagation position; no floating artifact is silently promoted to an exact value."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-ERROR-PROPAGATION-001", "SFT-COMP-SCIX-FINITE-PRECISION-002"]
  generationRule := "Generate the complete eight-axis SCIX-003 product before observation access."
  grammarBoundary := "Every positive finite SCIX-003 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "rounding-truncation-separation-ledger"
  exactResult := "SCIX-003 uniquely retains rounding-truncation-separation-ledger, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Rounding and truncation retain the exact source, represented result, oriented separation and propagation position; no floating artifact is silently promoted to an exact value.", "rounding_truncation"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","rounding_truncation",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns rounding and truncation error ledger and forbids omission or duplicate ownership."
  derivation := "Rounding and truncation retain the exact source, represented result, oriented separation and propagation position; no floating artifact is silently promoted to an exact value."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["rounding and truncation error ledger"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry003
