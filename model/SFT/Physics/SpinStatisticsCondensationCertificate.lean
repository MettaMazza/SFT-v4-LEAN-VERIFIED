import SFT.Physics.SpinStatisticsCondensation
namespace SFT.Physics.SpinStatisticsCondensationCertificate
open SpinStatisticsCondensation LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Certificate where
 occupation : Bool
 weights : Bool
 cold : Bool
 spin : Bool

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

def occupationCheck : Except String Bool := do
 let rows ← (List.range 6).mapM fun l => do
   let rows ← (List.range 6).mapM fun n => do
     let c ← occupationCensus (.integer (.ofNat (n+1))) (.integer (.ofNat (l+1)))
     pure c.complete
   pure (rows.all id)
 pure (rows.all id)
def weightsCheck : Except String Bool := do
 let rows ← ["preserving","alternating"].mapM fun exchange => do
   let rows ← (List.range 4).mapM fun l => do
     let levels := l+2
     let rows ← (List.range levels).mapM fun n => do
       let rows ← (List.range 4).mapM fun d => do
         let weights ← canonicalOccupationWeights (.integer (.ofNat (n+1))) (.integer (.ofNat levels)) exchange (.integer (.ofNat (d+1)))
         pure (VelocityComposition.ratEqual ((weights.map Prod.snd).foldl add zero) (wholeRatio 1))
       pure (rows.all id)
     pure (rows.all id)
   pure (rows.all id)
 pure (rows.all id)
def coldCheck : Except String Bool := do
 let rows ← (List.range 4).mapM fun m => do
   let rows ← (List.range 4).mapM fun l => do
     let rows ← (List.range 5).mapM fun n => do
       let c ← criticalCondensationCertificate (.integer (.ofNat (n+2))) (.integer (.ofNat (l+2))) (.integer (.ofNat (m+2)))
       let g ← minimalThrowGroundCertificate (.integer (.ofNat (n+2))) (.integer (.ofNat (l+2)))
       pure (c.priorBelow && g.unique)
     pure (rows.all id)
   pure (rows.all id)
 pure (rows.all id)
def certificate : Except String Certificate := do
 let occupation ← occupationCheck
 let weights ← weightsCheck
 let cold ← coldCheck
 pure ⟨occupation,weights,cold,exchangeSpinCensus.completeCount==4 && spinReturnCertificate.alternatingFirstReturn==2⟩
end SFT.Physics.SpinStatisticsCondensationCertificate
