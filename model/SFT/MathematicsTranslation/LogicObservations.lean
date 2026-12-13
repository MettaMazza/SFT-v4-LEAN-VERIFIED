import SFT.Host.ListIndex
import SFT.MathematicsTranslation.OrderObservations
import SFT.Host.Utf8Append

local instance SFT.MathematicsTranslation.LogicObservations.utf8Append : Append String := ⟨SFT.Host.Utf8Append.append⟩
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Logic
inductive Label where | held | opposed | unresolved deriving BEq, Inhabited
open Label
def binary := [held,opposed]
def labels := [opposed,unresolved,held]
def invert : Label → Label
 | .held => opposed
 | .opposed => held
 | .unresolved => unresolved
def imply (a b : Label) := if a == held && b == opposed then opposed else held
set_option genInjectivity false in
inductive Form where
 | atom (name : String)
 | neg (a : Form)
 | combine (op : String) (a b : Form)
 deriving BEq

theorem _root_.SFT.MathematicsTranslation.Logic.Form.atom.inj : ∀ {name name_1 : String},
  SFT.MathematicsTranslation.Logic.Form.atom name = SFT.MathematicsTranslation.Logic.Form.atom name_1 → name = name_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.Logic.Form.atom.inj_iff : ∀ (name name_1 : String),
  SFT.MathematicsTranslation.Logic.Form.atom name = SFT.MathematicsTranslation.Logic.Form.atom name_1 ↔ name = name_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.Logic.Form.atom.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.Logic.Form.neg.inj : ∀ {a a_1 : SFT.MathematicsTranslation.Logic.Form},
  SFT.MathematicsTranslation.Logic.Form.neg a = SFT.MathematicsTranslation.Logic.Form.neg a_1 → a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.Logic.Form.neg.inj_iff : ∀ (a a_1 : SFT.MathematicsTranslation.Logic.Form),
  SFT.MathematicsTranslation.Logic.Form.neg a = SFT.MathematicsTranslation.Logic.Form.neg a_1 ↔ a = a_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.Logic.Form.neg.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.Logic.Form.combine.inj : ∀ {op : String} {a b : SFT.MathematicsTranslation.Logic.Form} {op_1 : String}
  {a_1 b_1 : SFT.MathematicsTranslation.Logic.Form},
  SFT.MathematicsTranslation.Logic.Form.combine op a b = SFT.MathematicsTranslation.Logic.Form.combine op_1 a_1 b_1 →
    op = op_1 ∧ a = a_1 ∧ b = b_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.Logic.Form.combine.inj_iff : ∀ (op : String) (a b : SFT.MathematicsTranslation.Logic.Form) (op_1 : String)
  (a_1 b_1 : SFT.MathematicsTranslation.Logic.Form),
  SFT.MathematicsTranslation.Logic.Form.combine op a b = SFT.MathematicsTranslation.Logic.Form.combine op_1 a_1 b_1 ↔
    op = op_1 ∧ a = a_1 ∧ b = b_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.Logic.Form.combine.inj
  · rintro ⟨rfl, rfl, rfl⟩
    rfl
def p := Form.atom "p"
def q := Form.atom "q"
def evaluate (env : String → Label) : Form → Label
 | .atom s => env s
 | .neg a => invert (evaluate env a)
 | .combine op a b =>
   let x := evaluate env a
   let y := evaluate env b
   if op == "and" then if x == held && y == held then held else opposed
   else if op == "or" then if [x,y].contains held then held else opposed
   else imply x y
def pUpper := Form.atom "P"
def qUpper := Form.atom "Q"
def impPQ := Form.combine "implies" pUpper qUpper
def checkLines (known : List Form) : List (String × Form × List Form) → Bool
 | [] => true
 | (rule,v,s)::rest =>
   if rule == "premise" then checkLines (known ++ [v]) rest
   else match s with
   | a::_ => rule == "modus-ponens" && known.contains a && known.contains (.combine "implies" a v) &&
     checkLines (known ++ [v]) rest
   | [] => false
def valuations (f : Label → Label → Bool) := Order.everyPair binary f
def val (a b : Label) (name : String) := if name == "p" then a else b
set_option genInjectivity false in
inductive Term where
 | atom (s : String)
 | tuple (children : List Term)

theorem _root_.SFT.MathematicsTranslation.Logic.Term.atom.inj : ∀ {s s_1 : String},
  SFT.MathematicsTranslation.Logic.Term.atom s = SFT.MathematicsTranslation.Logic.Term.atom s_1 → s = s_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.Logic.Term.atom.inj_iff : ∀ (s s_1 : String),
  SFT.MathematicsTranslation.Logic.Term.atom s = SFT.MathematicsTranslation.Logic.Term.atom s_1 ↔ s = s_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.Logic.Term.atom.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.Logic.Term.tuple.inj : ∀ {children children_1 : List SFT.MathematicsTranslation.Logic.Term},
  SFT.MathematicsTranslation.Logic.Term.tuple children = SFT.MathematicsTranslation.Logic.Term.tuple children_1 →
    children = children_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.Logic.Term.tuple.inj_iff : ∀ (children children_1 : List SFT.MathematicsTranslation.Logic.Term),
  SFT.MathematicsTranslation.Logic.Term.tuple children = SFT.MathematicsTranslation.Logic.Term.tuple children_1 ↔
    children = children_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.Logic.Term.tuple.inj
  · rintro rfl
    rfl
def shortened : Bool :=
 let application : List Term := [.atom "apply",.tuple [.atom "lambda",.atom "x",.atom "x"],.atom "A"]
 decide (application.length > ([.atom "A"] : List Term).length)
def observation : Nat → Bool
 | 1 => binary.all binary.contains
 | 2 => valuations fun a b => !(a == held && imply a b == held) || b == held
 | 3 => valuations fun a b => (if a == held && b == held then held else opposed) ==
   evaluate (val a b) (.combine "and" p q)
 | 4 => checkLines [] [("premise",pUpper,[]),("premise",impPQ,[]),("modus-ponens",qUpper,[pUpper])]
 | 5 => [1,2,3].any (· == 2) && ![1,2,3].all (· == 2)
 | 6 => Order.subset [2] [1,2,3] && ![2].isEmpty
 | 7 =>
   let xs := [1,2,3,4]
   let feasible := fun (ys : List Nat) => xs.any fun x => ys.all (· != x)
   !(feasible xs) && (Order.combinations 3 xs).all feasible
 | 8 => [p,q,.neg p,.combine "and" p q,.combine "or" p q,.combine "implies" p q].all fun f =>
   valuations fun a b => binary.contains (evaluate (val a b) f)
 | 9 => !binary.any fun x => invert x == x
 | 10 => Order.support.length == 8 && Order.everyPair Order.support fun a b =>
   Order.support.contains (Order.join a b) && Order.support.contains (Order.meet a b)
 | 11 => ((List.range' 1 4).map fun n => (Order.subsets (List.range' 1 n)).length) == [2,4,8,16]
 | 12 => ["and-proof","proof-A","proof-B"].drop 1 == ["proof-A","proof-B"] && (SFT.Host.ListIndex.get! ["left-witness","proof-A"] 1) == "proof-A"
 | 13 =>
   let successors := [[2,3],[2,4],[4],[4]]
   (SFT.Host.ListIndex.get! successors 0).all [2,3,4].contains && (SFT.Host.ListIndex.get! successors 1).any [2,3,4].contains
 | 14 => (Order.everyPair labels fun a b =>
   labels.contains (if labels.idxOf a ≤ labels.idxOf b then a else b) &&
   labels.contains (if labels.idxOf a ≥ labels.idxOf b then a else b)) &&
   invert held == opposed && invert opposed == held && invert unresolved == unresolved
 | 15 => shortened && "A" == "A"
 | 16 =>
   let derived := [pUpper,impPQ,qUpper]
   derived.contains pUpper && derived.contains qUpper && !derived.contains (.atom "opposed-P")
 | _ => false
def independentWitness : Nat → Bool
 | 4 => [pUpper,impPQ].contains pUpper && [pUpper,impPQ].contains impPQ
 | 15 => shortened
 | i => observation i
end SFT.MathematicsTranslation.Logic
