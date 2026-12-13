import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry011
def group := "SCIX"
def slug := "root-finding-and-interval-custody"
def observed : Bool := ScientificObservations.observation 11
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-ROOT-INTERVAL-011"
  title := "Root-finding and interval custody"
  statement := "Root finding preserves a nested interval or exact residual whose endpoints retain opposite ordered relation labels; a point is exact only when its substituted relation closes."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-CONVERGENCE-001", "SFT-COMP-SCIX-QUADRATURE-010"]
  generationRule := "Generate the complete eight-axis SCIX-011 product before observation access."
  grammarBoundary := "Every positive finite SCIX-011 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "nested-root-interval"
  exactResult := "SCIX-011 uniquely retains nested-root-interval, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Root finding preserves a nested interval or exact residual whose endpoints retain opposite ordered relation labels; a point is exact only when its substituted relation closes.", "root_interval"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","root_interval",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns root-finding and interval custody and forbids omission or duplicate ownership."
  derivation := "Root finding preserves a nested interval or exact residual whose endpoints retain opposite ordered relation labels; a point is exact only when its substituted relation closes."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["root-finding and interval custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry011
