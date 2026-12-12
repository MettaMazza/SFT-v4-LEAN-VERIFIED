import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry004
def group := "SCIX"
def slug := "forward-and-backward-error"
def observed : Bool := ScientificObservations.observation 4
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-FORWARD-BACKWARD-ERROR-004"
  title := "Forward and backward error"
  statement := "Forward error compares computed and target outputs, while backward error reconstructs the least admitted input relation that makes the computed output exact; both retain their support boundary."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-ERROR-PROPAGATION-001", "SFT-COMP-SCIX-ROUNDING-ERROR-003"]
  generationRule := "Generate the complete eight-axis SCIX-004 product before observation access."
  grammarBoundary := "Every positive finite SCIX-004 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "forward-backward-error-pair"
  exactResult := "SCIX-004 uniquely retains forward-backward-error-pair, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Forward error compares computed and target outputs, while backward error reconstructs the least admitted input relation that makes the computed output exact; both retain their support boundary.", "forward_backward"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","forward_backward",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns forward and backward error and forbids omission or duplicate ownership."
  derivation := "Forward error compares computed and target outputs, while backward error reconstructs the least admitted input relation that makes the computed output exact; both retain their support boundary."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["forward and backward error"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry004
