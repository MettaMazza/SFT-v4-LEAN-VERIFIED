import SFT.Host.ListIndex
import SFT.Host.Utf8Append
import SFT.Historical.Search
namespace HistoricalGenerated
set_option backward.match.sparseCases false
local infixr:65 " +++ " => SFT.Host.Utf8Append.append
open HistoricalDerivation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

def names := #["","one_val","two_val","three_val","four_val","five_val","six_val","seven_val","eight_val","nine_val","ten_val"]

private def label (n : Nat) := SFT.Host.ListIndex.get! names.toList n

/-- Each successful division by one of 2, 3, 5 or 7 strictly lowers the
remaining positive integer. The initial value bounds the number of steps. -/
def divideOut (d : Nat) : Nat → Nat → List String → Nat × List String
 | 0, v, out => (v,out)
 | fuel+1, v, out =>
   if v > 1 && v%d == 0 then divideOut d fuel (v/d) (label d :: out)
   else (v,out)

def factors (n : Nat) : Option (List String) :=
 let (v,out) := [2,3,5,7].foldl (fun (state : Nat × List String) d =>
   divideOut d state.1 state.1 state.2) (n,[])
 if v == 1 then some out.reverse else none

def numeral : Nat → Nat → String
 | 0,_ => ""
 | fuel+1,n =>
   if n ≤ 10 then label n
   else match factors n with
   | some fs => SFT.Host.Text.intercalate " * " fs
   | none =>
     let t := numeral fuel (n/10)
     let m := (if (SFT.Host.Text.chars t).contains '+' then "(" +++ t +++ ")" else t) +++ " * ten_val"
     if n%10 == 0 then m else m +++ " + " +++ label (n%10)

def num (n : Nat) := numeral (n+1) n

set_option genInjectivity false in
inductive Op where
 | unit
 | hypothesis (x : Part)
 | fold (i : Nat)
 | take (i j : Nat)

theorem _root_.HistoricalGenerated.Op.hypothesis.inj : ∀ {x x_1 : SFT.Foundation.ExactPartCarrier.Part},
  HistoricalGenerated.Op.hypothesis x = HistoricalGenerated.Op.hypothesis x_1 → x = x_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | exact HEq.rfl | apply And.intro

theorem _root_.HistoricalGenerated.Op.hypothesis.inj_iff : ∀ (x x_1 : SFT.Foundation.ExactPartCarrier.Part),
  HistoricalGenerated.Op.hypothesis x = HistoricalGenerated.Op.hypothesis x_1 ↔ x = x_1 := by
  intros
  constructor
  · exact HistoricalGenerated.Op.hypothesis.inj
  · rintro rfl
    rfl

theorem _root_.HistoricalGenerated.Op.fold.inj : ∀ {i i_1 : Nat}, HistoricalGenerated.Op.fold i = HistoricalGenerated.Op.fold i_1 → i = i_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | exact HEq.rfl | apply And.intro

theorem _root_.HistoricalGenerated.Op.fold.inj_iff : ∀ (i i_1 : Nat), HistoricalGenerated.Op.fold i = HistoricalGenerated.Op.fold i_1 ↔ i = i_1 := by
  intros
  constructor
  · exact HistoricalGenerated.Op.fold.inj
  · rintro rfl
    rfl

theorem _root_.HistoricalGenerated.Op.take.inj : ∀ {i j i_1 j_1 : Nat}, HistoricalGenerated.Op.take i j = HistoricalGenerated.Op.take i_1 j_1 → i = i_1 ∧ j = j_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | exact HEq.rfl | apply And.intro

theorem _root_.HistoricalGenerated.Op.take.inj_iff : ∀ (i j i_1 j_1 : Nat), HistoricalGenerated.Op.take i j = HistoricalGenerated.Op.take i_1 j_1 ↔ i = i_1 ∧ j = j_1 := by
  intros
  constructor
  · exact HistoricalGenerated.Op.take.inj
  · rintro ⟨rfl, rfl⟩
    rfl

instance : Inhabited Op := ⟨.unit⟩
def emit : Proof → Array Op → Array Op
 | .unit,ops => ops.push .unit
 | .hypothesis x,ops => ops.push (.hypothesis x)
 | .fold a,ops => let s := emit a ops
                  s.push (.fold s.size)
 | .take a b,ops => let s := emit a ops
                    let t := emit b s
                    t.push (.take s.size t.size)

def readRef : List Part → Nat → Option Part
 | [],_ => none
 | _,0 => none
 | x::_,1 => some x
 | _::xs,n+2 => readRef xs (n+1)

def execute (fuel : Nat) (xs : List Part) : Op → Option Part
 | .unit => some one
 | .hypothesis x => verify fuel (.hypothesis x)
 | .fold i => do return foldPart (← readRef xs i)
 | .take i j => do (takePart (← readRef xs i) (← readRef xs j)).toOption

def runList (fuel : Nat) : List Op → List Part → Option Part
 | [],xs => readRef xs xs.length
 | op::ops,xs => match execute fuel xs op with
   | none => none
   | some x => runList fuel ops (xs ++ [x])

def run (fuel : Nat) (ops : Array Op) := runList fuel ops.toList []

def header := ["    from fractions import Fraction",
 "    from sftoe.core import SmithianValue, fold, take, ONE, cast_out",
 "    from sftoe.proof import verify_value","",
 "    # Define basic integer constants without zero character",
 "    one_val = 1","    two_val = 2","    three_val = 3","    four_val = 2 * 2",
 "    five_val = 5","    six_val = 2 * 3","    seven_val = 7","    eight_val = 2 * 4",
 "    nine_val = 3 * 3","    ten_val = 2 * 5",""]

private def renderLine (op : Op) (serial : Nat) : String :=
 let v := "v_" +++ toString serial
 let rhs := match op with
   | .unit => "ONE"
   | .hypothesis x => "SmithianValue(Fraction(" +++ num x.numerator +++ ", " +++ num x.denominator +++ "))\n    verify_value(" +++ v +++ ")"
   | .fold a => "fold(v_" +++ toString a +++ ")"
   | .take a b => "take(v_" +++ toString a +++ ", v_" +++ toString b +++ ")"
 "    " +++ v +++ " = " +++ rhs

def render (ops : Array Op) : String :=
 let lines := ops.toList.zipIdx.map fun (op,i) => renderLine op (i+1)
 SFT.Host.Text.intercalate "\n" (("def derived_proof():" :: header) ++ lines ++
   ["", "    return v_" +++ toString ops.size])

theorem badReferences : runList 4 [.unit,.fold 0] []=none ∧ runList 4 [.fold 1] []=none ∧
 runList 4 [.unit,.take 1 1] []=none := ⟨rfl,rfl,rfl⟩
end HistoricalGenerated
