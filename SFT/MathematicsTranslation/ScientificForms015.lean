import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry015
def group := "SCIX"
def slug := "partial-differential-system-discretization"
def observed : Bool := ScientificObservations.observation 15
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-PARTIAL-SYSTEM-015"
  title := "Partial differential-system discretization"
  statement := "Partial differential computation retains the space-time mesh, boundary and initial records, stencil relation, stability evidence and refinement comparison."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-DISCRETIZATION-001", "SFT-COMP-SCIX-ORDINARY-SYSTEM-014"]
  generationRule := "Generate the complete eight-axis SCIX-015 product before observation access."
  grammarBoundary := "Every positive finite SCIX-015 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "space-time-grid-consistency"
  exactResult := "SCIX-015 uniquely retains space-time-grid-consistency, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Partial differential computation retains the space-time mesh, boundary and initial records, stencil relation, stability evidence and refinement comparison.", "partial_system"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","partial_system",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns partial differential-system discretization and forbids omission or duplicate ownership."
  derivation := "Partial differential computation retains the space-time mesh, boundary and initial records, stencil relation, stability evidence and refinement comparison."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["partial differential-system discretization"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry015
