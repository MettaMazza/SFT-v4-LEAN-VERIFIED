import SFT.Host.IntegerEquality
import SFT.Host.CollectionOperations
import SFT.Host.KernelRepr
open scoped SFT.Host.KernelRepr
open scoped SFT.Host.IntegerEquality

-- Use exhaustive constructor elimination for nested literals.
set_option backward.match.sparseCases false

namespace SFT.MathematicsTranslation.FiniteLiteral
set_option genInjectivity false in
inductive Value where
 | string (s : String)
 | integer (n : Int)
 | flag (b : Bool)
 | tuple (xs : List Value)
 | members (xs : List Value)
 | mapping (entries : List Value)
 deriving Inhabited,Repr

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.string.inj : ∀ {s s_1 : String},
  SFT.MathematicsTranslation.FiniteLiteral.Value.string s = SFT.MathematicsTranslation.FiniteLiteral.Value.string s_1 →
    s = s_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.string.inj_iff : ∀ (s s_1 : String),
  SFT.MathematicsTranslation.FiniteLiteral.Value.string s = SFT.MathematicsTranslation.FiniteLiteral.Value.string s_1 ↔
    s = s_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.FiniteLiteral.Value.string.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.integer.inj : ∀ {n n_1 : Int},
  SFT.MathematicsTranslation.FiniteLiteral.Value.integer n =
      SFT.MathematicsTranslation.FiniteLiteral.Value.integer n_1 →
    n = n_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.integer.inj_iff : ∀ (n n_1 : Int),
  SFT.MathematicsTranslation.FiniteLiteral.Value.integer n =
      SFT.MathematicsTranslation.FiniteLiteral.Value.integer n_1 ↔
    n = n_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.FiniteLiteral.Value.integer.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.flag.inj : ∀ {b b_1 : Bool},
  SFT.MathematicsTranslation.FiniteLiteral.Value.flag b = SFT.MathematicsTranslation.FiniteLiteral.Value.flag b_1 →
    b = b_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.flag.inj_iff : ∀ (b b_1 : Bool),
  SFT.MathematicsTranslation.FiniteLiteral.Value.flag b = SFT.MathematicsTranslation.FiniteLiteral.Value.flag b_1 ↔
    b = b_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.FiniteLiteral.Value.flag.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.tuple.inj : ∀ {xs xs_1 : List SFT.MathematicsTranslation.FiniteLiteral.Value},
  SFT.MathematicsTranslation.FiniteLiteral.Value.tuple xs = SFT.MathematicsTranslation.FiniteLiteral.Value.tuple xs_1 →
    xs = xs_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.tuple.inj_iff : ∀ (xs xs_1 : List SFT.MathematicsTranslation.FiniteLiteral.Value),
  SFT.MathematicsTranslation.FiniteLiteral.Value.tuple xs = SFT.MathematicsTranslation.FiniteLiteral.Value.tuple xs_1 ↔
    xs = xs_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.FiniteLiteral.Value.tuple.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.members.inj : ∀ {xs xs_1 : List SFT.MathematicsTranslation.FiniteLiteral.Value},
  SFT.MathematicsTranslation.FiniteLiteral.Value.members xs =
      SFT.MathematicsTranslation.FiniteLiteral.Value.members xs_1 →
    xs = xs_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.members.inj_iff : ∀ (xs xs_1 : List SFT.MathematicsTranslation.FiniteLiteral.Value),
  SFT.MathematicsTranslation.FiniteLiteral.Value.members xs =
      SFT.MathematicsTranslation.FiniteLiteral.Value.members xs_1 ↔
    xs = xs_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.FiniteLiteral.Value.members.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.mapping.inj : ∀ {entries entries_1 : List SFT.MathematicsTranslation.FiniteLiteral.Value},
  SFT.MathematicsTranslation.FiniteLiteral.Value.mapping entries =
      SFT.MathematicsTranslation.FiniteLiteral.Value.mapping entries_1 →
    entries = entries_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.FiniteLiteral.Value.mapping.inj_iff : ∀ (entries entries_1 : List SFT.MathematicsTranslation.FiniteLiteral.Value),
  SFT.MathematicsTranslation.FiniteLiteral.Value.mapping entries =
      SFT.MathematicsTranslation.FiniteLiteral.Value.mapping entries_1 ↔
    entries = entries_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.FiniteLiteral.Value.mapping.inj
  · rintro rfl
    rfl

mutual
 def nesting : Value → Nat
  | .tuple xs | .members xs | .mapping xs => 1 + listNesting xs
  | _ => 1
 def listNesting : List Value → Nat
  | [] => 0
  | x :: xs => max (nesting x) (listNesting xs)
end

def equalAtDepth : Nat → Value → Value → Bool
 | 0 => fun _ _ => false
 | k+1 =>
   let prev := equalAtDepth k
   fun l r => match l, r with
   | .string a, .string b => a == b
   | .integer a, .integer b => a == b
   | .flag a, .flag b => a == b
   | .integer a, .flag b | .flag b, .integer a => a == (if b then 1 else 0)
   | .tuple xs, .tuple ys => xs.length == ys.length && (xs.zip ys).all fun (a,b) => prev a b
   | .members xs, .members ys | .mapping xs, .mapping ys =>
     xs.all (fun a => ys.any (prev a)) && ys.all (fun b => xs.any (fun a => prev a b))
   | _, _ => false

def same (a b : Value) := equalAtDepth (max (nesting a) (nesting b)) a b
instance : BEq Value := ⟨same⟩

def sequence : Value → Option (List Value)
 | .tuple xs | .members xs => some xs
 | .mapping xs => xs.mapM fun p => match p with | .tuple [k,_] => some k | _ => none
 | .string s => some ((SFT.Host.Text.chars s).map fun c => .string (String.ofList [c]))
 | _ => none
def atKey (s k : Value) : Option Value :=
 match s with
 | .mapping ps => ps.reverse.findSome? fun p => match p with | .tuple [x,y] => if x==k then some y else none | _ => none
 | _ => do
   let xs ← sequence s
   let .integer idx := k | none
   let i:=if idx<0 then (xs.length:Int)+idx else idx
   if i<0 then none else SFT.Host.CollectionOperations.lookup xs i.toNat
def setOf (xs : List Value) := Value.members xs.eraseDups
def length (v : Value) : Option Value := do return .integer (← sequence v).length
def truth (v : Value) : Bool := match v with
 | .flag b => b
 | .integer n => n != 0
 | .string s => !s.isEmpty
 | _ => (sequence v).any (fun xs => !xs.isEmpty)
end SFT.MathematicsTranslation.FiniteLiteral
