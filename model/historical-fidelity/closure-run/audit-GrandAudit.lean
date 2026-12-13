import SFT.Physics.GrandLockCertificate
import SFT.Physics.GrandLockProbe
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
namespace SFT.Physics.GrandReview
open UnifiedConstantsFoundation UnifiedConstantsCertificate
-- The historical predicate below is copied from the hash-matched certificate.
def archivedCheck (_left _right : Fields) : Bool :=
  RunningConvergenceMeasurement.sameValue (fieldsValue GrandLockCertificate.held) (fieldsValue [("binary_fibre",.fraction LeptonIntervals.half),("space_rank",.count 3),("boundary_rank",.count 2)])
def shift (xs : Fields) : Fields :=
  xs.map fun (k,v) => (k,if k == "space_rank" then .count 4 else v)
def anchored (l r : Fields) : Bool :=
  GrandLockProbe.heldValuesEqual l GrandLockCertificate.held &&
  GrandLockProbe.heldValuesEqual r GrandLockCertificate.held
def compareChecks (l r : Fields) : Bool × Bool × Bool :=
  (archivedCheck l r, GrandLockProbe.heldValuesEqual l r, anchored l r)
theorem actual : GrandLockProbe.sourceProbeWithHeld.map
    (fun (_, (l,r)) => compareChecks l r) = .ok (true,true,true) := rfl
theorem successorOnly : GrandLockProbe.sourceProbeWithHeld.map
    (fun (_, (l,r)) => compareChecks l (shift r)) = .ok (true,false,false) := rfl
theorem originalOnly : GrandLockProbe.sourceProbeWithHeld.map
    (fun (_, (l,r)) => compareChecks (shift l) r) = .ok (true,false,false) := rfl
theorem bothShifted : GrandLockProbe.sourceProbeWithHeld.map
    (fun (_, (l,r)) => compareChecks (shift l) (shift r)) = .ok (true,true,false) := rfl
end SFT.Physics.GrandReview


#print axioms SFT.Physics.GrandReview.actual
#print axioms SFT.Physics.GrandReview.bothShifted
#print axioms SFT.Physics.GrandReview.originalOnly
#print axioms SFT.Physics.GrandReview.successorOnly
