import SFT.Historical.HostIdentity
namespace HistoricalConduit
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier HistoricalFidelity
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

def insertNew (xs : List Part) (x : Part) :=
  if xs.any (unison x) then xs else xs ++ [x]

/-- Every operand comes from the preceding round, including both Take operands. -/
def step (xs : List Part) : List Part :=
  let diffs := xs.flatMap fun x => xs.filterMap fun y => (takePart x y).toOption
  (xs.map foldPart ++ diffs).foldl insertNew xs

def reach : Nat → List Part → List Part
  | 0,xs => xs
  | n+1,xs => step (reach n xs)

def closed := [R(3,5),one]
def coupled := closed ++ [R(1,2)]
def target := R(3,10)
def ranks (xs : List Part) := xs.map fun x => (x.numerator,x.denominator)

theorem stable (xs : List Part) (k : Nat) (h : step (reach k xs)=reach k xs) (n : Nat) :
    reach (k+n) xs = reach k xs := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.add_succ,reach,ih,h]
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000

theorem forbidden (n : Nat) : (reach n closed).any (unison target)=false := by
  cases n with
  | zero => rfl
  | succ n =>
    cases n with
    | zero => rfl
    | succ n =>
      change (reach (n+2) closed).any (unison target)=false
      rw [Nat.add_comm,stable closed 2 (by rfl)]
      rfl

theorem admitted : (reach 1 coupled).any (unison target)=false ∧
    (reach 2 coupled).any (unison target)=true ∧
    takePart R(1,2) (foldPart R(3,5))=.ok target ∧ foldPart target=R(3,5) := by
  repeat' first | constructor | rfl

theorem closureTables :
    ranks (reach 4 closed)=[(3,5),(1,1),(1,5),(2,5),(4,5)] ∧
    ranks (reach 4 coupled)=[(3,5),(1,1),(1,2),(1,5),(1,10),(2,5),(4,5),(9,10),(3,10),(7,10)] := by
  constructor <;> rfl

theorem saturated (n : Nat) : reach (3+n) coupled=reach 3 coupled :=
  stable coupled 3 (by rfl) n
end HistoricalConduit
