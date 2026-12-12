import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry009
def group := "SCIX"
def slug := "interpolation-and-approximation-custody"
def observed : Bool := ScientificObservations.observation 9
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-INTERPOLATION-009"
  title := "Interpolation and approximation custody"
  statement := "Interpolation retains nodes, basis, evaluation point, interpolant and exact residual enclosure; approximation quality is stated only on the registered domain support."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-DISCRETIZATION-001", "SFT-COMP-SCIX-DISCRETIZATION-008"]
  generationRule := "Generate the complete eight-axis SCIX-009 product before observation access."
  grammarBoundary := "Every positive finite SCIX-009 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "interpolant-residual-custody"
  exactResult := "SCIX-009 uniquely retains interpolant-residual-custody, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Interpolation retains nodes, basis, evaluation point, interpolant and exact residual enclosure; approximation quality is stated only on the registered domain support.", "interpolation"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","interpolation",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns interpolation and approximation custody and forbids omission or duplicate ownership."
  derivation := "Interpolation retains nodes, basis, evaluation point, interpolant and exact residual enclosure; approximation quality is stated only on the registered domain support."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["interpolation and approximation custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry009
