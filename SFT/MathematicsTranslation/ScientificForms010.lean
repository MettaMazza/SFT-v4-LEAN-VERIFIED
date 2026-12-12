import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry010
def group := "SCIX"
def slug := "quadrature-and-exact-residual-bounds"
def observed : Bool := ScientificObservations.observation 10
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-QUADRATURE-010"
  title := "Quadrature and exact residual bounds"
  statement := "Quadrature is an exact weighted sum over generated nodes whose residual is separately enclosed or evaluated against a symbolic integral on the declared function class."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-EXACT-APPROXIMATE-001", "SFT-COMP-SCIX-INTERPOLATION-009"]
  generationRule := "Generate the complete eight-axis SCIX-010 product before observation access."
  grammarBoundary := "Every positive finite SCIX-010 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "quadrature-residual-enclosure"
  exactResult := "SCIX-010 uniquely retains quadrature-residual-enclosure, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Quadrature is an exact weighted sum over generated nodes whose residual is separately enclosed or evaluated against a symbolic integral on the declared function class.", "quadrature"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","quadrature",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns quadrature and exact residual bounds and forbids omission or duplicate ownership."
  derivation := "Quadrature is an exact weighted sum over generated nodes whose residual is separately enclosed or evaluated against a symbolic integral on the declared function class."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["quadrature and exact residual bounds"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry010
