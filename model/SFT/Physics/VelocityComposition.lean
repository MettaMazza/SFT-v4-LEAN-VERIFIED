import SFT.Physics.VacuumLedgerProofs
namespace SFT.Physics.VelocityComposition
open LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
inductive Motion where
 | rest
 | speed (value : Rat)

theorem _root_.SFT.Physics.VelocityComposition.Motion.speed.inj : ∀ {value value_1 : Rat},
  SFT.Physics.VelocityComposition.Motion.speed value = SFT.Physics.VelocityComposition.Motion.speed value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.VelocityComposition.Motion.speed.inj_iff : ∀ (value value_1 : Rat),
  SFT.Physics.VelocityComposition.Motion.speed value = SFT.Physics.VelocityComposition.Motion.speed value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Physics.VelocityComposition.Motion.speed.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
inductive Held where
 | empty
 | part (value : Rat)

theorem _root_.SFT.Physics.VelocityComposition.Held.part.inj : ∀ {value value_1 : Rat},
  SFT.Physics.VelocityComposition.Held.part value = SFT.Physics.VelocityComposition.Held.part value_1 → value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.VelocityComposition.Held.part.inj_iff : ∀ (value value_1 : Rat),
  SFT.Physics.VelocityComposition.Held.part value = SFT.Physics.VelocityComposition.Held.part value_1 ↔ value = value_1 := by
  intros
  constructor
  · exact SFT.Physics.VelocityComposition.Held.part.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure Pair where
 forward : Rat
 held : Held

theorem Pair.mk.inj {x0 x1 y0 y1} (h : Pair.mk x0 x1 = Pair.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Pair.mk.inj_iff {x0 x1 y0 y1} : Pair.mk x0 x1 = Pair.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Pair.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def one : Rat := wholeRatio 1
def speed (value : Rat) : Except String Rat :=
 if !zero.blt value || one.blt value then .error "speed magnitude must be an exact positive part of the limiting One" else .ok value
def composeSameDirection : Motion → Motion → Except String Motion
 | .rest,right => .ok right
 | left,.rest => .ok left
 | .speed left,.speed right => do
   let u ← speed left
   let v ← speed right
   pure (.speed (← LeptonRatios.divide (add u v) (add one (multiply u v))))
def heldPair (value : Rat) : Except String Pair := do
 let u ← speed value
 let held := if u.num = u.den then Held.empty else Held.part (subtract one u)
 pure ⟨add one u,held⟩
def composeHeldPairs (left right : Rat) : Except String Pair := do
 let a ← heldPair left
 let b ← heldPair right
 let held := match a.held with
  | .empty => Held.empty
  | .part x => match b.held with
    | .empty => Held.empty
    | .part y => Held.part (multiply x y)
 pure ⟨multiply a.forward b.forward,held⟩
def recoverSpeed (pair : Pair) : Except String Rat :=
 match pair.held with
 | .empty => .ok one
 | .part held =>
   if !held.blt pair.forward then .error "held pair does not encode positive forward motion"
   else LeptonRatios.divide (subtract pair.forward held) (add pair.forward held)
set_option genInjectivity false in
structure BilinearCandidate where
 candidateId : String
 numeratorCross : Bool
 denominatorCross : Bool
 identityForcedTerms : List String
 limitAbsorbing : Bool

theorem BilinearCandidate.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : BilinearCandidate.mk x0 x1 x2 x3 x4 = BilinearCandidate.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem BilinearCandidate.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : BilinearCandidate.mk x0 x1 x2 x3 x4 = BilinearCandidate.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact BilinearCandidate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def bilinearCandidates : List BilinearCandidate :=
 [false,true].flatMap fun n => [false,true].map fun d =>
  ⟨SFT.Host.Text.join ["numerator-cross-",(if n then "present" else "absent"),"__denominator-cross-",(if d then "present" else "absent")],n,d,["left","right","denominator-One"],!n && d⟩
def candidateValue (left right : Rat) (numeratorCross denominatorCross : Bool) : Except String Rat := do
 let u ← speed left
 let v ← speed right
 let cross := multiply u v
 let numerator := if numeratorCross then add (add u v) cross else add u v
 let denominator := if denominatorCross then add one cross else one
 LeptonRatios.divide numerator denominator
def uniqueBilinearSurvivor : Except String BilinearCandidate :=
 match bilinearCandidates.filter BilinearCandidate.limitAbsorbing with
 | [] => .error "bilinear grammar did not force one velocity operation"
 | row :: tail => match tail with
   | [] => .ok row
   | _ :: _ => .error "bilinear grammar did not force one velocity operation"
def exactClosureGrid : List Rat :=
 [normalize 1 8 (by decide),normalize 1 4 (by decide),normalize 1 3 (by decide),normalize 1 2 (by decide),normalize 2 3 (by decide),normalize 3 4 (by decide),normalize 7 8 (by decide),one]
theorem typedLeftIdentity (m : Motion) : composeSameDirection .rest m = .ok m := rfl
theorem typedRightIdentity (m : Motion) : composeSameDirection m .rest = .ok m := by cases m <;> rfl
theorem bilinearCensusCount : bilinearCandidates.length = 4 := rfl
theorem bilinearUniqueCoordinates : (bilinearCandidates.filter BilinearCandidate.limitAbsorbing).map (fun c => (c.numeratorCross,c.denominatorCross)) = [(false,true)] := rfl
theorem bilinearLimitForcesCoordinates (n d : Bool) : (!n && d) = true → n = false ∧ d = true := by
 cases n <;> cases d <;> decide
def ratEqual (a b : Rat) : Bool := decide (a.num * b.den = b.num * a.den)
def motionEqual (x y : Except String Motion) : Bool :=
 match x with
 | .error _ => false
 | .ok a => match y with
   | .error _ => false
   | .ok b => match a with
     | .rest => match b with
       | .rest => true
       | .speed _ => false
     | .speed u => match b with
       | .rest => false
       | .speed v => ratEqual u v
def composeThreeLeft (u v w : Rat) : Except String Motion := do
 composeSameDirection (← composeSameDirection (.speed u) (.speed v)) (.speed w)
def composeThreeRight (u v w : Rat) : Except String Motion := do
 composeSameDirection (.speed u) (← composeSameDirection (.speed v) (.speed w))
set_option genInjectivity false in
structure Certificate where
 candidateCount : Nat
 survivor : String
 closure : Bool
 associativity : Bool
 pairEquivalence : Bool
 strictSublimit : Bool
 limitingSpeedAbsorbing : Bool
 typedRestIdentity : Bool
 lowSpeedDifferenceExact : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Certificate.mk.inj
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

def theoremCertificate : Except String Certificate := do
 let grid := exactClosureGrid
 let sub := grid.take (grid.length-1)
 let closure := grid.all fun u => grid.all fun v =>
  match composeSameDirection (.speed u) (.speed v) with
  | .error _ => false
  | .ok motion => match motion with
    | .rest => false
    | .speed x => zero.blt x && !one.blt x
 let associativity := grid.all fun u => grid.all fun v => grid.all fun w =>
  motionEqual (composeThreeLeft u v w) (composeThreeRight u v w)
 let pairEquivalence := grid.all fun u => grid.all fun v =>
  motionEqual ((composeHeldPairs u v >>= recoverSpeed).map Motion.speed) (composeSameDirection (.speed u) (.speed v))
 let strictSublimit := sub.all fun u => sub.all fun v =>
  match composeSameDirection (.speed u) (.speed v) with
  | .error _ => false
  | .ok motion => match motion with
    | .rest => false
    | .speed x => x.blt one
 let limiting := grid.all fun v => motionEqual (composeSameDirection (.speed one) (.speed v)) (.ok (.speed one))
 let rest := grid.all fun v => motionEqual (composeSameDirection .rest (.speed v)) (.ok (.speed v)) && motionEqual (composeSameDirection (.speed v) .rest) (.ok (.speed v))
 let difference := sub.all fun u => sub.all fun v =>
  match composeSameDirection (.speed u) (.speed v) with
  | .error _ => false
  | .ok motion => match motion with
    | .rest => false
    | .speed x => match LeptonRatios.divide (multiply (multiply u v) (add u v)) (add one (multiply u v)) with
      | .error _ => false
      | .ok y => ratEqual (subtract (add u v) x) y
 pure ⟨bilinearCandidates.length,(← uniqueBilinearSurvivor).candidateId,closure,associativity,pairEquivalence,strictSublimit,limiting,rest,difference⟩
end SFT.Physics.VelocityComposition
