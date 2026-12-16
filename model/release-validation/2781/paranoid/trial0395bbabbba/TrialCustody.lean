import SFT.Physics.TargetCustodyWitness
namespace CustodyReplay
open SFT.Host.Canonical SFT.Physics.TargetCustody SFT.Physics.TargetCustodyEvidence
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
def afterCreate (v : Vault) (p : PredictionSeal) (sh : String) : Bool :=
 match release v p with
 | .error _ => false
 | .ok (_,r) => match verify v.commitment r p with
   | .error _ => false
   | .ok _ => SFT.Host.Text.equal r.predictionSealHash sh
theorem general (e c env ph th sh nonce tag : String) (vs : List (String × Value))
    (names : sameNames ((sortTargets vs).map Prod.fst) ((sortTargets vs).map Prod.fst) = true) :
    afterCreate ⟨⟨e,c,(sortTargets vs).map Prod.fst,targetIdentity vs nonce,env,tag⟩,vs,nonce,false⟩
       ⟨e,ph,th,env,sh⟩ sh = true := by
  unfold afterCreate release
  simp only [Bool.not_true, if_neg (by decide : ¬ false = true)]
  rw [textSelf,textSelf]
  simp only [Bool.not_true, if_neg (by decide : ¬ false = true)]
  unfold verify violations
  simp only [Bool.not_true, if_neg (by decide : ¬ false = true)]
  repeat rw [textSelf]
  rw [names]
  unfold releasePayload
  repeat rw [textSelf]
  rfl
theorem passed (env ph th sh : String) (valid : SFT.Engine.isSha256Identity env = true) :
    witnessRun env ph th sh = true := by
  unfold witnessRun createVault
  change (match (if !SFT.Engine.isSha256Identity env then (Except.error "CustodyHalt: target vault requires the preregistered prediction-envelope identity" : Except String Vault) else _) with
    | .error _ => false | .ok vault => _) = true
  rw [valid]
  simp only [Bool.not_true, if_neg (by decide : ¬ false = true)]
  exact general "formal-custody-witness" "target-custodian" env ph th sh "custodian-held" _ [("target",Value.text "withheld-record")] namesSelf
#print axioms CustodyReplay.general
#print axioms CustodyReplay.passed
end CustodyReplay
