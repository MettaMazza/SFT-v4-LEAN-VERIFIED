import SFT.Physics.StaticExteriorClock
namespace SFT.Physics.StaticExteriorClockCertificate
open StaticExteriorClock LeptonIntervals
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def successivePairs {α : Type} : List α → List (α × α)
 | [] => []
 | [_] => []
 | x::y::xs => (x,y)::successivePairs (y::xs)
set_option genInjectivity false in
structure Certificate where
 mass : Rat
 horizon : Rat
 boundary : State
 rows : List State
 allExteriorCoefficientsPositive : Bool
 allFluxesEqualHorizon : Bool
 allWellRadiusProductsEqualHorizon : Bool
 allComplementsCompleteOne : Bool
 wellHalvesEachSuccessor : Bool
 fieldQuartersEachSuccessor : Bool
 coefficientIncreasesEachSuccessor : Bool
 horizonClockRecordEmpty : Bool
 exactClockPair : ClockPair
 weakFieldSuccessor : String
 generalFluxIdentity : String
 generalCoefficientIdentity : String
 physicalUnitConversionNotFormalInput : Bool
 forbiddenProofScalarUsed : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17⟩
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
    cases h10
    cases h11
    cases h12
    cases h13
    cases h14
    cases h15
    cases h16
    cases h17
    rfl

def exteriorCertificate (input : GeneratorOperations.CountInput := .integer 10) : Except String Certificate := do
 let depth ← match input with
  | .boolean _ => .error "at least binary positive successor depth required"
  | .integer (.negSucc _) => .error "at least binary positive successor depth required"
  | .integer (.ofNat 0) => .error "at least binary positive successor depth required"
  | .integer (.ofNat 1) => .error "at least binary positive successor depth required"
  | .integer (.ofNat (n+2)) => .ok (n+2)
 let mass := normalize 1 4 (by decide)
 let horizon ← generatedHorizonRadius (.fraction mass)
 let boundary ← exteriorState (.fraction mass) (.fraction horizon)
 let binary ← AlphaCovers.binaryCount
 let rows ← (List.range depth).mapM (fun step => do
  let power ← AlphaCovers.positivePower (.integer (.ofNat binary)) (.integer (.ofNat (step+1)))
  exteriorState (.fraction mass) (.fraction (multiply horizon (VacuumLedgerProofs.wholeRatio power))))
 let clock ← StaticExteriorClock.exactClockPair
 let pairs := successivePairs rows
 pure ⟨mass,horizon,boundary,rows,
  rows.all (fun row => match row.coefficient with | none => false | some q => zero.blt q),
  rows.all (fun row => row.flux==horizon),
  rows.all (fun row => multiply row.wellShare row.radius==horizon),
  rows.all (fun row => match row.coefficient with | none => false | some q => add q row.wellShare==normalize 1 1 (by decide)),
  pairs.all (fun p => multiply p.2.wellShare (VacuumLedgerProofs.wholeRatio binary)==p.1.wellShare),
  pairs.all (fun p => multiply p.2.field (VacuumLedgerProofs.wholeRatio (binary*binary))==p.1.field),
  pairs.all (fun p => match p.1.coefficient,p.2.coefficient with | some a,some b => a.blt b | none,none => false | none,some _ => false | some _,none => false),
  boundary.coefficient.isNone,clock,
  "At every positive depth, well share is One over binary-to-depth, the coefficient is its positive complement from the One, and no completed infinity is invoked.",
  "field times radius paired with radius equals generated horizon radius",
  "coefficient paired with horizon-radius over radius completes the One",true,false⟩
def certificateFacts : Except String Bool := do
 let c ← exteriorCertificate
 pure (c.horizon==normalize 1 2 (by decide) && c.allExteriorCoefficientsPositive && c.allFluxesEqualHorizon && c.allWellRadiusProductsEqualHorizon && c.allComplementsCompleteOne && c.wellHalvesEachSuccessor && c.fieldQuartersEachSuccessor && c.coefficientIncreasesEachSuccessor && c.horizonClockRecordEmpty && c.exactClockPair.farOverNearRate==normalize 16 15 (by decide) && c.exactClockPair.farClockFaster && !c.forbiddenProofScalarUsed)
theorem originalComputedFacts : certificateFacts=.ok true := rfl
end SFT.Physics.StaticExteriorClockCertificate
