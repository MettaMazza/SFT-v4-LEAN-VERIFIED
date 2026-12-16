import SFT.MathematicsTranslation.SemanticsOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.SemanticsObservations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation SemanticsOperations
def a := T.value ["a"]
def b := T.value ["b"]
def ab := T.value ["a","b"]
def joinTerm := T.join a b
def letTerm := T.bind "x" a (.join (.name "x") b)
def openTerm := T.bind "x" a (.join (.name "x") (.name "y"))
def alphaTerm := T.bind "x" a (.name "x")
def capture (shadow : Bool) := substitute shadow "x" (.name "y") (.bind "y" a (.name "x"))
def cs : List Context := [.hole,.join .hole a]
def cmds : List Cmd := [.set "x" a,.get "x",.raise "halt",.set "x" b]
set_option genInjectivity false in
inductive Sample where | term (t:T) | vector (n:Nat) (w:Word) | pair (t u:T)
  deriving DecidableEq
theorem Sample.term.inj {a0 b0 : T} (h : Sample.term a0 = Sample.term b0) : a0 = b0 := by cases h; exact rfl
theorem Sample.term.inj_iff {a0 b0 : T} : Sample.term a0 = Sample.term b0 ↔ a0 = b0 := by
  refine ⟨Sample.term.inj,?_⟩
  rintro h0
  cases h0
  rfl
theorem Sample.vector.inj {a0 b0 : Nat} {a1 b1 : Word} (h : Sample.vector a0 a1 = Sample.vector b0 b1) : a0 = b0 ∧ a1 = b1 := by cases h; exact ⟨rfl,rfl⟩
theorem Sample.vector.inj_iff {a0 b0 : Nat} {a1 b1 : Word} : Sample.vector a0 a1 = Sample.vector b0 b1 ↔ a0 = b0 ∧ a1 = b1 := by
  refine ⟨Sample.vector.inj,?_⟩
  rintro ⟨h0,h1⟩
  cases h0
  cases h1
  rfl
theorem Sample.pair.inj {a0 b0 : T} {a1 b1 : T} (h : Sample.pair a0 a1 = Sample.pair b0 b1) : a0 = b0 ∧ a1 = b1 := by cases h; exact ⟨rfl,rfl⟩
theorem Sample.pair.inj_iff {a0 b0 : T} {a1 b1 : T} : Sample.pair a0 a1 = Sample.pair b0 b1 ↔ a0 = b0 ∧ a1 = b1 := by
  refine ⟨Sample.pair.inj,?_⟩
  rintro ⟨h0,h1⟩
  cases h0
  cases h1
  rfl
def samples := [Sample.term a,.vector 2 ["a","b"],.pair a b]
def vectorAt (n : Nat) (w : Word) := if w.length==n then some (Sample.vector n w) else none
def hoare (pre : Word → Bool) (prog : Word → Word) (post : Word → Bool) (states : Language) := states.all fun x => !pre x || post (prog x)
def refines (src tgt : Word → Word) (inputs : Language) := inputs.all fun x => tgt x==src x
def simulate (shadow : Bool) (t : T) := (emit t).any fun ins => (machine ins).any fun (v,_) => nf shadow t==some v
def observation : Nat → Bool
  | 1 => closed [] letTerm && !closed [] (.name "x")
  | 2 => free [] openTerm==["y"]
  | 3 => rename false "x" "u" alphaTerm == .bind "u" a (.name "u")
  | 4 => (capture false).any fun t => match t with | .bind x _ _ => x=="u" | _ => false
  | 5 => (evaluate false joinTerm).any fun (result,t) => result==ab && t.length==2
  | 6 => direct [] letTerm==some ["a","b"]
  | 7 => nf false (plug a (.join .hole b))==some ab
  | 8 => (direct [] a).any fun x => (direct [] b).any fun y => direct [] joinTerm==some (x++y)
  | 9 => (nf false letTerm).any fun t => (value? t)==direct [] letTerm
  | 10 => equiv false joinTerm ab cs
  | 11 => inferType [] letTerm==some "word"
  | 12 => inferType [] (.same a a b a)==some "word"
  | 13 => samples.all fun x => id x==x
  | 14 => vectorAt 3 ["a","b","c"]==some (.vector 3 ["a","b","c"]) && (vectorAt 2 ["a"]).isNone
  | 15 => (effects cmds (.value [])).any fun (r,_) => match r with | .error s => s=="halt" | _ => false
  | 16 => equiv false joinTerm (optimize joinTerm) cs
  | 17 => (step false joinTerm).any fun r => size r<size joinTerm
  | 18 => hoare (!·.isEmpty) (·++["done"]) (fun w => !w.isEmpty && w.getLast? == some "done") [["a"],["a","b"]]
  | 19 => hoare (fun w => w.length≥1) (·++["a"]) (fun w => w.length≥2) [["a"],["b"]]
  | 20 => refines (·++["a"]) (fun w => w++["a"]) [[],["b"]]
  | 21 => (nf false joinTerm).any fun v => nf false (optimize joinTerm)==some v
  | 22 => simulate false joinTerm
  | 23 => simulate false (.join joinTerm a)
  | 24 => inferType [] joinTerm==some "word" && nf false joinTerm==some ab
  | 25 => true
  | _ => false
end SFT.MathematicsTranslation.SemanticsObservations
