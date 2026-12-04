import SFT.Biology.LifeAutocatalyticClosure
import SFT.Foundation.FractionReduction
import SFT.Mathematics.OrbitCyclotomic
import SFT.Host.Canonical
namespace SFT.Biology.AutocatalyticIgnition
open SFT.Host SFT.Foundation
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def conditions : List String := ["finite-compartment","positive-resource","registered-drive","complete-role-ledger"]
def supported (m : Nat) : Nat := m-1
def belowCounts (m : Nat) : List Nat := (List.range (m-2)).map (fun i => i+1)
def fraction (n d : Nat) : Nat × Nat := let g := Nat.gcd n d; (n/g,d/g)
def record (m : Nat) : Canonical.Value :=
 let q := fraction (supported m) m
 .object [("role_count",.integer (.ofNat m)),
 ("internally_supported_before_seed",.integer (.ofNat (supported m))),
 ("externally_supplied_seed_roles",.integer 1),
 ("least_one_act_closure_share",.object [("numerator",.integer (.ofNat q.1)),("denominator",.integer (.ofNat q.2))]),
 ("closed_after_one_act",.boolean (supported m+1==m)),
 ("below_boundary_supported_counts",.array ((belowCounts m).map (fun n => .integer (.ofNat n)))),
 ("conditions",.array (conditions.map Canonical.Value.text))]
def ignition (m : Int) (isBool : Bool := false) : Except String Canonical.Value :=
 if isBool || m < 2 then .error "ignition requires at least two positive generated roles"
 else .ok (record m.toNat)

theorem oneSeedCloses (m : Nat) (h : 2 ≤ m) : supported m + 1 = m :=
 FractionReduction.subtractAdd m 1 (Nat.le_trans (by decide) h)
theorem exactBoundary (k m : Nat) (h : 2 ≤ m) : k+1=m ↔ k=supported m := by
 constructor
 · intro e
   exact Nat.succ.inj (e.trans (oneSeedCloses m h).symm)
 · intro e
   cases e
   exact oneSeedCloses m h
theorem belowCannotClose (k m : Nat) (h : 2 ≤ m) (below : k < supported m) : k+1 < m := by
 rw [← oneSeedCloses m h]
 exact Nat.succ_lt_succ below
theorem boundaryPositive (m : Nat) (h : 2 ≤ m) : 0 < supported m := by
 cases m with
 | zero => cases h
 | succ m =>
  cases m with
  | zero => exact False.elim (Nat.not_succ_le_zero 0 (Nat.le_of_succ_le_succ h))
  | succ n => exact Nat.zero_lt_succ n
theorem successorBoundary (m : Nat) (h : 2 ≤ m) : supported (m+1)=supported m+1 := by
 change m=supported m+1
 exact (oneSeedCloses m h).symm
theorem conditionsRetained : conditions.length=4 := rfl
theorem belowEnumeration (i m : Nat) (h : i < m-2) : i+1 ∈ belowCounts m :=
 SFT.Foundation.Count.TraceDerivation.memMap _ i _ ((SFT.Mathematics.OrbitCyclotomic.rangeMember _ _).mpr h)
theorem fiveRoleBoundary : supported 5+1=5 := rfl
theorem fiveRoleShare : fraction (supported 5) 5=(4,5) := rfl
theorem fiveRoleControls : belowCounts 5=[1,2,3] := rfl
theorem allFiveBelowFail : (belowCounts 5).all (fun k => k+1<5)=true := rfl
theorem booleanRejected (m : Int) : ignition m true=.error "ignition requires at least two positive generated roles" := by rfl
theorem minimumAccepted : ignition 2=.ok (record 2) := rfl
end SFT.Biology.AutocatalyticIgnition
