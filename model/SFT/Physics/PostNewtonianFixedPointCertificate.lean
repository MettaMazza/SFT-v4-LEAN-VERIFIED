import SFT.Physics.PostNewtonianFixedPoint
namespace SFT.Physics.PostNewtonianFixedPointCertificate
open PostNewtonianFixedPoint LeptonIntervals
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Certificate where
 structural : Structural
 fixedCandidates : List Rat
 admissibleFixedPoints : List Rat
 values : List Rat
 errors : List Rat
 corrections : List Rat
 errorFactors : List Rat
 correctionFactors : List Rat
 valuesIncreaseBelowFixed : Bool
 errorsStrictlyShrink : Bool
 correctionsStrictlyShrink : Bool
 allFactorsBelowQuarter : Bool
 generalErrorIdentity : String
 generalCorrectionIdentity : String

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩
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
    rfl

def successors : List Rat → List (Rat × Rat)
 | [] => []
 | [_] => []
 | x::y::xs => (x,y)::successors (y::xs)
def convergenceCertificate (depth : GeneratorOperations.CountInput := .integer 8) : Except String Certificate := do
 let values ← iterate depth
 let structural ← structuralValues
 let fixed := structural.fixed
 let errors := values.map (subtract fixed)
 let corrections := (successors values).map (fun p => subtract p.2 p.1)
 let errorFactors ← (successors errors).mapM (fun p => LeptonRatios.divide p.2 p.1)
 let correctionFactors ← (successors corrections).mapM (fun p => LeptonRatios.divide p.2 p.1)
 pure ⟨structural,← fixedPointCandidates,← admissibleFixedPoints,values,errors,corrections,errorFactors,correctionFactors,
  (successors values).all (fun p => p.1.blt p.2 && p.2.blt fixed),
  (successors errors).all (fun p => p.2.blt p.1),
  (successors corrections).all (fun p => p.2.blt p.1),
  (errorFactors++correctionFactors).all (fun f => f.blt (normalize 1 4 (by decide))),
  "e-next=e-times-(fixed-plus-current)-over-two","c-next=c-times-(next-plus-current)-over-two"⟩
def certificateFacts : Except String Bool := do
 let c ← convergenceCertificate
 pure (c.admissibleFixedPoints==[normalize 1 4 (by decide)] && c.valuesIncreaseBelowFixed && c.errorsStrictlyShrink && c.correctionsStrictlyShrink && c.allFactorsBelowQuarter)
theorem originalComputedFacts : certificateFacts=.ok true := rfl
end SFT.Physics.PostNewtonianFixedPointCertificate
