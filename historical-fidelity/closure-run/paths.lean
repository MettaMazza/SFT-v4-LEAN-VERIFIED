import Lean
import SFT.Historical.MeasurementReturn
import SFT.Historical.MemoryRegister
open Lean
partial def walk (env : Environment) (n : Name) (path : List Name) : StateM NameSet (List (List Name)) := do
 if (← get).contains n then return []
 modify (·.insert n)
 let some c := env.find? n | return []
 if c.isAxiom then return [n::path]
 let mut out := []
 for m in c.getUsedConstants do
  out := out ++ (← walk env m (n::path))
 return out

namespace FormalBridge
open HistoricalLoop HistoricalPhysics SFT.Physics StellarTides
set_option maxRecDepth 20000
set_option maxHeartbeats 4000000

-- Positive exact branch of V1 cast_out. A whole returns to One.
def foldState (p : Q) : Option Q :=
 if p.1 = 0 ∨ p.2 = 0 then none else
 let r := (p.1+p.1)%p.2
 some (if r = 0 then (1,1) else (r,p.2))

theorem earlyRoutes :
 foldState (0,1) = none ∧ foldState (3,4) = some (2,4) ∧
 eqQ (2,4) (1,2) ∧ eqQ (add (3,4) (3,4)) (3,2) ∧
 foldState (1,2) = some (1,1) ∧ eqQ (add (1,2) (1,2)) (1,1) := by decide

-- The earlier examples compare squared speeds. Keep permeability fixed.
theorem fieldRaises (a b d m : Nat) (ha : 0 < a) (hab : a < b)
    (hd : 0 < d) (hm : 0 < m) : ltQ (wave a d m) (wave b d m) := by
 have h := Nat.mul_pos hm hd
 refine ⟨h,h,?_⟩
 change a^2 * (m*d) < b^2 * (m*d)
 rw [Nat.pow_two,Nat.pow_two]
 exact Nat.mul_lt_mul_of_pos_right
   (Nat.lt_trans (Nat.mul_lt_mul_of_pos_right hab ha)
     (Nat.mul_lt_mul_of_pos_left hab (Nat.lt_trans ha hab))) h

theorem densityLowers (b d e m : Nat) (hb : 0 < b) (hd : 0 < d)
    (hde : d < e) (hm : 0 < m) : ltQ (wave b e m) (wave b d m) := by
 refine ⟨Nat.mul_pos hm (Nat.lt_trans hd hde),Nat.mul_pos hm hd,?_⟩
 change b^2 * (m*d) < b^2 * (m*e)
 exact Nat.mul_lt_mul_of_pos_left (Nat.mul_lt_mul_of_pos_left hde hm) (Nat.pow_pos hb)

-- Direct evaluations of the actual V4 carrier on the earlier readings.
open VacuumLedgerProofs
theorem nativeWaveReadings :
 CollectiveRadiation.alfvenSquaredCarrier (wholeRatio 1) (wholeRatio 1) (wholeRatio 4) =
   .ok (LeptonIsolation.endpoint 1 4 (by decide)) ∧
 CollectiveRadiation.alfvenSquaredCarrier (wholeRatio 2) (wholeRatio 1) (wholeRatio 4) =
   .ok (wholeRatio 1) ∧
 CollectiveRadiation.alfvenSquaredCarrier (wholeRatio 2) (wholeRatio 1) (wholeRatio 1) =
   .ok (wholeRatio 4) ∧
 CollectiveRadiation.alfvenSquaredCarrier (wholeRatio 2) (wholeRatio 2) (wholeRatio 4) =
   .ok (LeptonIsolation.endpoint 1 2 (by decide)) := ⟨rfl,rfl,rfl,rfl⟩

-- The count argument is the original positive integer carrier. The terminal
-- row is additional to the strict steps, even for an initially locked pair.
def count (n : Nat) : GeneratorOperations.CountInput := .integer (.ofNat n)
def complete (spin orbit base excess : Nat) : Prop :=
 ∃ rows, tidalDissipationTrace (count spin) (count orbit) = .ok rows ∧
   rows.length = excess+1 ∧ rows.getLast? = some (lockRow base) ∧
   rows.dropLast.all (fun r => r.mismatchAfter < r.mismatchBefore) = true

theorem completeInputs (s o : Nat) :
 complete (s+1) (o+1) (if s+1 > o+1 then o+1 else s+1)
   (if s+1 > o+1 then (s+1)-(o+1) else (o+1)-(s+1)) := by
 by_cases h : s+1 > o+1
 · simp only [if_pos h]
   refine ⟨traceFrom (o+1) true ((s+1)-(o+1)),?_,completeTraceLength _ _ _,
     completeTraceTerminal _ _ _,StellarTidalClosure.originalStrictBeforeLock _ _ _⟩
   unfold count
   rw [tidalDissipationTrace,if_pos h]
 · simp only [if_neg h]
   refine ⟨traceFrom (s+1) false ((o+1)-(s+1)),?_,completeTraceLength _ _ _,
     completeTraceTerminal _ _ _,StellarTidalClosure.originalStrictBeforeLock _ _ _⟩
   unfold count
   rw [tidalDissipationTrace,if_neg h]

theorem scaledMismatch (spin orbit factor : Nat) :
 (factor*spin-factor*orbit)+(factor*orbit-factor*spin) =
 factor*((spin-orbit)+(orbit-spin)) := by
 rw [Nat.mul_add,Nat.mul_sub,Nat.mul_sub]

-- Same positive ratio, different step count. No elapsed time is supplied.
theorem ratioDoesNotSetLength :
 eqQ (3,2) (6,4) ∧
 (traceFrom 2 true 1).length = 2 ∧ (traceFrom 4 true 2).length = 3 ∧
 (traceFrom 2 true 1).getLast? = some (lockRow 2) ∧
 (traceFrom 4 true 2).getLast? = some (lockRow 4) :=
 ⟨by decide,rfl,rfl,rfl,rfl⟩

theorem periodicReturn (p q : Nat) (hq : 0 < q) :
 returnsAfter q p q = 0 ∧ 0 < q := by
 refine ⟨?_,hq⟩
 unfold returnsAfter
 rw [Nat.mul_comm,Nat.mul_mod_left]

-- These are return periods of the earlier examples, without a stability test.
theorem examplePeriods :
 returnsAfter 1 1 1 = 0 ∧
 returnsAfter 1 1 2 ≠ 0 ∧ returnsAfter 2 1 2 = 0 ∧
 returnsAfter 1 2 3 ≠ 0 ∧ returnsAfter 2 2 3 ≠ 0 ∧ returnsAfter 3 2 3 = 0 ∧
 2 < 13 := by decide

-- Exact conversion and nearest-hour agreement, expressed in tenths of an hour.
theorem lunarPrecision :
 273*24 = 6552 ∧ 655*10 ≠ 6552 ∧ (6552+5)/10 = 655 ∧
 655*10-5 ≤ 6552 ∧ 6552 < 655*10+5 := by decide
end FormalBridge

#eval show CoreM Unit from do IO.println ((walk (← getEnv) `FormalBridge.fieldRaises []).run {}).1
#eval show CoreM Unit from do IO.println ((walk (← getEnv) `FormalBridge.periodicReturn []).run {}).1
#eval show CoreM Unit from do IO.println ((walk (← getEnv) `FormalBridge.scaledMismatch []).run {}).1
#eval show CoreM Unit from do IO.println ((walk (← getEnv) `HistoricalDemon.noOriginalDecoder []).run {}).1
#eval show CoreM Unit from do IO.println ((walk (← getEnv) `HistoricalMeasurement.exactGrid []).run {}).1
#eval show CoreM Unit from do IO.println ((walk (← getEnv) `HistoricalMeasurement.inclusiveLoss []).run {}).1
#eval show CoreM Unit from do IO.println ((walk (← getEnv) `HistoricalWalsh.saturated []).run {}).1
#eval show CoreM Unit from do IO.println ((walk (← getEnv) `HistoricalWalsh.strictExample []).run {}).1
#eval show CoreM Unit from do IO.println ((walk (← getEnv) `HistoricalMemory.midpointRequired []).run {}).1
#eval show CoreM Unit from do IO.println ((walk (← getEnv) `HistoricalMemory.originalStepExactly []).run {}).1
