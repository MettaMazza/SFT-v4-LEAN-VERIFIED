import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry024
def group := "SCIX"
def slug := "reproducible-mathematical-model-provenance"
def observed : Bool := ScientificObservations.observation 24
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-MODEL-PROVENANCE-024"
  title := "Reproducible mathematical-model provenance"
  statement := "A reproducible mathematical model retains source identities, equations, assumptions, inputs, transformations, outputs, uncertainties, software environment and immutable result receipts."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-MATHEMATICAL-MODELLING-001", "SFT-COMP-SCIX-SIMULATION-VALIDATION-023"]
  generationRule := "Generate the complete eight-axis SCIX-024 product before observation access."
  grammarBoundary := "Every positive finite SCIX-024 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "source-model-input-output-provenance"
  exactResult := "SCIX-024 uniquely retains source-model-input-output-provenance, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["A reproducible mathematical model retains source identities, equations, assumptions, inputs, transformations, outputs, uncertainties, software environment and immutable result receipts.", "model_provenance"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","model_provenance",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns reproducible mathematical-model provenance and forbids omission or duplicate ownership."
  derivation := "A reproducible mathematical model retains source identities, equations, assumptions, inputs, transformations, outputs, uncertainties, software environment and immutable result receipts."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["reproducible mathematical-model provenance"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry024
