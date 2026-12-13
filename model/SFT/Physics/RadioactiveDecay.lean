import SFT.Physics.NuclearResidualForceProofs
namespace SFT.Physics.RadioactiveDecay
open GeneratorOperations LeptonIntervals VacuumLedgerProofs
set_option genInjectivity false in
structure PrimitiveTransition where
 name : String
 supportRelation : String
 chargeRelation : String
 recurrenceRelation : String

theorem PrimitiveTransition.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : PrimitiveTransition.mk x0 x1 x2 x3 = PrimitiveTransition.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem PrimitiveTransition.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : PrimitiveTransition.mk x0 x1 x2 x3 = PrimitiveTransition.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact PrimitiveTransition.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def release : PrimitiveTransition := ⟨"boundary-release-or-decomposition","released-to-named-output-support","retained-across-complete-products","product-recurrences-close"⟩
def conversion : PrimitiveTransition := ⟨"held-label-conversion","constituent-count-retained","charge-label-converted-with-lepton-records","daughter-recurrence-closes"⟩
def deexcitation : PrimitiveTransition := ⟨"internal-level-deexcitation","constituent-count-retained","charge-label-retained","lower-recurrence-plus-radiative-record"⟩
def primitiveTransitionClasses : List PrimitiveTransition := [release,conversion,deexcitation]
def classifyPrimitiveTransition (releasesSupport convertsChargeLabel lowersRecurrence : Bool) : Except String PrimitiveTransition :=
 if releasesSupport then .ok release else if convertsChargeLabel then .ok conversion
 else if lowersRecurrence then .ok deexcitation
 else .error "an identity or unrecorded disappearance is not radioactive decay"
set_option genInjectivity false in
structure AlphaRepresentative where
 clusterMassCount : Nat
 clusterChargeCount : Nat
 primitiveClass : String

theorem AlphaRepresentative.mk.inj {x0 x1 x2 y0 y1 y2} (h : AlphaRepresentative.mk x0 x1 x2 = AlphaRepresentative.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem AlphaRepresentative.mk.inj_iff {x0 x1 x2 y0 y1 y2} : AlphaRepresentative.mk x0 x1 x2 = AlphaRepresentative.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact AlphaRepresentative.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def alphaRepresentative : Except String AlphaRepresentative := do
 let fibre ← AlphaCovers.binaryCount
 let mass ← AlphaCovers.positivePower (.integer (.ofNat fibre)) (.integer (.ofNat fibre))
 let transition ← classifyPrimitiveTransition true false false
 pure ⟨mass,fibre,transition.name⟩
set_option genInjectivity false in
structure BetaRepresentative where
 heldChargeOrientations : Nat
 leptonRecordCount : Nat
 primitiveClass : String

theorem BetaRepresentative.mk.inj {x0 x1 x2 y0 y1 y2} (h : BetaRepresentative.mk x0 x1 x2 = BetaRepresentative.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem BetaRepresentative.mk.inj_iff {x0 x1 x2 y0 y1 y2} : BetaRepresentative.mk x0 x1 x2 = BetaRepresentative.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact BetaRepresentative.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def betaRepresentative : Except String BetaRepresentative := do
 let transition ← classifyPrimitiveTransition false true false
 let binary ← AlphaCovers.binaryCount
 pure ⟨binary,binary,transition.name⟩
set_option genInjectivity false in
structure GammaRepresentative where
 levelRelationCount : Nat
 radiativeRecordCount : Nat
 primitiveClass : String

theorem GammaRepresentative.mk.inj {x0 x1 x2 y0 y1 y2} (h : GammaRepresentative.mk x0 x1 x2 = GammaRepresentative.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem GammaRepresentative.mk.inj_iff {x0 x1 x2 y0 y1 y2} : GammaRepresentative.mk x0 x1 x2 = GammaRepresentative.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact GammaRepresentative.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def gammaRepresentative : Except String GammaRepresentative := do
 let transition ← classifyPrimitiveTransition false false true
 let binary ← AlphaCovers.binaryCount
 pure ⟨binary,1,transition.name⟩
def compositeTransitionTrace (names : List String) : Except String (List String) := do
 if names.isEmpty then throw "a composite decay trace requires positive transition support"
 if names.any (fun name => !(primitiveTransitionClasses.any (fun row => row.name == name))) then
  throw "composite decay contains an ungenerated primitive"
 pure names
def positiveCount (message : String) : CountInput → Except String Nat
 | .boolean _ => .error message
 | .integer (.negSucc _) => .error message
 | .integer (.ofNat 0) => .error message
 | .integer (.ofNat (n+1)) => .ok (n+1)
def survivalPart (count : CountInput) : Except String Rat := do
 let k ← positiveCount "survival count must be a positive exact count" count
 let binary ← AlphaCovers.binaryCount
 let paths ← AlphaCovers.positivePower (.integer (.ofNat binary)) (.integer (.ofNat k))
 LeptonRatios.divide (wholeRatio 1) (wholeRatio paths)
def releasedPart (count : CountInput) : Except String Rat := do
 let survival ← survivalPart count
 RunningConvergence.positiveTake (wholeRatio 1) survival
def survivalTrace (length : CountInput) : Except String (List Rat) := do
 let n ← positiveCount "survival trace requires positive length" length
 (List.range n).mapM (fun rank => survivalPart (.integer (.ofNat (rank+1))))
set_option genInjectivity false in
structure Transport where
 halfLifeCount : Nat
 elapsedTime : Rat
 survivalPart : Rat
 releasedPart : Rat

theorem Transport.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Transport.mk x0 x1 x2 x3 = Transport.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Transport.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Transport.mk x0 x1 x2 x3 = Transport.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Transport.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def transportHalfLife (time : FoldFirstReturn.Input) (count : CountInput) : Except String Transport := do
 let time ← match time with
  | .nonFraction => .error "a dimensional half-life must be exact and positive"
  | .fraction t => if zero.blt t then .ok t else .error "a dimensional half-life must be exact and positive"
 let k ← positiveCount "half-life transport count must be positive" count
 let survival ← survivalPart count
 let released ← releasedPart count
 pure ⟨k,multiply time (wholeRatio k),survival,released⟩
set_option genInjectivity false in
structure Partition where
 completePathCount : Nat
 retainedPathCount : Nat
 releasedPathCount : Int
 retainedShare : Rat

theorem Partition.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Partition.mk x0 x1 x2 x3 = Partition.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Partition.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Partition.mk x0 x1 x2 x3 = Partition.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Partition.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def deterministicHalvingPartition (depth : CountInput) : Except String Partition := do
 let n ← positiveCount "path depth must be positive" depth
 let binary ← AlphaCovers.binaryCount
 let complete ← AlphaCovers.positivePower (.integer (.ofNat binary)) (.integer (.ofNat (n+1)))
 let retained ← AlphaCovers.positivePower (.integer (.ofNat binary)) (.integer (.ofNat n))
 let released ← RunningConvergence.positiveTake (wholeRatio complete) (wholeRatio retained)
 let share ← LeptonRatios.divide (wholeRatio retained) (wholeRatio complete)
 pure ⟨complete,retained,released.num,share⟩
theorem releaseClassification (charge recurrence : Bool) : classifyPrimitiveTransition true charge recurrence = .ok release := rfl
theorem conversionClassification (recurrence : Bool) : classifyPrimitiveTransition false true recurrence = .ok conversion := rfl
theorem deexcitationClassification : classifyPrimitiveTransition false false true = .ok deexcitation := rfl
theorem identityRejected : classifyPrimitiveTransition false false false = .error "an identity or unrecorded disappearance is not radioactive decay" := rfl
theorem completeClassification (support charge recurrence : Bool) (result : PrimitiveTransition)
 (h : classifyPrimitiveTransition support charge recurrence = .ok result) : result ∈ primitiveTransitionClasses := by
 cases support <;> cases charge <;> cases recurrence <;> cases h
 all_goals first | exact .head _ | exact .tail _ (.head _) | exact .tail _ (.tail _ (.head _))
theorem originalAlpha : alphaRepresentative = .ok ⟨4,2,release.name⟩ := rfl
theorem originalBeta : betaRepresentative = .ok ⟨2,2,conversion.name⟩ := rfl
theorem originalGamma : gammaRepresentative = .ok ⟨2,1,deexcitation.name⟩ := rfl
end SFT.Physics.RadioactiveDecay
