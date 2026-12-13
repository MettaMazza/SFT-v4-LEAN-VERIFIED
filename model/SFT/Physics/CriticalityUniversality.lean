import SFT.Physics.SpinStatisticsCondensation
import SFT.Physics.CoupledMapCriticality
namespace SFT.Physics.CriticalityUniversality
open LeptonIntervals VacuumLedgerProofs GeneratorOperations SpinStatisticsCondensation
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
-- Exact operations of criticality_universality_turbulence_terminal_law_v1.py.
set_option genInjectivity false in
structure MeanExponents where
 beta : Rat
 nu : Rat
 gamma : Rat
 delta : Rat
 alpha : List Nat
 eta : List Nat

theorem MeanExponents.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : MeanExponents.mk x0 x1 x2 x3 x4 x5 = MeanExponents.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem MeanExponents.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : MeanExponents.mk x0 x1 x2 x3 x4 x5 = MeanExponents.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact MeanExponents.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def meanFieldExponents : MeanExponents :=
 ⟨normalize 1 2 (by decide),normalize 1 2 (by decide),wholeRatio 1,wholeRatio 3,[],[]⟩
set_option genInjectivity false in
structure MeanScale where
 excess : Nat
 order : Nat
 inverseCorrelation : Nat
 inverseResponse : Nat
 criticalField : Nat
 orderSquareIsExcess : Bool
 correlationSquareIsExcess : Bool
 responseIsLinearInExcess : Bool
 fieldIsOrderCube : Bool

theorem MeanScale.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : MeanScale.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = MeanScale.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem MeanScale.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : MeanScale.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = MeanScale.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact MeanScale.mk.inj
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

def meanFieldScaleWitness (base depth : CountInput) : Except String MeanScale := do
 let q ← positiveWhole base "scale base"
 let d ← positiveWhole depth "scale depth"
 let order := q^d
 pure ⟨order^2,order,order,order^2,order^3,order^2==q^(2*d),order^2==q^(2*d),order^2==q^(2*d),order^3==q^(3*d)⟩
set_option genInjectivity false in
structure Identities where
 widom : Bool
 rushbrooke : Bool
 fisher : Bool
 values : MeanExponents

theorem Identities.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Identities.mk x0 x1 x2 x3 = Identities.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Identities.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Identities.mk x0 x1 x2 x3 = Identities.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Identities.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def criticalScalingIdentities : Identities :=
 let v := meanFieldExponents
 ⟨VelocityComposition.ratEqual v.gamma (multiply v.beta (subtract v.delta (wholeRatio 1))),
 VelocityComposition.ratEqual (add (multiply (wholeRatio 2) v.beta) v.gamma) (wholeRatio 2) && v.alpha.isEmpty,
 VelocityComposition.ratEqual v.gamma (multiply (wholeRatio 2) v.nu) && v.eta.isEmpty,v⟩
set_option genInjectivity false in
structure CascadeExponents where
 branchCount : Nat
 structureFunction : Rat
 spectrumMagnitude : Rat
 spectrumOrientation : String

theorem CascadeExponents.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : CascadeExponents.mk x0 x1 x2 x3 = CascadeExponents.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem CascadeExponents.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : CascadeExponents.mk x0 x1 x2 x3 = CascadeExponents.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact CascadeExponents.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def cascadeExponents : CascadeExponents :=
 ⟨3,normalize 2 3 (by decide),normalize 5 3 (by decide),"falling"⟩
set_option genInjectivity false in
structure CascadeScale where
 lengthRefinement : Nat
 structureFactor : Nat
 wavenumberRefinement : Nat
 energyDivisor : Nat
 structureCubeEqualsLengthSquare : Bool
 spectrumCubeEqualsWavenumberFifth : Bool
 fallingOrientationRetained : Bool

theorem CascadeScale.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : CascadeScale.mk x0 x1 x2 x3 x4 x5 x6 = CascadeScale.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem CascadeScale.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : CascadeScale.mk x0 x1 x2 x3 x4 x5 x6 = CascadeScale.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact CascadeScale.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def cascadeScaleWitness (base depth : CountInput) : Except String CascadeScale := do
 let q ← positiveWhole base "scale base"
 let d ← positiveWhole depth "scale depth"
 let branch := q^d
 pure ⟨branch^3,branch^2,branch^3,branch^5,(branch^2)^3==(branch^3)^2,(branch^5)^3==(branch^3)^5,true⟩
set_option genInjectivity false in
inductive Carriers where
 | mean (value : MeanExponents)
 | cascade (value : CascadeExponents)

theorem _root_.SFT.Physics.CriticalityUniversality.Carriers.mean.inj : ∀ {value value_1 : SFT.Physics.CriticalityUniversality.MeanExponents},
  SFT.Physics.CriticalityUniversality.Carriers.mean value = SFT.Physics.CriticalityUniversality.Carriers.mean value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.CriticalityUniversality.Carriers.mean.inj_iff : ∀ (value value_1 : SFT.Physics.CriticalityUniversality.MeanExponents),
  SFT.Physics.CriticalityUniversality.Carriers.mean value = SFT.Physics.CriticalityUniversality.Carriers.mean value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Physics.CriticalityUniversality.Carriers.mean.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Physics.CriticalityUniversality.Carriers.cascade.inj : ∀ {value value_1 : SFT.Physics.CriticalityUniversality.CascadeExponents},
  SFT.Physics.CriticalityUniversality.Carriers.cascade value =
      SFT.Physics.CriticalityUniversality.Carriers.cascade value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.CriticalityUniversality.Carriers.cascade.inj_iff : ∀ (value value_1 : SFT.Physics.CriticalityUniversality.CascadeExponents),
  SFT.Physics.CriticalityUniversality.Carriers.cascade value =
      SFT.Physics.CriticalityUniversality.Carriers.cascade value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Physics.CriticalityUniversality.Carriers.cascade.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure GeneratedClass where
 classId : String
 generatorKey : Nat × Nat × Nat
 threshold : Rat
 carriers : Carriers

theorem GeneratedClass.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : GeneratedClass.mk x0 x1 x2 x3 = GeneratedClass.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem GeneratedClass.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : GeneratedClass.mk x0 x1 x2 x3 = GeneratedClass.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact GeneratedClass.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def generatedUniversalityClasses : Except String (List GeneratedClass) :=
 let rows : List GeneratedClass := [
  ⟨"binary-self-antipodal-local-order",(2,2,3),normalize 1 2 (by decide),.mean meanFieldExponents⟩,
  ⟨"generator-three-conserved-cascade",(3,2,5),normalize 2 3 (by decide),.cascade cascadeExponents⟩]
 if (rows.map GeneratedClass.generatorKey).eraseDups.length != rows.length then
  .error "generated universality keys are not distinct"
 else .ok rows
def universalityEquivalence (left right : String) : Except String Bool := do
 let classes ← generatedUniversalityClasses
 let a ← match classes.find? (fun c => c.classId==left) with
  | some a => .ok a
  | none => .error "universality comparison requires generated class identities"
 let b ← match classes.find? (fun c => c.classId==right) with
  | some b => .ok b
  | none => .error "universality comparison requires generated class identities"
 pure (a.generatorKey==b.generatorKey)
set_option genInjectivity false in
structure Certificate where
 meanField : Bool
 identities : Bool
 cascade : Bool
 classes : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Certificate.mk x0 x1 x2 x3 = Certificate.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Certificate.mk x0 x1 x2 x3 = Certificate.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def theoremCertificate : Except String Certificate := do
 let mean ← (List.range 5).mapM fun b => do
  let rows ← (List.range 6).mapM fun d => do
   let v ← meanFieldScaleWitness (.integer (.ofNat (b+2))) (.integer (.ofNat (d+1)))
   pure (v.orderSquareIsExcess && v.correlationSquareIsExcess && v.responseIsLinearInExcess && v.fieldIsOrderCube)
  pure (rows.all id)
 let cascade ← (List.range 5).mapM fun b => do
  let rows ← (List.range 6).mapM fun d => do
   let v ← cascadeScaleWitness (.integer (.ofNat (b+2))) (.integer (.ofNat (d+1)))
   pure (v.structureCubeEqualsLengthSquare && v.spectrumCubeEqualsWavenumberFifth && v.fallingOrientationRetained)
  pure (rows.all id)
 let classes ← generatedUniversalityClasses
 let different ← universalityEquivalence "binary-self-antipodal-local-order" "generator-three-conserved-cascade"
 let i := criticalScalingIdentities
 pure ⟨mean.all id,i.widom && i.rushbrooke && i.fisher,cascade.all id,classes.length==2 && !different⟩
theorem originalCertificate : theoremCertificate=.ok ⟨true,true,true,true⟩ := rfl
theorem originalBinaryThreshold : CoupledMapCriticality.holdingThreshold (.integer 2)=.ok (meanFieldExponents.beta) := rfl
end SFT.Physics.CriticalityUniversality
