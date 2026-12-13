import SFT.Mathematics.LogicInference
namespace SFT.Mathematics.LogicWitnesses
open LogicForms LogicInference
set_option genInjectivity false in
structure Witness where
  name : String
  statement : String
  passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def p : Proposition := ⟨"P",.held,rfl⟩
def q : Proposition := ⟨"Q",.held,rfl⟩
def rule : Rule := ("P-to-Q",[p],q)
def step : ProofStep := ⟨[p],q,"P-to-Q",rfl,rfl⟩
def changedStep : ProofStep := ⟨[p],q,"unregistered",rfl,rfl⟩
def disjunctionCheck : Bool := match disjunction p q p with
  | .error _ => false
  | .ok result => decide (result = ("held-alternative",p,(p,q)))
def witnesses : List Witness := [
  ⟨"held-denial","Denial preserves P while changing only its held orientation.",(decide (denied p = (⟨"P",.complementaryHeld,rfl⟩ : Proposition)) && decide (denied (denied p) = p))⟩,
  ⟨"joint-proof","Conjunction retains both exact constituent proofs.",(decide (conjunction p q = ("joint-complete",p,q)))⟩,
  ⟨"held-disjunction","Disjunction retains the supported branch and both alternatives.",(disjunctionCheck)⟩,
  ⟨"proof-replay","The registered P-to-Q step replays from its available premise.",(proofIsValid [p] [step] [rule])⟩,
  ⟨"tampered-rule-control","Changing the rule identity invalidates the same conclusion trace.",(!proofIsValid [p] [changedStep] [rule])⟩,
  ⟨"consistency","P and Q are consistent, while P and its held denial are not.",(consistent [p,q] && !consistent [p,denied p])⟩,
  ⟨"bounded-completeness","Both registered proposition forms have explicit held decisions.",(grammarComplete [p,q] [p,q])⟩
]

theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl

end SFT.Mathematics.LogicWitnesses
