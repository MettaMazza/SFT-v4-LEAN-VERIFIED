import SFT.Physics.ReggeDimensional
namespace SFT.Physics.ReggeMeasuredSupport
open LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Support where
 minimumWidth : Rat
 energyInterval : Rat × Rat
 squaredInterval : Rat × Rat

theorem Support.mk.inj {x0 x1 x2 y0 y1 y2} (h : Support.mk x0 x1 x2 = Support.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Support.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Support.mk x0 x1 x2 = Support.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Support.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def mostRestrictiveResonanceSupport (center massUncertainty width widthLowerUncertainty : Rat) : Except String Support := do
 if !([center,massUncertainty,width,widthLowerUncertainty].all (fun v=>zero.blt v)) || !widthLowerUncertainty.blt width then
  .error "Regge mass/width record must remain exact and positive"
 else do
  let minimum := subtract width widthLowerUncertainty
  let half ← LeptonRatios.divide minimum (wholeRatio 2)
  let lower := subtract (add center massUncertainty) half
  let upper := add (subtract center massUncertainty) half
  if !zero.blt lower || upper.blt lower then .error "most restrictive resonance-support intersection is empty"
  else do
   let lo ← LeptonRatios.divide lower (wholeRatio 1000)
   let hi ← LeptonRatios.divide upper (wholeRatio 1000)
   .ok ⟨minimum,(lower,upper),(multiply lo lo,multiply hi hi)⟩
#print axioms mostRestrictiveResonanceSupport
end SFT.Physics.ReggeMeasuredSupport
