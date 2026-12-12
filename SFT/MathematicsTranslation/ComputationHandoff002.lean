import SFT.MathematicsTranslation.ComputationHandoffCommon
import SFT.MathematicsTranslation.HandoffOwnersObservations
namespace SFT.MathematicsTranslation.ComputationHandoff.Entry002
def group := "HAND"
def slug := "classical-computation-measurement-boundary-handoff"
def observed : Bool := HandoffOwnersObservations.observation 2
def spec : LawSpec where
  claimId := "SFT-COMP-HAND-MEASUREMENT-BOUNDARY-002"
  title := "Classical Computation measurement-boundary handoff"
  statement := "Classical Computation owns computational form, trace and resource laws, while measured consequences remain with the relevant physical, chemical, biological, medical, Earth or astronomical branch and return only through sealed comparison."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-VALID-GRAND-LOCK-012", "SFT-COMP-HAND-ONE-OWNER-001"]
  generationRule := "Generate the complete eight-axis HAND-002 ownership product after VALID completion."
  grammarBoundary := "Every Classical Computation HAND-002 owner, interface, evidence record, extension rule and domain boundary."
  dimensions := dimensions "domain-measurement-owner-map"
  exactResult := "HAND-002 uniquely retains domain-measurement-owner-map, one-owner custody, immutable prior evidence, open extension and no extra scope."
  laws := ["Classical Computation owns computational form, trace and resource laws, while measured consequences remain with the relevant physical, chemical, biological, medical, Earth or astronomical branch and return only through sealed comparison.", "measurement_boundary"]
  inductionBase := "The least handoff binds one completed obligation to one downstream owner through one explicit interface."
  inductionStep := "Adding one lawful downstream obligation preserves every prior owner and receipt while generating exactly one new interface row."
  boundaryExclusions := ["no axiom, application result or publication state selects a handoff", "no obligation has two owners or no owner", "no empirical claim bypasses sealed target custody", "no classical claim silently absorbs quantum or engineering operations", "no lawful extension rewrites a prior receipt", "no protected authority edit is permitted"]
  witnesses := [⟨"exact-handoff-reconciliation","measurement_boundary",observed⟩, ⟨"one-owner-census","Every declared interface has one owner.",observed⟩, ⟨"protected-authority-unchanged","Handoff reads but never edits protected authority.",true⟩]
  why := "The frozen census separately owns classical computation measurement-boundary handoff and forbids omission or duplicate ownership."
  derivation := "Classical Computation owns computational form, trace and resource laws, while measured consequences remain with the relevant physical, chemical, biological, medical, Earth or astronomical branch and return only through sealed comparison."
  check := "Enumerate 256 handoff forms, reconstruct independently, replay the ownership vector and reject four adverse controls."
  limitations := "Completion is dated and lawfully extensible; later applications and quantum operations remain independently validated."
  correspondenceTerms := ["classical computation measurement-boundary handoff"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationHandoff.Entry002
