import SFT.Physics.TeslaCommonModes
import SFT.Physics.BoundarySupport
import SFT.Host.Canonical
namespace SFT.CrossBranchSynthesis.WaveModeIdentity
open SFT.Physics SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def sourceReturnRecurrence : Nat := 1
def longitudinalRoles : Nat := 1
def transverseRoles : Nat := 2
def completeSpatialRoles : Nat := 3
def modeSubstancesIdentical : Bool := false
def countCheck : Bool := longitudinalRoles+transverseRoles == completeSpatialRoles && completeSpatialRoles == 3
def typesCheck : Bool := !modeSubstancesIdentical
def record : Canonical.Value := .object [
 ("source_return_recurrence",.integer (.ofNat sourceReturnRecurrence)),
 ("longitudinal_roles",.integer (.ofNat longitudinalRoles)),
 ("transverse_roles",.integer (.ofNat transverseRoles)),
 ("complete_spatial_roles",.integer (.ofNat completeSpatialRoles)),
 ("mode_substances_identical",.boolean modeSubstancesIdentical)]
theorem originalCountWitness : countCheck=true := rfl
theorem originalTypesWitness : typesCheck=true := rfl
theorem originalExhaustion : longitudinalRoles+transverseRoles=completeSpatialRoles := rfl
theorem forcedRoleInventory :
 (do let rank ← SpatialStability.spatialDimension
     TeslaCommonModes.orientationInventory (.integer (.ofNat rank))) =
 .ok ⟨longitudinalRoles,transverseRoles,completeSpatialRoles⟩ := TeslaCommonModes.forcedInventory
theorem forcedTransverseRank : BoundarySupport.boundaryRank=.ok transverseRoles := BoundarySupport.boundaryRankTwo
theorem completeHeldBoundary (held : BoundarySupport.HeldNormal)
 (three : (BoundarySupport.spatialCarrier held).length=completeSpatialRoles) :
 (BoundarySupport.boundaryDirections held).length=transverseRoles :=
 BoundarySupport.retainedRankTwo held three
theorem sharedRecurrence (a b : SFT.Materials.AcousticModes.AcousticBranch) (n : Nat) :
 (TeslaCommonModes.heldWord a n).2=(TeslaCommonModes.heldWord b n).2 :=
 TeslaCommonModes.commonWord a b n
theorem orientationRetained (a : SFT.Materials.AcousticModes.AcousticBranch) (n : Nat) :
 (TeslaCommonModes.heldWord a (n+1)).1=(TeslaCommonModes.heldWord a n).1 :=
 TeslaCommonModes.orientationRetained a n
end SFT.CrossBranchSynthesis.WaveModeIdentity
