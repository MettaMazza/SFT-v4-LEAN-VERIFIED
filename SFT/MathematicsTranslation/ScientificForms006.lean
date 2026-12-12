import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry006
def group := "SCIX"
def slug := "numerical-stability-under-composition"
def observed : Bool := ScientificObservations.observation 6
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-STABILITY-COMPOSITION-006"
  title := "Numerical stability under composition"
  statement := "A composed numerical process is stable only when each transition transports an exact enclosure and the terminal enclosure contains every generated perturbation branch."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-STABILITY-001", "SFT-COMP-SCIX-CONDITIONING-005"]
  generationRule := "Generate the complete eight-axis SCIX-006 product before observation access."
  grammarBoundary := "Every positive finite SCIX-006 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "composed-error-enclosure"
  exactResult := "SCIX-006 uniquely retains composed-error-enclosure, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["A composed numerical process is stable only when each transition transports an exact enclosure and the terminal enclosure contains every generated perturbation branch.", "stability_composition"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","stability_composition",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns numerical stability under composition and forbids omission or duplicate ownership."
  derivation := "A composed numerical process is stable only when each transition transports an exact enclosure and the terminal enclosure contains every generated perturbation branch."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["numerical stability under composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry006
