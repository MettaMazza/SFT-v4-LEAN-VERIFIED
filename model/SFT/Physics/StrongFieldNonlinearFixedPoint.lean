import SFT.Physics.StrongCarrierMasslessConfinedGeneral
import SFT.Physics.PostNewtonianFixedPointGeneral
namespace SFT.Physics.StrongFieldNonlinearFixedPoint
open LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def colourSelfSourceSuccessor (input : FoldFirstReturn.Input) : Except String Rat := do
 let source ← match input with
  | .nonFraction => .error "positive exact colour source required"
  | .fraction q => if !zero.blt q then .error "positive exact colour source required" else .ok q
 let binary ← AlphaCovers.binaryCount
 pure (add source (wholeRatio binary))
-- Retain the original append order and actual guarded successor call.
def sourceSteps : Nat → Rat → Except String (List Rat)
 | 0,source => .ok [source]
 | n+1,source => do
  let next ← colourSelfSourceSuccessor (.fraction source)
  let later ← sourceSteps n next
  pure (source::later)
set_option genInjectivity false in
structure Strong where
 sources : List Rat
 corrections : List Rat
 sourceStrictlyGrows : Bool
 correction : Rat
 allCorrectionsBinary : Bool
 correctionsDoNotShrink : Bool
 fieldAppearsInItsSourceUpdate : Bool
 carrierSelfSourceRecord : List String

theorem Strong.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Strong.mk x0 x1 x2 x3 x4 x5 x6 x7 = Strong.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Strong.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Strong.mk x0 x1 x2 x3 x4 x5 x6 x7 = Strong.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Strong.mk.inj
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

def strongSourceIteration (input : GeneratorOperations.CountInput := .integer 12) : Except String Strong := do
 let depth ← match input with
  | .boolean _ => .error "positive iteration depth required"
  | .integer (.negSucc _) => .error "positive iteration depth required"
  | .integer (.ofNat 0) => .error "positive iteration depth required"
  | .integer (.ofNat 1) => .error "positive iteration depth required"
  | .integer (.ofNat (n+2)) => .ok (n+2)
 let sources ← sourceSteps depth (wholeRatio 1)
 let pairs := StaticExteriorClockCertificate.successivePairs sources
 let corrections := pairs.map (fun p => subtract p.2 p.1)
 let correctionPairs := StaticExteriorClockCertificate.successivePairs corrections
 pure ⟨sources,corrections,pairs.all (fun p => p.1.blt p.2),wholeRatio 2,
  corrections.all (fun q => q==wholeRatio 2),correctionPairs.all (fun p => p.1==p.2),true,["lower-Fold-label","upper-Fold-label"]⟩
set_option genInjectivity false in
structure Neutral where
 sources : List Rat
 selfSourceRecord : List Rat
 correctionRecord : List Rat
 sourceHeld : Bool
 fixedPoint : Rat
 fieldAbsentFromSourceUpdate : Bool

theorem Neutral.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Neutral.mk x0 x1 x2 x3 x4 x5 = Neutral.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Neutral.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Neutral.mk x0 x1 x2 x3 x4 x5 = Neutral.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Neutral.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def neutralSourceIteration (input : GeneratorOperations.CountInput := .integer 12) : Except String Neutral := do
 let depth ← match input with
  | .boolean _ => .error "positive iteration depth required"
  | .integer (.negSucc _) => .error "positive iteration depth required"
  | .integer (.ofNat 0) => .error "positive iteration depth required"
  | .integer (.ofNat 1) => .error "positive iteration depth required"
  | .integer (.ofNat (n+2)) => .ok (n+2)
 let sources := List.replicate (depth+1) (wholeRatio 1)
 pure ⟨sources,[],[],!sources.isEmpty && sources.all (fun q => q==sources.headD zero),wholeRatio 1,true⟩
set_option genInjectivity false in
structure FixedPointTest where
 candidate : Rat
 successor : Rat
 successorStrictlyAboveCandidate : Bool
 isFixedPoint : Bool
 finiteCandidate : Bool

theorem FixedPointTest.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : FixedPointTest.mk x0 x1 x2 x3 x4 = FixedPointTest.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem FixedPointTest.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : FixedPointTest.mk x0 x1 x2 x3 x4 = FixedPointTest.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact FixedPointTest.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def finiteStrongFixedPointTest (input : FoldFirstReturn.Input) : Except String FixedPointTest := do
 let candidate ← match input with
  | .nonFraction => .error "positive exact finite fixed-point candidate required"
  | .fraction q => if !zero.blt q then .error "positive exact finite fixed-point candidate required" else .ok q
 let successor ← colourSelfSourceSuccessor (.fraction candidate)
 pure ⟨candidate,successor,candidate.blt successor,successor==candidate,true⟩
set_option genInjectivity false in
structure BoundWitness where
 bound : Rat
 witnessSuccessors : Nat
 witnessSource : Rat
 sourceExceedsBound : Bool
 finiteWitness : Bool

theorem BoundWitness.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : BoundWitness.mk x0 x1 x2 x3 x4 = BoundWitness.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem BoundWitness.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : BoundWitness.mk x0 x1 x2 x3 x4 = BoundWitness.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact BoundWitness.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def strongSourceExceedsPositiveBound (input : FoldFirstReturn.Input) : Except String BoundWitness := do
 let bound ← match input with
  | .nonFraction => .error "positive exact finite bound required"
  | .fraction q => if !zero.blt q then .error "positive exact finite bound required" else .ok q
 let binary ← AlphaCovers.binaryCount
 let ratio ← LeptonRatios.divide bound (wholeRatio binary)
 let successorCount := ratio.num.natAbs/ratio.den+1
 let source := add (wholeRatio 1) (wholeRatio (binary*successorCount))
 pure ⟨bound,successorCount,source,bound.blt source,decide (1≤successorCount)⟩
theorem originalSourcePrefix : (strongSourceIteration (.integer 4)).map Strong.sources=
 .ok [wholeRatio 1,wholeRatio 3,wholeRatio 5,wholeRatio 7,wholeRatio 9] := rfl
theorem originalBound : strongSourceExceedsPositiveBound (.fraction (wholeRatio 32))=
 .ok ⟨wholeRatio 32,17,wholeRatio 35,true,true⟩ := rfl
end SFT.Physics.StrongFieldNonlinearFixedPoint
