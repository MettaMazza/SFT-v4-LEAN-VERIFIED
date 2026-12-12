import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry023
def group := "SCIX"
def slug := "simulation-verification-and-validation"
def observed : Bool := ScientificObservations.observation 23
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-SIMULATION-VALIDATION-023"
  title := "Simulation verification and validation"
  statement := "Simulation verification compares implementation with its declared equations, while validation compares registered consequences with external observations opened after prediction sealing; neither substitutes for the other."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-SIMULATION-001", "SFT-COMP-SCIX-SYMBOLIC-NUMERIC-022"]
  generationRule := "Generate the complete eight-axis SCIX-023 product before observation access."
  grammarBoundary := "Every positive finite SCIX-023 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "code-equation-data-validation-ledger"
  exactResult := "SCIX-023 uniquely retains code-equation-data-validation-ledger, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Simulation verification compares implementation with its declared equations, while validation compares registered consequences with external observations opened after prediction sealing; neither substitutes for the other.", "simulation_validation"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","simulation_validation",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns simulation verification and validation and forbids omission or duplicate ownership."
  derivation := "Simulation verification compares implementation with its declared equations, while validation compares registered consequences with external observations opened after prediction sealing; neither substitutes for the other."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["simulation verification and validation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry023
