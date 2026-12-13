import SFT.Host.CollectionOperations
import SFT.Host.ListIndex
import SFT.Host.Canonical
import SFT.Host.Utf8Append
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic

local instance SFT.MathematicsTranslation.SymbolicObservations.utf8Append : Append String := ⟨SFT.Host.Utf8Append.append⟩
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Symbolic
set_option genInjectivity false in
inductive Term where
 | atom (s : String)
 | node (op : String) (children : List Term)
 deriving Inhabited

theorem _root_.SFT.MathematicsTranslation.Symbolic.Term.atom.inj : ∀ {s s_1 : String},
  SFT.MathematicsTranslation.Symbolic.Term.atom s = SFT.MathematicsTranslation.Symbolic.Term.atom s_1 → s = s_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.Symbolic.Term.atom.inj_iff : ∀ (s s_1 : String),
  SFT.MathematicsTranslation.Symbolic.Term.atom s = SFT.MathematicsTranslation.Symbolic.Term.atom s_1 ↔ s = s_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.Symbolic.Term.atom.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.Symbolic.Term.node.inj : ∀ {op : String} {children : List SFT.MathematicsTranslation.Symbolic.Term} {op_1 : String}
  {children_1 : List SFT.MathematicsTranslation.Symbolic.Term},
  SFT.MathematicsTranslation.Symbolic.Term.node op children =
      SFT.MathematicsTranslation.Symbolic.Term.node op_1 children_1 →
    op = op_1 ∧ children = children_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.Symbolic.Term.node.inj_iff : ∀ (op : String) (children : List SFT.MathematicsTranslation.Symbolic.Term) (op_1 : String)
  (children_1 : List SFT.MathematicsTranslation.Symbolic.Term),
  SFT.MathematicsTranslation.Symbolic.Term.node op children =
      SFT.MathematicsTranslation.Symbolic.Term.node op_1 children_1 ↔
    op = op_1 ∧ children = children_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.Symbolic.Term.node.inj
  · rintro ⟨rfl, rfl⟩
    rfl

mutual
 def sameTerm : Term → Term → Bool
  | .atom a, .atom b => a == b
  | .node op xs, .node op' ys => op == op' && sameChildren xs ys
  | _, _ => false
 def sameChildren : List Term → List Term → Bool
  | [], [] => true
  | x::xs, y::ys => sameTerm x y && sameChildren xs ys
  | _, _ => false
end
instance : BEq Term := ⟨sameTerm⟩
open Term
def empty := atom "EmptyOne"
def one := atom "One"
def x := atom "x"
def y := atom "y"
mutual
 def pyRepr : Term → String
  | .atom s => "'" ++ s ++ "'"
  | .node op ts => "('" ++ op ++ "'" ++ ((reprs ts).map (", " ++ ·)).foldl SFT.Host.Utf8Append.append "" ++ (if ts.isEmpty then ",)" else ")")
 def reprs : List Term → List String
  | [] => []
  | t::ts => pyRepr t :: reprs ts
end
def insertByRepr (t : Term) : List Term → List Term
 | [] => [t]
 | h::ts => if SFT.Host.CollectionOperations.textLE (pyRepr t) (pyRepr h) then t::h::ts else h::insertByRepr t ts
def assemble (primary : Bool) (op : String) (ts : List Term) :=
 let kept := ts.filter fun t => !(op=="add" && t==empty || op=="mul" && t==one)
 match kept with
 | [] => if primary then (if op=="add" then empty else one) else node op []
 | [t] => t
 | _ => node op (kept.foldr insertByRepr [])
mutual
 def normal (primary : Bool) : Term → Term
  | .atom s => atom s
  | .node op ts => assemble primary op (normalizeList primary ts)
 def normalizeList (primary : Bool) : List Term → List Term
  | [] => []
  | t::ts => normal primary t :: normalizeList primary ts
end
def simplify (t : Term) : Except String (Term × List String) := do
 let .node op (inner::b::_) := t | throw "IndexError"
 let mut current := t
 let mut trace := []
 if let .node "mul" children := inner then
   if children.contains one then
     let some u := children.find? (· != one) | throw "StopIteration"
     current := node op [u,b]
     trace := ["remove-multiplicative-One"]
 if let .node "add" children := current then
   if children.contains empty then
     let some u := children.find? (· != empty) | throw "StopIteration"
     current := u
     trace := trace ++ ["remove-structural-absence"]
 return (current,trace)
def convolution (a b : List Nat) :=
 (List.range (a.length+b.length-1)).map fun d =>
   let terms := (List.range a.length).filterMap fun i =>
     if i ≤ d && d-i < b.length then some ((SFT.Host.ListIndex.get! a i)*(SFT.Host.ListIndex.get! b (d-i))) else none
   terms.tail.foldl (·+·) terms.head!
def fact (n : Nat) := (List.range' 2 (n-1)).foldl (fun (xs : List Nat) i => xs ++ [xs.getLast!*i]) [1]
def t₁ := node "add" [node "mul" [y,one],empty,x]
def t₂ := node "add" [x,node "mul" [one,y]]
def term := node "add" [node "mul" [x,one],empty]
def observation : Nat → Bool
 | 1 => normal true t₁ == node "add" [x,y] && normal true t₂ == node "add" [x,y]
 | 2 => (simplify term).toOption == some (x,["remove-multiplicative-One","remove-structural-absence"])
 | 3 => convolution [1,1] [2,1] == [2,3,1]
 | 4 => ((List.range' 1 8).filter fun i => i+3 == 7) == [4]
 | 5 => normal true term == x && ((simplify term).toOption.map Prod.fst) == some x
 | 6 => convolution [1,1,1] [1,1] == [1,2,2,1]
 | 7 => (2,empty) == (2,empty) && (1 : Rat)+2/2+3/4 == 11/4
 | 8 => fact 4 == [1,2,6,24]
 | 9 =>
   let es := [("A","B"),("B","C")]
   (es.flatMap fun a => es.filterMap fun b =>
    if a.2==b.1 && a.1=="A" && b.2=="C" then some (a,b) else none) == [(("A","B"),("B","C"))]
 | 10 => ((List.range' 1 6).filter fun i => i+i == 6) == [3] && 3+3 == 6
 | _ => false
def independentWitness : Nat → Bool
 | 1 => normal false t₁ == normal false t₂ && normal false t₂ == node "add" [x,y]
 | 2 => normal false term == x
 | 5 => normal false (node "add" [normal false (node "mul" [x,one]),empty]) == normal false (normal false term) &&
   normal false (normal false term) == x
 | i => observation i
end SFT.MathematicsTranslation.Symbolic
