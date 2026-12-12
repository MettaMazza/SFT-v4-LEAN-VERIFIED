import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry008
def group := "SCIX"
def slug := "discretization-and-consistency"
def observed : Bool := ScientificObservations.observation 8
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-DISCRETIZATION-008"
  title := "Discretization and consistency"
  statement := "Discretization replaces a declared finite domain with a generated mesh; consistency compares each discrete relation with the source relation under exact refinement custody."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-DISCRETIZATION-001", "SFT-COMP-SCIX-CONVERGENCE-STOPPING-007"]
  generationRule := "Generate the complete eight-axis SCIX-008 product before observation access."
  grammarBoundary := "Every positive finite SCIX-008 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "mesh-consistency-ledger"
  exactResult := "SCIX-008 uniquely retains mesh-consistency-ledger, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Discretization replaces a declared finite domain with a generated mesh; consistency compares each discrete relation with the source relation under exact refinement custody.", "discretization"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","discretization",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns discretization and consistency and forbids omission or duplicate ownership."
  derivation := "Discretization replaces a declared finite domain with a generated mesh; consistency compares each discrete relation with the source relation under exact refinement custody."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["discretization and consistency"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry008
