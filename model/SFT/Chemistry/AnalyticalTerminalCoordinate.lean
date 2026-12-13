import SFT.Chemistry.FluorescenceYieldLifetime
namespace SFT.Chemistry.AnalyticalTerminalCoordinate
open SFT.Host SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion SFT.Foundation.ExactOperations
open NMRChemicalShift FluorescenceYieldLifetime
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Coordinate where
 carrier : HeldLabel
 coordinateKind : HeldLabel
 coordinate : Magnitude
 responseKind : HeldLabel
 response : Magnitude
 side : HeldLabel
 condition : HeldLabel
 position : PositiveCount

theorem Coordinate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Coordinate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Coordinate.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Coordinate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Coordinate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Coordinate.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Coordinate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


def makeRecord (carrier coordinateKind : HeldLabel) (coordinate : Magnitude)
 (responseKind : HeldLabel) (response : Magnitude) (side condition : HeldLabel) (position : PositiveCount) : Except String Coordinate := do
 if !Text.equal carrier.family "analytical-carrier" || !Text.equal coordinateKind.family "analytical-coordinate-kind" ||
  !Text.equal responseKind.family "analytical-response-kind" || !Text.equal side.family "held-side" || !Text.equal condition.family "analytical-condition" then
  throw "complete held analytical coordinate identity required"
 if !isEmptyOne coordinate && !positiveFraction coordinate then throw "analytical coordinate must be exact positive support or structural absence"
 if !isEmptyOne response && !positiveFraction response then throw "analytical response must be exact positive support or structural absence"
 if !(["higher","lower","preserving","alternating","coincident","unresolved"].any (Text.equal side.label)) then throw "analytical held side was not generated"
 if Text.equal side.label "coincident" && !isEmptyOne coordinate then throw "coincident coordinate requires structural EmptyOne"
 pure ⟨carrier,coordinateKind,coordinate,responseKind,response,side,condition,position⟩

def exactSideRelation (source terminal : Rat) : Except String (HeldLabel × Magnitude) := do
 match source.num,terminal.num with
 | .ofNat n,.ofNat m =>
  if n>0 then
   if m>0 then
    let d := source.den
    let e := terminal.den
    if eq : n*e=m*d then return (← heldLabel "held-side" "coincident",.emptyOne)
    else
     let positiveDenominator := Nat.mul_pos (Nat.pos_of_ne_zero source.den_nz) (Nat.pos_of_ne_zero terminal.den_nz)
     if higher : n*e<m*d then
      let q := normalizePositive (m*d-n*e) (d*e) (SFT.Foundation.ExactCast.subtractPositive _ _ higher) positiveDenominator
      return (← heldLabel "held-side" "higher",.fraction ⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩)
     else
      let lower := Nat.lt_of_le_of_ne (Nat.le_of_not_lt higher) (fun h=>eq h.symm)
      let q := normalizePositive (n*e-m*d) (d*e) (SFT.Foundation.ExactCast.subtractPositive _ _ lower) positiveDenominator
      return (← heldLabel "held-side" "lower",.fraction ⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩)
   else throw "relation endpoints require exact positive support"
  else throw "relation endpoints require exact positive support"
 | .ofNat _,.negSucc _=>throw "relation endpoints require exact positive support"
 | .negSucc _,.ofNat _=>throw "relation endpoints require exact positive support"
 | .negSucc _,.negSucc _=>throw "relation endpoints require exact positive support"

def completeVector (rows : List Coordinate) : Except String (List Coordinate) := do
 if rows.isEmpty || !(rows.zipIdx.all fun (row,i)=>row.position.value==i+1) then throw "analytical vector must be complete and ordered"
 match rows with
 | []=>throw "analytical vector must be complete and ordered"
 | first::_=>
  if !(rows.all fun row=>equalLabel row.carrier first.carrier && equalLabel row.condition first.condition) then throw "analytical vector crossed its retained carrier/condition boundary"
  if !(rows.zipIdx.all fun (row,i)=>(rows.drop (i+1)).all fun other=>
   !(equalLabel row.coordinateKind other.coordinateKind && sameMagnitude row.coordinate other.coordinate &&
    equalLabel row.responseKind other.responseKind && equalLabel row.side other.side)) then throw "analytical vector duplicated a coordinate-response identity"
  pure rows

def sameRecord (a b : Coordinate) : Bool :=
 equalLabel a.carrier b.carrier && equalLabel a.coordinateKind b.coordinateKind && sameMagnitude a.coordinate b.coordinate &&
 equalLabel a.responseKind b.responseKind && sameMagnitude a.response b.response && equalLabel a.side b.side && equalLabel a.condition b.condition && a.position.value==b.position.value

def sourceRows (key : String) : Except String (List Coordinate) := do
 let literal := fun (n d : Nat) (hn : 0<n) (hd : 0<d)=>
  let q := normalizePositive n d hn hd
  (⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩ : Rat)
 let carrier ← heldLabel "analytical-carrier" (Text.intercalate "" ["carrier-",key])
 let condition ← heldLabel "analytical-condition" (Text.intercalate "" ["condition-",key])
 let (side,coordinate) ← exactSideRelation (literal 3 1 (by decide) (by decide)) (literal 5 1 (by decide) (by decide))
 completeVector [← makeRecord carrier (← heldLabel "analytical-coordinate-kind" "coordinate-a") coordinate
  (← heldLabel "analytical-response-kind" "response-a") (.fraction (literal 2 3 (by decide) (by decide))) side condition (← count 1),
  ← makeRecord carrier (← heldLabel "analytical-coordinate-kind" "coordinate-b") (.fraction (literal 7 2 (by decide) (by decide)))
  (← heldLabel "analytical-response-kind" "response-b") .emptyOne (← heldLabel "held-side" "unresolved") condition (← count 2)]

def witnesses (key : String) : Except String (List Bool) := do
 let rows ← sourceRows key
 let again ← completeVector rows
 match rows with
 | first::_=>pure [rows.all (fun row=>equalLabel row.carrier first.carrier),!isEmptyOne first.coordinate,
  fractionMatches first.response 2 3,Text.equal first.side.label "higher",
  (rows.drop 1).all (fun row=>isEmptyOne row.response),rows.all (fun row=>equalLabel row.condition first.condition),
  rows.length==2,again.length==rows.length && (again.zip rows).all (fun (a,b)=>sameRecord a b)]
 | []=>throw "source analytical witness vector changed"

theorem infraredOriginalWitnesses : witnesses "012" = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.AnalyticalTerminalCoordinate
