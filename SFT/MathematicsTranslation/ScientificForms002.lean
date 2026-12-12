import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry002
def group := "SCIX"
def slug := "finite-precision-representation-correspondence"
def observed : Bool := ScientificObservations.observation 2
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-FINITE-PRECISION-002"
  title := "Finite-precision representation correspondence"
  statement := "Finite precision is a generated rational grid with exact spacing, range and tie rule; it corresponds to a value only through a retained rounding or enclosure map."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-EXACT-APPROXIMATE-001", "SFT-COMP-SCIX-EXACT-APPROXIMATE-001"]
  generationRule := "Generate the complete eight-axis SCIX-002 product before observation access."
  grammarBoundary := "Every positive finite SCIX-002 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "finite-rational-grid-correspondence"
  exactResult := "SCIX-002 uniquely retains finite-rational-grid-correspondence, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Finite precision is a generated rational grid with exact spacing, range and tie rule; it corresponds to a value only through a retained rounding or enclosure map.", "finite_precision"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","finite_precision",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns finite-precision representation correspondence and forbids omission or duplicate ownership."
  derivation := "Finite precision is a generated rational grid with exact spacing, range and tie rule; it corresponds to a value only through a retained rounding or enclosure map."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["finite-precision representation correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry002
