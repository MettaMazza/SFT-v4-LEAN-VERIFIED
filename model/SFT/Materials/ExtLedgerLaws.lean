import SFT.Host.ListIteration
import SFT.Materials.MechanicalLedgerLaws
open scoped SFT.Host.ListIteration
namespace SFT.Materials.ExtLedgerLaws
open MechanicalLedgerLaws (pos)
abbrev Names := List String
set_option genInjectivity false in
structure ResponseData (σ τ υ α : Type) where
 specimen : String
 steps : List α
 states : List σ
 transitions : List (List τ)
 method : String
 uncertainty : υ
 complete : Bool

theorem _root_.SFT.Materials.ExtLedgerLaws.ResponseData.mk.inj : ∀ {σ τ υ α : Type} {specimen : String} {steps : List α} {states : List σ} {transitions : List (List τ)}
  {method : String} {uncertainty : υ} {complete : Bool} {specimen_1 : String} {steps_1 : List α} {states_1 : List σ}
  {transitions_1 : List (List τ)} {method_1 : String} {uncertainty_1 : υ} {complete_1 : Bool},
  SFT.Materials.ExtLedgerLaws.ResponseData.mk specimen steps states transitions method uncertainty complete =
      SFT.Materials.ExtLedgerLaws.ResponseData.mk specimen_1 steps_1 states_1 transitions_1 method_1 uncertainty_1
        complete_1 →
    specimen = specimen_1 ∧
      steps = steps_1 ∧
        states = states_1 ∧
          transitions = transitions_1 ∧ method = method_1 ∧ uncertainty = uncertainty_1 ∧ complete = complete_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Materials.ExtLedgerLaws.ResponseData.mk.inj_iff : ∀ {σ τ υ α : Type} (specimen : String) (steps : List α) (states : List σ) (transitions : List (List τ))
  (method : String) (uncertainty : υ) (complete : Bool) (specimen_1 : String) (steps_1 : List α) (states_1 : List σ)
  (transitions_1 : List (List τ)) (method_1 : String) (uncertainty_1 : υ) (complete_1 : Bool),
  SFT.Materials.ExtLedgerLaws.ResponseData.mk specimen steps states transitions method uncertainty complete =
      SFT.Materials.ExtLedgerLaws.ResponseData.mk specimen_1 steps_1 states_1 transitions_1 method_1 uncertainty_1
        complete_1 ↔
    specimen = specimen_1 ∧
      steps = steps_1 ∧
        states = states_1 ∧
          transitions = transitions_1 ∧ method = method_1 ∧ uncertainty = uncertainty_1 ∧ complete = complete_1 := by
  intros
  constructor
  · exact SFT.Materials.ExtLedgerLaws.ResponseData.mk.inj
  · rintro ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    rfl
abbrev Response := ResponseData String String String
def orderedRecords {σ τ υ : Type} (missing : υ → Bool) (s : String) (ns : List Int) (xs : List σ) (ts : List (List τ)) (m : String) (u : υ) : Except String (ResponseData σ τ υ Nat) := do
 let ys ← ns.mapM (fun n => pos n "condition step")
 if s.isEmpty || ys.isEmpty || xs.length != ys.length || ts.length+1 != xs.length then throw "extreme response path invalid"
 if ts.any (fun t => t.length != 2) || m.isEmpty || missing u then throw "extreme response custody invalid"
 pure ⟨s,ys,xs,ts,m,u,true⟩
def ordered (s : String) (ns : List Int) (xs : Names) (ts : List Names) (m u : String) : Except String (Response Nat) :=
 orderedRecords String.isEmpty s ns xs ts m u
def taggedRecords {σ τ υ : Type} (missing : υ → Bool) (kind s : String) (ns : List Int) (xs : List σ) (ts : List (List τ)) (m : String) (u : υ) : Except String (ResponseData σ τ υ Nat × String × Bool) := do
 pure (← orderedRecords missing s ns xs ts m u,kind,true)
def tagged (kind s : String) (ns : List Int) (xs : Names) (ts : List Names) (m u : String) : Except String (Response Nat × String × Bool) :=
 taggedRecords String.isEmpty kind s ns xs ts m u
def pressure := tagged "pressure"
def temperature := tagged "temperature"
def electric := tagged "electric-field"
def magnetic := tagged "magnetic-field"
def cryogenicRecords {σ τ υ : Type} (missing : υ → Bool) (s : String) (ns : List Int) (xs : List σ) (ts : List (List τ)) (m : String) (u : υ) : Except String (ResponseData σ τ υ Nat × String × Bool) := do
 let msg := "cryogenic steps must descend"
 if ns.length < 2 then throw msg
 for (a,b) in ns.zip (ns.drop 1) do
  let x ← pos a "cryogenic step"
  let y ← pos b "cryogenic step"
  if x ≤ y then throw msg
 taggedRecords missing "cryogenic" s ns xs ts m u
def cryogenic (s : String) (ns : List Int) (xs : Names) (ts : List Names) (m u : String) : Except String (Response Nat × String × Bool) :=
 cryogenicRecords String.isEmpty s ns xs ts m u
def shockRecords {σ τ υ : Type} {π : Type} (missing : υ → Bool) (s : String) (ns : List Int) (xs : List σ) (ts : List (List τ)) (path : List π) (m : String) (u : υ) : Except String (ResponseData σ τ υ Nat × String × List π × Bool) := do
 let r ← orderedRecords missing s ns xs ts m u
 if path.length < 2 then throw "shock impact path incomplete"
 pure (r,"strain-rate-shock",path,true)
def shock (s : String) (ns : List Int) (xs : Names) (ts : List Names) (path : Names) (m u : String) : Except String (Response Nat × String × Names × Bool) :=
 shockRecords String.isEmpty s ns xs ts path m u
abbrev Defect := String × String × String
def radiationRecords {σ τ υ : Type} {ι β γ : Type} [BEq ι] [LawfulBEq ι] (missing : υ → Bool) (s : String) (ns : List Int) (xs : List σ) (ts : List (List τ)) (ds : List (ι × β × γ)) (m : String) (u : υ) : Except String (ResponseData σ τ υ Nat × String × List (ι × β × γ) × Bool) := do
 let r ← orderedRecords missing s ns xs ts m u
 if ds.isEmpty || (ds.map Prod.fst).eraseDups.length != ds.length then throw "radiation defect custody invalid"
 pure (r,"radiation",ds,true)
def radiation (s : String) (ns : List Int) (xs : Names) (ts : List Names) (ds : List Defect) (m u : String) : Except String (Response Nat × String × List Defect × Bool) :=
 radiationRecords String.isEmpty s ns xs ts ds m u
def combinedRecords {σ τ υ : Type} (missing : υ → Bool) (s : String) (names : Names) (ns : List (List Int)) (xs : List σ) (ts : List (List τ)) (m : String) (u : υ) : Except String (ResponseData σ τ υ (List Nat) × Names × Bool) := do
 let rows ← ns.mapM (fun row => row.mapM (fun n => pos n "combined condition step"))
 if names.length < 2 || names.eraseDups.length != names.length || rows.isEmpty || rows.any (fun row => row.length != names.length) then throw "combined extreme conditions invalid"
 let r ← orderedRecords missing s ((List.range rows.length).map (fun i => Int.ofNat (i+1))) xs ts m u
 pure (⟨r.specimen,rows,r.states,r.transitions,r.method,r.uncertainty,r.complete⟩,names,true)
def combined (s : String) (names : Names) (ns : List (List Int)) (xs : Names) (ts : List Names) (m u : String) : Except String (Response (List Nat) × Names × Bool) :=
 combinedRecords String.isEmpty s names ns xs ts m u
end SFT.Materials.ExtLedgerLaws
