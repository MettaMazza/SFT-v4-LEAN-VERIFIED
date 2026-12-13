import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry007
def group := "SCIX"
def slug := "convergence-order-and-stopping-certificate"
def observed : Bool := ScientificObservations.observation 7
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-CONVERGENCE-STOPPING-007"
  title := "Convergence order and stopping certificate"
  statement := "Convergence retains the exact error sequence and reduction ratios; stopping requires a registered residual or enclosure certificate rather than a fitted floating tolerance."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-CONVERGENCE-001", "SFT-COMP-SCIX-STABILITY-COMPOSITION-006"]
  generationRule := "Generate the complete eight-axis SCIX-007 product before observation access."
  grammarBoundary := "Every positive finite SCIX-007 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "exact-convergence-ratio-stopping"
  exactResult := "SCIX-007 uniquely retains exact-convergence-ratio-stopping, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Convergence retains the exact error sequence and reduction ratios; stopping requires a registered residual or enclosure certificate rather than a fitted floating tolerance.", "convergence"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","convergence",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns convergence order and stopping certificate and forbids omission or duplicate ownership."
  derivation := "Convergence retains the exact error sequence and reduction ratios; stopping requires a registered residual or enclosure certificate rather than a fitted floating tolerance."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["convergence order and stopping certificate"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry007
