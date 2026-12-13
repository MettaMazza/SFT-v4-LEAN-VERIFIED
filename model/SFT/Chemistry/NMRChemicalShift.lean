import SFT.Chemistry.ComponentExchange
namespace SFT.Chemistry.NMRChemicalShift
open SFT.Host SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion SFT.Foundation.ExactOperations
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
inductive Magnitude where
 | fraction (value : Rat)
 | emptyOne
 | otherEmptyOne (identity : String)
 | invalid

theorem _root_.SFT.Chemistry.NMRChemicalShift.Magnitude.fraction.inj : ∀ {value value_1 : Rat},
  SFT.Chemistry.NMRChemicalShift.Magnitude.fraction value = SFT.Chemistry.NMRChemicalShift.Magnitude.fraction value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.NMRChemicalShift.Magnitude.fraction.inj_iff : ∀ (value value_1 : Rat),
  SFT.Chemistry.NMRChemicalShift.Magnitude.fraction value = SFT.Chemistry.NMRChemicalShift.Magnitude.fraction value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.NMRChemicalShift.Magnitude.fraction.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.NMRChemicalShift.Magnitude.otherEmptyOne.inj : ∀ {identity identity_1 : String},
  SFT.Chemistry.NMRChemicalShift.Magnitude.otherEmptyOne identity =
      SFT.Chemistry.NMRChemicalShift.Magnitude.otherEmptyOne identity_1 →
    identity = identity_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.NMRChemicalShift.Magnitude.otherEmptyOne.inj_iff : ∀ (identity identity_1 : String),
  SFT.Chemistry.NMRChemicalShift.Magnitude.otherEmptyOne identity =
      SFT.Chemistry.NMRChemicalShift.Magnitude.otherEmptyOne identity_1 ↔
    identity = identity_1 := by
  intros
  constructor
  · exact SFT.Chemistry.NMRChemicalShift.Magnitude.otherEmptyOne.inj
  · rintro rfl
    rfl

def isEmptyOne : Magnitude → Bool
 | .emptyOne => true
 | .otherEmptyOne identity => Text.equal identity "empty-One"
 | .fraction _ | .invalid => false

def positiveFraction : Magnitude → Bool
 | .fraction ⟨.ofNat n,_,_,_⟩ => n > 0
 | .fraction ⟨.negSucc _,_,_,_⟩ => false
 | .emptyOne | .otherEmptyOne _ | .invalid => false

set_option genInjectivity false in
structure ShiftRecord where
 molecularCarrier : HeldLabel
 nucleus : HeldLabel
 site : HeldLabel
 reference : HeldLabel
 solvent : HeldLabel
 condition : HeldLabel
 position : PositiveCount
 shiftSide : HeldLabel
 shiftMagnitude : Magnitude
 uncertainty : Magnitude

theorem ShiftRecord.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : ShiftRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = ShiftRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem ShiftRecord.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : ShiftRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = ShiftRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact ShiftRecord.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    rfl


def makeRecord (carrier nucleus site reference solvent condition : HeldLabel)
 (position : PositiveCount) (side : HeldLabel) (magnitude uncertainty : Magnitude) : Except String ShiftRecord := do
 if !Text.equal carrier.family "molecular-carrier" || !Text.equal nucleus.family "nmr-nucleus" ||
  !Text.equal site.family "nuclear-site" || !Text.equal reference.family "nmr-reference" ||
  !Text.equal solvent.family "solvent" || !Text.equal condition.family "nmr-condition" ||
  !Text.equal side.family "chemical-shift-side" then throw "complete held NMR shift identity required"
 if !(Text.equal side.label "higher-frequency" || Text.equal side.label "lower-frequency" || Text.equal side.label "coincident") then
  throw "chemical-shift side is not generated"
 if Text.equal side.label "coincident" then
  if !isEmptyOne magnitude then throw "coincident shift requires structural EmptyOne"
 else if !positiveFraction magnitude then throw "a resolved NMR shift requires an exact positive magnitude"
 if !isEmptyOne uncertainty && !positiveFraction uncertainty then throw "reported uncertainty must be positive or structurally absent"
 pure ⟨carrier,nucleus,site,reference,solvent,condition,position,side,magnitude,uncertainty⟩

def exactShiftRelation (sample reference : Rat) : Except String (HeldLabel × Magnitude) := do
 match sample.num,reference.num with
 | .ofNat n,.ofNat m =>
  let d := sample.den
  let e := reference.den
  let hd := sample.den_nz
  if hn : 0 < n then
   if hm : 0 < m then
    if equal : n*e = m*d then return (← heldLabel "chemical-shift-side" "coincident", .emptyOne)
    else
     let denominator := d*m
     let positiveDenominator := Nat.mul_pos (Nat.pos_of_ne_zero hd) hm
     if higher : m*d < n*e then
      let value := normalizePositive (n*e-m*d) denominator (SFT.Foundation.ExactCast.subtractPositive _ _ higher) positiveDenominator
      return (← heldLabel "chemical-shift-side" "higher-frequency",.fraction ⟨.ofNat value.numerator,value.denominator,value.denominatorNonzero,value.reduced⟩)
     else
      let lower := Nat.lt_of_le_of_ne (Nat.le_of_not_lt higher) equal
      let value := normalizePositive (m*d-n*e) denominator (SFT.Foundation.ExactCast.subtractPositive _ _ lower) positiveDenominator
      return (← heldLabel "chemical-shift-side" "lower-frequency",.fraction ⟨.ofNat value.numerator,value.denominator,value.denominatorNonzero,value.reduced⟩)
   else throw "NMR frequencies require exact positive support"
  else throw "NMR frequencies require exact positive support"
 | .ofNat _,.negSucc _ => throw "NMR frequencies require exact positive support"
 | .negSucc _,.ofNat _ => throw "NMR frequencies require exact positive support"
 | .negSucc _,.negSucc _ => throw "NMR frequencies require exact positive support"

def completeShiftVector (rows : List ShiftRecord) : Except String (List ShiftRecord) := do
 if rows.isEmpty || !(rows.zipIdx.all fun (row,i) => row.position.value == i+1) then
  throw "NMR shift vector must be complete and ordered"
 match rows with
 | [] => throw "NMR shift vector must be complete and ordered"
 | first::_ =>
  if !(rows.all fun row => equalLabel row.molecularCarrier first.molecularCarrier &&
   equalLabel row.reference first.reference && equalLabel row.solvent first.solvent && equalLabel row.condition first.condition) then
   throw "NMR shift vector crossed a retained comparison boundary"
  if !(rows.zipIdx.all fun (row,i) => (rows.drop (i+1)).all fun other =>
   !(equalLabel row.nucleus other.nucleus && equalLabel row.site other.site)) then
   throw "NMR shift vector duplicated a nucleus-site identity"
  pure rows

def exampleRow (position : Nat) (site : String) (side : HeldLabel) (magnitude uncertainty : Magnitude) : Except String ShiftRecord := do
 makeRecord (← heldLabel "molecular-carrier" "molecule-a") (← heldLabel "nmr-nucleus" "one-H")
  (← heldLabel "nuclear-site" site) (← heldLabel "nmr-reference" "reference-a")
  (← heldLabel "solvent" "solvent-a") (← heldLabel "nmr-condition" "condition-a") (← count position) side magnitude uncertainty

def witnesses : Except String (List Bool) := do
 let literal := fun (n d : Nat) (hn : 0 < n) (hd : 0 < d) =>
  let q := normalizePositive n d hn hd
  (⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩ : Rat)
 let (sideA,magA) ← exactShiftRelation (literal 1001 1 (by decide) (by decide)) (literal 1000 1 (by decide) (by decide))
 let (sideB,magB) ← exactShiftRelation (literal 1000 1 (by decide) (by decide)) (literal 1000 1 (by decide) (by decide))
 let rows := [← exampleRow 1 "site-a" sideA magA (.fraction (literal 1 10000 (by decide) (by decide))),← exampleRow 2 "site-b" sideB magB .emptyOne]
 let vector ← completeShiftVector rows
 let successor ← completeShiftVector (rows ++ [← exampleRow 3 "site-c" sideA magA .emptyOne])
 match vector with
 | a::b::[] =>
  let carrier ← heldLabel "molecular-carrier" "molecule-a"
  let reference ← heldLabel "nmr-reference" "reference-a"
  let solvent ← heldLabel "solvent" "solvent-a"
  let condition ← heldLabel "nmr-condition" "condition-a"
  let relation := match a.shiftMagnitude with
   | .fraction q => match q.num with | .ofNat n => n == 1 && q.den == 1000 | .negSucc _ => false
   | .emptyOne | .otherEmptyOne _ | .invalid => false
  let uncertainty := match a.uncertainty with
   | .fraction q => match q.num with | .ofNat n => n == 1 && q.den == 10000 | .negSucc _ => false
   | .emptyOne | .otherEmptyOne _ | .invalid => false
  pure [equalLabel a.molecularCarrier carrier,Text.equal a.nucleus.label "one-H",!equalLabel a.site b.site,
   vector.all (fun row=>equalLabel row.reference reference),
   vector.all (fun row=>equalLabel row.solvent solvent && equalLabel row.condition condition),
   relation && isEmptyOne b.shiftMagnitude,uncertainty && Text.equal b.shiftSide.label "coincident",successor.length==3]
 | [] => throw "source NMR witness vector changed"
 | _::[] => throw "source NMR witness vector changed"
 | _::_::_::_ => throw "source NMR witness vector changed"

theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.NMRChemicalShift
