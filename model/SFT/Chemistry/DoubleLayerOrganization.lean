import SFT.Chemistry.ComponentExchange
namespace SFT.Chemistry.DoubleLayerOrganization
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Foundation.ExactOperations SFT.Chemistry.DihedralTorsion
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure InterfaceLayer where
 interface : HeldLabel
 electrolyte : HeldLabel
 side : HeldLabel
 spatialRank : PositiveCount
 carrierIdentity : HeldLabel
 carrierCount : PositiveCount

theorem InterfaceLayer.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : InterfaceLayer.mk x0 x1 x2 x3 x4 x5 = InterfaceLayer.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem InterfaceLayer.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : InterfaceLayer.mk x0 x1 x2 x3 x4 x5 = InterfaceLayer.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact InterfaceLayer.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

set_option genInjectivity false in
structure DoubleLayerResult where
 layers : List InterfaceLayer
 potentialSeparation : Height
 capacitance : Height

theorem DoubleLayerResult.mk.inj {x0 x1 x2 y0 y1 y2} (h : DoubleLayerResult.mk x0 x1 x2 = DoubleLayerResult.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem DoubleLayerResult.mk.inj_iff {x0 x1 x2 y0 y1 y2} : DoubleLayerResult.mk x0 x1 x2 = DoubleLayerResult.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact DoubleLayerResult.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def makeLayer (interface electrolyte side : HeldLabel) (rank : PositiveCount)
 (carrier : HeldLabel) (number : PositiveCount) : Except String InterfaceLayer := do
 if !Text.equal interface.family "electrode-interface" || !Text.equal electrolyte.family "electrolyte-composition" ||
  !Text.equal side.family "interface-side" || !Text.equal carrier.family "charge-carrier" then throw "interface layer custody required"
 pure ⟨interface,electrolyte,side,rank,carrier,number⟩
def doubleLayer (layers : List InterfaceLayer) (potential : Height) : Except String DoubleLayerResult := do
 if layers.isEmpty || !(layers.zipIdx.all fun (x,i)=>x.spatialRank.value==i+1) then throw "complete finite ordered interface support required"
 match layers with
 | [] => throw "complete finite ordered interface support required"
 | first::rest =>
  if !(layers.all fun x=>equalLabel x.interface first.interface && equalLabel x.electrolyte first.electrolyte) then throw "mixed interface"
  if equalHeight potential .emptyOne then return ⟨layers,.emptyOne,.emptyOne⟩
  match potential with
  | .emptyOne | .otherEmptyOne _ | .invalid => throw "positive potential separation required"
  | .ratio p =>
   let total : PositiveCount := rest.foldl (fun n x=>⟨n.value+x.carrierCount.value,Nat.add_pos_left n.positive _⟩) first.carrierCount
   let capacitance : Ratio := ⟨⟨total.value*p.denominator.value,
    Nat.mul_pos total.positive p.denominator.positive⟩,p.numerator⟩
   pure ⟨layers,potential,.ratio capacitance⟩
def exampleLayer (n : Nat) (side : String) : Except String InterfaceLayer := do
 makeLayer (← heldLabel "electrode-interface" "i") (← heldLabel "electrolyte-composition" "e")
  (← heldLabel "interface-side" side) (← count n) (← heldLabel "charge-carrier" side) (← count n)
def witnesses : Except String (List Bool) := do
 let fractionEquals := fun (height : Height) (n d : Nat) => match height with
  | .ratio q => q.numerator.value*d == n*q.denominator.value
  | .emptyOne | .otherEmptyOne _ | .invalid => false
 let r ← doubleLayer [← exampleLayer 1 "electrode",← exampleLayer 2 "solution"] (.ratio ⟨⟨3,by decide⟩,⟨2,by decide⟩⟩)
 let z ← doubleLayer [← exampleLayer 1 "electrode"] .emptyOne
 match r.layers with
 | a::b::[] => pure [r.layers.length==2,a.spatialRank.value==1 && b.spatialRank.value==2,
   !equalLabel a.carrierIdentity b.carrierIdentity,!equalLabel a.side b.side,
   fractionEquals r.potentialSeparation 3 2,
   fractionEquals r.capacitance 2 1,equalHeight z.capacitance .emptyOne,equalLabel a.interface b.interface]
 | [] => throw "source witness changed"
 | _::[] => throw "source witness changed"
 | _::_::_::_ => throw "source witness changed"
theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.DoubleLayerOrganization
