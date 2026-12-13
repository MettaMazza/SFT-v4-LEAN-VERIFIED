import SFT.CrossBranchSynthesis.PriorInput
namespace SFT.CrossBranchSynthesis.PredictionFalsificationLedger
open SFT.Host SFT.Host.Canonical
set_option genInjectivity false in
structure Ledger where
 frozenClaims : Int
 explicitPredictions : Int
 empiricalExecutions : Int
 allHaveControls : Bool
 outcomeRewritesPrediction : Bool

theorem Ledger.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Ledger.mk x0 x1 x2 x3 x4 = Ledger.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Ledger.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Ledger.mk x0 x1 x2 x3 x4 = Ledger.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Ledger.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

-- Original function has no outcome argument and retains false for rewrite direction.
def ledger (frozen predictions empirical : Int) (controls : Bool) : Ledger :=
 ⟨frozen,predictions,empirical,controls,false⟩
def fromPrior (prior : Value) : Except String Ledger := do
 let xs ← PriorInput.asFields prior
 let n ← (PriorInput.field xs "claim_count").bind PriorInput.asCount
 let p ← (PriorInput.field xs "prediction_claim_count").bind PriorInput.asCount
 let e ← (PriorInput.field xs "empirical_claim_count").bind PriorInput.asCount
 let c ← (PriorInput.field xs "all_claims_have_passing_controls").bind PriorInput.asTrace
 pure (ledger n p e c)
def admitted : Ledger := ledger 1460 39 1099 true
def value (r : Ledger) : Value := .object [
 ("frozen_claims",.integer r.frozenClaims),
 ("explicit_prediction_claims",.integer r.explicitPredictions),
 ("empirically_executed_claims",.integer r.empiricalExecutions),
 ("all_have_controls",.boolean r.allHaveControls),
 ("outcome_rewrites_prediction",.boolean r.outcomeRewritesPrediction)]
def record : Value := value admitted
def positiveBounded : Int → Int → Bool
 | .ofNat p,.ofNat n => 0 < p && p ≤ n
 | .ofNat _,.negSucc _ => false
 | .negSucc _,.ofNat _ => false
 | .negSucc _,.negSucc _ => false
def countsCheck : Bool := positiveBounded admitted.explicitPredictions admitted.frozenClaims &&
 positiveBounded admitted.empiricalExecutions admitted.frozenClaims
def controlsCheck : Bool := admitted.allHaveControls
def directionCheck : Bool := !admitted.outcomeRewritesPrediction
theorem originalCountsWitness : countsCheck=true := rfl
theorem originalControlsWitness : controlsCheck=true := rfl
theorem originalDirectionWitness : directionCheck=true := rfl
theorem predictionCountBound : 0<39 ∧ 39≤1460 := ⟨by decide,by decide⟩
theorem empiricalCountBound : 0<1099 ∧ 1099≤1460 := ⟨by decide,by decide⟩
theorem frozenCountPreserved (n p e : Int) (c : Bool) : (ledger n p e c).frozenClaims=n := rfl
theorem predictionCountPreserved (n p e : Int) (c : Bool) : (ledger n p e c).explicitPredictions=p := rfl
theorem empiricalCountPreserved (n p e : Int) (c : Bool) : (ledger n p e c).empiricalExecutions=e := rfl
theorem controlOutcomePreserved (n p e : Int) (c : Bool) : (ledger n p e c).allHaveControls=c := rfl
theorem noOutcomeRewrite (n p e : Int) (c : Bool) : (ledger n p e c).outcomeRewritesPrediction=false := rfl
end SFT.CrossBranchSynthesis.PredictionFalsificationLedger
