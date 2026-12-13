import SFT.Host.Utf8Append
import SFT.Historical.Derivation
set_option backward.match.sparseCases false
namespace HistoricalSearch
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open HistoricalDerivation HistoricalPhase SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

-- Default divisors 2, 3 and 5 at ONE, with duplicate ONE removed.
def seeds : List (Part × Proof) :=
 (one,.unit) :: [R(1,2),R(1,3),R(2,3),R(1,5),R(2,5),R(3,5),R(4,5)].map
   (fun x => (x,.hypothesis x))

def matchesTarget (fuel : Nat) (x : Part) (p : Proof) :=
 match verify fuel p with
 | none => false
 | some y => unison x y

-- Retain every successful Take tie. Python set iteration can pick different
-- witnesses. All witnesses are checked again against the requested value.
def firstRound (fuel : Nat) (x : Part) : List Proof :=
 let valid := seeds.filter fun (v,p) => matchesTarget fuel v p
 let direct := valid.filterMap fun (v,p) => if unison x v then some p else none
 if !direct.isEmpty then direct else
 let folds := valid.filterMap fun (_,p) => if matchesTarget fuel x (.fold p) then some (.fold p) else none
 if !folds.isEmpty then folds else
 let takes := valid.flatMap fun (_,p) => valid.filterMap fun (_,q) =>
   if matchesTarget fuel x (.take p q) then some (.take p q) else none
 if !takes.isEmpty then takes else
 if matchesTarget fuel x (.hypothesis x) then [.hypothesis x] else []

def describe : Proof → String
 | .unit => "ONE"
 | .hypothesis x => s!"hypothesis({x.numerator}/{x.denominator})"
 | .fold p => "fold(" ++ describe p ++ ")"
 | .take p q => "take(" ++ describe p ++ "," ++ describe q ++ ")"

def paths (fuel : Nat) (x : Part) := (firstRound fuel x).map describe

theorem seedsChecked : seeds.all (fun (x,p) => matchesTarget 4 x p) = true := rfl
theorem origin : firstRound 0 one = [.unit] := rfl
end HistoricalSearch
