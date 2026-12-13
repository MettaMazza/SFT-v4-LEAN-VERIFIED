import SFT.Chemistry.NMRChemicalShift
namespace SFT.Chemistry.NMRSpinCoupling
open SFT.Host SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion SFT.Foundation.ExactOperations
open NMRChemicalShift
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure CouplingRecord where
 molecularCarrier : HeldLabel
 firstSite : HeldLabel
 secondSite : HeldLabel
 spinRelation : HeldLabel
 bondingPath : PositiveCount
 condition : HeldLabel
 position : PositiveCount
 couplingMagnitude : Magnitude
 uncertainty : Magnitude

theorem CouplingRecord.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : CouplingRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = CouplingRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem CouplingRecord.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : CouplingRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = CouplingRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact CouplingRecord.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl


def makeRecord (carrier firstSite secondSite spinRelation : HeldLabel) (bondingPath : PositiveCount)
 (condition : HeldLabel) (position : PositiveCount) (magnitude uncertainty : Magnitude) : Except String CouplingRecord := do
 if !Text.equal carrier.family "molecular-carrier" || !Text.equal firstSite.family "nucleus-site" ||
  !Text.equal secondSite.family "nucleus-site" || !Text.equal spinRelation.family "spin-relation" ||
  !Text.equal condition.family "nmr-condition" then throw "complete held scalar-coupling identity required"
 if equalLabel firstSite secondSite then throw "scalar coupling requires two retained sites"
 if !(Text.equal spinRelation.label "preserving-hand" || Text.equal spinRelation.label "alternating-hand" || Text.equal spinRelation.label "unresolved-hand") then
  throw "spin-coupling relation is not generated"
 if !isEmptyOne magnitude && !positiveFraction magnitude then throw "resolved coupling magnitude must be exact and positive"
 if !isEmptyOne uncertainty && !positiveFraction uncertainty then throw "coupling uncertainty must be positive or structurally absent"
 pure ⟨carrier,firstSite,secondSite,spinRelation,bondingPath,condition,position,magnitude,uncertainty⟩

def sameUnorderedPair (a b : CouplingRecord) : Bool :=
 (equalLabel a.firstSite b.firstSite && equalLabel a.secondSite b.secondSite) ||
 (equalLabel a.firstSite b.secondSite && equalLabel a.secondSite b.firstSite)

def completeCouplingVector (rows : List CouplingRecord) : Except String (List CouplingRecord) := do
 if rows.isEmpty || !(rows.zipIdx.all fun (row,i)=>row.position.value==i+1) then
  throw "scalar-coupling vector must be complete and ordered"
 if !(rows.zipIdx.all fun (row,i)=>(rows.drop (i+1)).all fun other=>
  !(sameUnorderedPair row other && row.bondingPath.value==other.bondingPath.value && equalLabel row.spinRelation other.spinRelation)) then
  throw "scalar-coupling vector duplicated a generated pair/path relation"
 match rows with
 | []=>throw "scalar-coupling vector must be complete and ordered"
 | first::_=>
  if !(rows.all fun row=>equalLabel row.molecularCarrier first.molecularCarrier && equalLabel row.condition first.condition) then
   throw "scalar-coupling vector crossed its molecular condition boundary"
  pure rows

def magnitudeIdentity : Magnitude → String
 | .emptyOne => "empty-One"
 | .otherEmptyOne value => value
 | .invalid => "invalid"
 | .fraction q => Text.intercalate ":" ["fraction",match q.num with
    | .ofNat n => String.ofList (Nat.toDigits 10 n)
    | .negSucc n => Text.append "-" (String.ofList (Nat.toDigits 10 (n+1))),String.ofList (Nat.toDigits 10 q.den)]

def siteSwapPreservesCoupling (row : CouplingRecord) : Except String Bool := do
 let swapped ← makeRecord row.molecularCarrier row.secondSite row.firstSite row.spinRelation row.bondingPath row.condition row.position row.couplingMagnitude row.uncertainty
 -- makeRecord returns precisely its supplied magnitude; site symmetry compares
 -- the original frozenset representation through its two possible orderings.
 pure (sameUnorderedPair swapped row && Text.equal (magnitudeIdentity swapped.couplingMagnitude) (magnitudeIdentity row.couplingMagnitude))

def exampleRow (position path : Nat) (firstSite secondSite spin : String) (magnitude uncertainty : Magnitude) : Except String CouplingRecord := do
 makeRecord (← heldLabel "molecular-carrier" "molecule-a") (← heldLabel "nucleus-site" firstSite)
  (← heldLabel "nucleus-site" secondSite) (← heldLabel "spin-relation" spin) (← count path)
  (← heldLabel "nmr-condition" "condition-a") (← count position) magnitude uncertainty

def witnesses : Except String (List Bool) := do
 let literal := fun (n d : Nat) (hn : 0<n) (hd : 0<d)=>
  let q := normalizePositive n d hn hd
  (⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩ : Rat)
 let rows := [← exampleRow 1 2 "site-a" "site-b" "preserving-hand" (.fraction (literal 7 2 (by decide) (by decide))) (.fraction (literal 1 10 (by decide) (by decide))),
  ← exampleRow 2 3 "site-b" "site-c" "unresolved-hand" .emptyOne .emptyOne]
 let vector ← completeCouplingVector rows
 let successor ← completeCouplingVector (rows++[← exampleRow 3 4 "site-a" "site-c" "alternating-hand" (.fraction (literal 1 2 (by decide) (by decide))) .emptyOne])
 match vector with
 | a::b::[]=>
  let carrier ← heldLabel "molecular-carrier" "molecule-a"
  let condition ← heldLabel "nmr-condition" "condition-a"
  let mag := match a.couplingMagnitude with
   | .fraction q=>match q.num with | .ofNat n=>n==7 && q.den==2 | .negSucc _=>false
   | .emptyOne | .otherEmptyOne _ | .invalid=>false
  let uncertainty := match a.uncertainty with
   | .fraction q=>match q.num with | .ofNat n=>n==1 && q.den==10 | .negSucc _=>false
   | .emptyOne | .otherEmptyOne _ | .invalid=>false
  pure [!sameUnorderedPair a b,Text.equal a.spinRelation.label "preserving-hand" && Text.equal b.spinRelation.label "unresolved-hand",
   a.bondingPath.value==2 && b.bondingPath.value==3,vector.all (fun row=>equalLabel row.molecularCarrier carrier && equalLabel row.condition condition),
   mag && isEmptyOne b.couplingMagnitude,← siteSwapPreservesCoupling a,uncertainty && isEmptyOne b.uncertainty,successor.length==3]
 | []=>throw "source coupling witness vector changed"
 | _::[]=>throw "source coupling witness vector changed"
 | _::_::_::_=>throw "source coupling witness vector changed"

theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.NMRSpinCoupling
