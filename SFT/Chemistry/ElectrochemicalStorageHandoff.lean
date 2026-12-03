import SFT.Chemistry.ComponentExchange
namespace SFT.Chemistry.ElectrochemicalStorageHandoff
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
structure OwnedStorageCoordinate where
 coordinate : HeldLabel
 owner : HeldLabel
 sourceClaim : HeldLabel
 ordinal : PositiveCount
structure StorageHandoff where
 chemistry : OwnedStorageCoordinate
 materials : OwnedStorageCoordinate
 engineering : OwnedStorageCoordinate
def makeCoordinate (coordinate owner sourceClaim : HeldLabel) (ordinal : PositiveCount) : Except String OwnedStorageCoordinate := do
 if !Text.equal coordinate.family "storage-coordinate" || !Text.equal owner.family "branch-owner" || !Text.equal sourceClaim.family "admitted-claim" then
  throw "storage coordinate requires coordinate, owner and admitted-claim custody"
 pure ⟨coordinate,owner,sourceClaim,ordinal⟩
def storageHandoff (rows : List OwnedStorageCoordinate) : Except String StorageHandoff := do
 match rows with
 | a::b::c::[] =>
  if a.ordinal.value != 1 || b.ordinal.value != 2 || c.ordinal.value != 3 then throw "complete ordered three-coordinate handoff required"
  if !Text.equal a.coordinate.label "species-reactions" || !Text.equal a.owner.label "chemistry" ||
   !Text.equal b.coordinate.label "bulk-device-response" || !Text.equal b.owner.label "materials" ||
   !Text.equal c.coordinate.label "implementation" || !Text.equal c.owner.label "engineering" ||
   Text.equal a.sourceClaim.label b.sourceClaim.label || Text.equal a.sourceClaim.label c.sourceClaim.label || Text.equal b.sourceClaim.label c.sourceClaim.label then
   throw "every coordinate requires exactly one distinct admitted owner path"
  pure ⟨a,b,c⟩
 | [] => throw "complete ordered three-coordinate handoff required"
 | _::[] => throw "complete ordered three-coordinate handoff required"
 | _::_::[] => throw "complete ordered three-coordinate handoff required"
 | _::_::_::_::_ => throw "complete ordered three-coordinate handoff required"
def exampleRow (n : Nat) (coordinate owner sourceClaim : String) : Except String OwnedStorageCoordinate := do
 makeCoordinate (← heldLabel "storage-coordinate" coordinate) (← heldLabel "branch-owner" owner)
  (← heldLabel "admitted-claim" sourceClaim) (← count n)
def witnesses : Except String (List Bool) := do
 let result ← storageHandoff [← exampleRow 1 "species-reactions" "chemistry" "cell-chemistry",
  ← exampleRow 2 "bulk-device-response" "materials" "bulk-response",← exampleRow 3 "implementation" "engineering" "implementation-boundary"]
 let duplicate := match storageHandoff [← exampleRow 1 "species-reactions" "chemistry" "same",
  ← exampleRow 2 "bulk-device-response" "materials" "same",← exampleRow 3 "implementation" "engineering" "same"] with
  | .error _=>true
  | .ok _=>false
 let records := [result.chemistry,result.materials,result.engineering]
 pure [records.length==3,Text.equal result.chemistry.owner.label "chemistry",Text.equal result.materials.owner.label "materials",
  Text.equal result.engineering.owner.label "engineering",result.chemistry.ordinal.value==1 && result.materials.ordinal.value==2 && result.engineering.ordinal.value==3,
  !equalLabel result.chemistry.sourceClaim result.materials.sourceClaim && !equalLabel result.chemistry.sourceClaim result.engineering.sourceClaim && !equalLabel result.materials.sourceClaim result.engineering.sourceClaim,
  duplicate,records.length+1==4]
theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ElectrochemicalStorageHandoff
