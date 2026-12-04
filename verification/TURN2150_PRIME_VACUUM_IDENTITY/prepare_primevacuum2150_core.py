from pathlib import Path
w=Path('work');r=w/'turn1064_recovery';d=r/'SFT/CrossBranchSynthesis';d.mkdir(exist_ok=True)
(d/'PrimeVacuumIdentity.lean').write_text('''import SFT.Physics.VacuumOddLoop
import SFT.Host.Canonical
namespace SFT.CrossBranchSynthesis.PrimeVacuumIdentity
open SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactOperations
open SFT.Mathematics.OrbitOrderIdentity SFT.Mathematics.OrbitOrderExistence
open SFT.Mathematics.OrbitNumberWitnesses
open SFT.Physics SFT.Physics.FoldReturnCarrier SFT.Physics.VacuumOddTrace
open SFT.Physics.GeneratorOperations (CountInput)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def orderGuardError : String := "ValueError: order requires an odd positive denominator beyond One"
def orderExhaustedError : String := "ValueError: complete residue census did not return"
def vacuumExhaustedError : String := "ValueError: vacuum Fold carrier did not return"
def multiplicativeOrderTwo : CountInput → Except String Nat
 | .boolean _ => .error orderGuardError
 | .integer (.negSucc _) => .error orderGuardError
 | .integer (.ofNat 0) => .error orderGuardError
 | .integer (.ofNat 1) => .error orderGuardError
 | .integer (.ofNat (n+2)) =>
   if (n+2)%2 == 1 then
    match orderReplay (n+2) (n+1) (2%(n+2)) 1 with
    | some count => .ok count
    | none => .error orderExhaustedError
   else .error orderGuardError

def vacuumReplay (source : Part) : Nat → Part → Nat → Option Nat
 | 0,_,_ => none
 | fuel+1,current,count =>
   let next := foldPart current
   if key next = key source then some (count+1)
   else vacuumReplay source fuel next (count+1)
def unit (n : Nat) : Part := normalizePart 1 (n+1) (by decide) (Nat.succ_le_succ (Nat.zero_le n))
def vacuumPeriodNat : Nat → Except String Nat
 | 0 => .error "ZeroDivisionError: Fraction(1, 0)"
 | n+1 => match vacuumReplay (unit n) (n+1) (unit n) 0 with
   | some count => .ok count
   | none => .error vacuumExhaustedError
def vacuumFoldPeriod : CountInput → Except String Nat
 | .boolean false => vacuumPeriodNat 0
 | .boolean true => vacuumPeriodNat 1
 | .integer (.negSucc _) => .error vacuumExhaustedError
 | .integer (.ofNat n) => vacuumPeriodNat n

def denominators : List Nat := [3,5,7,11,13,17,19]
def primeVacuumRows : Except String (List (Nat × Nat × Nat)) := denominators.mapM fun p => do
 let order ← multiplicativeOrderTwo (.integer (.ofNat p))
 let period ← vacuumFoldPeriod (.integer (.ofNat p))
 pure (p,order,period)
def rowsCheck : Bool := match primeVacuumRows with
 | .ok rows => rows.all (fun (_,a,b) => a == b)
 | .error _ => false

theorem originalRowsAgree : rowsCheck = true := rfl
theorem originalRows : primeVacuumRows = .ok [(3,2,2),(5,4,4),(7,3,3),(11,10,10),(13,12,12),(17,8,8),(19,18,18)] := rfl
theorem booleanOrderRejected (b : Bool) : multiplicativeOrderTwo (.boolean b) = .error orderGuardError := rfl
theorem negativeOrderRejected (n : Nat) : multiplicativeOrderTwo (.integer (.negSucc n)) = .error orderGuardError := rfl
theorem negativeVacuumRejected (n : Nat) : vacuumFoldPeriod (.integer (.negSucc n)) = .error vacuumExhaustedError := rfl
theorem zeroVacuumRejected : vacuumFoldPeriod (.integer 0) = .error "ZeroDivisionError: Fraction(1, 0)" := rfl
theorem booleanVacuumOne : vacuumFoldPeriod (.boolean true) = .ok 1 := rfl

theorem sourceOrderCompletes (n period : Nat) (odd : (n+2)%2=1)
 (first : FirstBinaryOrder (n+2) period) (bound : period ≤ n+2) :
 multiplicativeOrderTwo (.integer (.ofNat (n+2))) = .ok period := by
 have enough : period ≤ 1+(n+1) := by
  rw [Nat.add_comm 1 (n+1)]
  exact bound
 have h := orderReplayCompletes (n+2) period (n+1) 1
  (Nat.succ_lt_succ (Nat.zero_lt_succ n)) first (by decide) first.1 enough
 change orderReplay (n+2) (n+1) (2%(n+2)) 1 = some period at h
 unfold multiplicativeOrderTwo
 dsimp only
 rw [odd]
 change (match orderReplay (n+2) (n+1) (2%(n+2)) 1 with | some k => Except.ok k | none => Except.error orderExhaustedError) = (Except.ok period : Except String Nat)
 rw [h]

theorem sourceVacuumReplayCompletes (q period fuel count : Nat) (above : 1<q) (odd : q%2=1)
 (first : FirstBinaryOrder q period) (before : count < period) (enough : period ≤ count+fuel) :
 vacuumReplay (state q above 0) fuel (state q above count) count = some period := by
 induction fuel generalizing count with
 | zero =>
   exact False.elim ((Nat.not_lt_of_ge enough) before)
 | succ fuel ih =>
   unfold vacuumReplay
   rw [stateStep]
   by_cases atReturn : count+1 = period
   · have returned := VacuumOddLoop.lastStateReturns q period above first
     rw [atReturn,returned]
     rw [ite_eq_left rfl]
   · have nextBefore : count+1 < period := Nat.lt_of_le_of_ne before atReturn
     have different : key (state q above (count+1)) ≠ key (state q above 0) := by
      intro same
      exact VacuumOddLoop.statePositionsDistinct q period 0 (count+1) above odd first
       (Nat.zero_lt_succ count) nextBefore (keyInjective _ _ same).symm
     rw [ite_eq_right different]
     apply ih (count+1) nextBefore
     exact (Nat.add_right_comm count fuel 1) ▸ enough

theorem sourceVacuumCompletes (n period : Nat) (odd : (n+2)%2=1)
 (first : FirstBinaryOrder (n+2) period) (bound : period ≤ n+2) :
 vacuumFoldPeriod (.integer (.ofNat (n+2))) = .ok period := by
 have h := sourceVacuumReplayCompletes (n+2) period (n+2) 0
  (Nat.succ_lt_succ (Nat.zero_lt_succ n)) odd first first.1 (by rw [Nat.zero_add]; exact bound)
 change vacuumReplay (unit (n+1)) (n+2) (unit (n+1)) 0 = some period at h
 unfold vacuumFoldPeriod vacuumPeriodNat
 dsimp only
 rw [h]

theorem originalExecutablePeriodIdentity (n : Nat) (odd : (n+2)%2=1) :
 ∃ period, FirstBinaryOrder (n+2) period ∧ period ≤ n+2 ∧
 multiplicativeOrderTwo (.integer (.ofNat (n+2))) = .ok period ∧
 vacuumFoldPeriod (.integer (.ofNat (n+2))) = .ok period := by
 obtain ⟨period,_,first,bound⟩ := firstOrderExists (n+2) (Nat.zero_lt_succ _) odd
 exact ⟨period,first,bound,sourceOrderCompletes n period odd first bound,
  sourceVacuumCompletes n period odd first bound⟩

theorem everyReducedCarrier (p q k : Nat) (positive : 0<p) (bound : p≤q)
 (reduced : Nat.gcd p q=1) : FirstReducedReturn p q k ↔ FirstBinaryOrder q k :=
 firstReturnIffFirstOrder p q k (Nat.lt_of_lt_of_le positive bound) reduced

def record : SFT.Host.Canonical.Value := match primeVacuumRows with
 | .ok rows => .array (rows.map (fun (p,a,b) => .array [.integer (.ofNat p),.integer (.ofNat a),.integer (.ofNat b)]))
 | .error message => .text message
end SFT.CrossBranchSynthesis.PrimeVacuumIdentity
''')
s=(w/'build_smithprotocol2146.py').read_text().replace('2146','2150').replace('smithprotocol','primevacuum').replace('EngineeringTranslation','CrossBranchSynthesis').replace('SmithiumIdentificationProtocol','PrimeVacuumIdentity');(w/'build_primevacuum2150.py').write_text(s)
print('Prepared exact bounded source loops and reused general order/return derivation')
