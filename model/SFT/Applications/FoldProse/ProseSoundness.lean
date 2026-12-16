import SFT.Applications.FoldProse.EmitProse
import SFT.Applications.FoldProse.CheckerSoundness

/-!
# FoldProse Layer 12d: Universal Zero-Axiom `Parser` / `EmitProse` Round-Trip

Proves **universally** with **zero axioms** (`0 propext`, `0 Classical.choice`,
`0 Quot.sound`, `0 Lean.ofReduceBool`) that FoldProse's plain-English Fluid Prose
syntax (`EmitProse`) and fuel-bounded recursive-descent `Parser` form an exact
round-trip across ALL well-formed programs (including full multi-byte UTF-8
NUL-free string literals, arbitrary positive `Count`/`Part`/`Ratio` literals,
all unary/binary/ternary SFT operators, arbitrary nested expressions, records,
choices, statements, and top-level declarations):

1. **`parseSource_emitProgram_universal`**:
   For every well-formed parsed AST `p : Program` (`WellFormedProseProgram p`),
   `Parser.parseSource (EmitProse.emitProgram p) = .ok p`.

2. **`parseSource_checkProgram_emitProgram_universal`**:
   For every program `p` accepted by `Checker.checkProgram p = .ok p'` whose
   unresolved AST satisfies `WellFormedProseProgram (unresolveProgram p')`,
   emitting `p'` back to Fluid Prose, re-parsing, and re-checking recovers `p'`
   identically: `(parseSource (emitProgram p') >>= checkProgram) = .ok p'`.

3. **`emitProgram_parse_check_compile_vm_sound`**:
   Combines `parseSource_checkProgram_emitProgram_universal` with
   `CheckerSoundness.checked_compiled_vm_sound`: emitting a checked program to
   Fluid Prose, re-parsing, re-checking, compiling, serializing to single-string
   `.sftbc`, decoding, and executing on `SFT-VM` is universally sound and
   equivalent to `Semantics.evalProgram p'`.
-/

namespace SFT.Applications.FoldProse.ProseSoundness

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Foundation.FractionReduction
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Lexer
open SFT.Applications.FoldProse.Parser
open SFT.Applications.FoldProse.EmitProse
open SFT.Applications.FoldProse.Checker
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.VM
open SFT.Applications.FoldProse.Compiler
open SFT.Applications.FoldProse.Soundness
open SFT.Applications.FoldProse.CodecSoundness
open SFT.Applications.FoldProse.CheckerSoundness

/-! ### 1. Zero-Axiom Constructive Arithmetic, List & String Helpers -/

private theorem ite_true_eq {α : Sort u} (a b : α) : (if (true = true) then a else b) = a := rfl
private theorem ite_false_eq {α : Sort u} (a b : α) : (if (false = true) then a else b) = b := rfl

private theorem bool_cases {P : Prop} (b : Bool) (ht : b = true → P) (hf : b = false → P) : P := by
  cases b with
  | true => exact ht rfl
  | false => exact hf rfl

private theorem nat_add_left_cancel {k a b : Nat} (h : k + a = k + b) : a = b := by
  induction k with
  | zero => rw [Nat.zero_add, Nat.zero_add] at h; exact h
  | succ k ih => rw [Nat.succ_add, Nat.succ_add] at h; exact ih (Nat.succ.inj h)

private theorem nat_le_of_add_le_add_right {a b k : Nat} (h : a + k ≤ b + k) : a ≤ b := by
  induction k with
  | zero => exact h
  | succ k ih => exact ih (Nat.le_of_succ_le_succ h)

private theorem nat_add_sub_cancel (a b : Nat) : a + b - b = a := by
  induction b with
  | zero => rfl
  | succ b ih => rw [Nat.add_succ, Nat.succ_sub_succ_eq_sub]; exact ih

private theorem nat_sub_add_cancel {a b : Nat} (h : b ≤ a) : a - b + b = a := by
  induction b generalizing a with
  | zero => rfl
  | succ b ih =>
    cases a with
    | zero => exact False.elim (Nat.not_succ_le_zero b h)
    | succ a =>
      rw [Nat.succ_sub_succ_eq_sub, Nat.add_succ]
      exact congrArg Nat.succ (ih (Nat.le_of_succ_le_succ h))

private theorem nat_div_add_mod (n d : Nat) (hd : 0 < d) : d * (n / d) + n % d = n := by
  rw [Nat.add_comm]
  exact SFT.Foundation.FractionReduction.remainderQuotient n d hd

private theorem nat_div_lt_self {n d : Nat} (hn : 0 < n) (hd : 1 < d) : n / d < n := by
  have hdPos : 0 < d := Nat.lt_trans (by decide : 0 < 1) hd
  have hdiv := nat_div_add_mod n d hdPos
  cases hq : n / d with
  | zero => exact hn
  | succ q =>
    have hd2 : 2 ≤ d := hd
    have hmul : 2 * (q + 1) ≤ d * (q + 1) := Nat.mul_le_mul_right (q + 1) hd2
    have hleN : d * (q + 1) ≤ n := by
      rw [← hdiv, hq]
      exact Nat.le_add_right _ _
    have hlt2 : q + 1 < 2 * (q + 1) := by
      have h2 : 2 * (q + 1) = (q + 1) + (q + 1) := by
        rw [Nat.mul_comm 2 (q + 1), Nat.mul_succ, Nat.mul_one]
      rw [h2]
      have hpos : 0 < q + 1 := Nat.succ_pos q
      exact Nat.lt_of_lt_of_le (Nat.add_lt_add_left hpos (q + 1)) (Nat.le_refl _)
    exact Nat.lt_of_lt_of_le hlt2 (Nat.le_trans hmul hleN)

private theorem listAppendAssoc {α : Type} (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
  induction a with
  | nil => rfl
  | cons x xs ih => exact congrArg (List.cons x) ih

private theorem listAppendNil {α : Type} (a : List α) : a ++ [] = a := by
  induction a with
  | nil => rfl
  | cons x xs ih => exact congrArg (List.cons x) ih

private theorem lenAppend {α : Type} (a b : List α) : (a ++ b).length = a.length + b.length := by
  induction a with
  | nil => change b.length = 0 + b.length; rw [Nat.zero_add]
  | cons _ rest ih =>
    change (rest ++ b).length + 1 = (rest.length + 1) + b.length
    rw [ih, Nat.add_right_comm]

private theorem reverseAux_append {α : Type} (xs acc1 acc2 : List α) :
    List.reverseAux xs (acc1 ++ acc2) = List.reverseAux xs acc1 ++ acc2 := by
  induction xs generalizing acc1 with
  | nil => rfl
  | cons x rest ih => exact ih (x :: acc1)

private theorem reverse_eq_reverseAux {α : Type} (xs : List α) :
    xs.reverse = List.reverseAux xs [] := rfl

private theorem reverse_cons {α : Type} (x : α) (xs : List α) :
    (x :: xs).reverse = xs.reverse ++ [x] := by
  change List.reverseAux xs ([x] ++ []) = List.reverseAux xs [] ++ [x]
  exact reverseAux_append xs [] [x]

private theorem reverse_append {α : Type} (xs ys : List α) :
    (xs ++ ys).reverse = ys.reverse ++ xs.reverse := by
  induction xs with
  | nil =>
    change ys.reverse = ys.reverse ++ []
    exact (listAppendNil ys.reverse).symm
  | cons x rest ih =>
    change ((x :: (rest ++ ys)).reverse) = ys.reverse ++ (x :: rest).reverse
    rw [reverse_cons, ih, reverse_cons, listAppendAssoc]

private theorem reverse_reverse {α : Type} (xs : List α) : xs.reverse.reverse = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
    rw [reverse_cons, reverse_append, ih]
    rfl

private theorem nat_add_mul (a b c : Nat) : (a + b) * c = a * c + b * c := by
  induction c with
  | zero => rfl
  | succ k ih =>
    change (a + b) * k + (a + b) = (a * k + a) + (b * k + b)
    rw [ih]
    rw [Nat.add_assoc (a * k) (b * k) (a + b)]
    rw [← Nat.add_assoc (b * k) a b]
    rw [Nat.add_comm (b * k) a]
    rw [Nat.add_assoc a (b * k) b]
    rw [← Nat.add_assoc (a * k) a (b * k + b)]

private theorem nat_mul_comm_four (n : Nat) : n * 4 = 4 * n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [nat_add_mul k 1 4, ih]
    rfl

private theorem nat_le_of_add_left {a b c : Nat} (h : c + a ≤ b) : a ≤ b :=
  Nat.le_trans (Nat.le_add_left a c) h

private theorem nat_le_of_add_right {a b c : Nat} (h : a + c ≤ b) : a ≤ b :=
  Nat.le_trans (Nat.le_add_right a c) h

private theorem nat_le_add_const {a b : Nat} (k : Nat) (h : a ≤ b) : a ≤ k + b :=
  Nat.le_trans h (Nat.le_add_left b k)

private theorem nat_le_mul4 (n : Nat) : n ≤ 4 * n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    change k + 1 ≤ 4 * k + 4
    exact Nat.add_le_add ih (by decide)


private theorem nat_sub_le_sub {a b k : Nat} (h : a + k ≤ b) : a ≤ b - k := by
  induction k generalizing b with
  | zero => exact h
  | succ m ihm =>
    cases b with
    | zero => exact False.elim (Nat.not_succ_le_zero _ h)
    | succ b' =>
      rw [Nat.succ_sub_succ]
      exact ihm (Nat.le_of_succ_le_succ h)

theorem chars_strApp (a b : String) :
    SFT.Host.Text.chars (strApp a b) = SFT.Host.Text.chars a ++ SFT.Host.Text.chars b := by
  have h1 := strApp_ofList (SFT.Host.Text.chars a) (SFT.Host.Text.chars b)
  rw [string_ofList_chars a, string_ofList_chars b] at h1
  rw [h1]
  exact chars_ofList_any _

private theorem strApp_assoc (a b c : String) : strApp (strApp a b) c = strApp a (strApp b c) := by
  have h1 : SFT.Host.Text.chars (strApp (strApp a b) c) = SFT.Host.Text.chars (strApp a (strApp b c)) := by
    rw [chars_strApp, chars_strApp, chars_strApp, chars_strApp, listAppendAssoc]
  rw [← string_ofList_chars (strApp (strApp a b) c), ← string_ofList_chars (strApp a (strApp b c)), h1]

private theorem char_eq_of_toNat {a b : Char} (h : a.toNat = b.toNat) : a = b := by
  have ha : Char.ofNat a.toNat = a := charOfNat_eq_any a
  have hb : Char.ofNat b.toNat = b := charOfNat_eq_any b
  rw [← ha, ← hb, h]

private theorem char_toNat_ofNat_lt256 {n : Nat} (h : n < 256) : (Char.ofNat n).toNat = n := by
  have hv : n.isValidChar := Or.inl (Nat.lt_trans h (by decide))
  unfold Char.ofNat Char.toNat
  rw [dite_eq_left hv]
  rfl

/-! ### 2. Well-Formed Fluid Prose AST Specification & Unresolution -/

/-- All reserved keywords in FoldProse Fluid Prose grammar. User-defined record names,
    choice names, variant names, field names, parameter names, binder names, function names,
    and variable names must be ASCII identifiers disjoint from these keywords. -/
def isKeyword (s : String) : Bool :=
  -- Built-in types
  strEq s "Count" || strEq s "Part" || strEq s "Ratio" || strEq s "Scalar" ||
  strEq s "Bool" || strEq s "Text" || strEq s "List" ||
  -- Top-level & statement starters / block delimiters
  strEq s "A" || strEq s "An" || strEq s "To" ||
  strEq s "Let" || strEq s "Set" || strEq s "Say" || strEq s "Give" ||
  strEq s "If" || strEq s "Otherwise" || strEq s "While" ||
  strEq s "Check" || strEq s "When" || strEq s "Done" ||
  -- Unary operators
  strEq s "not" || strEq s "fold" || strEq s "lower_preimage" || strEq s "upper_preimage" ||
  strEq s "mirror" || strEq s "is_proper" || strEq s "part_num" || strEq s "part_den" ||
  strEq s "part_to_ratio" || strEq s "ratio_num" || strEq s "ratio_den" ||
  strEq s "reciprocal" || strEq s "forward" || strEq s "counter" ||
  strEq s "negate" || strEq s "is_empty_one" || strEq s "show" ||
  strEq s "text_empty" || strEq s "list_empty" || strEq s "char_from_code" ||
  strEq s "list_head" || strEq s "list_tail" || strEq s "list_reverse" || strEq s "text_join" ||
  -- Atom & expression keywords
  strEq s "true" || strEq s "false" || strEq s "empty_one" ||
  strEq s "read_line" || strEq s "read_source" ||
  strEq s "part" || strEq s "ratio" || strEq s "empty" || strEq s "list" ||
  strEq s "a" || strEq s "new" || strEq s "choice" || strEq s "call" || strEq s "field" ||
  strEq s "take" || strEq s "make_part" || strEq s "make_ratio" ||
  strEq s "text_has" || strEq s "char_code" || strEq s "text_slice" ||
  strEq s "list_has" || strEq s "item" || strEq s "list_push" ||
  strEq s "list_prepend" || strEq s "list_set" ||
  -- Binary infix & clause connectors
  strEq s "plus" || strEq s "minus" || strEq s "times" || strEq s "divided_by" ||
  strEq s "quotient_by" || strEq s "held_remainder_by" || strEq s "is_multiple_of" ||
  strEq s "equals" || strEq s "differs_from" || strEq s "is_below" || strEq s "is_above" ||
  strEq s "is_at_most" || strEq s "is_at_least" ||
  strEq s "and_also" || strEq s "or_else" || strEq s "joined_with" ||
  strEq s "of" || strEq s "over" || strEq s "from" || strEq s "at" || strEq s "to" ||
  strEq s "with" || strEq s "for" || strEq s "and" || strEq s "or" ||
  strEq s "as" || strEq s "has" || strEq s "can" || strEq s "be" ||
  strEq s "back" || strEq s "returning"

private theorem or_false_left {a b : Bool} (h : (a || b) = false) : a = false ∧ b = false := by
  cases a with
  | true => cases h
  | false => exact ⟨rfl, h⟩

def AllIdentContChars : List Char → Prop
  | [] => True
  | c :: cs => isIdentContChar c = true ∧ AllIdentContChars cs

def IsIdentChars : List Char → Prop
  | [] => False
  | c :: cs => isAlphaChar c = true ∧ AllIdentContChars cs

def IsIdentStr (s : String) : Prop :=
  IsIdentChars (SFT.Host.Text.chars s)

def IsUserIdent (s : String) : Prop :=
  IsIdentStr s ∧ isKeyword s = false

/-- NUL-free full Unicode string predicate (no ASCII restriction: supports all valid UTF-8). -/
def NoNulChars : List Char → Prop
  | [] => True
  | c :: cs => c.toNat ≠ 0 ∧ NoNulChars cs

def IsValidProseText (s : String) : Prop :=
  NoNulChars (SFT.Host.Text.chars s)

/-- Pre-normalized parsed type: named types are represented as `.tRecord name` (matching
    `Parser.parseTypeAux` before `Checker.normalizeProgram` resolves choices). -/
def IsParsedType : FType → Prop
  | .tCount => True
  | .tPart => True
  | .tRatio => True
  | .tScalar => True
  | .tBool => True
  | .tText => True
  | .tList inner => IsParsedType inner
  | .tRecord name => IsUserIdent name
  | .tChoice _ => False

def AllFieldDeclsWF : List (String × FType) → Prop
  | [] => True
  | (fn, ft) :: rest => IsUserIdent fn ∧ IsParsedType ft ∧ AllFieldDeclsWF rest

def AllBindersWF : List String → Prop
  | [] => True
  | b :: rest => IsUserIdent b ∧ AllBindersWF rest

mutual
  def WellFormedExpr : Expr → Prop
    | .eCount _ => True
    | .ePart _ => True
    | .eRatio _ => True
    | .eEmptyOne => True
    | .eBool _ => True
    | .eText s => IsValidProseText s
    | .eEmptyList ty => IsParsedType ty
    | .eVar name => IsUserIdent name
    | .eUn _ arg => WellFormedExpr arg
    | .eBin _ l r => WellFormedExpr l ∧ WellFormedExpr r
    | .eListSet xs pos v => WellFormedExpr xs ∧ WellFormedExpr pos ∧ WellFormedExpr v
    | .eTextSlice txt st ln => WellFormedExpr txt ∧ WellFormedExpr st ∧ WellFormedExpr ln
    | .eRecord rname fields => IsUserIdent rname ∧ fields ≠ [] ∧ WellFormedRecordFields fields
    | .eField target fname => IsUserIdent fname ∧ WellFormedExpr target
    | .eChoice cname vname args => IsUserIdent cname ∧ IsUserIdent vname ∧ WellFormedExprList args
    | .eCall fname args => IsUserIdent fname ∧ WellFormedExprList args
    | .eReadLine => True
    | .eReadSource => True

  def WellFormedRecordFields : List (String × Expr) → Prop
    | [] => True
    | (k, e) :: rest => IsUserIdent k ∧ WellFormedExpr e ∧ WellFormedRecordFields rest

  def WellFormedExprList : List Expr → Prop
    | [] => True
    | e :: rest => WellFormedExpr e ∧ WellFormedExprList rest
end

mutual
  def WellFormedStmt : Stmt → Prop
    | .sLet v e => IsUserIdent v ∧ WellFormedExpr e
    | .sSet v e => IsUserIdent v ∧ WellFormedExpr e
    | .sSay e => WellFormedExpr e
    | .sReturn e => WellFormedExpr e
    | .sIf cond tb eb => WellFormedExpr cond ∧ WellFormedStmts tb ∧ WellFormedStmts eb
    | .sWhile cond body => WellFormedExpr cond ∧ WellFormedStmts body
    | .sCheck scrut arms => WellFormedExpr scrut ∧ WellFormedCheckArms arms

  def WellFormedStmts : List Stmt → Prop
    | [] => True
    | s :: rest => WellFormedStmt s ∧ WellFormedStmts rest

  def WellFormedCheckArms : List (String × List String × List Stmt) → Prop
    | [] => True
    | (vn, bs, body) :: rest =>
        IsUserIdent vn ∧ AllBindersWF bs ∧ WellFormedStmts body ∧ WellFormedCheckArms rest
end

def WellFormedRecordDef (r : RecordDef) : Prop :=
  IsUserIdent r.name ∧ r.fields ≠ [] ∧ AllFieldDeclsWF r.fields

def WellFormedVariantDef (v : VariantDef) : Prop :=
  IsUserIdent v.name ∧ AllFieldDeclsWF v.payload

def AllVariantsWF : List VariantDef → Prop
  | [] => True
  | v :: rest => WellFormedVariantDef v ∧ AllVariantsWF rest

def WellFormedChoiceDef (c : ChoiceDef) : Prop :=
  IsUserIdent c.name ∧ c.variants ≠ [] ∧ AllVariantsWF c.variants

def WellFormedFnDef (f : FnDef) : Prop :=
  IsUserIdent f.name ∧ AllFieldDeclsWF f.params ∧ IsParsedType f.retType ∧ WellFormedStmts f.body

def AllRecordsWF : List RecordDef → Prop
  | [] => True
  | r :: rest => WellFormedRecordDef r ∧ AllRecordsWF rest

def AllChoicesWF : List ChoiceDef → Prop
  | [] => True
  | c :: rest => WellFormedChoiceDef c ∧ AllChoicesWF rest

def AllFnsWF : List FnDef → Prop
  | [] => True
  | f :: rest => WellFormedFnDef f ∧ AllFnsWF rest

def WellFormedProseProgram (p : Program) : Prop :=
  AllRecordsWF p.records ∧ AllChoicesWF p.choices ∧ AllFnsWF p.functions

/-- Converts a post-`Checker` normalized AST back to parser-form types (`.tChoice s ↦ .tRecord s`).
    Notice `emitProgram p = emitProgram (unresolveProgram p)` identically. -/
def unresolveType : FType → FType
  | .tCount => .tCount
  | .tPart => .tPart
  | .tRatio => .tRatio
  | .tScalar => .tScalar
  | .tBool => .tBool
  | .tText => .tText
  | .tList inner => .tList (unresolveType inner)
  | .tRecord s => .tRecord s
  | .tChoice s => .tRecord s

def unresolveTypedPairs : List (String × FType) → List (String × FType)
  | [] => []
  | (k, t) :: rest => (k, unresolveType t) :: unresolveTypedPairs rest

mutual
  def unresolveExpr : Expr → Expr
    | .eCount c => .eCount c
    | .ePart p => .ePart p
    | .eRatio r => .eRatio r
    | .eEmptyOne => .eEmptyOne
    | .eBool b => .eBool b
    | .eText s => .eText s
    | .eEmptyList ty => .eEmptyList (unresolveType ty)
    | .eVar s => .eVar s
    | .eUn op e => .eUn op (unresolveExpr e)
    | .eBin op l r => .eBin op (unresolveExpr l) (unresolveExpr r)
    | .eListSet xs p v => .eListSet (unresolveExpr xs) (unresolveExpr p) (unresolveExpr v)
    | .eTextSlice t s l => .eTextSlice (unresolveExpr t) (unresolveExpr s) (unresolveExpr l)
    | .eRecord rn fs => .eRecord rn (unresolveRecordFields fs)
    | .eField t f => .eField (unresolveExpr t) f
    | .eChoice cn vn args => .eChoice cn vn (unresolveExprList args)
    | .eCall fn args => .eCall fn (unresolveExprList args)
    | .eReadLine => .eReadLine
    | .eReadSource => .eReadSource

  def unresolveRecordFields : List (String × Expr) → List (String × Expr)
    | [] => []
    | (k, e) :: rest => (k, unresolveExpr e) :: unresolveRecordFields rest

  def unresolveExprList : List Expr → List Expr
    | [] => []
    | e :: rest => unresolveExpr e :: unresolveExprList rest
end

mutual
  def unresolveStmt : Stmt → Stmt
    | .sLet v e => .sLet v (unresolveExpr e)
    | .sSet v e => .sSet v (unresolveExpr e)
    | .sSay e => .sSay (unresolveExpr e)
    | .sReturn e => .sReturn (unresolveExpr e)
    | .sIf c tb eb => .sIf (unresolveExpr c) (unresolveStmts tb) (unresolveStmts eb)
    | .sWhile c body => .sWhile (unresolveExpr c) (unresolveStmts body)
    | .sCheck s arms => .sCheck (unresolveExpr s) (unresolveCheckArms arms)

  def unresolveStmts : List Stmt → List Stmt
    | [] => []
    | s :: rest => unresolveStmt s :: unresolveStmts rest

  def unresolveCheckArms : List (String × List String × List Stmt) → List (String × List String × List Stmt)
    | [] => []
    | (vn, bs, body) :: rest => (vn, bs, unresolveStmts body) :: unresolveCheckArms rest
end

def unresolveRecordDef (r : RecordDef) : RecordDef :=
  ⟨r.name, unresolveTypedPairs r.fields⟩

def unresolveVariantDef (v : VariantDef) : VariantDef :=
  ⟨v.name, unresolveTypedPairs v.payload⟩

def unresolveChoiceDef (c : ChoiceDef) : ChoiceDef :=
  ⟨c.name, c.variants.map unresolveVariantDef⟩

def unresolveFnDef (f : FnDef) : FnDef :=
  ⟨f.name, unresolveTypedPairs f.params, unresolveType f.retType, unresolveStmts f.body⟩

def unresolveProgram (p : Program) : Program :=
  ⟨p.records.map unresolveRecordDef, p.choices.map unresolveChoiceDef, p.functions.map unresolveFnDef⟩

/-! ### 3. Decimal, Identifier & Full UTF-8 Escaped String Lexing Lemmas -/

/-- A character suffix that safely terminates both identifiers and positive integer literals
    (cannot continue a word, cannot continue digits, and cannot form a float `<digits>.<digit>`). -/
def SafeAfterTok : List Char → Prop
  | [] => True
  | c :: rest =>
      isIdentContChar c = false ∧
      (c.toNat = 46 →
        match rest with
        | [] => True
        | c2 :: _ => isDigitChar c2 = false)

def NoDigitHead : List Char → Prop
  | [] => True
  | c :: _ => isDigitChar c = false

def NoIdentContHead : List Char → Prop
  | [] => True
  | c :: _ => isIdentContChar c = false

private theorem safeAfterTok_not_cont {rest : List Char} (h : SafeAfterTok rest) :
    NoIdentContHead rest := by
  cases rest with
  | nil => trivial
  | cons _ _ => exact h.1

private theorem safeAfterTok_not_digit {c : Char} {rest : List Char}
    (h : SafeAfterTok (c :: rest)) : isDigitChar c = false := by
  have h1 : (isAlphaChar c || isDigitChar c) = false := h.1
  exact (or_false_left h1).2

private theorem safeAfterTok_dot {rest : List Char} (h : NoDigitHead rest) :
    SafeAfterTok (Char.ofNat 46 :: rest) := by
  refine ⟨rfl, ?_⟩
  intro _
  exact h

private theorem safeAfterTok_space (rest : List Char) : SafeAfterTok (Char.ofNat 32 :: rest) :=
  ⟨rfl, fun h => Bool.noConfusion (congrArg (fun n => n == 46) h)⟩

private theorem safeAfterTok_nl (rest : List Char) : SafeAfterTok (Char.ofNat 10 :: rest) :=
  ⟨rfl, fun h => Bool.noConfusion (congrArg (fun n => n == 46) h)⟩

private theorem safeAfterTok_lparen (rest : List Char) : SafeAfterTok (Char.ofNat 40 :: rest) :=
  ⟨rfl, fun h => Bool.noConfusion (congrArg (fun n => n == 46) h)⟩

private theorem safeAfterTok_rparen (rest : List Char) : SafeAfterTok (Char.ofNat 41 :: rest) :=
  ⟨rfl, fun h => Bool.noConfusion (congrArg (fun n => n == 46) h)⟩

private theorem safeAfterTok_comma (rest : List Char) : SafeAfterTok (Char.ofNat 44 :: rest) :=
  ⟨rfl, fun h => Bool.noConfusion (congrArg (fun n => n == 46) h)⟩

private theorem safeAfterTok_quote (rest : List Char) : SafeAfterTok (Char.ofNat 34 :: rest) :=
  ⟨rfl, fun h => Bool.noConfusion (congrArg (fun n => n == 46) h)⟩

private theorem takeWordChars_append (ws rest : List Char)
    (hws : AllIdentContChars ws)
    (hrest : NoIdentContHead rest) :
    takeWordChars (ws ++ rest) = (ws, rest) := by
  induction ws with
  | nil =>
    cases rest with
    | nil => rfl
    | cons c r =>
      change (if isIdentContChar c = true then let res := takeWordChars r; (c :: res.1, res.2) else ([], c :: r)) = ([], c :: r)
      rw [hrest]; rfl
  | cons w wr ih =>
    change (if isIdentContChar w = true then let res := takeWordChars (wr ++ rest); (w :: res.1, res.2) else ([], w :: (wr ++ rest))) = (w :: wr, rest)
    rw [hws.1]
    dsimp only
    rw [ih hws.2]; rfl

private theorem takeDigitChars_append (ds rest : List Char)
    (hds : ∀ d, d ∈ ds → isDigitChar d = true)
    (hrest : NoDigitHead rest) :
    takeDigitChars (ds ++ rest) = (ds, rest) := by
  induction ds with
  | nil =>
    cases rest with
    | nil => rfl
    | cons c r =>
      change (if isDigitChar c = true then let res := takeDigitChars r; (c :: res.1, res.2) else ([], c :: r)) = ([], c :: r)
      rw [hrest]; rfl
  | cons d dr ih =>
    have hd : isDigitChar d = true := hds d (List.Mem.head dr)
    change (if isDigitChar d = true then let res := takeDigitChars (dr ++ rest); (d :: res.1, res.2) else ([], d :: (dr ++ rest))) = (d :: dr, rest)
    rw [hd]
    dsimp only
    rw [ih (fun x hx => hds x (List.Mem.tail d hx))]; rfl

private theorem isAlpha_excludes (c : Char) (h : isAlphaChar c = true) :
    (c.toNat == 0) = false ∧ isSpaceChar c = false ∧ (c.toNat == 35) = false ∧
    (c.toNat == 45) = false ∧ (c.toNat == 46) = false ∧ (c.toNat == 44) = false ∧
    (c.toNat == 40) = false ∧ (c.toNat == 41) = false ∧ (c.toNat == 39) = false ∧
    (c.toNat == 34) = false ∧ isDigitChar c = false := by
  unfold isAlphaChar at h
  dsimp only at h
  have hrange : (65 ≤ c.toNat ∧ c.toNat ≤ 90) ∨ (97 ≤ c.toNat ∧ c.toNat ≤ 122) ∨ c.toNat = 95 := by
    cases h1 : (decide (65 ≤ c.toNat) && decide (c.toNat ≤ 90)) with
    | true =>
      cases ha : decide (65 ≤ c.toNat) with
      | false => rw [ha] at h1; cases h1
      | true => rw [ha] at h1; exact Or.inl ⟨of_decide_eq_true ha, of_decide_eq_true h1⟩
    | false =>
      rw [h1] at h
      cases h2 : (decide (97 ≤ c.toNat) && decide (c.toNat ≤ 122)) with
      | true =>
        cases ha : decide (97 ≤ c.toNat) with
        | false => rw [ha] at h2; cases h2
        | true => rw [ha] at h2; exact Or.inr (Or.inl ⟨of_decide_eq_true ha, of_decide_eq_true h2⟩)
      | false =>
        rw [h2] at h
        exact Or.inr (Or.inr (of_decide_eq_true h))
  have hge65 : 65 ≤ c.toNat := by
    match hrange with
    | .inl ⟨hlo, _⟩ => exact hlo
    | .inr (.inl ⟨hlo, _⟩) => exact Nat.le_trans (by decide) hlo
    | .inr (.inr heq) => rw [heq]; decide
  have hne : ∀ k, k < 65 → (c.toNat == k) = false := by
    intro k hk
    cases heq : (c.toNat == k) with
    | false => rfl
    | true =>
      have hck : c.toNat = k := of_decide_eq_true heq
      rw [hck] at hge65
      exact False.elim (Nat.not_lt_of_ge hge65 hk)
  have hnotDig : isDigitChar c = false := by
    unfold isDigitChar
    dsimp only
    cases hle : decide (c.toNat ≤ 57) with
    | false => cases decide (48 ≤ c.toNat) <;> rfl
    | true =>
      have h57 : c.toNat ≤ 57 := of_decide_eq_true hle
      exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hge65 h57) (by decide))
  refine ⟨hne 0 (by decide), ?_, hne 35 (by decide), hne 45 (by decide), hne 46 (by decide),
    hne 44 (by decide), hne 40 (by decide), hne 41 (by decide), hne 39 (by decide),
    hne 34 (by decide), hnotDig⟩
  unfold isSpaceChar
  dsimp only
  rw [hne 32 (by decide), hne 9 (by decide), hne 10 (by decide), hne 13 (by decide)]
  rfl

private theorem isDigit_excludes (c : Char) (h : isDigitChar c = true) :
    (c.toNat == 0) = false ∧ isSpaceChar c = false ∧ (c.toNat == 35) = false ∧
    (c.toNat == 45) = false ∧ (c.toNat == 46) = false ∧ (c.toNat == 44) = false ∧
    (c.toNat == 40) = false ∧ (c.toNat == 41) = false ∧ (c.toNat == 39) = false ∧
    (c.toNat == 34) = false := by
  unfold isDigitChar at h
  dsimp only at h
  have hge48 : 48 ≤ c.toNat := by
    cases h1 : decide (48 ≤ c.toNat) with
    | false => rw [h1] at h; cases h
    | true => exact of_decide_eq_true h1
  have hne : ∀ k, k < 48 → (c.toNat == k) = false := by
    intro k hk
    cases heq : (c.toNat == k) with
    | false => rfl
    | true =>
      have hck : c.toNat = k := of_decide_eq_true heq
      rw [hck] at hge48
      exact False.elim (Nat.not_lt_of_ge hge48 hk)
  refine ⟨hne 0 (by decide), ?_, hne 35 (by decide), hne 45 (by decide), hne 46 (by decide),
    hne 44 (by decide), hne 40 (by decide), hne 41 (by decide), hne 39 (by decide),
    hne 34 (by decide)⟩
  unfold isSpaceChar
  dsimp only
  rw [hne 32 (by decide), hne 9 (by decide), hne 10 (by decide), hne 13 (by decide)]
  rfl

private theorem digitChar_prop (d : Nat) (hd : d < 10) :
    isDigitChar (Char.ofNat (48 + d)) = true ∧ (Char.ofNat (48 + d)).toNat = 48 + d := by
  have hlt256 : 48 + d < 256 := Nat.lt_trans (Nat.add_lt_add_left hd 48) (by decide)
  have hval : (Char.ofNat (48 + d)).toNat = 48 + d := char_toNat_ofNat_lt256 hlt256
  refine ⟨?_, hval⟩
  unfold isDigitChar
  dsimp only
  rw [hval]
  have hlo : decide (48 ≤ 48 + d) = true := decide_eq_true (Nat.le_add_right 48 d)
  have hhi : decide (48 + d ≤ 57) = true := decide_eq_true (Nat.le_of_lt_succ (Nat.add_lt_add_left hd 48))
  rw [hlo, hhi]
  rfl

private theorem digitsToNat_append (a b : List Char) (acc : Nat) :
    digitsToNat (a ++ b) acc = digitsToNat b (digitsToNat a acc) := by
  induction a generalizing acc with
  | nil => rfl
  | cons c cs ih => exact ih (acc * 10 + (c.toNat - 48))

private theorem natToDecimalAux_spec (fuel n : Nat) (acc : List Char)
    (hpos : 0 < n) (hfuel : n < fuel)
    (hacc : ∀ d, d ∈ acc → isDigitChar d = true) :
    ∃ hd tl, natToDecimalAux fuel n acc = hd :: tl ∧
      isDigitChar hd = true ∧ hd.toNat ≠ 48 ∧
      (∀ d, d ∈ tl → isDigitChar d = true) ∧
      digitsToNat (hd :: tl) 0 = digitsToNat acc n := by
  induction fuel generalizing n acc with
  | zero => exact False.elim (Nat.not_lt_zero _ hfuel)
  | succ f ih =>
    have hmodLt : n % 10 < 10 := Nat.mod_lt n (by decide)
    obtain ⟨hdDig, hdVal⟩ := digitChar_prop (n % 10) hmodLt
    have hdivEq : 10 * (n / 10) + n % 10 = n := nat_div_add_mod n 10 (by decide)
    apply bool_cases (n / 10 == 0)
    · intro hq
      have hq0 : n / 10 = 0 := of_decide_eq_true hq
      have hremEq : n % 10 = n := by rw [hq0, Nat.mul_zero, Nat.zero_add] at hdivEq; exact hdivEq
      have hne48 : (Char.ofNat (48 + n % 10)).toNat ≠ 48 := by
        rw [hdVal, hremEq]
        intro heq
        have h0 : n = 0 := nat_add_left_cancel (heq.trans (Nat.add_zero 48).symm)
        rw [h0] at hpos
        exact Nat.lt_irrefl 0 hpos
      refine ⟨Char.ofNat (48 + n % 10), acc, ?_, hdDig, hne48, hacc, ?_⟩
      · change (if (n / 10 == 0) = true then Char.ofNat (48 + n % 10) :: acc else natToDecimalAux f (n / 10) (Char.ofNat (48 + n % 10) :: acc)) = _
        rw [hq, ite_true_eq]
      · change digitsToNat acc (0 * 10 + ((Char.ofNat (48 + n % 10)).toNat - 48)) = digitsToNat acc n
        rw [hdVal, hremEq]
        have hsub : 48 + n - 48 = n := by
          rw [Nat.add_comm]
          exact nat_add_sub_cancel n 48
        rw [Nat.zero_mul, Nat.zero_add, hsub]
    · intro hq
      have hqPos : 0 < n / 10 := by
        cases hq0 : n / 10 with
        | zero => rw [hq0] at hq; cases hq
        | succ m => exact Nat.zero_lt_succ m
      have hqLtN : n / 10 < n := nat_div_lt_self hpos (by decide)
      have hqLtF : n / 10 < f := Nat.lt_of_lt_of_le hqLtN (Nat.le_of_lt_succ hfuel)
      have hacc' : ∀ d, d ∈ (Char.ofNat (48 + n % 10) :: acc) → isDigitChar d = true := by
        intro d hd
        cases hd with
        | head => exact hdDig
        | tail _ hmem => exact hacc d hmem
      obtain ⟨hd, tl, heq, hhdDig, hhdNe, htlDig, hdigs⟩ := ih (n / 10) (Char.ofNat (48 + n % 10) :: acc) hqPos hqLtF hacc'
      refine ⟨hd, tl, ?_, hhdDig, hhdNe, htlDig, ?_⟩
      · change (if (n / 10 == 0) = true then Char.ofNat (48 + n % 10) :: acc else natToDecimalAux f (n / 10) (Char.ofNat (48 + n % 10) :: acc)) = hd :: tl
        rw [hq, ite_false_eq]
        exact heq
      rw [hdigs]
      change digitsToNat acc ((n / 10) * 10 + ((Char.ofNat (48 + n % 10)).toNat - 48)) = digitsToNat acc n
      rw [hdVal]
      have hsub : 48 + n % 10 - 48 = n % 10 := by
        rw [Nat.add_comm]
        exact nat_add_sub_cancel (n % 10) 48
      rw [hsub]
      have hmul : (n / 10) * 10 + n % 10 = n := by
        rw [Nat.mul_comm]
        exact hdivEq
      rw [hmul]

/-- Universal full-UTF-8 string escape round-trip for `Lexer.lexStringAux` (0 axioms). -/
private theorem lexStringAux_escapeChars (cs rest acc : List Char) (fuel : Nat)
    (hnonul : NoNulChars cs)
    (hfuel : (escapeChars cs ++ [Char.ofNat 34] ++ rest).length + 1 ≤ fuel) :
    lexStringAux fuel (escapeChars cs ++ Char.ofNat 34 :: rest) acc =
      .ok (String.ofList (acc.reverse ++ cs), rest) := by
  induction cs generalizing acc fuel with
  | nil =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
    | succ f =>
      change lexStringAux (f + 1) (Char.ofNat 34 :: rest) acc = .ok (String.ofList (acc.reverse ++ []), rest)
      unfold lexStringAux
      rw [listAppendNil]
      rfl
  | cons c cr ih =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
    | succ f =>
      obtain ⟨hcNe0, hcrNoNul⟩ := hnonul
      have hlen1 : (escapeChars cr ++ [Char.ofNat 34] ++ rest).length + 1 ≤ f →
          lexStringAux f (escapeChars cr ++ Char.ofNat 34 :: rest) (c :: acc) =
            .ok (String.ofList (acc.reverse ++ (c :: cr)), rest) := by
        intro hf'
        rw [ih (c :: acc) f hcrNoNul hf']
        rw [reverse_cons, listAppendAssoc]
        rfl
      have hstep2 : ∀ (a b : Char),
          ((a :: b :: escapeChars cr) ++ [Char.ofNat 34] ++ rest).length + 1 ≤ f + 1 →
          (escapeChars cr ++ [Char.ofNat 34] ++ rest).length + 1 ≤ f := by
        intro a b h
        have hlen : ((a :: b :: escapeChars cr) ++ [Char.ofNat 34] ++ rest).length =
            (escapeChars cr ++ [Char.ofNat 34] ++ rest).length + 2 := rfl
        rw [hlen] at h
        exact Nat.le_trans (Nat.le_succ _) (Nat.le_of_succ_le_succ h)
      unfold escapeChars at hfuel ⊢
      dsimp only at hfuel ⊢
      cases h10 : (c.toNat == 10) with
      | true =>
        rw [h10, ite_true_eq] at hfuel
        rw [ite_true_eq]
        have hcEq : Char.ofNat 10 = c := (char_eq_of_toNat (of_decide_eq_true h10)).symm
        change lexStringAux (f + 1) (Char.ofNat 92 :: Char.ofNat 110 :: (escapeChars cr ++ Char.ofNat 34 :: rest)) acc = _
        change lexStringAux f (escapeChars cr ++ Char.ofNat 34 :: rest) (Char.ofNat 10 :: acc) = _
        rw [hcEq]
        exact hlen1 (hstep2 _ _ hfuel)
      | false =>
        rw [h10, ite_false_eq] at hfuel
        rw [ite_false_eq]
        cases h9 : (c.toNat == 9) with
        | true =>
          rw [h9, ite_true_eq] at hfuel
          rw [ite_true_eq]
          have hcEq : Char.ofNat 9 = c := (char_eq_of_toNat (of_decide_eq_true h9)).symm
          change lexStringAux (f + 1) (Char.ofNat 92 :: Char.ofNat 116 :: (escapeChars cr ++ Char.ofNat 34 :: rest)) acc = _
          change lexStringAux f (escapeChars cr ++ Char.ofNat 34 :: rest) (Char.ofNat 9 :: acc) = _
          rw [hcEq]
          exact hlen1 (hstep2 _ _ hfuel)
        | false =>
          rw [h9, ite_false_eq] at hfuel
          rw [ite_false_eq]
          cases h34 : (c.toNat == 34) with
          | true =>
            rw [h34, ite_true_eq] at hfuel
            rw [ite_true_eq]
            have hcEq : c = Char.ofNat 34 := char_eq_of_toNat (of_decide_eq_true h34)
            have hgoal := hlen1 (hstep2 _ _ hfuel)
            rw [hcEq] at hgoal ⊢
            exact hgoal
          | false =>
            rw [h34, ite_false_eq] at hfuel
            rw [ite_false_eq]
            cases h92 : (c.toNat == 92) with
            | true =>
              rw [h92, ite_true_eq] at hfuel
              rw [ite_true_eq]
              have hcEq : Char.ofNat 92 = c := (char_eq_of_toNat (of_decide_eq_true h92)).symm
              change lexStringAux (f + 1) (Char.ofNat 92 :: Char.ofNat 92 :: (escapeChars cr ++ Char.ofNat 34 :: rest)) acc = _
              change lexStringAux f (escapeChars cr ++ Char.ofNat 34 :: rest) (Char.ofNat 92 :: acc) = _
              rw [hcEq]
              exact hlen1 (hstep2 _ _ hfuel)
            | false =>
              rw [h92, ite_false_eq] at hfuel
              rw [ite_false_eq]
              have h0 : (c.toNat == 0) = false := by
                cases hb : (c.toNat == 0) with
                | false => rfl
                | true => exact False.elim (hcNe0 (of_decide_eq_true hb))
              have hf' : (escapeChars cr ++ [Char.ofNat 34] ++ rest).length + 1 ≤ f := by
                have hlen : ((c :: escapeChars cr) ++ [Char.ofNat 34] ++ rest).length =
                    (escapeChars cr ++ [Char.ofNat 34] ++ rest).length + 1 := rfl
                rw [hlen] at hfuel
                exact Nat.le_of_succ_le_succ hfuel
              change lexStringAux (f + 1) (c :: (escapeChars cr ++ Char.ofNat 34 :: rest)) acc = _
              unfold lexStringAux
              dsimp only
              rw [h0, ite_false_eq, h34, ite_false_eq, h92, ite_false_eq]
              exact hlen1 hf'

/-! ### 4. Compositional Lexer Algebra & Canonical Token Emitters -/

/-- A string fragment `s` lexes cleanly to `toks` whenever followed by a `SafeAfterTok` suffix. -/
def LexChunk (s : String) (toks : List Token) : Prop :=
  ∀ fuel rest acc, (SFT.Host.Text.chars s ++ rest).length + 1 ≤ fuel → SafeAfterTok rest →
    ∃ fuel', rest.length + 1 ≤ fuel' ∧
      lexCharsAux fuel (SFT.Host.Text.chars s ++ rest) acc =
        lexCharsAux fuel' rest (toks.reverse ++ acc)

/-- A string fragment `s` lexes cleanly to `toks` regardless of what characters follow
    (e.g., fragments ending in space, newline, `(`, `)`, `,`, `.`, or closing `"`). -/
def SelfTermChunk (s : String) (toks : List Token) : Prop :=
  ∀ fuel rest acc, (SFT.Host.Text.chars s ++ rest).length + 1 ≤ fuel →
    ∃ fuel', rest.length + 1 ≤ fuel' ∧
      lexCharsAux fuel (SFT.Host.Text.chars s ++ rest) acc =
        lexCharsAux fuel' rest (toks.reverse ++ acc)

/-- A string fragment `s` lexes cleanly to `toks` whenever followed by a `NoDigitHead` suffix
    (e.g., statements/declarations ending in `.` before `\n` or EOF). -/
def DotEndChunk (s : String) (toks : List Token) : Prop :=
  ∀ fuel rest acc, (SFT.Host.Text.chars s ++ rest).length + 1 ≤ fuel → NoDigitHead rest →
    ∃ fuel', rest.length + 1 ≤ fuel' ∧
      lexCharsAux fuel (SFT.Host.Text.chars s ++ rest) acc =
        lexCharsAux fuel' rest (toks.reverse ++ acc)

/-- First character of `s` safely separates any preceding word/count token. -/
def StartsSafe (s : String) : Prop :=
  ∀ rest, SafeAfterTok (SFT.Host.Text.chars s ++ rest)

private theorem selfTerm_to_lexChunk {s toks} (h : SelfTermChunk s toks) : LexChunk s toks :=
  fun fuel rest acc hf _ => h fuel rest acc hf

private theorem selfTerm_to_dotEnd {s toks} (h : SelfTermChunk s toks) : DotEndChunk s toks :=
  fun fuel rest acc hf _ => h fuel rest acc hf

private theorem lexChunk_app_lexChunk {s1 s2 t1 t2}
    (h1 : LexChunk s1 t1) (h2 : LexChunk s2 t2) (hsafe : StartsSafe s2) :
    LexChunk (strApp s1 s2) (t1 ++ t2) := by
  intro fuel rest acc hf hrest
  rw [chars_strApp, listAppendAssoc] at hf ⊢
  obtain ⟨f1, hf1, heq1⟩ := h1 fuel (SFT.Host.Text.chars s2 ++ rest) acc hf (hsafe rest)
  obtain ⟨f2, hf2, heq2⟩ := h2 f1 rest (t1.reverse ++ acc) hf1 hrest
  refine ⟨f2, hf2, heq1.trans (heq2.trans ?_)⟩
  rw [reverse_append, listAppendAssoc]

private theorem selfTerm_app_lexChunk {s1 s2 t1 t2}
    (h1 : SelfTermChunk s1 t1) (h2 : LexChunk s2 t2) :
    LexChunk (strApp s1 s2) (t1 ++ t2) := by
  intro fuel rest acc hf hrest
  rw [chars_strApp, listAppendAssoc] at hf ⊢
  obtain ⟨f1, hf1, heq1⟩ := h1 fuel (SFT.Host.Text.chars s2 ++ rest) acc hf
  obtain ⟨f2, hf2, heq2⟩ := h2 f1 rest (t1.reverse ++ acc) hf1 hrest
  refine ⟨f2, hf2, heq1.trans (heq2.trans ?_)⟩
  rw [reverse_append, listAppendAssoc]

private theorem lexChunk_app_selfTerm {s1 s2 t1 t2}
    (h1 : LexChunk s1 t1) (h2 : SelfTermChunk s2 t2) (hsafe : StartsSafe s2) :
    SelfTermChunk (strApp s1 s2) (t1 ++ t2) := by
  intro fuel rest acc hf
  rw [chars_strApp, listAppendAssoc] at hf ⊢
  obtain ⟨f1, hf1, heq1⟩ := h1 fuel (SFT.Host.Text.chars s2 ++ rest) acc hf (hsafe rest)
  obtain ⟨f2, hf2, heq2⟩ := h2 f1 rest (t1.reverse ++ acc) hf1
  refine ⟨f2, hf2, heq1.trans (heq2.trans ?_)⟩
  rw [reverse_append, listAppendAssoc]

private theorem selfTerm_app_selfTerm {s1 s2 t1 t2}
    (h1 : SelfTermChunk s1 t1) (h2 : SelfTermChunk s2 t2) :
    SelfTermChunk (strApp s1 s2) (t1 ++ t2) := by
  intro fuel rest acc hf
  rw [chars_strApp, listAppendAssoc] at hf ⊢
  obtain ⟨f1, hf1, heq1⟩ := h1 fuel (SFT.Host.Text.chars s2 ++ rest) acc hf
  obtain ⟨f2, hf2, heq2⟩ := h2 f1 rest (t1.reverse ++ acc) hf1
  refine ⟨f2, hf2, heq1.trans (heq2.trans ?_)⟩
  rw [reverse_append, listAppendAssoc]

private theorem lexChunk_app_dotEnd {s1 s2 t1 t2}
    (h1 : LexChunk s1 t1) (h2 : DotEndChunk s2 t2) (hsafe : StartsSafe s2) :
    DotEndChunk (strApp s1 s2) (t1 ++ t2) := by
  intro fuel rest acc hf hrest
  rw [chars_strApp, listAppendAssoc] at hf ⊢
  obtain ⟨f1, hf1, heq1⟩ := h1 fuel (SFT.Host.Text.chars s2 ++ rest) acc hf (hsafe rest)
  obtain ⟨f2, hf2, heq2⟩ := h2 f1 rest (t1.reverse ++ acc) hf1 hrest
  refine ⟨f2, hf2, heq1.trans (heq2.trans ?_)⟩
  rw [reverse_append, listAppendAssoc]

private theorem selfTerm_app_dotEnd {s1 s2 t1 t2}
    (h1 : SelfTermChunk s1 t1) (h2 : DotEndChunk s2 t2) :
    DotEndChunk (strApp s1 s2) (t1 ++ t2) := by
  intro fuel rest acc hf hrest
  rw [chars_strApp, listAppendAssoc] at hf ⊢
  obtain ⟨f1, hf1, heq1⟩ := h1 fuel (SFT.Host.Text.chars s2 ++ rest) acc hf
  obtain ⟨f2, hf2, heq2⟩ := h2 f1 rest (t1.reverse ++ acc) hf1 hrest
  refine ⟨f2, hf2, heq1.trans (heq2.trans ?_)⟩
  rw [reverse_append, listAppendAssoc]

private theorem dotEnd_app_selfTerm_nl {s1 s2 t1 t2}
    (h1 : DotEndChunk s1 t1) (h2 : SelfTermChunk s2 t2)
    (hnd : ∀ rest, NoDigitHead (SFT.Host.Text.chars s2 ++ rest)) :
    SelfTermChunk (strApp s1 s2) (t1 ++ t2) := by
  intro fuel rest acc hf
  rw [chars_strApp, listAppendAssoc] at hf ⊢
  obtain ⟨f1, hf1, heq1⟩ := h1 fuel (SFT.Host.Text.chars s2 ++ rest) acc hf (hnd rest)
  obtain ⟨f2, hf2, heq2⟩ := h2 f1 rest (t1.reverse ++ acc) hf1
  refine ⟨f2, hf2, heq1.trans (heq2.trans ?_)⟩
  rw [reverse_append, listAppendAssoc]

private theorem dotEnd_app_dotEnd_nl {s1 s2 t1 t2}
    (h1 : DotEndChunk s1 t1) (h2 : DotEndChunk s2 t2)
    (hnd : ∀ rest, NoDigitHead (SFT.Host.Text.chars s2 ++ rest)) :
    DotEndChunk (strApp s1 s2) (t1 ++ t2) := by
  intro fuel rest acc hf hrest
  rw [chars_strApp, listAppendAssoc] at hf ⊢
  obtain ⟨f1, hf1, heq1⟩ := h1 fuel (SFT.Host.Text.chars s2 ++ rest) acc hf (hnd rest)
  obtain ⟨f2, hf2, heq2⟩ := h2 f1 rest (t1.reverse ++ acc) hf1 hrest
  refine ⟨f2, hf2, heq1.trans (heq2.trans ?_)⟩
  rw [reverse_append, listAppendAssoc]

private theorem selfTerm_empty : SelfTermChunk "" [] := by
  intro fuel rest acc hf
  exact ⟨fuel, hf, rfl⟩

private theorem selfTerm_space : SelfTermChunk " " [] := by
  intro fuel rest acc hf
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f =>
    exact ⟨f, Nat.le_of_succ_le_succ hf, rfl⟩

private theorem selfTerm_nl : SelfTermChunk "\n" [] := by
  intro fuel rest acc hf
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f =>
    exact ⟨f, Nat.le_of_succ_le_succ hf, rfl⟩

private theorem selfTerm_nlnl : SelfTermChunk "\n\n" [] := by
  intro fuel rest acc hf
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f1 =>
    cases f1 with
    | zero => exact False.elim (Nat.not_succ_le_zero _ (Nat.le_of_succ_le_succ hf))
    | succ f2 =>
      exact ⟨f2, Nat.le_of_succ_le_succ (Nat.le_of_succ_le_succ hf), rfl⟩

private theorem selfTerm_lparen : SelfTermChunk "(" [.tLParen] := by
  intro fuel rest acc hf
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f => exact ⟨f, Nat.le_of_succ_le_succ hf, rfl⟩

private theorem selfTerm_rparen : SelfTermChunk ")" [.tRParen] := by
  intro fuel rest acc hf
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f => exact ⟨f, Nat.le_of_succ_le_succ hf, rfl⟩

private theorem selfTerm_commaSpace : SelfTermChunk ", " [.tComma] := by
  intro fuel rest acc hf
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f1 =>
    cases f1 with
    | zero => exact False.elim (Nat.not_succ_le_zero _ (Nat.le_of_succ_le_succ hf))
    | succ f2 =>
      exact ⟨f2, Nat.le_of_succ_le_succ (Nat.le_of_succ_le_succ hf), rfl⟩

private theorem selfTerm_dot : SelfTermChunk "." [.tDot] := by
  intro fuel rest acc hf
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f => exact ⟨f, Nat.le_of_succ_le_succ hf, rfl⟩

private theorem selfTerm_dotNL : SelfTermChunk ".\n" [.tDot] := by
  intro fuel rest acc hf
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f1 =>
    cases f1 with
    | zero => exact False.elim (Nat.not_succ_le_zero _ (Nat.le_of_succ_le_succ hf))
    | succ f2 =>
      exact ⟨f2, Nat.le_of_succ_le_succ (Nat.le_of_succ_le_succ hf), rfl⟩

private theorem lexChunk_ident {s : String} (hid : IsIdentStr s) : LexChunk s [.tWord s] := by
  intro fuel rest acc hf hrest
  cases hcs : SFT.Host.Text.chars s with
  | nil => unfold IsIdentStr at hid; rw [hcs] at hid; exact False.elim hid
  | cons c cr =>
    unfold IsIdentStr at hid; rw [hcs] at hid
    obtain ⟨hcAlpha, hcrCont⟩ := hid
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ f =>
      obtain ⟨h0, hsp, h35, h45, h46, h44, h40, h41, h39, h34, hdig⟩ := isAlpha_excludes c hcAlpha
      have htw : takeWordChars (c :: (cr ++ rest)) = (c :: cr, rest) := by
        have hcCont : isIdentContChar c = true := by unfold isIdentContChar; rw [hcAlpha]; rfl
        change (if isIdentContChar c = true then let res := takeWordChars (cr ++ rest); (c :: res.1, res.2) else ([], c :: (cr ++ rest))) = (c :: cr, rest)
        rw [hcCont]
        dsimp only
        rw [takeWordChars_append cr rest hcrCont (safeAfterTok_not_cont hrest)]; rfl
      have hstr : String.ofList (c :: cr) = s := by
        rw [← hcs]
        exact string_ofList_chars s
      have hf' : rest.length + 1 ≤ f := by
        rw [hcs] at hf
        change (cr ++ rest).length + 2 ≤ f + 1 at hf
        rw [lenAppend] at hf
        exact Nat.le_trans (Nat.le_add_left _ cr.length) (Nat.le_of_succ_le_succ hf)
      refine ⟨f, hf', ?_⟩
      change lexCharsAux (f + 1) (c :: (cr ++ rest)) acc = lexCharsAux f rest (.tWord s :: acc)
      conv => lhs; unfold lexCharsAux
      dsimp only
      rw [h0, ite_false_eq, hsp, ite_false_eq, h35, ite_false_eq, h45, ite_false_eq, h46, ite_false_eq,
          h44, ite_false_eq, h40, ite_false_eq, h41, ite_false_eq, h39, ite_false_eq, h34, ite_false_eq,
          hdig, ite_false_eq, hcAlpha, ite_true_eq]
      rw [htw]
      dsimp only
      rw [hstr]

private theorem lexChunk_count (c : Count) : LexChunk (natToText c.val) [.tCount c] := by
  intro fuel rest acc hf hrest
  have hne0 : (c.val == 0) = false := by
    cases h : (c.val == 0) with
    | false => rfl
    | true => have h0 := of_decide_eq_true h; have hp := c.pos; rw [h0] at hp; exact False.elim (Nat.lt_irrefl 0 hp)
  have hchars : SFT.Host.Text.chars (natToText c.val) = natToDecimalAux (c.val + 1) c.val [] := by
    unfold natToText
    rw [hne0]
    exact chars_ofList_any _
  obtain ⟨hd, tl, hdec, hhdDig, hhdNe48, htlDig, hdigs⟩ :=
    natToDecimalAux_spec (c.val + 1) c.val [] c.pos (Nat.lt_succ_self c.val) (fun _ h => by cases h)
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f =>
    obtain ⟨h0, hsp, h35, h45, h46, h44, h40, h41, h39, h34⟩ := isDigit_excludes hd hhdDig
    have h48 : (hd.toNat == 48) = false := by
      cases h : (hd.toNat == 48) with
      | false => rfl
      | true => exact False.elim (hhdNe48 (of_decide_eq_true h))
    have hndRest : NoDigitHead rest := by
      cases rest with
      | nil => trivial
      | cons x xr => exact safeAfterTok_not_digit hrest
    have htd : takeDigitChars (hd :: (tl ++ rest)) = (hd :: tl, rest) := by
      change (if isDigitChar hd = true then let res := takeDigitChars (tl ++ rest); (hd :: res.1, res.2) else ([], hd :: (tl ++ rest))) = (hd :: tl, rest)
      rw [hhdDig]
      dsimp only
      rw [takeDigitChars_append tl rest htlDig hndRest]; rfl
    have hmk : mkCount? (digitsToNat (hd :: tl) 0) = some c := by
      rw [hdigs]
      change mkCount? c.val = some c
      cases c with
      | mk v hp => exact mkCount_pos_accepted v hp
    have hf' : rest.length + 1 ≤ f := by
      rw [hchars, hdec] at hf
      change (tl ++ rest).length + 2 ≤ f + 1 at hf
      rw [lenAppend] at hf
      exact Nat.le_trans (Nat.le_add_left _ tl.length) (Nat.le_of_succ_le_succ hf)
    refine ⟨f, hf', ?_⟩
    rw [hchars, hdec]
    change lexCharsAux (f + 1) (hd :: (tl ++ rest)) acc = lexCharsAux f rest (.tCount c :: acc)
    conv => lhs; unfold lexCharsAux
    dsimp only
    rw [h0, ite_false_eq, hsp, ite_false_eq, h35, ite_false_eq, h45, ite_false_eq, h46, ite_false_eq,
        h44, ite_false_eq, h40, ite_false_eq, h41, ite_false_eq, h39, ite_false_eq, h34, ite_false_eq,
        hhdDig, ite_true_eq, h48, ite_false_eq]
    rw [htd]
    dsimp only
    cases rest with
    | nil =>
      rw [hmk]
    | cons x xr =>
      dsimp only
      cases hx46 : (x.toNat == 46) with
      | false =>
        rw [ite_false_eq]
        rw [hmk]
      | true =>
        rw [ite_true_eq]
        have hxEq : x.toNat = 46 := of_decide_eq_true hx46
        have hdot := hrest.2 hxEq
        cases xr with
        | nil =>
          rw [hmk]
        | cons x2 xr2 =>
          dsimp only at hdot ⊢
          rw [hdot, ite_false_eq]
          rw [hmk]

private theorem selfTerm_textLit (s : String) (hnonul : IsValidProseText s) :
    SelfTermChunk (emitTextLit s) [.tText s] := by
  intro fuel rest acc hf
  have hchars : SFT.Host.Text.chars (emitTextLit s) =
      Char.ofNat 34 :: (escapeChars (SFT.Host.Text.chars s) ++ [Char.ofNat 34]) := by
    unfold emitTextLit
    rw [chars_strApp, chars_strApp, chars_ofList_any (escapeChars (SFT.Host.Text.chars s))]
    rfl
  cases fuel with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f =>
    have hf' : rest.length + 1 ≤ f := by
      rw [hchars] at hf
      change ((escapeChars (SFT.Host.Text.chars s) ++ [Char.ofNat 34]) ++ rest).length + 2 ≤ f + 1 at hf
      rw [lenAppend] at hf
      exact Nat.le_trans (Nat.le_add_left _ _) (Nat.le_of_succ_le_succ hf)
    have hlexS : lexStringAux ((escapeChars (SFT.Host.Text.chars s) ++ Char.ofNat 34 :: rest).length + 1)
        (escapeChars (SFT.Host.Text.chars s) ++ Char.ofNat 34 :: rest) [] = .ok (s, rest) := by
      have hlenEq : (escapeChars (SFT.Host.Text.chars s) ++ [Char.ofNat 34] ++ rest).length =
          (escapeChars (SFT.Host.Text.chars s) ++ Char.ofNat 34 :: rest).length := by
        rw [listAppendAssoc]; rfl
      have h1 := lexStringAux_escapeChars (SFT.Host.Text.chars s) rest []
        ((escapeChars (SFT.Host.Text.chars s) ++ Char.ofNat 34 :: rest).length + 1)
        hnonul (by rw [hlenEq]; exact Nat.le_refl _)
      rw [h1]
      change Except.ok (String.ofList (SFT.Host.Text.chars s), rest) = Except.ok (s, rest)
      rw [string_ofList_chars]
    refine ⟨f, hf', ?_⟩
    rw [hchars]
    change lexCharsAux (f + 1) (Char.ofNat 34 :: ((escapeChars (SFT.Host.Text.chars s) ++ [Char.ofNat 34]) ++ rest)) acc = _
    rw [listAppendAssoc]
    change lexCharsAux (f + 1) (Char.ofNat 34 :: (escapeChars (SFT.Host.Text.chars s) ++ Char.ofNat 34 :: rest)) acc =
      lexCharsAux f rest (.tText s :: acc)
    change (match lexStringAux ((escapeChars (SFT.Host.Text.chars s) ++ Char.ofNat 34 :: rest).length + 1)
        (escapeChars (SFT.Host.Text.chars s) ++ Char.ofNat 34 :: rest) [] with
      | Except.error e => Except.error e
      | Except.ok (s, after) => lexCharsAux f after (.tText s :: acc)) = lexCharsAux f rest (.tText s :: acc)
    rw [hlexS]

private theorem lexChunk_app_dot {s toks} (h : LexChunk s toks) :
    DotEndChunk (strApp s ".") (toks ++ [.tDot]) := by
  intro fuel rest acc hf hnd
  rw [chars_strApp, listAppendAssoc] at hf ⊢
  have hsafeDot : SafeAfterTok (SFT.Host.Text.chars "." ++ rest) := safeAfterTok_dot hnd
  obtain ⟨f1, hf1, heq1⟩ := h fuel (SFT.Host.Text.chars "." ++ rest) acc hf hsafeDot
  obtain ⟨f2, hf2, heq2⟩ := selfTerm_dot f1 rest (toks.reverse ++ acc) hf1
  refine ⟨f2, hf2, heq1.trans (heq2.trans ?_)⟩
  rw [reverse_append, listAppendAssoc]

private theorem lexChunk_app_dotNL {s toks} (h : LexChunk s toks) :
    SelfTermChunk (strApp s ".\n") (toks ++ [.tDot]) := by
  have hsafe : StartsSafe ".\n" := fun rest => safeAfterTok_dot (rest := Char.ofNat 10 :: rest) rfl
  exact lexChunk_app_selfTerm h selfTerm_dotNL hsafe

private theorem lexChunk_wrapAtom {s toks} (h : LexChunk s toks) :
    SelfTermChunk (wrapAtom s) ([.tLParen] ++ toks ++ [.tRParen]) := by
  unfold wrapAtom
  have h1 : SelfTermChunk (strApp s ")") (toks ++ [.tRParen]) :=
    lexChunk_app_selfTerm h selfTerm_rparen (fun rest => safeAfterTok_rparen rest)
  have h2 := selfTerm_app_selfTerm selfTerm_lparen h1
  rw [← listAppendAssoc] at h2
  exact h2

/-- Helper for literal keyword+space chunks (verified directly by `rfl` on small constant strings). -/
private theorem selfTerm_word_space (w : String) (hw : IsIdentStr w) {lit : String} (hlit : lit = strApp w " " := by rfl) :
    SelfTermChunk lit [.tWord w] := by
  rw [hlit]
  have h := lexChunk_app_selfTerm (lexChunk_ident hw) selfTerm_space (fun rest => safeAfterTok_space rest)
  rw [listAppendNil] at h
  exact h

private theorem selfTerm_space_word_space (w : String) (hw : IsIdentStr w) {lit : String} (hlit : lit = strApp " " (strApp w " ") := by rfl) :
    SelfTermChunk lit [.tWord w] := by
  rw [hlit]
  exact selfTerm_app_selfTerm selfTerm_space (selfTerm_word_space w hw rfl)

private theorem startsSafe_strApp {a b : String} (ha : StartsSafe a) : StartsSafe (strApp a b) := by
  intro rest
  rw [chars_strApp, listAppendAssoc]
  exact ha _

private theorem startsSafe_of_head_space {s : String}
    (h : match SFT.Host.Text.chars s with | c :: _ => c.toNat = 32 | [] => False) :
    StartsSafe s := by
  intro rest
  cases hcs : SFT.Host.Text.chars s with
  | nil => rw [hcs] at h; exact False.elim h
  | cons c cr =>
    rw [hcs] at h
    have hceq : c = Char.ofNat 32 := char_eq_of_toNat h
    rw [hceq]
    exact safeAfterTok_space _

private theorem startsSafe_space_prefix (s : String) : StartsSafe (strApp " " s) := by
  intro rest
  rw [chars_strApp, listAppendAssoc]
  exact safeAfterTok_space _

private theorem startsSafe_commaSpace : StartsSafe ", " := by
  intro rest
  exact safeAfterTok_comma _

/-! #### Canonical Token Emitters Mirroring `EmitProse` 1-to-1 -/

def emitTypeToks : FType → List Token
  | .tCount => [.tWord "Count"]
  | .tPart => [.tWord "Part"]
  | .tRatio => [.tWord "Ratio"]
  | .tScalar => [.tWord "Scalar"]
  | .tBool => [.tWord "Bool"]
  | .tText => [.tWord "Text"]
  | .tList inner => [.tWord "List", .tWord "of"] ++ emitTypeToks inner
  | .tRecord name => [.tWord name]
  | .tChoice name => [.tWord name]

def emitUnOpToks : UnOp → List Token
  | .uNot => [.tWord "not"]
  | .uFold => [.tWord "fold", .tWord "of"]
  | .uLowerPreimage => [.tWord "lower_preimage", .tWord "of"]
  | .uUpperPreimage => [.tWord "upper_preimage", .tWord "of"]
  | .uMirror => [.tWord "mirror", .tWord "of"]
  | .uIsProper => [.tWord "is_proper", .tWord "of"]
  | .uPartNum => [.tWord "part_num", .tWord "of"]
  | .uPartDen => [.tWord "part_den", .tWord "of"]
  | .uPartToRatio => [.tWord "part_to_ratio", .tWord "of"]
  | .uRatioNum => [.tWord "ratio_num", .tWord "of"]
  | .uRatioDen => [.tWord "ratio_den", .tWord "of"]
  | .uReciprocal => [.tWord "reciprocal", .tWord "of"]
  | .uForward => [.tWord "forward"]
  | .uCounter => [.tWord "counter"]
  | .uNegate => [.tWord "negate", .tWord "of"]
  | .uIsEmptyOne => [.tWord "is_empty_one", .tWord "of"]
  | .uShow => [.tWord "show"]
  | .uTextEmpty => [.tWord "text_empty", .tWord "of"]
  | .uListEmpty => [.tWord "list_empty", .tWord "of"]
  | .uCharFromCode => [.tWord "char_from_code"]
  | .uListHead => [.tWord "list_head", .tWord "of"]
  | .uListTail => [.tWord "list_tail", .tWord "of"]
  | .uListReverse => [.tWord "list_reverse", .tWord "of"]
  | .uTextJoin => [.tWord "text_join", .tWord "of"]

def wrapToks (ts : List Token) : List Token := [.tLParen] ++ ts ++ [.tRParen]

def joinTokLists (sep : List Token) : List (List Token) → List Token
  | [] => []
  | x :: xs =>
    match xs with
    | [] => x
    | _ :: _ => x ++ sep ++ joinTokLists sep xs

mutual
  def emitExprToks : Expr → List Token
    | .eCount c => [.tCount c]
    | .ePart p => [.tWord "part", .tCount ⟨p.numerator, p.positive⟩, .tWord "over", .tCount ⟨p.denominator, denominatorPositive p⟩]
    | .eRatio r => [.tWord "ratio", .tCount ⟨r.numerator, r.positive⟩, .tWord "over", .tCount ⟨r.denominator, Nat.pos_of_ne_zero r.denominatorNonzero⟩]
    | .eEmptyOne => [.tWord "empty_one"]
    | .eBool true => [.tWord "true"]
    | .eBool false => [.tWord "false"]
    | .eText s => [.tText s]
    | .eEmptyList ty => [.tWord "empty", .tWord "list", .tWord "of"] ++ emitTypeToks ty
    | .eVar name => [.tWord name]
    | .eUn op arg => emitUnOpToks op ++ wrapToks (emitExprToks arg)
    | .eBin op l r =>
      match op with
      | .bTake => [.tWord "take"] ++ wrapToks (emitExprToks r) ++ [.tWord "from"] ++ wrapToks (emitExprToks l)
      | .bMakePart => [.tWord "make_part"] ++ wrapToks (emitExprToks l) ++ [.tWord "over"] ++ wrapToks (emitExprToks r)
      | .bMakeRatio => [.tWord "make_ratio"] ++ wrapToks (emitExprToks l) ++ [.tWord "over"] ++ wrapToks (emitExprToks r)
      | .bTextHas => [.tWord "text_has"] ++ wrapToks (emitExprToks l) ++ [.tWord "at"] ++ wrapToks (emitExprToks r)
      | .bCharCode => [.tWord "char_code", .tWord "of"] ++ wrapToks (emitExprToks l) ++ [.tWord "at"] ++ wrapToks (emitExprToks r)
      | .bListHas => [.tWord "list_has"] ++ wrapToks (emitExprToks l) ++ [.tWord "at"] ++ wrapToks (emitExprToks r)
      | .bListGet => [.tWord "item"] ++ wrapToks (emitExprToks r) ++ [.tWord "of"] ++ wrapToks (emitExprToks l)
      | .bListPush => [.tWord "list_push"] ++ wrapToks (emitExprToks l) ++ [.tWord "with"] ++ wrapToks (emitExprToks r)
      | .bListPrepend => [.tWord "list_prepend"] ++ wrapToks (emitExprToks l) ++ [.tWord "with"] ++ wrapToks (emitExprToks r)
      | .bAdd => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "plus"] ++ wrapToks (emitExprToks r))
      | .bSub => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "minus"] ++ wrapToks (emitExprToks r))
      | .bMul => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "times"] ++ wrapToks (emitExprToks r))
      | .bDiv => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "divided_by"] ++ wrapToks (emitExprToks r))
      | .bQuo => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "quotient_by"] ++ wrapToks (emitExprToks r))
      | .bHeldRem => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "held_remainder_by"] ++ wrapToks (emitExprToks r))
      | .bIsMultiple => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "is_multiple_of"] ++ wrapToks (emitExprToks r))
      | .bEq => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "equals"] ++ wrapToks (emitExprToks r))
      | .bNeq => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "differs_from"] ++ wrapToks (emitExprToks r))
      | .bLt => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "is_below"] ++ wrapToks (emitExprToks r))
      | .bGt => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "is_above"] ++ wrapToks (emitExprToks r))
      | .bLe => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "is_at_most"] ++ wrapToks (emitExprToks r))
      | .bGe => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "is_at_least"] ++ wrapToks (emitExprToks r))
      | .bAnd => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "and_also"] ++ wrapToks (emitExprToks r))
      | .bOr => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "or_else"] ++ wrapToks (emitExprToks r))
      | .bJoin => wrapToks (wrapToks (emitExprToks l) ++ [.tWord "joined_with"] ++ wrapToks (emitExprToks r))
    | .eListSet xs pos v =>
      [.tWord "list_set"] ++ wrapToks (emitExprToks xs) ++ [.tWord "at"] ++ wrapToks (emitExprToks pos) ++ [.tWord "to"] ++ wrapToks (emitExprToks v)
    | .eTextSlice txt st ln =>
      [.tWord "text_slice", .tWord "of"] ++ wrapToks (emitExprToks txt) ++ [.tWord "from"] ++ wrapToks (emitExprToks st) ++ [.tWord "for"] ++ wrapToks (emitExprToks ln)
    | .eRecord rname fields =>
      [.tWord "a", .tWord "new", .tWord rname, .tWord "with"] ++ joinTokLists [Token.tComma] (emitRecordFieldsToks fields)
    | .eField target fname =>
      [.tWord "field", .tWord fname, .tWord "of"] ++ wrapToks (emitExprToks target)
    | .eChoice cname vname args =>
      match args with
      | [] => [.tWord "choice", .tWord cname, .tWord vname]
      | _ :: _ => [.tWord "choice", .tWord cname, .tWord vname, .tWord "with"] ++ joinTokLists [Token.tWord "and"] (emitExprArgsToks args)
    | .eCall fname args =>
      match args with
      | [] => [.tWord "call", .tWord fname]
      | _ :: _ => [.tWord "call", .tWord fname, .tWord "with"] ++ joinTokLists [Token.tWord "and"] (emitExprArgsToks args)
    | .eReadLine => [.tWord "read_line"]
    | .eReadSource => [.tWord "read_source"]

  def emitRecordFieldsToks : List (String × Expr) → List (List Token)
    | [] => []
    | (k, e) :: rest => ([.tWord k] ++ wrapToks (emitExprToks e)) :: emitRecordFieldsToks rest

  def emitExprArgsToks : List Expr → List (List Token)
    | [] => []
    | e :: rest => wrapToks (emitExprToks e) :: emitExprArgsToks rest
end

mutual
  def emitStmtToks : Stmt → List Token
    | .sLet v e => [.tWord "Let", .tWord v, .tWord "be"] ++ emitExprToks e ++ [.tDot]
    | .sSet v e => [.tWord "Set", .tWord v, .tWord "to"] ++ emitExprToks e ++ [.tDot]
    | .sSay e => [.tWord "Say"] ++ emitExprToks e ++ [.tDot]
    | .sReturn e => [.tWord "Give", .tWord "back"] ++ emitExprToks e ++ [.tDot]
    | .sIf cond tb eb =>
      let head := [.tWord "If"] ++ emitExprToks cond ++ [.tDot] ++ emitStmtsToks tb
      match eb with
      | [] => head ++ [.tWord "Done", .tDot]
      | _ :: _ => head ++ [.tWord "Otherwise", .tDot] ++ emitStmtsToks eb ++ [.tWord "Done", .tDot]
    | .sWhile cond body =>
      [.tWord "While"] ++ emitExprToks cond ++ [.tDot] ++ emitStmtsToks body ++ [.tWord "Done", .tDot]
    | .sCheck scrut arms =>
      [.tWord "Check"] ++ emitExprToks scrut ++ [.tDot] ++ emitCheckArmsToks arms ++ [.tWord "Done", .tDot]

  def emitStmtsToks : List Stmt → List Token
    | [] => []
    | s :: rest => emitStmtToks s ++ emitStmtsToks rest

  def emitCheckArmsToks : List (String × List String × List Stmt) → List Token
    | [] => []
    | (vn, bs, body) :: rest =>
      let hdr :=
        match bs with
        | [] => [.tWord "When", .tWord vn, .tDot]
        | _ :: _ => [.tWord "When", .tWord vn, .tWord "with"] ++ joinTokLists [Token.tWord "and"] (bs.map fun b => [.tWord b]) ++ [.tDot]
      hdr ++ emitStmtsToks body ++ emitCheckArmsToks rest
end

def emitFieldDeclToks (p : String × FType) : List Token :=
  [.tWord p.1, .tWord "as"] ++ emitTypeToks p.2

def emitRecordDefToks (r : RecordDef) : List Token :=
  [.tWord "A", .tWord r.name, .tWord "has"] ++ joinTokLists [Token.tComma] (r.fields.map emitFieldDeclToks) ++ [.tDot]

def emitVariantDefToks (v : VariantDef) : List Token :=
  match v.payload with
  | [] => [.tWord v.name]
  | _ :: _ => [.tWord v.name, .tWord "with"] ++ joinTokLists [Token.tWord "and"] (v.payload.map emitFieldDeclToks)

def emitChoiceDefToks (c : ChoiceDef) : List Token :=
  [.tWord "A", .tWord c.name, .tWord "can", .tWord "be"] ++ joinTokLists [Token.tComma, Token.tWord "or"] (c.variants.map emitVariantDefToks) ++ [.tDot]

def emitFnDefToks (f : FnDef) : List Token :=
  let hdr :=
    match f.params with
    | [] => [.tWord "To", .tWord f.name, .tWord "returning"] ++ emitTypeToks f.retType ++ [.tDot]
    | _ :: _ =>
      [.tWord "To", .tWord f.name, .tWord "with"] ++
      joinTokLists [Token.tWord "and"] (f.params.map emitFieldDeclToks) ++
      [.tWord "returning"] ++ emitTypeToks f.retType ++ [.tDot]
  hdr ++ emitStmtsToks f.body ++ [.tWord "Done", .tDot]

def emitProgramToks (p : Program) : List Token :=
  joinTokLists [] (p.records.map emitRecordDefToks ++ p.choices.map emitChoiceDefToks ++ p.functions.map emitFnDefToks)

/-! #### Lexer Completeness Proofs for All `EmitProse` Constructs -/


private theorem lexChunk_lit_word (s : String) (hw : IsIdentStr s) : LexChunk s [.tWord s] :=
  lexChunk_ident hw

private theorem selfTerm_two_words_sp (w1 w2 : String) (h1 : IsIdentStr w1) (h2 : IsIdentStr w2) :
    SelfTermChunk (strApp w1 (strApp " " (strApp w2 " "))) [.tWord w1, .tWord w2] := by
  have ha := selfTerm_word_space w1 h1
  have hb := selfTerm_word_space w2 h2
  have hc := selfTerm_app_selfTerm ha hb
  have hstr : strApp (strApp w1 " ") (strApp w2 " ") = strApp w1 (strApp " " (strApp w2 " ")) :=
    strApp_assoc w1 " " (strApp w2 " ")
  rw [hstr] at hc
  exact hc

private theorem selfTerm_comma_or_sp : SelfTermChunk ", or " [Token.tComma, Token.tWord "or"] := by
  have h1 := selfTerm_app_selfTerm selfTerm_commaSpace (selfTerm_word_space "or" (by refine ⟨rfl, rfl, trivial⟩))
  exact h1

private theorem lexChunk_ftype (ty : FType) (h : IsParsedType ty) :
    LexChunk (ftypeToProse ty) (emitTypeToks ty) := by
  induction ty with
  | tCount => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩
  | tPart => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, trivial⟩
  | tRatio => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩
  | tScalar => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩
  | tBool => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, trivial⟩
  | tText => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, trivial⟩
  | tList inner ih =>
    unfold ftypeToProse emitTypeToks
    have hpre : SelfTermChunk "List of " [.tWord "List", .tWord "of"] :=
      selfTerm_two_words_sp "List" "of" ⟨rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
    exact selfTerm_app_lexChunk hpre (ih h)
  | tRecord name => exact lexChunk_ident h.1
  | tChoice _ => exact False.elim h

private theorem selfTerm_emitUnOp (op : UnOp) : SelfTermChunk (emitUnOp op) (emitUnOpToks op) := by
  cases op with
  | uNot => exact selfTerm_word_space "not" ⟨rfl, rfl, rfl, trivial⟩
  | uFold => exact selfTerm_two_words_sp "fold" "of" ⟨rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uLowerPreimage => exact selfTerm_two_words_sp "lower_preimage" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uUpperPreimage => exact selfTerm_two_words_sp "upper_preimage" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uMirror => exact selfTerm_two_words_sp "mirror" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uIsProper => exact selfTerm_two_words_sp "is_proper" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uPartNum => exact selfTerm_two_words_sp "part_num" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uPartDen => exact selfTerm_two_words_sp "part_den" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uPartToRatio => exact selfTerm_two_words_sp "part_to_ratio" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uRatioNum => exact selfTerm_two_words_sp "ratio_num" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uRatioDen => exact selfTerm_two_words_sp "ratio_den" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uReciprocal => exact selfTerm_two_words_sp "reciprocal" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uForward => exact selfTerm_word_space "forward" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩
  | uCounter => exact selfTerm_word_space "counter" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩
  | uNegate => exact selfTerm_two_words_sp "negate" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uIsEmptyOne => exact selfTerm_two_words_sp "is_empty_one" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uShow => exact selfTerm_word_space "show" ⟨rfl, rfl, rfl, rfl, trivial⟩
  | uTextEmpty => exact selfTerm_two_words_sp "text_empty" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uListEmpty => exact selfTerm_two_words_sp "list_empty" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uCharFromCode => exact selfTerm_word_space "char_from_code" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩
  | uListHead => exact selfTerm_two_words_sp "list_head" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uListTail => exact selfTerm_two_words_sp "list_tail" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uListReverse => exact selfTerm_two_words_sp "list_reverse" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩
  | uTextJoin => exact selfTerm_two_words_sp "text_join" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩


/-- Compositional lexing of `joinTexts sep ss` when each element is a `LexChunk`
    and `sep` is both `SelfTermChunk` and `StartsSafe`. -/
private theorem lexChunk_joinTexts (sep : String) (sepToks : List Token)
    (hsep : SelfTermChunk sep sepToks) (hsafeSep : StartsSafe sep) :
    ∀ (pairs : List (String × List Token)),
      (∀ p, p ∈ pairs → LexChunk p.1 p.2) →
      LexChunk (joinTexts sep (pairs.map Prod.fst)) (joinTokLists sepToks (pairs.map Prod.snd)) := by
  intro pairs hpairs
  induction pairs with
  | nil => exact selfTerm_to_lexChunk selfTerm_empty
  | cons p rest ih =>
    have hp := hpairs p (List.Mem.head rest)
    have hrest := ih (fun q hq => hpairs q (List.Mem.tail p hq))
    cases rest with
    | nil => exact hp
    | cons p2 r2 =>
      change LexChunk (strApp p.1 (strApp sep (joinTexts sep ((p2 :: r2).map Prod.fst))))
        (p.2 ++ sepToks ++ joinTokLists sepToks ((p2 :: r2).map Prod.snd))
      have hmid : LexChunk (strApp sep (joinTexts sep ((p2 :: r2).map Prod.fst)))
          (sepToks ++ joinTokLists sepToks ((p2 :: r2).map Prod.snd)) :=
        selfTerm_app_lexChunk hsep hrest
      have hsafeMid : StartsSafe (strApp sep (joinTexts sep ((p2 :: r2).map Prod.fst))) := by
        intro r
        rw [chars_strApp, listAppendAssoc]
        exact hsafeSep _
      have hres := lexChunk_app_lexChunk hp hmid hsafeMid
      rw [listAppendAssoc]
      exact hres

private theorem dotEnd_joinTexts_nlnl :
    ∀ (pairs : List (String × List Token)),
      (∀ p, p ∈ pairs → DotEndChunk p.1 p.2) →
      DotEndChunk (joinTexts "\n\n" (pairs.map Prod.fst)) (joinTokLists [] (pairs.map Prod.snd)) := by
  intro pairs hpairs
  induction pairs with
  | nil => exact selfTerm_to_dotEnd selfTerm_empty
  | cons p rest ih =>
    have hp := hpairs p (List.Mem.head rest)
    have hrest := ih (fun q hq => hpairs q (List.Mem.tail p hq))
    cases rest with
    | nil => exact hp
    | cons p2 r2 =>
      change DotEndChunk (strApp p.1 (strApp "\n\n" (joinTexts "\n\n" ((p2 :: r2).map Prod.fst))))
        (p.2 ++ [] ++ joinTokLists [] ((p2 :: r2).map Prod.snd))
      have hmid : DotEndChunk (strApp "\n\n" (joinTexts "\n\n" ((p2 :: r2).map Prod.fst)))
          ([] ++ joinTokLists [] ((p2 :: r2).map Prod.snd)) :=
        selfTerm_app_dotEnd selfTerm_nlnl hrest
      have hndMid : ∀ r, NoDigitHead (SFT.Host.Text.chars (strApp "\n\n" (joinTexts "\n\n" ((p2 :: r2).map Prod.fst))) ++ r) := by
        intro r
        rw [chars_strApp, listAppendAssoc]
        rfl
      have hres := dotEnd_app_dotEnd_nl hp hmid hndMid
      rw [listAppendNil]
      exact hres

private theorem lexChunk_infix_bin (opStr opWord : String) (hop : SelfTermChunk opStr [.tWord opWord])
    {sl sr : String} {tl tr : List Token}
    (hl : LexChunk sl tl) (hr : LexChunk sr tr) :
    LexChunk (wrapAtom (strApp (wrapAtom sl) (strApp opStr (wrapAtom sr))))
      (wrapToks (wrapToks tl ++ [.tWord opWord] ++ wrapToks tr)) := by
  have h1 := selfTerm_app_selfTerm hop (lexChunk_wrapAtom hr)
  have h2 := selfTerm_app_selfTerm (lexChunk_wrapAtom hl) h1
  have h3 := lexChunk_wrapAtom (selfTerm_to_lexChunk h2)
  rw [listAppendAssoc]
  exact selfTerm_to_lexChunk h3

private theorem lexChunk_prefix2_bin (preStr : String) (preToks : List Token)
    (midStr midWord : String)
    (hpre : SelfTermChunk preStr preToks)
    (hmid : SelfTermChunk midStr [.tWord midWord])
    {s1 s2 : String} {t1 t2 : List Token}
    (h1 : LexChunk s1 t1) (h2 : LexChunk s2 t2) :
    LexChunk (strApp preStr (strApp (wrapAtom s1) (strApp midStr (wrapAtom s2))))
      (preToks ++ wrapToks t1 ++ [.tWord midWord] ++ wrapToks t2) := by
  have ha := selfTerm_app_selfTerm hmid (lexChunk_wrapAtom h2)
  have hb := selfTerm_app_selfTerm (lexChunk_wrapAtom h1) ha
  have hc := selfTerm_app_selfTerm hpre hb
  rw [listAppendAssoc, listAppendAssoc]
  exact selfTerm_to_lexChunk hc

mutual
  private theorem lexChunk_emitExpr (e : Expr) (hwf : WellFormedExpr e) :
      LexChunk (emitExpr e) (emitExprToks e) := by
    match e with
    | .eCount c => exact lexChunk_count c
    | .ePart p =>
      unfold emitExpr emitExprToks
      have hpre : SelfTermChunk "part " [.tWord "part"] := selfTerm_word_space "part" ⟨rfl, rfl, rfl, rfl, trivial⟩
      have hmid : SelfTermChunk " over " [.tWord "over"] := selfTerm_space_word_space "over" ⟨rfl, rfl, rfl, rfl, trivial⟩
      have h1 := selfTerm_app_lexChunk hmid (lexChunk_count ⟨p.denominator, denominatorPositive p⟩)
      have h2 := lexChunk_app_lexChunk (lexChunk_count ⟨p.numerator, p.positive⟩) h1 (startsSafe_strApp (startsSafe_of_head_space rfl))
      exact selfTerm_app_lexChunk hpre h2
    | .eRatio r =>
      unfold emitExpr emitExprToks
      have hpre : SelfTermChunk "ratio " [.tWord "ratio"] := selfTerm_word_space "ratio" ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩
      have hmid : SelfTermChunk " over " [.tWord "over"] := selfTerm_space_word_space "over" ⟨rfl, rfl, rfl, rfl, trivial⟩
      have h1 := selfTerm_app_lexChunk hmid (lexChunk_count ⟨r.denominator, Nat.pos_of_ne_zero r.denominatorNonzero⟩)
      have h2 := lexChunk_app_lexChunk (lexChunk_count ⟨r.numerator, r.positive⟩) h1 (startsSafe_strApp (startsSafe_of_head_space rfl))
      exact selfTerm_app_lexChunk hpre h2
    | .eEmptyOne => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩
    | .eBool true => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, trivial⟩
    | .eBool false => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩
    | .eText s => exact selfTerm_to_lexChunk (selfTerm_textLit s hwf)
    | .eEmptyList ty =>
      unfold emitExpr emitExprToks
      have h1 := selfTerm_app_selfTerm (selfTerm_word_space "empty" ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩)
        (selfTerm_two_words_sp "list" "of" ⟨rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩)
      have hpre : SelfTermChunk "empty list of " [.tWord "empty", .tWord "list", .tWord "of"] := h1
      exact selfTerm_app_lexChunk hpre (lexChunk_ftype ty hwf)
    | .eVar name => exact lexChunk_ident hwf.1
    | .eUn op arg =>
      unfold emitExpr emitExprToks
      exact selfTerm_to_lexChunk (selfTerm_app_selfTerm (selfTerm_emitUnOp op) (lexChunk_wrapAtom (lexChunk_emitExpr arg hwf)))
    | .eBin op l r =>
      have hl := lexChunk_emitExpr l hwf.1
      have hr := lexChunk_emitExpr r hwf.2
      match op with
      | .bTake =>
        exact lexChunk_prefix2_bin "take " [.tWord "take"] " from " "from"
          (selfTerm_word_space "take" ⟨rfl, rfl, rfl, rfl, trivial⟩)
          (selfTerm_space_word_space "from" ⟨rfl, rfl, rfl, rfl, trivial⟩) hr hl
      | .bMakePart =>
        exact lexChunk_prefix2_bin "make_part " [.tWord "make_part"] " over " "over"
          (selfTerm_word_space "make_part" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩)
          (selfTerm_space_word_space "over" ⟨rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bMakeRatio =>
        exact lexChunk_prefix2_bin "make_ratio " [.tWord "make_ratio"] " over " "over"
          (selfTerm_word_space "make_ratio" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩)
          (selfTerm_space_word_space "over" ⟨rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bTextHas =>
        exact lexChunk_prefix2_bin "text_has " [.tWord "text_has"] " at " "at"
          (selfTerm_word_space "text_has" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩)
          (selfTerm_space_word_space "at" ⟨rfl, rfl, trivial⟩) hl hr
      | .bCharCode =>
        exact lexChunk_prefix2_bin "char_code of " [.tWord "char_code", .tWord "of"] " at " "at"
          (selfTerm_two_words_sp "char_code" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩)
          (selfTerm_space_word_space "at" ⟨rfl, rfl, trivial⟩) hl hr
      | .bListHas =>
        exact lexChunk_prefix2_bin "list_has " [.tWord "list_has"] " at " "at"
          (selfTerm_word_space "list_has" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩)
          (selfTerm_space_word_space "at" ⟨rfl, rfl, trivial⟩) hl hr
      | .bListGet =>
        exact lexChunk_prefix2_bin "item " [.tWord "item"] " of " "of"
          (selfTerm_word_space "item" ⟨rfl, rfl, rfl, rfl, trivial⟩)
          (selfTerm_space_word_space "of" ⟨rfl, rfl, trivial⟩) hr hl
      | .bListPush =>
        exact lexChunk_prefix2_bin "list_push " [.tWord "list_push"] " with " "with"
          (selfTerm_word_space "list_push" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩)
          (selfTerm_space_word_space "with" ⟨rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bListPrepend =>
        exact lexChunk_prefix2_bin "list_prepend " [.tWord "list_prepend"] " with " "with"
          (selfTerm_word_space "list_prepend" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩)
          (selfTerm_space_word_space "with" ⟨rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bAdd => exact lexChunk_infix_bin " plus " "plus" (selfTerm_space_word_space "plus" ⟨rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bSub => exact lexChunk_infix_bin " minus " "minus" (selfTerm_space_word_space "minus" ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bMul => exact lexChunk_infix_bin " times " "times" (selfTerm_space_word_space "times" ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bDiv => exact lexChunk_infix_bin " divided_by " "divided_by" (selfTerm_space_word_space "divided_by" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bQuo => exact lexChunk_infix_bin " quotient_by " "quotient_by" (selfTerm_space_word_space "quotient_by" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bHeldRem => exact lexChunk_infix_bin " held_remainder_by " "held_remainder_by" (selfTerm_space_word_space "held_remainder_by" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bIsMultiple => exact lexChunk_infix_bin " is_multiple_of " "is_multiple_of" (selfTerm_space_word_space "is_multiple_of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bEq => exact lexChunk_infix_bin " equals " "equals" (selfTerm_space_word_space "equals" ⟨rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bNeq => exact lexChunk_infix_bin " differs_from " "differs_from" (selfTerm_space_word_space "differs_from" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bLt => exact lexChunk_infix_bin " is_below " "is_below" (selfTerm_space_word_space "is_below" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bGt => exact lexChunk_infix_bin " is_above " "is_above" (selfTerm_space_word_space "is_above" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bLe => exact lexChunk_infix_bin " is_at_most " "is_at_most" (selfTerm_space_word_space "is_at_most" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bGe => exact lexChunk_infix_bin " is_at_least " "is_at_least" (selfTerm_space_word_space "is_at_least" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bAnd => exact lexChunk_infix_bin " and_also " "and_also" (selfTerm_space_word_space "and_also" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bOr => exact lexChunk_infix_bin " or_else " "or_else" (selfTerm_space_word_space "or_else" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
      | .bJoin => exact lexChunk_infix_bin " joined_with " "joined_with" (selfTerm_space_word_space "joined_with" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) hl hr
    | .eListSet xs pos v =>
      unfold emitExpr emitExprToks
      have h1 := selfTerm_app_selfTerm (selfTerm_space_word_space "to" ⟨rfl, rfl, trivial⟩) (lexChunk_wrapAtom (lexChunk_emitExpr v hwf.2.2))
      have h2 := selfTerm_app_selfTerm (lexChunk_wrapAtom (lexChunk_emitExpr pos hwf.2.1)) h1
      have h3 := selfTerm_app_selfTerm (selfTerm_space_word_space "at" ⟨rfl, rfl, trivial⟩) h2
      have h4 := selfTerm_app_selfTerm (lexChunk_wrapAtom (lexChunk_emitExpr xs hwf.1)) h3
      have h5 := selfTerm_app_selfTerm (selfTerm_word_space "list_set" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) h4
      rw [listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc]
      exact selfTerm_to_lexChunk h5
    | .eTextSlice txt st ln =>
      unfold emitExpr emitExprToks
      have h1 := selfTerm_app_selfTerm (selfTerm_space_word_space "for" ⟨rfl, rfl, rfl, trivial⟩) (lexChunk_wrapAtom (lexChunk_emitExpr ln hwf.2.2))
      have h2 := selfTerm_app_selfTerm (lexChunk_wrapAtom (lexChunk_emitExpr st hwf.2.1)) h1
      have h3 := selfTerm_app_selfTerm (selfTerm_space_word_space "from" ⟨rfl, rfl, rfl, rfl, trivial⟩) h2
      have h4 := selfTerm_app_selfTerm (lexChunk_wrapAtom (lexChunk_emitExpr txt hwf.1)) h3
      have h5 := selfTerm_app_selfTerm (selfTerm_two_words_sp "text_slice" "of" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩) h4
      rw [listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc]
      exact selfTerm_to_lexChunk h5
    | .eRecord rname fields =>
      unfold emitExpr emitExprToks
      have hpre1 : SelfTermChunk "a new " [.tWord "a", .tWord "new"] :=
        selfTerm_two_words_sp "a" "new" ⟨rfl, trivial⟩ ⟨rfl, rfl, rfl, trivial⟩
      have hpre2 : SelfTermChunk " with " [.tWord "with"] :=
        selfTerm_space_word_space "with" ⟨rfl, rfl, rfl, rfl, trivial⟩
      have hfields := lexChunk_emitRecordFields fields hwf.2.2
      have h3 := selfTerm_app_lexChunk hpre2 hfields
      have h4 := lexChunk_app_lexChunk (lexChunk_ident hwf.1.1) h3 (startsSafe_strApp (startsSafe_of_head_space rfl))
      have h5 := selfTerm_app_lexChunk hpre1 h4
      exact h5
    | .eField target fname =>
      unfold emitExpr emitExprToks
      have hpre : SelfTermChunk "field " [.tWord "field"] := selfTerm_word_space "field" ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩
      have hmid : SelfTermChunk " of " [.tWord "of"] := selfTerm_space_word_space "of" ⟨rfl, rfl, trivial⟩
      have h1 := selfTerm_app_selfTerm hmid (lexChunk_wrapAtom (lexChunk_emitExpr target hwf.2))
      have h2 := lexChunk_app_selfTerm (lexChunk_ident hwf.1.1) h1 (startsSafe_strApp (startsSafe_of_head_space rfl))
      have h3 := selfTerm_to_lexChunk (selfTerm_app_selfTerm hpre h2)
      exact h3
    | .eChoice cname vname args =>
      unfold emitExpr emitExprToks
      have hpre : SelfTermChunk "choice " [.tWord "choice"] := selfTerm_word_space "choice" ⟨rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩
      match args with
      | [] =>
        have h1 := selfTerm_app_lexChunk selfTerm_space (lexChunk_ident hwf.2.1.1)
        have h2 := lexChunk_app_lexChunk (lexChunk_ident hwf.1.1) h1 (startsSafe_strApp (startsSafe_of_head_space rfl))
        have h3 := selfTerm_app_lexChunk hpre h2
        exact h3
      | a :: arest =>
        have hwith : SelfTermChunk " with " [.tWord "with"] := selfTerm_space_word_space "with" ⟨rfl, rfl, rfl, rfl, trivial⟩
        have hargs := lexChunk_emitExprArgs (a :: arest) hwf.2.2
        have h1 := selfTerm_app_lexChunk hwith hargs
        have h2 := lexChunk_app_lexChunk (lexChunk_ident hwf.2.1.1) h1 (startsSafe_strApp (startsSafe_of_head_space rfl))
        have h3 := selfTerm_app_lexChunk selfTerm_space h2
        have h4 := lexChunk_app_lexChunk (lexChunk_ident hwf.1.1) h3 (startsSafe_strApp (startsSafe_of_head_space rfl))
        have h5 := selfTerm_app_lexChunk hpre h4
        exact h5
    | .eCall fname args =>
      unfold emitExpr emitExprToks
      have hpre : SelfTermChunk "call " [.tWord "call"] := selfTerm_word_space "call" ⟨rfl, rfl, rfl, rfl, trivial⟩
      match args with
      | [] => exact selfTerm_app_lexChunk hpre (lexChunk_ident hwf.1.1)
      | a :: arest =>
        have hwith : SelfTermChunk " with " [.tWord "with"] := selfTerm_space_word_space "with" ⟨rfl, rfl, rfl, rfl, trivial⟩
        have hargs := lexChunk_emitExprArgs (a :: arest) hwf.2
        have h1 := selfTerm_app_lexChunk hwith hargs
        have h2 := lexChunk_app_lexChunk (lexChunk_ident hwf.1.1) h1 (startsSafe_strApp (startsSafe_of_head_space rfl))
        have h3 := selfTerm_app_lexChunk hpre h2
        exact h3
    | .eReadLine => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩
    | .eReadSource => exact lexChunk_ident ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩

  private theorem lexChunk_emitRecordFields (fs : List (String × Expr)) (hwf : WellFormedRecordFields fs) :
      LexChunk (joinTexts ", " (emitRecordFields fs)) (joinTokLists [Token.tComma] (emitRecordFieldsToks fs)) := by
    match fs with
    | [] => exact selfTerm_to_lexChunk selfTerm_empty
    | (k, e) :: rest =>
      have hk : LexChunk (strApp k (strApp " " (wrapAtom (emitExpr e)))) ([.tWord k] ++ wrapToks (emitExprToks e)) := by
        have h1 := selfTerm_app_selfTerm selfTerm_space (lexChunk_wrapAtom (lexChunk_emitExpr e hwf.2.1))
        exact selfTerm_to_lexChunk (lexChunk_app_selfTerm (lexChunk_ident hwf.1.1) h1 (startsSafe_strApp (startsSafe_of_head_space rfl)))
      match rest with
      | [] => exact hk
      | p2 :: r2 =>
        have htail := lexChunk_emitRecordFields (p2 :: r2) hwf.2.2
        change LexChunk (strApp (strApp k (strApp " " (wrapAtom (emitExpr e)))) (strApp ", " (joinTexts ", " (emitRecordFields (p2 :: r2)))))
          (([.tWord k] ++ wrapToks (emitExprToks e)) ++ [Token.tComma] ++ joinTokLists [Token.tComma] (emitRecordFieldsToks (p2 :: r2)))
        have hmid := selfTerm_app_lexChunk selfTerm_commaSpace htail
        have hsafeMid : StartsSafe (strApp ", " (joinTexts ", " (emitRecordFields (p2 :: r2)))) := by
          intro r; rw [chars_strApp, listAppendAssoc]; exact safeAfterTok_comma _
        have hres := lexChunk_app_lexChunk hk hmid hsafeMid
        rw [listAppendAssoc]
        exact hres

  private theorem lexChunk_emitExprArgs (es : List Expr) (hwf : WellFormedExprList es) :
      LexChunk (joinTexts " and " (emitExprArgs es)) (joinTokLists [Token.tWord "and"] (emitExprArgsToks es)) := by
    match es with
    | [] => exact selfTerm_to_lexChunk selfTerm_empty
    | e :: rest =>
      have he : LexChunk (wrapAtom (emitExpr e)) (wrapToks (emitExprToks e)) :=
        selfTerm_to_lexChunk (lexChunk_wrapAtom (lexChunk_emitExpr e hwf.1))
      match rest with
      | [] => exact he
      | e2 :: r2 =>
        have htail := lexChunk_emitExprArgs (e2 :: r2) hwf.2
        have hand : SelfTermChunk " and " [.tWord "and"] := selfTerm_space_word_space "and" ⟨rfl, rfl, rfl, trivial⟩
        change LexChunk (strApp (wrapAtom (emitExpr e)) (strApp " and " (joinTexts " and " (emitExprArgs (e2 :: r2)))))
          (wrapToks (emitExprToks e) ++ [Token.tWord "and"] ++ joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: r2)))
        have hmid := selfTerm_app_lexChunk hand htail
        have hres := lexChunk_app_lexChunk he hmid (startsSafe_strApp (startsSafe_of_head_space rfl))
        rw [listAppendAssoc]
        exact hres
end

private theorem lexChunk_binders (bs : List String) (hwf : AllBindersWF bs) :
    LexChunk (joinTexts " and " bs) (joinTokLists [Token.tWord "and"] (bs.map fun b => [.tWord b])) := by
  induction bs with
  | nil => exact selfTerm_to_lexChunk selfTerm_empty
  | cons b rest ih =>
    have hb := lexChunk_ident hwf.1.1
    cases rest with
    | nil => exact hb
    | cons b2 r2 =>
      have htail := ih hwf.2
      have hand : SelfTermChunk " and " [.tWord "and"] := selfTerm_space_word_space "and" ⟨rfl, rfl, rfl, trivial⟩
      change LexChunk (strApp b (strApp " and " (joinTexts " and " (b2 :: r2))))
        ([.tWord b] ++ [Token.tWord "and"] ++ joinTokLists [Token.tWord "and"] ((b2 :: r2).map fun x => [.tWord x]))
      have hmid := selfTerm_app_lexChunk hand htail
      have hres := lexChunk_app_lexChunk hb hmid (startsSafe_strApp (startsSafe_of_head_space rfl))
      rw [listAppendAssoc]
      exact hres

private theorem dotEnd_done : DotEndChunk "Done." [.tWord "Done", .tDot] := by
  have h : DotEndChunk (strApp "Done" ".") ([.tWord "Done"] ++ [.tDot]) :=
    lexChunk_app_dot (lexChunk_ident (s := "Done") ⟨rfl, rfl, rfl, rfl, trivial⟩)
  exact h

private theorem selfTerm_otherwiseDotNL : SelfTermChunk "Otherwise.\n" [.tWord "Otherwise", .tDot] := by
  have h : SelfTermChunk (strApp "Otherwise" ".\n") ([.tWord "Otherwise"] ++ [.tDot]) :=
    lexChunk_app_dotNL (lexChunk_ident (s := "Otherwise") ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩)
  exact h

mutual
  private theorem dotEnd_emitStmt (s : Stmt) (hwf : WellFormedStmt s) :
      DotEndChunk (emitStmt s) (emitStmtToks s) := by
    match s with
    | .sLet v e =>
      unfold emitStmt emitStmtToks
      have h1 := lexChunk_app_dot (lexChunk_emitExpr e hwf.2)
      have h2 := selfTerm_app_dotEnd (selfTerm_space_word_space "be" ⟨rfl, rfl, trivial⟩) h1
      have h3 := lexChunk_app_dotEnd (lexChunk_ident hwf.1.1) h2 (startsSafe_strApp (startsSafe_of_head_space rfl))
      have h4 := selfTerm_app_dotEnd (selfTerm_word_space "Let" ⟨rfl, rfl, rfl, trivial⟩) h3
      exact h4
    | .sSet v e =>
      unfold emitStmt emitStmtToks
      have h1 := lexChunk_app_dot (lexChunk_emitExpr e hwf.2)
      have h2 := selfTerm_app_dotEnd (selfTerm_space_word_space "to" ⟨rfl, rfl, trivial⟩) h1
      have h3 := lexChunk_app_dotEnd (lexChunk_ident hwf.1.1) h2 (startsSafe_strApp (startsSafe_of_head_space rfl))
      have h4 := selfTerm_app_dotEnd (selfTerm_word_space "Set" ⟨rfl, rfl, rfl, trivial⟩) h3
      exact h4
    | .sSay e =>
      unfold emitStmt emitStmtToks
      have h1 := lexChunk_app_dot (lexChunk_emitExpr e hwf)
      have h2 := selfTerm_app_dotEnd (selfTerm_word_space "Say" ⟨rfl, rfl, rfl, trivial⟩) h1
      rw [listAppendAssoc]
      exact h2
    | .sReturn e =>
      unfold emitStmt emitStmtToks
      have h1 := lexChunk_app_dot (lexChunk_emitExpr e hwf)
      have hpre : SelfTermChunk "Give back " [.tWord "Give", .tWord "back"] :=
        selfTerm_two_words_sp "Give" "back" ⟨rfl, rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, rfl, rfl, trivial⟩
      have h2 := selfTerm_app_dotEnd hpre h1
      rw [listAppendAssoc]
      exact h2
    | .sIf cond tb eb =>
      unfold emitStmt emitStmtToks
      dsimp only
      have hcond : SelfTermChunk (strApp "If " (strApp (emitExpr cond) (strApp ".\n" (emitStmts tb))))
          ([.tWord "If"] ++ emitExprToks cond ++ [.tDot] ++ emitStmtsToks tb) := by
        have h1 := selfTerm_app_selfTerm selfTerm_dotNL (selfTerm_emitStmts tb hwf.2.1)
        have hsafe1 : StartsSafe (strApp ".\n" (emitStmts tb)) := by
          intro r; rw [chars_strApp, listAppendAssoc]; exact safeAfterTok_dot (rest := Char.ofNat 10 :: _) rfl
        have h2 := lexChunk_app_selfTerm (lexChunk_emitExpr cond hwf.1) h1 hsafe1
        have h3 := selfTerm_app_selfTerm (selfTerm_word_space "If" ⟨rfl, rfl, trivial⟩) h2
        rw [listAppendAssoc, listAppendAssoc]
        exact h3
      match eb with
      | [] =>
        exact selfTerm_app_dotEnd hcond dotEnd_done
      | e1 :: er =>
        have heb := selfTerm_app_dotEnd (selfTerm_emitStmts (e1 :: er) hwf.2.2) dotEnd_done
        have hoth := selfTerm_app_dotEnd selfTerm_otherwiseDotNL heb
        have hres := selfTerm_app_dotEnd hcond hoth
        rw [← listAppendAssoc, ← listAppendAssoc] at hres
        exact hres
    | .sWhile cond body =>
      unfold emitStmt emitStmtToks
      have h1 := selfTerm_app_dotEnd (selfTerm_emitStmts body hwf.2) dotEnd_done
      have h2 := selfTerm_app_dotEnd selfTerm_dotNL h1
      have hsafe2 : StartsSafe (strApp ".\n" (strApp (emitStmts body) "Done.")) := by
        intro r; rw [chars_strApp, listAppendAssoc]; exact safeAfterTok_dot (rest := Char.ofNat 10 :: _) rfl
      have h3 := lexChunk_app_dotEnd (lexChunk_emitExpr cond hwf.1) h2 hsafe2
      have h4 := selfTerm_app_dotEnd (selfTerm_word_space "While" ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩) h3
      rw [listAppendAssoc, listAppendAssoc, listAppendAssoc]
      exact h4
    | .sCheck scrut arms =>
      unfold emitStmt emitStmtToks
      have h1 := selfTerm_app_dotEnd (selfTerm_emitCheckArms arms hwf.2) dotEnd_done
      have h2 := selfTerm_app_dotEnd selfTerm_dotNL h1
      have hsafe2 : StartsSafe (strApp ".\n" (strApp (emitCheckArms arms) "Done.")) := by
        intro r; rw [chars_strApp, listAppendAssoc]; exact safeAfterTok_dot (rest := Char.ofNat 10 :: _) rfl
      have h3 := lexChunk_app_dotEnd (lexChunk_emitExpr scrut hwf.1) h2 hsafe2
      have h4 := selfTerm_app_dotEnd (selfTerm_word_space "Check" ⟨rfl, rfl, rfl, rfl, rfl, trivial⟩) h3
      rw [listAppendAssoc, listAppendAssoc, listAppendAssoc]
      exact h4

  private theorem selfTerm_emitStmts (ss : List Stmt) (hwf : WellFormedStmts ss) :
      SelfTermChunk (emitStmts ss) (emitStmtsToks ss) := by
    match ss with
    | [] => exact selfTerm_empty
    | s :: rest =>
      unfold emitStmts emitStmtsToks
      have h1 := selfTerm_app_selfTerm selfTerm_nl (selfTerm_emitStmts rest hwf.2)
      have hnd1 : ∀ r, NoDigitHead (SFT.Host.Text.chars (strApp "\n" (emitStmts rest)) ++ r) := by
        intro r; rw [chars_strApp, listAppendAssoc]; rfl
      exact dotEnd_app_selfTerm_nl (dotEnd_emitStmt s hwf.1) h1 hnd1

  private theorem selfTerm_emitCheckArms (arms : List (String × List String × List Stmt)) (hwf : WellFormedCheckArms arms) :
      SelfTermChunk (emitCheckArms arms) (emitCheckArmsToks arms) := by
    match arms with
    | [] => exact selfTerm_empty
    | (vn, bs, body) :: rest =>
      have hbody := selfTerm_emitStmts body hwf.2.2.1
      have hrest := selfTerm_emitCheckArms rest hwf.2.2.2
      have htail := selfTerm_app_selfTerm hbody hrest
      match bs with
      | [] =>
        unfold emitCheckArms emitCheckArmsToks; dsimp only
        have hhdr := selfTerm_app_selfTerm (selfTerm_word_space "When" ⟨rfl, rfl, rfl, rfl, trivial⟩)
          (lexChunk_app_dotNL (lexChunk_ident hwf.1.1))
        have hres := selfTerm_app_selfTerm hhdr htail
        rw [listAppendAssoc]
        exact hres
      | b1 :: br =>
        unfold emitCheckArms emitCheckArmsToks; dsimp only
        have h1 := lexChunk_app_dotNL (lexChunk_binders (b1 :: br) hwf.2.1)
        have hwith : SelfTermChunk " with " [.tWord "with"] := selfTerm_space_word_space "with" ⟨rfl, rfl, rfl, rfl, trivial⟩
        have hwhen : SelfTermChunk "When " [.tWord "When"] := selfTerm_word_space "When" ⟨rfl, rfl, rfl, rfl, trivial⟩
        have h2 := selfTerm_app_selfTerm hwith h1
        have h3 := lexChunk_app_selfTerm (lexChunk_ident hwf.1.1) h2 (startsSafe_strApp (startsSafe_of_head_space rfl))
        have hhdr := selfTerm_app_selfTerm hwhen h3
        have hres := selfTerm_app_selfTerm hhdr htail
        rw [listAppendAssoc, listAppendAssoc] at hres ⊢
        dsimp only [List.cons_append, List.nil_append] at hres ⊢
        rw [listAppendAssoc] at hres
        exact hres
end

private theorem lexChunk_emitFieldDecl (p : String × FType) (hwf : IsUserIdent p.1 ∧ IsParsedType p.2) :
    LexChunk (emitFieldDecl p) (emitFieldDeclToks p) := by
  unfold emitFieldDecl emitFieldDeclToks
  have hasSp : SelfTermChunk " as " [.tWord "as"] := selfTerm_space_word_space "as" ⟨rfl, rfl, trivial⟩
  have h1 := selfTerm_app_lexChunk hasSp (lexChunk_ftype p.2 hwf.2)
  have h2 := lexChunk_app_lexChunk (lexChunk_ident hwf.1.1) h1 (startsSafe_strApp (startsSafe_of_head_space rfl))
  exact h2

private theorem lexChunk_joinFieldDecls (sep : String) (sepToks : List Token)
    (hsep : SelfTermChunk sep sepToks) (hsafeSep : StartsSafe sep)
    (fs : List (String × FType)) (hwf : AllFieldDeclsWF fs) :
    LexChunk (joinTexts sep (fs.map emitFieldDecl)) (joinTokLists sepToks (fs.map emitFieldDeclToks)) := by
  induction fs with
  | nil => exact selfTerm_to_lexChunk selfTerm_empty
  | cons p rest ih =>
    have hp := lexChunk_emitFieldDecl p ⟨hwf.1, hwf.2.1⟩
    cases rest with
    | nil => exact hp
    | cons p2 r2 =>
      have htail := ih hwf.2.2
      change LexChunk (strApp (emitFieldDecl p) (strApp sep (joinTexts sep ((p2 :: r2).map emitFieldDecl))))
        (emitFieldDeclToks p ++ sepToks ++ joinTokLists sepToks ((p2 :: r2).map emitFieldDeclToks))
      have hmid := selfTerm_app_lexChunk hsep htail
      have hsafeMid : StartsSafe (strApp sep (joinTexts sep ((p2 :: r2).map emitFieldDecl))) := by
        intro r; rw [chars_strApp, listAppendAssoc]; exact hsafeSep _
      have hres := lexChunk_app_lexChunk hp hmid hsafeMid
      rw [listAppendAssoc]
      exact hres

private theorem dotEnd_emitRecordDef (r : RecordDef) (hwf : WellFormedRecordDef r) :
    DotEndChunk (emitRecordDef r) (emitRecordDefToks r) := by
  unfold emitRecordDef emitRecordDefToks
  have hfs := lexChunk_joinFieldDecls ", " [.tComma] selfTerm_commaSpace startsSafe_commaSpace r.fields hwf.2.2
  have h1 := lexChunk_app_dot hfs
  have h2 := selfTerm_app_dotEnd (selfTerm_space_word_space "has" ⟨rfl, rfl, rfl, trivial⟩) h1
  have h3 := lexChunk_app_dotEnd (lexChunk_ident hwf.1.1) h2 (startsSafe_strApp (startsSafe_of_head_space rfl))
  have h4 := selfTerm_app_dotEnd (selfTerm_word_space "A" ⟨rfl, trivial⟩) h3
  rw [listAppendAssoc]
  exact h4

private theorem lexChunk_emitVariantDef (v : VariantDef) (hwf : WellFormedVariantDef v) :
    LexChunk (emitVariantDef v) (emitVariantDefToks v) := by
  unfold emitVariantDef emitVariantDefToks
  cases hp : v.payload with
  | nil => exact lexChunk_ident hwf.1.1
  | cons p1 pr =>
    have hwfP : AllFieldDeclsWF (p1 :: pr) := by rw [← hp]; exact hwf.2
    have hfs := lexChunk_joinFieldDecls " and " [.tWord "and"]
      (selfTerm_space_word_space "and" ⟨rfl, rfl, rfl, trivial⟩) (startsSafe_of_head_space rfl) (p1 :: pr) hwfP
    have hwSp : SelfTermChunk " with " [.tWord "with"] := selfTerm_space_word_space "with" ⟨rfl, rfl, rfl, rfl, trivial⟩
    have h1 := selfTerm_app_lexChunk hwSp hfs
    have h2 := lexChunk_app_lexChunk (lexChunk_ident hwf.1.1) h1 (startsSafe_strApp (startsSafe_of_head_space rfl))
    exact h2

private theorem lexChunk_joinVariantDefs (vs : List VariantDef) (hwf : AllVariantsWF vs) :
    LexChunk (joinTexts ", or " (vs.map emitVariantDef)) (joinTokLists [Token.tComma, Token.tWord "or"] (vs.map emitVariantDefToks)) := by
  induction vs with
  | nil => exact selfTerm_to_lexChunk selfTerm_empty
  | cons v rest ih =>
    have hv := lexChunk_emitVariantDef v hwf.1
    cases rest with
    | nil => exact hv
    | cons v2 r2 =>
      have htail := ih hwf.2
      change LexChunk (strApp (emitVariantDef v) (strApp ", or " (joinTexts ", or " ((v2 :: r2).map emitVariantDef))))
        (emitVariantDefToks v ++ [Token.tComma, Token.tWord "or"] ++ joinTokLists [Token.tComma, Token.tWord "or"] ((v2 :: r2).map emitVariantDefToks))
      have hmid := selfTerm_app_lexChunk selfTerm_comma_or_sp htail
      have hsafeMid : StartsSafe (strApp ", or " (joinTexts ", or " ((v2 :: r2).map emitVariantDef))) := by
        intro r; rw [chars_strApp, listAppendAssoc]; exact safeAfterTok_comma _
      have hres := lexChunk_app_lexChunk hv hmid hsafeMid
      rw [listAppendAssoc]
      exact hres

private theorem dotEnd_emitChoiceDef (c : ChoiceDef) (hwf : WellFormedChoiceDef c) :
    DotEndChunk (emitChoiceDef c) (emitChoiceDefToks c) := by
  unfold emitChoiceDef emitChoiceDefToks
  have hvs := lexChunk_joinVariantDefs c.variants hwf.2.2
  have h1 := lexChunk_app_dot hvs
  have hcanbe : SelfTermChunk " can be " [.tWord "can", .tWord "be"] :=
    selfTerm_app_selfTerm selfTerm_space (selfTerm_two_words_sp "can" "be" ⟨rfl, rfl, rfl, trivial⟩ ⟨rfl, rfl, trivial⟩)
  have h2 := selfTerm_app_dotEnd hcanbe h1
  have h3 := lexChunk_app_dotEnd (lexChunk_ident hwf.1.1) h2 (startsSafe_strApp (startsSafe_of_head_space rfl))
  have h4 := selfTerm_app_dotEnd (selfTerm_word_space "A" ⟨rfl, trivial⟩) h3
  rw [listAppendAssoc]
  exact h4

private theorem dotEnd_emitFnDef (f : FnDef) (hwf : WellFormedFnDef f) :
    DotEndChunk (emitFnDef f) (emitFnDefToks f) := by
  unfold emitFnDef emitFnDefToks
  dsimp only
  have hhdr : SelfTermChunk
      (match f.params with
       | [] => strApp "To " (strApp f.name (strApp " returning " (strApp (ftypeToProse f.retType) ".\n")))
       | _ :: _ =>
         strApp "To " (strApp f.name (strApp " with "
           (strApp (joinTexts " and " (f.params.map emitFieldDecl))
             (strApp " returning " (strApp (ftypeToProse f.retType) ".\n"))))))
      (match f.params with
       | [] => [.tWord "To", .tWord f.name, .tWord "returning"] ++ emitTypeToks f.retType ++ [.tDot]
       | _ :: _ =>
         [.tWord "To", .tWord f.name, .tWord "with"] ++
         joinTokLists [Token.tWord "and"] (f.params.map emitFieldDeclToks) ++
         [.tWord "returning"] ++ emitTypeToks f.retType ++ [.tDot]) := by
    cases hp : f.params with
    | nil =>
      have h1 := lexChunk_app_dotNL (lexChunk_ftype f.retType hwf.2.2.1)
      have h2 := selfTerm_app_selfTerm (selfTerm_space_word_space "returning" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) h1
      have h3 := lexChunk_app_selfTerm (lexChunk_ident hwf.1.1) h2 (startsSafe_strApp (startsSafe_of_head_space rfl))
      have h4 := selfTerm_app_selfTerm (selfTerm_word_space "To" ⟨rfl, rfl, trivial⟩) h3
      rw [listAppendAssoc]
      exact h4
    | cons p1 pr =>
      have hwfP : AllFieldDeclsWF (p1 :: pr) := by rw [← hp]; exact hwf.2.1
      have h1 := lexChunk_app_dotNL (lexChunk_ftype f.retType hwf.2.2.1)
      have h2 := selfTerm_app_selfTerm (selfTerm_space_word_space "returning" ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial⟩) h1
      have hps := lexChunk_joinFieldDecls " and " [.tWord "and"]
        (selfTerm_space_word_space "and" ⟨rfl, rfl, rfl, trivial⟩) (startsSafe_of_head_space rfl) (p1 :: pr) hwfP
      have h3 := lexChunk_app_selfTerm hps h2 (startsSafe_strApp (startsSafe_of_head_space rfl))
      have h4 := selfTerm_app_selfTerm (selfTerm_space_word_space "with" ⟨rfl, rfl, rfl, rfl, trivial⟩) h3
      have h5 := lexChunk_app_selfTerm (lexChunk_ident hwf.1.1) h4 (startsSafe_strApp (startsSafe_of_head_space rfl))
      have h6 := selfTerm_app_selfTerm (selfTerm_word_space "To" ⟨rfl, rfl, trivial⟩) h5
      rw [listAppendAssoc, listAppendAssoc, listAppendAssoc]
      exact h6
  have hbody := selfTerm_app_dotEnd (selfTerm_emitStmts f.body hwf.2.2.2) dotEnd_done
  have hres := selfTerm_app_dotEnd hhdr hbody
  rw [listAppendAssoc]
  exact hres

private theorem joinTokLists_nil_eq (tss : List (List Token)) :
    joinTokLists [] tss = tss.flatten := by
  induction tss with
  | nil => rfl
  | cons x rest ih =>
    cases rest with
    | nil =>
      change x = x ++ []
      exact (listAppendNil x).symm
    | cons y ys =>
      change x ++ [] ++ joinTokLists [] (y :: ys) = x ++ (y :: ys).flatten
      rw [listAppendNil, ih]


private theorem allRecordsWF_mem {rs : List RecordDef} (h : AllRecordsWF rs) :
    ∀ r, r ∈ rs → WellFormedRecordDef r := by
  induction rs with
  | nil => intro _ hm; cases hm
  | cons r rest ih =>
    intro x hx
    cases hx with
    | head => exact h.1
    | tail _ hm => exact ih h.2 x hm

private theorem allChoicesWF_mem {cs : List ChoiceDef} (h : AllChoicesWF cs) :
    ∀ c, c ∈ cs → WellFormedChoiceDef c := by
  induction cs with
  | nil => intro _ hm; cases hm
  | cons c rest ih =>
    intro x hx
    cases hx with
    | head => exact h.1
    | tail _ hm => exact ih h.2 x hm

private theorem allFnsWF_mem {fs : List FnDef} (h : AllFnsWF fs) :
    ∀ f, f ∈ fs → WellFormedFnDef f := by
  induction fs with
  | nil => intro _ hm; cases hm
  | cons f rest ih =>
    intro x hx
    cases hx with
    | head => exact h.1
    | tail _ hm => exact ih h.2 x hm

/-- **Stage A Theorem (Zero Axioms)**: Every well-formed FoldProse AST emitted by
    `EmitProse.emitProgram` lexes cleanly to `emitProgramToks p`. -/
theorem lex_emitProgram_eq (p : Program) (hwf : WellFormedProseProgram p) :
    lex (emitProgram p) = .ok (emitProgramToks p) := by
  let recPairs := p.records.map fun r => (emitRecordDef r, emitRecordDefToks r)
  let chPairs := p.choices.map fun c => (emitChoiceDef c, emitChoiceDefToks c)
  let fnPairs := p.functions.map fun f => (emitFnDef f, emitFnDefToks f)
  let allPairs := recPairs ++ chPairs ++ fnPairs
  have hmemApp : ∀ {α : Type} {x : α} {a b : List α}, x ∈ a ++ b → x ∈ a ∨ x ∈ b := by
    intro α x a b
    induction a with
    | nil => intro h; exact Or.inr h
    | cons y yr iha =>
      intro h
      cases h with
      | head => exact Or.inl (List.Mem.head yr)
      | tail _ hm =>
        match iha hm with
        | .inl h1 => exact Or.inl (List.Mem.tail y h1)
        | .inr h2 => exact Or.inr h2
  have hmemMap : ∀ {α β : Type} {f : α → β} {y : β} {xs : List α}, y ∈ xs.map f → ∃ x, x ∈ xs ∧ y = f x := by
    intro α β f y xs
    induction xs with
    | nil => intro h; cases h
    | cons a ar iha =>
      intro h
      cases h with
      | head => exact ⟨a, List.Mem.head ar, rfl⟩
      | tail _ hm =>
        obtain ⟨x, hx, heq⟩ := iha hm
        exact ⟨x, List.Mem.tail a hx, heq⟩
  have hall : ∀ pr, pr ∈ allPairs → DotEndChunk pr.1 pr.2 := by
    intro pr hpr
    match hmemApp hpr with
    | .inl hrc =>
      match hmemApp hrc with
      | .inl hr =>
        obtain ⟨r, hrm, heq⟩ := hmemMap hr
        rw [heq]
        exact dotEnd_emitRecordDef r (allRecordsWF_mem hwf.1 r hrm)
      | .inr hc =>
        obtain ⟨c, hcm, heq⟩ := hmemMap hc
        rw [heq]
        exact dotEnd_emitChoiceDef c (allChoicesWF_mem hwf.2.1 c hcm)
    | .inr hf =>
      obtain ⟨f, hfm, heq⟩ := hmemMap hf
      rw [heq]
      exact dotEnd_emitFnDef f (allFnsWF_mem hwf.2.2 f hfm)
  have hjoin := dotEnd_joinTexts_nlnl allPairs hall
  have hmapApp : ∀ {α β : Type} (f : α → β) (a b : List α), (a ++ b).map f = a.map f ++ b.map f := by
    intro α β f a b
    induction a with
    | nil => rfl
    | cons x xs ih => exact congrArg (List.cons (f x)) ih
  have hmapComp : ∀ {α β γ : Type} (g : β → γ) (f : α → β) (xs : List α), (xs.map f).map g = xs.map (fun x => g (f x)) := by
    intro α β γ g f xs
    induction xs with
    | nil => rfl
    | cons x xs ih => exact congrArg (List.cons (g (f x))) ih
  have hm1 : allPairs.map Prod.fst = p.records.map emitRecordDef ++ p.choices.map emitChoiceDef ++ p.functions.map emitFnDef := by
    change (recPairs ++ chPairs ++ fnPairs).map Prod.fst = _
    rw [hmapApp, hmapApp, hmapComp, hmapComp, hmapComp]
  have hm2 : allPairs.map Prod.snd = p.records.map emitRecordDefToks ++ p.choices.map emitChoiceDefToks ++ p.functions.map emitFnDefToks := by
    change (recPairs ++ chPairs ++ fnPairs).map Prod.snd = _
    rw [hmapApp, hmapApp, hmapComp, hmapComp, hmapComp]
  rw [hm1, hm2] at hjoin
  unfold lex emitProgram emitProgramToks
  dsimp only
  have hnil : SFT.Host.Text.chars (joinTexts "\n\n" (p.records.map emitRecordDef ++ p.choices.map emitChoiceDef ++ p.functions.map emitFnDef)) ++ [] =
      SFT.Host.Text.chars (joinTexts "\n\n" (p.records.map emitRecordDef ++ p.choices.map emitChoiceDef ++ p.functions.map emitFnDef)) :=
    listAppendNil _
  obtain ⟨f', hf', heq⟩ := hjoin
    ((SFT.Host.Text.chars (joinTexts "\n\n" (p.records.map emitRecordDef ++ p.choices.map emitChoiceDef ++ p.functions.map emitFnDef))).length + 1)
    [] [] (by rw [hnil]; exact Nat.le_refl _) trivial
  rw [hnil] at heq
  rw [heq]
  cases f' with
  | zero =>
    unfold lexCharsAux
    rw [listAppendNil, reverse_reverse]
  | succ k =>
    unfold lexCharsAux
    rw [listAppendNil, reverse_reverse]

/-! ### 5. Universal Parser Inversion (`parseTokens_emitProgramToks`) -/

private theorem not_strEq_of_not_keyword {s w : String}
    (hk : isKeyword s = false) (hw : isKeyword w = true) : strEq s w = false := by
  cases h : strEq s w with
  | false => rfl
  | true =>
    cases strEq_eq h
    rw [hw] at hk
    cases hk

private theorem parseUnaryWord_none_of_not_keyword {s : String} (hk : isKeyword s = false) :
    parseUnaryWord? s = none := by
  unfold parseUnaryWord?
  rw [not_strEq_of_not_keyword hk (w := "not") rfl,
      not_strEq_of_not_keyword hk (w := "fold") rfl,
      not_strEq_of_not_keyword hk (w := "lower_preimage") rfl,
      not_strEq_of_not_keyword hk (w := "upper_preimage") rfl,
      not_strEq_of_not_keyword hk (w := "mirror") rfl,
      not_strEq_of_not_keyword hk (w := "is_proper") rfl,
      not_strEq_of_not_keyword hk (w := "part_num") rfl,
      not_strEq_of_not_keyword hk (w := "part_den") rfl,
      not_strEq_of_not_keyword hk (w := "part_to_ratio") rfl,
      not_strEq_of_not_keyword hk (w := "ratio_num") rfl,
      not_strEq_of_not_keyword hk (w := "ratio_den") rfl,
      not_strEq_of_not_keyword hk (w := "reciprocal") rfl,
      not_strEq_of_not_keyword hk (w := "forward") rfl,
      not_strEq_of_not_keyword hk (w := "counter") rfl,
      not_strEq_of_not_keyword hk (w := "negate") rfl,
      not_strEq_of_not_keyword hk (w := "is_empty_one") rfl,
      not_strEq_of_not_keyword hk (w := "show") rfl,
      not_strEq_of_not_keyword hk (w := "text_empty") rfl,
      not_strEq_of_not_keyword hk (w := "list_empty") rfl,
      not_strEq_of_not_keyword hk (w := "char_from_code") rfl,
      not_strEq_of_not_keyword hk (w := "list_head") rfl,
      not_strEq_of_not_keyword hk (w := "list_tail") rfl,
      not_strEq_of_not_keyword hk (w := "list_reverse") rfl,
      not_strEq_of_not_keyword hk (w := "text_join") rfl]
  rfl

/-- Suffixes that terminate an expression cleanly (`.tRParen :: _` or `.tDot :: _`). -/
def StopExprTok : List Token → Prop
  | [] => False
  | .tWord _ :: _ => False
  | .tCount _ :: _ => False
  | .tText _ :: _ => False
  | .tDot :: _ => True
  | .tComma :: _ => False
  | .tLParen :: _ => False
  | .tRParen :: _ => True
  | .tAposS :: _ => False

/-- Suffixes that do NOT start with possessive `.tAposS` (true for every emitted suffix). -/
def NoAposHead : List Token → Prop
  | [] => True
  | .tWord _ :: _ => True
  | .tCount _ :: _ => True
  | .tText _ :: _ => True
  | .tDot :: _ => True
  | .tComma :: _ => True
  | .tLParen :: _ => True
  | .tRParen :: _ => True
  | .tAposS :: _ => False

def IsDotHead : List Token → Prop
  | [] => False
  | .tWord _ :: _ => False
  | .tCount _ :: _ => False
  | .tText _ :: _ => False
  | .tDot :: _ => True
  | .tComma :: _ => False
  | .tLParen :: _ => False
  | .tRParen :: _ => False
  | .tAposS :: _ => False

def NotWhenHead : List Token → Prop
  | [] => True
  | .tWord w :: _ => strEq w "When" = false
  | .tCount _ :: _ => True
  | .tText _ :: _ => True
  | .tDot :: _ => True
  | .tComma :: _ => True
  | .tLParen :: _ => True
  | .tRParen :: _ => True
  | .tAposS :: _ => True

def NonUnaryHead : List Token → Prop
  | [] => False
  | .tWord s :: _ => parseUnaryWord? s = none
  | .tCount _ :: _ => True
  | .tText _ :: _ => True
  | .tDot :: _ => False
  | .tComma :: _ => False
  | .tLParen :: _ => True
  | .tRParen :: _ => False
  | .tAposS :: _ => False

private theorem stopExpr_noApos {suf : List Token} (h : StopExprTok suf) : NoAposHead suf := by
  cases suf with
  | nil => exact False.elim h
  | cons t _ => cases t <;> first | trivial | exact False.elim h

private theorem parsePostfixTail_stop {fuel : Nat} {e : Expr} {suf : List Token} (h : NoAposHead suf) :
    parsePostfixTail (fuel + 1) e suf = .ok (e, suf) := by
  cases suf with
  | nil => rfl
  | cons t r => cases t <;> first | rfl | exact False.elim h

private theorem parseMulTail_stop {fuel : Nat} {e : Expr} {suf : List Token} (h : StopExprTok suf) :
    parseMulTail (fuel + 1) e suf = .ok (e, suf) := by
  cases suf with
  | nil => exact False.elim h
  | cons t _ => cases t <;> first | rfl | exact False.elim h

private theorem parseAddTail_stop {fuel : Nat} {e : Expr} {suf : List Token} (h : StopExprTok suf) :
    parseAddTail (fuel + 1) e suf = .ok (e, suf) := by
  cases suf with
  | nil => exact False.elim h
  | cons t _ => cases t <;> first | rfl | exact False.elim h

private theorem parseCmpOp_stop {suf : List Token} (h : StopExprTok suf) :
    parseCmpOp? suf = none := by
  cases suf with
  | nil => exact False.elim h
  | cons t _ => cases t <;> first | rfl | exact False.elim h

private theorem parseAndTail_stop {fuel : Nat} {e : Expr} {suf : List Token} (h : StopExprTok suf) :
    parseAndTail (fuel + 1) e suf = .ok (e, suf) := by
  cases suf with
  | nil => exact False.elim h
  | cons t _ => cases t <;> first | rfl | exact False.elim h

private theorem parseOrTail_stop {fuel : Nat} {e : Expr} {suf : List Token} (h : StopExprTok suf) :
    parseOrTail (fuel + 1) e suf = .ok (e, suf) := by
  cases suf with
  | nil => exact False.elim h
  | cons t _ => cases t <;> first | rfl | exact False.elim h

private theorem parseExprAux_step (f : Nat) (ts : List Token) :
    parseExprAux (f + 1) ts = parseOrAux f ts := rfl
private theorem parseOrAux_step (f : Nat) (ts : List Token) :
    parseOrAux (f + 1) ts = (match parseAndAux f ts with | .error e => .error e | .ok (lhs, rest) => parseOrTail f lhs rest) := rfl
private theorem parseAndAux_step (f : Nat) (ts : List Token) :
    parseAndAux (f + 1) ts = (match parseCmpAux f ts with | .error e => .error e | .ok (lhs, rest) => parseAndTail f lhs rest) := rfl
private theorem parseCmpAux_step (f : Nat) (ts : List Token) :
    parseCmpAux (f + 1) ts = (match parseAddAux f ts with | .error e => .error e | .ok (lhs, rest) => match parseCmpOp? rest with | none => .ok (lhs, rest) | some (op, r1) => match parseAddAux f r1 with | .error e => .error e | .ok (rhs, r2) => .ok (.eBin op lhs rhs, r2)) := rfl
private theorem parseAddAux_step (f : Nat) (ts : List Token) :
    parseAddAux (f + 1) ts = (match parseMulAux f ts with | .error e => .error e | .ok (lhs, rest) => parseAddTail f lhs rest) := rfl
private theorem parseMulAux_step (f : Nat) (ts : List Token) :
    parseMulAux (f + 1) ts = (match parseUnaryAux f ts with | .error e => .error e | .ok (lhs, rest) => parseMulTail f lhs rest) := rfl
private theorem parseMulTail_step (f : Nat) (lhs : Expr) (rest : List Token) :
    parseMulTail (f + 1) lhs rest = (match parseMulOp? rest with | none => .ok (lhs, rest) | some (op, r1) => match parseUnaryAux f r1 with | .error e => .error e | .ok (rhs, r2) => parseMulTail f (.eBin op lhs rhs) r2) := rfl
private theorem parseAddTail_step (f : Nat) (lhs : Expr) (rest : List Token) :
    parseAddTail (f + 1) lhs rest = (match parseAddOp? rest with | none => .ok (lhs, rest) | some (op, r1) => match parseMulAux f r1 with | .error e => .error e | .ok (rhs, r2) => parseAddTail f (.eBin op lhs rhs) r2) := rfl
private theorem parsePostfixAux_step (f : Nat) (ts : List Token) :
    parsePostfixAux (f + 1) ts = (match parseAtomAux f ts with | .error e => .error e | .ok (base, rest) => parsePostfixTail f base rest) := rfl
private theorem parseAndTail_and_also (f : Nat) (lhs : Expr) (r1 : List Token) :
    parseAndTail (f + 1) lhs (Token.tWord "and_also" :: r1) =
      (match parseCmpAux f r1 with | .error e => .error e | .ok (rhs, r2) => parseAndTail f (.eBin .bAnd lhs rhs) r2) := rfl
private theorem parseAndTail_or_else (f : Nat) (lhs : Expr) (r1 : List Token) :
    parseAndTail (f + 1) lhs (Token.tWord "or_else" :: r1) = .ok (lhs, Token.tWord "or_else" :: r1) := rfl
private theorem parseOrTail_or_else (f : Nat) (lhs : Expr) (r1 : List Token) :
    parseOrTail (f + 1) lhs (Token.tWord "or_else" :: r1) =
      (match parseAndAux f r1 with | .error e => .error e | .ok (rhs, r2) => parseOrTail f (.eBin .bOr lhs rhs) r2) := rfl
private theorem parseUnaryAux_lparen (k : Nat) (rest : List Token) :
    parseUnaryAux (k + 3) (Token.tLParen :: rest) =
      (match parseExprAux k rest with
        | .error e => .error e
        | .ok (inner, r1) => match expectRParen r1 with
          | .error e => .error e
          | .ok r2 => parsePostfixTail (k + 1) inner r2) := by
  change (match (match parseExprAux k rest with
    | Except.error e => Except.error e
    | Except.ok (inner, r1) => match expectRParen r1 with
      | Except.error e => Except.error e
      | Except.ok r2 => Except.ok (inner, r2)) with
    | Except.error e => Except.error e
    | Except.ok (base, r2) => parsePostfixTail (k + 1) base r2) = _
  cases parseExprAux k rest with
  | error e => rfl
  | ok p =>
    cases p with
    | mk inner r1 =>
      dsimp only
      cases expectRParen r1 with
      | error e => rfl
      | ok r2 => rfl

private theorem parseExpr_from_unary {fuel : Nat} {ts suf : List Token} {e : Expr}
    (hf : 6 ≤ fuel) (hstop : StopExprTok suf)
    (hun : parseUnaryAux (fuel - 6) (ts ++ suf) = .ok (e, suf)) :
    parseExprAux fuel (ts ++ suf) = .ok (e, suf) := by
  have ⟨k, hk⟩ : ∃ k, fuel = k + 6 := ⟨fuel - 6, (nat_sub_add_cancel hf).symm⟩
  rw [hk] at hun ⊢
  have hsub : k + 6 - 6 = k := nat_add_sub_cancel k 6
  rw [hsub] at hun
  cases k with
  | zero => cases hun
  | succ k' =>
    rw [parseExprAux_step, parseOrAux_step, parseAndAux_step, parseCmpAux_step, parseAddAux_step, parseMulAux_step]
    rw [hun]
    dsimp only
    rw [parseMulTail_stop hstop]
    dsimp only
    rw [parseAddTail_stop hstop]
    dsimp only
    rw [parseCmpOp_stop hstop]
    dsimp only
    rw [parseAndTail_stop hstop]
    dsimp only
    rw [parseOrTail_stop hstop]

private theorem parseExpr_from_atom {fuel : Nat} {ts suf : List Token} {e : Expr}
    (hf : 8 ≤ fuel) (hstop : StopExprTok suf)
    (hnonUn : NonUnaryHead (ts ++ suf))
    (hat : parseAtomAux (fuel - 8) (ts ++ suf) = .ok (e, suf)) :
    parseExprAux fuel (ts ++ suf) = .ok (e, suf) := by
  have ⟨k, hk⟩ : ∃ k, fuel = k + 8 := ⟨fuel - 8, (nat_sub_add_cancel hf).symm⟩
  rw [hk] at hat ⊢
  have hsub : k + 8 - 8 = k := nat_add_sub_cancel k 8
  rw [hsub] at hat
  cases k with
  | zero => cases hat
  | succ k' =>
    refine parseExpr_from_unary (Nat.le_add_left 6 (k' + 3)) hstop ?_
    have hsub2 : k' + 1 + 8 - 6 = k' + 3 := by
      change (k' + 3) + 6 - 6 = k' + 3
      exact nat_add_sub_cancel (k' + 3) 6
    rw [hsub2]
    cases hts : ts ++ suf with
    | nil => rw [hts] at hnonUn; exact False.elim hnonUn
    | cons tok rest =>
      rw [hts] at hnonUn hat
      cases tok with
      | tWord s =>
        change (match parseUnaryWord? s with
          | some (op, needsOf) => if needsOf = true then match expectWord "of" rest with | Except.error e => Except.error e | Except.ok r1 => match parseUnaryAux (k' + 2) r1 with | Except.error e => Except.error e | Except.ok (arg, r2) => Except.ok (Expr.eUn op arg, r2) else match parseUnaryAux (k' + 2) rest with | Except.error e => Except.error e | Except.ok (arg, r2) => Except.ok (Expr.eUn op arg, r2)
          | none => parsePostfixAux (k' + 2) (Token.tWord s :: rest)) = _
        rw [hnonUn]
        rw [parsePostfixAux_step, hat]
        exact parsePostfixTail_stop (stopExpr_noApos hstop)
      | tCount c =>
        change parsePostfixAux (k' + 2) (Token.tCount c :: rest) = _
        rw [parsePostfixAux_step, hat]
        exact parsePostfixTail_stop (stopExpr_noApos hstop)
      | tText s =>
        change parsePostfixAux (k' + 2) (Token.tText s :: rest) = _
        rw [parsePostfixAux_step, hat]
        exact parsePostfixTail_stop (stopExpr_noApos hstop)
      | tLParen =>
        change parsePostfixAux (k' + 2) (Token.tLParen :: rest) = _
        rw [parsePostfixAux_step, hat]
        exact parsePostfixTail_stop (stopExpr_noApos hstop)
      | tDot => exact False.elim hnonUn
      | tComma => exact False.elim hnonUn
      | tRParen => exact False.elim hnonUn
      | tAposS => exact False.elim hnonUn

private theorem parseTypeAux_emit (ty : FType) (hwf : IsParsedType ty) :
    ∀ fuel suf, (emitTypeToks ty).length ≤ fuel →
      parseTypeAux fuel (emitTypeToks ty ++ suf) = .ok (ty, suf) := by
  induction ty with
  | tCount =>
    intro fuel suf hf
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ _ => rfl
  | tPart =>
    intro fuel suf hf
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ _ => rfl
  | tRatio =>
    intro fuel suf hf
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ _ => rfl
  | tScalar =>
    intro fuel suf hf
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ _ => rfl
  | tBool =>
    intro fuel suf hf
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ _ => rfl
  | tText =>
    intro fuel suf hf
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ _ => rfl
  | tList inner ih =>
    intro fuel suf hf
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ f =>
      have hf' : (emitTypeToks inner).length ≤ f := by
        unfold emitTypeToks at hf
        change (emitTypeToks inner).length + 2 ≤ f + 1 at hf
        exact Nat.le_trans (Nat.le_succ _) (Nat.le_of_succ_le_succ hf)
      change (match parseTypeAux f (emitTypeToks inner ++ suf) with
        | Except.error e => Except.error e
        | Except.ok (t, r2) => Except.ok (FType.tList t, r2)) = Except.ok (FType.tList inner, suf)
      rw [ih hwf f suf hf']
  | tRecord name =>
    intro fuel suf hf
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ f =>
      change parseTypeAux (f + 1) (.tWord name :: suf) = .ok (.tRecord name, suf)
      unfold parseTypeAux; dsimp only
      rw [not_strEq_of_not_keyword hwf.2 (w := "Count") rfl,
          not_strEq_of_not_keyword hwf.2 (w := "Part") rfl,
          not_strEq_of_not_keyword hwf.2 (w := "Ratio") rfl,
          not_strEq_of_not_keyword hwf.2 (w := "Scalar") rfl,
          not_strEq_of_not_keyword hwf.2 (w := "Bool") rfl,
          not_strEq_of_not_keyword hwf.2 (w := "Text") rfl,
          not_strEq_of_not_keyword hwf.2 (w := "List") rfl]
      rfl
  | tChoice _ => exact False.elim hwf

private theorem len_wrapToks (ts : List Token) : (wrapToks ts).length = ts.length + 2 := by
  unfold wrapToks
  rw [lenAppend, lenAppend]
  change 1 + ts.length + 1 = ts.length + 2
  rw [Nat.add_comm 1 ts.length, Nat.add_assoc]

private theorem parseUnary_wrap_k3 {k : Nat} {e : Expr} {suf : List Token}
    (hnoApos : NoAposHead suf)
    (he : parseExprAux k (emitExprToks e ++ (.tRParen :: suf)) = .ok (e, .tRParen :: suf)) :
    parseUnaryAux (k + 3) (wrapToks (emitExprToks e) ++ suf) = .ok (e, suf) := by
  unfold wrapToks
  rw [listAppendAssoc, listAppendAssoc]
  dsimp only [List.cons_append, List.nil_append]
  rw [parseUnaryAux_lparen, he]
  exact parsePostfixTail_stop hnoApos

private theorem parseUnary_wrap {fuel : Nat} {e : Expr} {suf : List Token}
    (hf : 3 ≤ fuel) (hnoApos : NoAposHead suf)
    (he : parseExprAux (fuel - 3) (emitExprToks e ++ (.tRParen :: suf)) = .ok (e, .tRParen :: suf)) :
    parseUnaryAux fuel (wrapToks (emitExprToks e) ++ suf) = .ok (e, suf) := by
  have ⟨k, hk⟩ : ∃ k, fuel = k + 3 := ⟨fuel - 3, (nat_sub_add_cancel hf).symm⟩
  rw [hk] at he ⊢
  have hsub : k + 3 - 3 = k := nat_add_sub_cancel k 3
  rw [hsub] at he
  unfold wrapToks
  rw [listAppendAssoc, listAppendAssoc]
  dsimp only [List.cons_append, List.nil_append]
  rw [parseUnaryAux_lparen, he]
  exact parsePostfixTail_stop hnoApos

/-- Helper for infix binary operators inside `wrapToks (wrapToks l ++ [opW] ++ wrapToks r)`. -/
private theorem parseExpr_infix_mul {fuel : Nat} {op : BinOp} {opW : String} {l r : Expr} {suf : List Token}
    (hop : parseMulOp? (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) = some (op, wrapToks (emitExprToks r) ++ (.tRParen :: suf)))
    (hf : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 38 ≤ fuel)
    (hstop : StopExprTok suf)
    (hl : ∀ f s, 4 * (emitExprToks l).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks l ++ s) = .ok (l, s))
    (hr : ∀ f s, 4 * (emitExprToks r).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks r ++ s) = .ok (r, s)) :
    parseExprAux fuel (wrapToks (wrapToks (emitExprToks l) ++ [.tWord opW] ++ wrapToks (emitExprToks r)) ++ suf) = .ok (.eBin op l r, suf) := by
  have ⟨k, hk⟩ : ∃ k, fuel = k + 19 := ⟨fuel - 19, (nat_sub_add_cancel (Nat.le_trans (by decide : 19 ≤ 38) (nat_le_of_add_left hf))).symm⟩
  rw [hk] at hf ⊢
  have hkBound : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19 ≤ k := by
    have h1 : (4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19) + 19 ≤ k + 19 := by
      rw [Nat.add_assoc]; exact hf
    exact nat_le_of_add_le_add_right h1
  have hl' : parseUnaryAux (k + 4) (wrapToks (emitExprToks l) ++ (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) =
      .ok (l, .tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    have hsub1 : k + 4 - 3 = k + 1 := by change (k + 1) + 3 - 3 = k + 1; exact nat_add_sub_cancel (k + 1) 3
    rw [hsub1]
    exact hl (k + 1) _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_assoc]; exact Nat.add_le_add_left (Nat.le_add_left _ _) _) (Nat.le_trans hkBound (Nat.le_succ k)))) trivial
  have hr' : parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ (.tRParen :: suf)) = .ok (r, .tRParen :: suf) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    rw [nat_add_sub_cancel k 3]
    exact hr k _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_comm (4 * (emitExprToks l).length), Nat.add_assoc]
      exact Nat.add_le_add_left (Nat.le_add_left _ _) _) hkBound)) trivial
  refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by unfold wrapToks; trivial) ?_
  have hsub : k + 19 - 8 = k + 11 := by change (k + 11) + 8 - 8 = k + 11; exact nat_add_sub_cancel _ 8
  rw [hsub]
  unfold wrapToks
  rw [listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc]
  change (match parseExprAux (k + 10) (wrapToks (emitExprToks l) ++ (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) with
    | Except.error e => Except.error e
    | Except.ok (inner, r1) => match expectRParen r1 with | Except.error e => Except.error e | Except.ok r2 => Except.ok (inner, r2)) = Except.ok (.eBin op l r, suf)
  rw [parseExprAux_step, parseOrAux_step, parseAndAux_step, parseCmpAux_step, parseAddAux_step, parseMulAux_step]
  rw [hl']
  dsimp only
  rw [parseMulTail_step]
  rw [hop]
  dsimp only
  rw [hr']
  dsimp only
  rw [parseMulTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAddTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseCmpOp_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAndTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseOrTail_stop (suf := .tRParen :: suf) trivial]
  rfl

private theorem parseExpr_infix_add {fuel : Nat} {op : BinOp} {opW : String} {l r : Expr} {suf : List Token}
    (hnotMul : parseMulOp? (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) = none)
    (hop : parseAddOp? (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) = some (op, wrapToks (emitExprToks r) ++ (.tRParen :: suf)))
    (hf : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 38 ≤ fuel)
    (hstop : StopExprTok suf)
    (hl : ∀ f s, 4 * (emitExprToks l).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks l ++ s) = .ok (l, s))
    (hr : ∀ f s, 4 * (emitExprToks r).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks r ++ s) = .ok (r, s)) :
    parseExprAux fuel (wrapToks (wrapToks (emitExprToks l) ++ [.tWord opW] ++ wrapToks (emitExprToks r)) ++ suf) = .ok (.eBin op l r, suf) := by
  have ⟨k, hk⟩ : ∃ k, fuel = k + 19 := ⟨fuel - 19, (nat_sub_add_cancel (Nat.le_trans (by decide : 19 ≤ 38) (nat_le_of_add_left hf))).symm⟩
  rw [hk] at hf ⊢
  have hkBound : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19 ≤ k := by
    have h1 : (4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19) + 19 ≤ k + 19 := by
      rw [Nat.add_assoc]; exact hf
    exact nat_le_of_add_le_add_right h1
  have hl' : parseUnaryAux (k + 4) (wrapToks (emitExprToks l) ++ (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) =
      .ok (l, .tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    have hsub1 : k + 4 - 3 = k + 1 := by change (k + 1) + 3 - 3 = k + 1; exact nat_add_sub_cancel (k + 1) 3
    rw [hsub1]
    exact hl (k + 1) _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_assoc]; exact Nat.add_le_add_left (Nat.le_add_left _ _) _) (Nat.le_trans hkBound (Nat.le_succ k)))) trivial
  have hr' : parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ (.tRParen :: suf)) = .ok (r, .tRParen :: suf) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    rw [nat_add_sub_cancel k 3]
    exact hr k _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_comm (4 * (emitExprToks l).length), Nat.add_assoc]
      exact Nat.add_le_add_left (Nat.le_add_left _ _) _) hkBound)) trivial
  refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by unfold wrapToks; trivial) ?_
  have hsub : k + 19 - 8 = k + 11 := by change (k + 11) + 8 - 8 = k + 11; exact nat_add_sub_cancel _ 8
  rw [hsub]
  unfold wrapToks
  rw [listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc]
  change (match parseExprAux (k + 10) (wrapToks (emitExprToks l) ++ (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) with
    | Except.error e => Except.error e
    | Except.ok (inner, r1) => match expectRParen r1 with | Except.error e => Except.error e | Except.ok r2 => Except.ok (inner, r2)) = Except.ok (.eBin op l r, suf)
  rw [parseExprAux_step, parseOrAux_step, parseAndAux_step, parseCmpAux_step, parseAddAux_step, parseMulAux_step]
  rw [hl']
  dsimp only
  rw [parseMulTail_step]
  rw [hnotMul]
  dsimp only
  rw [parseAddTail_step]
  rw [hop]
  dsimp only
  rw [parseMulAux_step]
  rw [hr']
  dsimp only
  rw [parseMulTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAddTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseCmpOp_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAndTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseOrTail_stop (suf := .tRParen :: suf) trivial]
  rfl

private theorem parseExpr_infix_cmp {fuel : Nat} {op : BinOp} {opW : String} {l r : Expr} {suf : List Token}
    (hnotMul : parseMulOp? (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) = none)
    (hnotAdd : parseAddOp? (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) = none)
    (hop : parseCmpOp? (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) = some (op, wrapToks (emitExprToks r) ++ (.tRParen :: suf)))
    (hf : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 38 ≤ fuel)
    (hstop : StopExprTok suf)
    (hl : ∀ f s, 4 * (emitExprToks l).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks l ++ s) = .ok (l, s))
    (hr : ∀ f s, 4 * (emitExprToks r).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks r ++ s) = .ok (r, s)) :
    parseExprAux fuel (wrapToks (wrapToks (emitExprToks l) ++ [.tWord opW] ++ wrapToks (emitExprToks r)) ++ suf) = .ok (.eBin op l r, suf) := by
  have ⟨k, hk⟩ : ∃ k, fuel = k + 19 := ⟨fuel - 19, (nat_sub_add_cancel (Nat.le_trans (by decide : 19 ≤ 38) (nat_le_of_add_left hf))).symm⟩
  rw [hk] at hf ⊢
  have hkBound : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19 ≤ k := by
    have h1 : (4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19) + 19 ≤ k + 19 := by
      rw [Nat.add_assoc]; exact hf
    exact nat_le_of_add_le_add_right h1
  have hl' : parseUnaryAux (k + 4) (wrapToks (emitExprToks l) ++ (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) =
      .ok (l, .tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    have hsub1 : k + 4 - 3 = k + 1 := by change (k + 1) + 3 - 3 = k + 1; exact nat_add_sub_cancel (k + 1) 3
    rw [hsub1]
    exact hl (k + 1) _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_assoc]; exact Nat.add_le_add_left (Nat.le_add_left _ _) _) (Nat.le_trans hkBound (Nat.le_succ k)))) trivial
  have hr' : parseUnaryAux (k + 4) (wrapToks (emitExprToks r) ++ (.tRParen :: suf)) = .ok (r, .tRParen :: suf) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    have hsub1 : k + 4 - 3 = k + 1 := by change (k + 1) + 3 - 3 = k + 1; exact nat_add_sub_cancel (k + 1) 3
    rw [hsub1]
    exact hr (k + 1) _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_comm (4 * (emitExprToks l).length), Nat.add_assoc]
      exact Nat.add_le_add_left (Nat.le_add_left _ _) _) (Nat.le_trans hkBound (Nat.le_succ k)))) trivial
  refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by unfold wrapToks; trivial) ?_
  have hsub : k + 19 - 8 = k + 11 := by change (k + 11) + 8 - 8 = k + 11; exact nat_add_sub_cancel _ 8
  rw [hsub]
  unfold wrapToks
  rw [listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc]
  change (match parseExprAux (k + 10) (wrapToks (emitExprToks l) ++ (.tWord opW :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) with
    | Except.error e => Except.error e
    | Except.ok (inner, r1) => match expectRParen r1 with | Except.error e => Except.error e | Except.ok r2 => Except.ok (inner, r2)) = Except.ok (.eBin op l r, suf)
  rw [parseExprAux_step, parseOrAux_step, parseAndAux_step, parseCmpAux_step, parseAddAux_step, parseMulAux_step]
  rw [hl']
  dsimp only
  rw [parseMulTail_step]
  rw [hnotMul]
  dsimp only
  rw [parseAddTail_step]
  rw [hnotAdd]
  dsimp only
  rw [hop]
  dsimp only
  rw [parseAddAux_step, parseMulAux_step, hr']
  dsimp only
  rw [parseMulTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAddTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAndTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseOrTail_stop (suf := .tRParen :: suf) trivial]
  rfl

private theorem parseExpr_infix_and {fuel : Nat} {l r : Expr} {suf : List Token}
    (hf : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 38 ≤ fuel)
    (hstop : StopExprTok suf)
    (hl : ∀ f s, 4 * (emitExprToks l).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks l ++ s) = .ok (l, s))
    (hr : ∀ f s, 4 * (emitExprToks r).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks r ++ s) = .ok (r, s)) :
    parseExprAux fuel (wrapToks (wrapToks (emitExprToks l) ++ [.tWord "and_also"] ++ wrapToks (emitExprToks r)) ++ suf) = .ok (.eBin .bAnd l r, suf) := by
  have ⟨k, hk⟩ : ∃ k, fuel = k + 19 := ⟨fuel - 19, (nat_sub_add_cancel (Nat.le_trans (by decide : 19 ≤ 38) (nat_le_of_add_left hf))).symm⟩
  rw [hk] at hf ⊢
  have hkBound : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19 ≤ k := by
    have h1 : (4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19) + 19 ≤ k + 19 := by
      rw [Nat.add_assoc]; exact hf
    exact nat_le_of_add_le_add_right h1
  have hl' : parseUnaryAux (k + 4) (wrapToks (emitExprToks l) ++ (.tWord "and_also" :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) =
      .ok (l, .tWord "and_also" :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    have hsub1 : k + 4 - 3 = k + 1 := by change (k + 1) + 3 - 3 = k + 1; exact nat_add_sub_cancel (k + 1) 3
    rw [hsub1]
    exact hl (k + 1) _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_assoc]; exact Nat.add_le_add_left (Nat.le_add_left _ _) _) (Nat.le_trans hkBound (Nat.le_succ k)))) trivial
  have hr' : parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ (.tRParen :: suf)) = .ok (r, .tRParen :: suf) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    rw [nat_add_sub_cancel k 3]
    exact hr k _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_comm (4 * (emitExprToks l).length), Nat.add_assoc]
      exact Nat.add_le_add_left (Nat.le_add_left _ _) _) hkBound)) trivial
  refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by unfold wrapToks; trivial) ?_
  have hsub : k + 19 - 8 = k + 11 := by change (k + 11) + 8 - 8 = k + 11; exact nat_add_sub_cancel _ 8
  rw [hsub]
  unfold wrapToks
  rw [listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc]
  change (match parseExprAux (k + 10) (wrapToks (emitExprToks l) ++ (.tWord "and_also" :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) with
    | Except.error e => Except.error e
    | Except.ok (inner, r1) => match expectRParen r1 with | Except.error e => Except.error e | Except.ok r2 => Except.ok (inner, r2)) = Except.ok (.eBin .bAnd l r, suf)
  rw [parseExprAux_step, parseOrAux_step, parseAndAux_step, parseCmpAux_step, parseAddAux_step, parseMulAux_step]
  rw [hl']
  dsimp only
  rw [parseMulTail_step]
  have hm : parseMulOp? (Token.tWord "and_also" :: (wrapToks (emitExprToks r) ++ (Token.tRParen :: suf))) = none := rfl
  rw [hm]; dsimp only
  rw [parseAddTail_step]
  have ha : parseAddOp? (Token.tWord "and_also" :: (wrapToks (emitExprToks r) ++ (Token.tRParen :: suf))) = none := rfl
  rw [ha]; dsimp only
  have hc : parseCmpOp? (Token.tWord "and_also" :: (wrapToks (emitExprToks r) ++ (Token.tRParen :: suf))) = none := rfl
  rw [hc]; dsimp only
  rw [parseAndTail_and_also]
  rw [parseCmpAux_step, parseAddAux_step, parseMulAux_step]
  rw [hr']
  dsimp only
  rw [parseMulTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAddTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseCmpOp_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAndTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseOrTail_stop (suf := .tRParen :: suf) trivial]
  rfl

private theorem parseExpr_infix_or {fuel : Nat} {l r : Expr} {suf : List Token}
    (hf : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 38 ≤ fuel)
    (hstop : StopExprTok suf)
    (hl : ∀ f s, 4 * (emitExprToks l).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks l ++ s) = .ok (l, s))
    (hr : ∀ f s, 4 * (emitExprToks r).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks r ++ s) = .ok (r, s)) :
    parseExprAux fuel (wrapToks (wrapToks (emitExprToks l) ++ [.tWord "or_else"] ++ wrapToks (emitExprToks r)) ++ suf) = .ok (.eBin .bOr l r, suf) := by
  have ⟨k, hk⟩ : ∃ k, fuel = k + 19 := ⟨fuel - 19, (nat_sub_add_cancel (Nat.le_trans (by decide : 19 ≤ 38) (nat_le_of_add_left hf))).symm⟩
  rw [hk] at hf ⊢
  have hkBound : 4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19 ≤ k := by
    have h1 : (4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 19) + 19 ≤ k + 19 := by
      rw [Nat.add_assoc]; exact hf
    exact nat_le_of_add_le_add_right h1
  have hl' : parseUnaryAux (k + 4) (wrapToks (emitExprToks l) ++ (.tWord "or_else" :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) =
      .ok (l, .tWord "or_else" :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf))) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    have hsub1 : k + 4 - 3 = k + 1 := by change (k + 1) + 3 - 3 = k + 1; exact nat_add_sub_cancel (k + 1) 3
    rw [hsub1]
    exact hl (k + 1) _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_assoc]; exact Nat.add_le_add_left (Nat.le_add_left _ _) _) (Nat.le_trans hkBound (Nat.le_succ k)))) trivial
  have hr' : parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ (.tRParen :: suf)) = .ok (r, .tRParen :: suf) := by
    refine parseUnary_wrap (nat_le_add_const k (by decide)) trivial ?_
    rw [nat_add_sub_cancel k 3]
    exact hr k _ (Nat.le_trans (Nat.add_le_add_left (by decide : 10 ≤ 19) _) (Nat.le_trans (by
      rw [Nat.add_comm (4 * (emitExprToks l).length), Nat.add_assoc]
      exact Nat.add_le_add_left (Nat.le_add_left _ _) _) hkBound)) trivial
  refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by unfold wrapToks; trivial) ?_
  have hsub : k + 19 - 8 = k + 11 := by change (k + 11) + 8 - 8 = k + 11; exact nat_add_sub_cancel _ 8
  rw [hsub]
  unfold wrapToks
  rw [listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc]
  change (match parseExprAux (k + 10) (wrapToks (emitExprToks l) ++ (.tWord "or_else" :: (wrapToks (emitExprToks r) ++ (.tRParen :: suf)))) with
    | Except.error e => Except.error e
    | Except.ok (inner, r1) => match expectRParen r1 with | Except.error e => Except.error e | Except.ok r2 => Except.ok (inner, r2)) = Except.ok (.eBin .bOr l r, suf)
  rw [parseExprAux_step, parseOrAux_step, parseAndAux_step, parseCmpAux_step, parseAddAux_step, parseMulAux_step]
  rw [hl']
  dsimp only
  rw [parseMulTail_step]
  have hm : parseMulOp? (Token.tWord "or_else" :: (wrapToks (emitExprToks r) ++ (Token.tRParen :: suf))) = none := rfl
  rw [hm]; dsimp only
  rw [parseAddTail_step]
  have ha : parseAddOp? (Token.tWord "or_else" :: (wrapToks (emitExprToks r) ++ (Token.tRParen :: suf))) = none := rfl
  rw [ha]; dsimp only
  have hc : parseCmpOp? (Token.tWord "or_else" :: (wrapToks (emitExprToks r) ++ (Token.tRParen :: suf))) = none := rfl
  rw [hc]; dsimp only
  rw [parseAndTail_or_else]
  dsimp only
  rw [parseOrTail_or_else]
  rw [parseAndAux_step, parseCmpAux_step, parseAddAux_step, parseMulAux_step]
  rw [hr']
  dsimp only
  rw [parseMulTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAddTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseCmpOp_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseAndTail_stop (suf := .tRParen :: suf) trivial]
  dsimp only
  rw [parseOrTail_stop (suf := .tRParen :: suf) trivial]
  rfl

private theorem len_infix_toks (opW : String) (l r : Expr) :
    4 * (wrapToks (wrapToks (emitExprToks l) ++ [.tWord opW] ++ wrapToks (emitExprToks r))).length + 10 =
      4 * (emitExprToks l).length + 4 * (emitExprToks r).length + 38 := by
  rw [len_wrapToks, lenAppend, lenAppend, len_wrapToks, len_wrapToks]
  change 4 * (((emitExprToks l).length + 2 + 1 + ((emitExprToks r).length + 2)) + 2) + 10 = _
  have h1 : ((emitExprToks l).length + 2 + 1 + ((emitExprToks r).length + 2)) + 2 =
      ((emitExprToks l).length + (emitExprToks r).length) + 7 := by
    have ha : (emitExprToks l).length + 2 + 1 = (emitExprToks l).length + 3 := Nat.add_assoc _ 2 1
    rw [ha, ← Nat.add_assoc ((emitExprToks l).length + 3) (emitExprToks r).length 2]
    rw [Nat.add_assoc (emitExprToks l).length 3 (emitExprToks r).length]
    rw [Nat.add_comm 3 (emitExprToks r).length]
    rw [← Nat.add_assoc (emitExprToks l).length (emitExprToks r).length 3]
  rw [h1, Nat.mul_add, Nat.mul_add, Nat.add_assoc]

private theorem parseAtom_prefix2_fuel {fuel l1 l2 : Nat}
    (hf : 4 * (1 + (l1 + 2) + 1 + (l2 + 2)) + 10 ≤ fuel) :
    12 ≤ fuel ∧ 4 * l1 + 10 ≤ fuel - 12 ∧ 4 * l2 + 10 ≤ fuel - 12 := by
  have hsum : 1 + (l1 + 2) + 1 + (l2 + 2) = (l1 + l2) + 6 := by
    rw [Nat.add_comm 1 (l1 + 2), Nat.add_assoc l1 2 1, Nat.add_assoc l1 3 1]
    rw [← Nat.add_assoc (l1 + 4) l2 2, Nat.add_assoc l1 4 l2, Nat.add_comm 4 l2]
    rw [← Nat.add_assoc l1 l2 4, Nat.add_assoc (l1 + l2) 4 2]
  rw [hsum, Nat.mul_add, Nat.mul_add, Nat.add_assoc] at hf
  refine ⟨Nat.le_trans (by decide : 12 ≤ 34) (nat_le_of_add_left hf), ?_, ?_⟩
  · refine nat_sub_le_sub ?_
    rw [Nat.add_assoc] at hf ⊢
    exact Nat.le_trans (Nat.add_le_add_left (Nat.le_trans (by decide : 22 ≤ 34) (Nat.le_add_left 34 (4 * l2))) (4 * l1)) hf
  · refine nat_sub_le_sub ?_
    rw [Nat.add_comm (4 * l1) (4 * l2), Nat.add_assoc] at hf
    rw [Nat.add_assoc]
    exact Nat.le_trans (Nat.add_le_add_left (Nat.le_trans (by decide : 22 ≤ 34) (Nat.le_add_left 34 (4 * l1))) (4 * l2)) hf

mutual
  private theorem parseExprAux_emit (e : Expr) (hwf : WellFormedExpr e)
      (fuel : Nat) (suf : List Token)
      (hf : 4 * (emitExprToks e).length + 10 ≤ fuel) (hstop : StopExprTok suf) :
      parseExprAux fuel (emitExprToks e ++ suf) = .ok (e, suf) := by
    match e with
    | .eCount c =>
      refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 14) hf) hstop trivial ?_
      have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 14) hf
        have h1 : fuel - 9 + 1 = fuel - 8 := by
          have := nat_sub_add_cancel h9
          have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact this
          have h3 := congrArg (fun n => n - 8) h2
          rw [nat_add_sub_cancel] at h3
          exact h3
        exact h1.symm⟩
      rw [hk]; rfl
    | .ePart p =>
      refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 26) hf) hstop (by rfl) ?_
      have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 26) hf
        have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
        have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
      rw [hk]
      change (match partFromCounts ⟨p.numerator, p.positive⟩ ⟨p.denominator, denominatorPositive p⟩ with
        | Except.error e => Except.error e
        | Except.ok p' => Except.ok (Expr.ePart p', suf)) = Except.ok (Expr.ePart p, suf)
      rw [partFromCounts_exact p]
    | .eRatio r =>
      refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 26) hf) hstop (by rfl) ?_
      have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 26) hf
        have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
        have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
      rw [hk]
      change Except.ok (Expr.eRatio (ratioFromCounts ⟨r.numerator, r.positive⟩ ⟨r.denominator, Nat.pos_of_ne_zero r.denominatorNonzero⟩), suf) = Except.ok (Expr.eRatio r, suf)
      rw [ratioFromCounts_exact r]
    | .eEmptyOne =>
      refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 14) hf) hstop (by rfl) ?_
      have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 14) hf
        have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
        have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
      rw [hk]; rfl
    | .eBool b =>
      cases b with
      | true =>
        refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 14) hf) hstop (by rfl) ?_
        have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
          have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 14) hf
          have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
          have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
        rw [hk]; rfl
      | false =>
        refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 14) hf) hstop (by rfl) ?_
        have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
          have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 14) hf
          have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
          have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
        rw [hk]; rfl
    | .eText s =>
      refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 14) hf) hstop trivial ?_
      have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 14) hf
        have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
        have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
      rw [hk]; rfl
    | .eEmptyList ty =>
      have hlen : (emitExprToks (.eEmptyList ty)).length = (emitTypeToks ty).length + 3 := by
        unfold emitExprToks; rw [lenAppend]; exact Nat.add_comm 3 _
      rw [hlen] at hf
      refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 22) (by rw [Nat.mul_add] at hf; exact nat_le_of_add_left hf)) hstop (by rfl) ?_
      have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 22) (by rw [Nat.mul_add] at hf; exact nat_le_of_add_left hf)
        have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
        have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
      rw [hk]
      have htyFuel : (emitTypeToks ty).length ≤ k + 1 := by
        rw [← hk]
        refine nat_sub_le_sub ?_
        rw [Nat.mul_add] at hf
        exact Nat.le_trans (Nat.add_le_add (nat_le_mul4 _) (by decide : 8 ≤ 4 * 3 + 10)) (by rw [Nat.add_assoc] at hf; exact hf)
      change (match parseTypeAux (k + 1) (emitTypeToks ty ++ suf) with
        | Except.error e => Except.error e
        | Except.ok (t, r3) => Except.ok (Expr.eEmptyList t, r3)) = Except.ok (Expr.eEmptyList ty, suf)
      rw [parseTypeAux_emit ty hwf (k + 1) suf htyFuel]
    | .eVar name =>
      have hk := hwf.2
      refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 14) hf) hstop (parseUnaryWord_none_of_not_keyword hk) ?_
      have ⟨k, hkf⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 14) hf
        have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
        have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
      rw [hkf]
      change parseAtomAux (k + 1) (.tWord name :: suf) = .ok (.eVar name, suf)
      unfold parseAtomAux; dsimp only
      rw [not_strEq_of_not_keyword hk (w := "true") rfl,
          not_strEq_of_not_keyword hk (w := "false") rfl,
          not_strEq_of_not_keyword hk (w := "empty_one") rfl,
          not_strEq_of_not_keyword hk (w := "read_line") rfl,
          not_strEq_of_not_keyword hk (w := "read_source") rfl,
          not_strEq_of_not_keyword hk (w := "part") rfl,
          not_strEq_of_not_keyword hk (w := "ratio") rfl,
          not_strEq_of_not_keyword hk (w := "empty") rfl,
          not_strEq_of_not_keyword hk (w := "a") rfl,
          not_strEq_of_not_keyword hk (w := "choice") rfl,
          not_strEq_of_not_keyword hk (w := "call") rfl,
          not_strEq_of_not_keyword hk (w := "field") rfl,
          not_strEq_of_not_keyword hk (w := "take") rfl,
          not_strEq_of_not_keyword hk (w := "make_part") rfl,
          not_strEq_of_not_keyword hk (w := "make_ratio") rfl,
          not_strEq_of_not_keyword hk (w := "text_has") rfl,
          not_strEq_of_not_keyword hk (w := "char_code") rfl,
          not_strEq_of_not_keyword hk (w := "text_slice") rfl,
          not_strEq_of_not_keyword hk (w := "list_has") rfl,
          not_strEq_of_not_keyword hk (w := "item") rfl,
          not_strEq_of_not_keyword hk (w := "list_push") rfl,
          not_strEq_of_not_keyword hk (w := "list_prepend") rfl,
          not_strEq_of_not_keyword hk (w := "list_set") rfl]
      rfl
    | .eUn op arg =>
      have hlenGe : 4 * (emitExprToks arg).length + 22 ≤ fuel := by
        unfold emitExprToks at hf
        rw [lenAppend, len_wrapToks] at hf
        have hopPos : 1 ≤ (emitUnOpToks op).length := by cases op <;> decide
        have h3 : (emitExprToks arg).length + 3 ≤ (emitUnOpToks op).length + ((emitExprToks arg).length + 2) := by
          rw [Nat.add_comm (emitUnOpToks op).length, Nat.add_assoc]
          exact Nat.add_le_add_left (Nat.add_le_add_left hopPos 2) _
        have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 h3) 10
        rw [Nat.mul_add] at h4
        exact Nat.le_trans h4 hf
      refine parseExpr_from_unary (Nat.le_trans (by decide : 6 ≤ 22) (nat_le_of_add_left hlenGe)) hstop ?_
      have ⟨k, hk⟩ : ∃ k, fuel - 6 = k + 4 := ⟨fuel - 10, by
        have h10 : 10 ≤ fuel := Nat.le_trans (by decide : 10 ≤ 22) (nat_le_of_add_left hlenGe)
        have h2 : (fuel - 10 + 4) + 6 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h10
        have h3 := congrArg (fun n => n - 6) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
      rw [hk]
      have hargFuel : 4 * (emitExprToks arg).length + 10 ≤ k := by
        have h10 : (4 * (emitExprToks arg).length + 10) + 10 ≤ fuel := by
          rw [Nat.add_assoc]; exact Nat.le_trans (Nat.add_le_add_left (by decide : 20 ≤ 22) _) hlenGe
        have hkeq : k + 10 = fuel := by
          have h2 : (k + 4) + 6 = fuel := by rw [← hk]; exact nat_sub_add_cancel (Nat.le_trans (by decide : 6 ≤ 22) (nat_le_of_add_left hlenGe))
          rw [Nat.add_assoc] at h2; exact h2
        rw [← hkeq] at h10
        exact nat_le_of_add_le_add_right h10
      have hwrap : parseUnaryAux (k + 3) (wrapToks (emitExprToks arg) ++ suf) = .ok (arg, suf) :=
        parseUnary_wrap_k3 (stopExpr_noApos hstop) (parseExprAux_emit arg hwf k (.tRParen :: suf) hargFuel trivial)
      unfold emitExprToks
      rw [listAppendAssoc]
      cases op <;> (
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks arg) ++ suf) with
          | Except.error e => Except.error e
          | Except.ok (a, r2) => Except.ok (Expr.eUn _ a, r2)) = _
        rw [hwrap])
    | .eBin op l r =>
      have hlIH : ∀ f s, 4 * (emitExprToks l).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks l ++ s) = .ok (l, s) :=
        fun f s hfl hs => parseExprAux_emit l hwf.1 f s hfl hs
      have hrIH : ∀ f s, 4 * (emitExprToks r).length + 10 ≤ f → StopExprTok s → parseExprAux f (emitExprToks r ++ s) = .ok (r, s) :=
        fun f s hfr hs => parseExprAux_emit r hwf.2 f s hfr hs
      match op with
      | .bAdd =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_add rfl rfl hf hstop hlIH hrIH
      | .bSub =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_add rfl rfl hf hstop hlIH hrIH
      | .bJoin =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_add rfl rfl hf hstop hlIH hrIH
      | .bMul =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_mul rfl hf hstop hlIH hrIH
      | .bDiv =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_mul rfl hf hstop hlIH hrIH
      | .bQuo =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_mul rfl hf hstop hlIH hrIH
      | .bHeldRem =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_mul rfl hf hstop hlIH hrIH
      | .bEq =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_cmp rfl rfl rfl hf hstop hlIH hrIH
      | .bNeq =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_cmp rfl rfl rfl hf hstop hlIH hrIH
      | .bLt =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_cmp rfl rfl rfl hf hstop hlIH hrIH
      | .bGt =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_cmp rfl rfl rfl hf hstop hlIH hrIH
      | .bLe =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_cmp rfl rfl rfl hf hstop hlIH hrIH
      | .bGe =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_cmp rfl rfl rfl hf hstop hlIH hrIH
      | .bIsMultiple =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_cmp rfl rfl rfl hf hstop hlIH hrIH
      | .bAnd =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_and hf hstop hlIH hrIH
      | .bOr =>
        unfold emitExprToks at hf ⊢
        rw [len_infix_toks] at hf
        exact parseExpr_infix_or hf hstop hlIH hrIH
      | .bTake =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks] at hf
        obtain ⟨h12, hrF, hlF⟩ := parseAtom_prefix2_fuel hf
        have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
        rw [hk] at hrF hlF ⊢; rw [nat_add_sub_cancel] at hrF hlF
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc]
        have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "from" :: (wrapToks (emitExprToks l) ++ suf)) trivial (hrIH k _ hrF trivial)
        have hu2 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (hlIH k _ hlF trivial)
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ (Token.tWord "from" :: (wrapToks (emitExprToks l) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (a1, r1) =>
            match expectWord "from" r1 with
            | Except.error e => Except.error e
            | Except.ok r2 =>
              match parseUnaryAux (k + 3) r2 with
              | Except.error e => Except.error e
              | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bTake a2 a1, r3)) = Except.ok (Expr.eBin BinOp.bTake l r, suf)
        rw [hu1]; dsimp only; change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks l) ++ suf) with
          | Except.error e => Except.error e | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bTake a2 r, r3)) = _; rw [hu2]
      | .bMakePart =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks] at hf
        obtain ⟨h12, hlF, hrF⟩ := parseAtom_prefix2_fuel hf
        have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
        rw [hk] at hrF hlF ⊢; rw [nat_add_sub_cancel] at hrF hlF
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc]
        have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "over" :: (wrapToks (emitExprToks r) ++ suf)) trivial (hlIH k _ hlF trivial)
        have hu2 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (hrIH k _ hrF trivial)
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks l) ++ (Token.tWord "over" :: (wrapToks (emitExprToks r) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (a1, r1) =>
            match expectWord "over" r1 with
            | Except.error e => Except.error e
            | Except.ok r2 =>
              match parseUnaryAux (k + 3) r2 with
              | Except.error e => Except.error e
              | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bMakePart a1 a2, r3)) = Except.ok (Expr.eBin BinOp.bMakePart l r, suf)
        rw [hu1]; dsimp only; change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ suf) with
          | Except.error e => Except.error e | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bMakePart l a2, r3)) = _; rw [hu2]
      | .bMakeRatio =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks] at hf
        obtain ⟨h12, hlF, hrF⟩ := parseAtom_prefix2_fuel hf
        have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
        rw [hk] at hrF hlF ⊢; rw [nat_add_sub_cancel] at hrF hlF
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc]
        have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "over" :: (wrapToks (emitExprToks r) ++ suf)) trivial (hlIH k _ hlF trivial)
        have hu2 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (hrIH k _ hrF trivial)
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks l) ++ (Token.tWord "over" :: (wrapToks (emitExprToks r) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (a1, r1) =>
            match expectWord "over" r1 with
            | Except.error e => Except.error e
            | Except.ok r2 =>
              match parseUnaryAux (k + 3) r2 with
              | Except.error e => Except.error e
              | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bMakeRatio a1 a2, r3)) = Except.ok (Expr.eBin BinOp.bMakeRatio l r, suf)
        rw [hu1]; dsimp only; change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ suf) with
          | Except.error e => Except.error e | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bMakeRatio l a2, r3)) = _; rw [hu2]
      | .bTextHas =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks] at hf
        obtain ⟨h12, hlF, hrF⟩ := parseAtom_prefix2_fuel hf
        have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
        rw [hk] at hrF hlF ⊢; rw [nat_add_sub_cancel] at hrF hlF
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc]
        have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "at" :: (wrapToks (emitExprToks r) ++ suf)) trivial (hlIH k _ hlF trivial)
        have hu2 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (hrIH k _ hrF trivial)
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks l) ++ (Token.tWord "at" :: (wrapToks (emitExprToks r) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (a1, r1) =>
            match expectWord "at" r1 with
            | Except.error e => Except.error e
            | Except.ok r2 =>
              match parseUnaryAux (k + 3) r2 with
              | Except.error e => Except.error e
              | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bTextHas a1 a2, r3)) = Except.ok (Expr.eBin BinOp.bTextHas l r, suf)
        rw [hu1]; dsimp only; change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ suf) with
          | Except.error e => Except.error e | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bTextHas l a2, r3)) = _; rw [hu2]
      | .bCharCode =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks] at hf
        have hf' : 4 * (1 + ((emitExprToks l).length + 2) + 1 + ((emitExprToks r).length + 2)) + 10 ≤ fuel := by
          refine Nat.le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left 4 ?_) 10) hf
          exact Nat.add_le_add_right (Nat.add_le_add_right (Nat.add_le_add_right (by decide : 1 ≤ 2) _) _) _
        obtain ⟨h12, hlF, hrF⟩ := parseAtom_prefix2_fuel hf'
        have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
        rw [hk] at hrF hlF ⊢; rw [nat_add_sub_cancel] at hrF hlF
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc]
        have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "at" :: (wrapToks (emitExprToks r) ++ suf)) trivial (hlIH k _ hlF trivial)
        have hu2 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (hrIH k _ hrF trivial)
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks l) ++ (Token.tWord "at" :: (wrapToks (emitExprToks r) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (a1, r1) =>
            match expectWord "at" r1 with
            | Except.error e => Except.error e
            | Except.ok r2 =>
              match parseUnaryAux (k + 3) r2 with
              | Except.error e => Except.error e
              | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bCharCode a1 a2, r3)) = Except.ok (Expr.eBin BinOp.bCharCode l r, suf)
        rw [hu1]; dsimp only; change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ suf) with
          | Except.error e => Except.error e | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bCharCode l a2, r3)) = _; rw [hu2]
      | .bListHas =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks] at hf
        obtain ⟨h12, hlF, hrF⟩ := parseAtom_prefix2_fuel hf
        have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
        rw [hk] at hrF hlF ⊢; rw [nat_add_sub_cancel] at hrF hlF
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc]
        have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "at" :: (wrapToks (emitExprToks r) ++ suf)) trivial (hlIH k _ hlF trivial)
        have hu2 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (hrIH k _ hrF trivial)
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks l) ++ (Token.tWord "at" :: (wrapToks (emitExprToks r) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (a1, r1) =>
            match expectWord "at" r1 with
            | Except.error e => Except.error e
            | Except.ok r2 =>
              match parseUnaryAux (k + 3) r2 with
              | Except.error e => Except.error e
              | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bListHas a1 a2, r3)) = Except.ok (Expr.eBin BinOp.bListHas l r, suf)
        rw [hu1]; dsimp only; change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ suf) with
          | Except.error e => Except.error e | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bListHas l a2, r3)) = _; rw [hu2]
      | .bListGet =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks] at hf
        obtain ⟨h12, hrF, hlF⟩ := parseAtom_prefix2_fuel hf
        have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
        rw [hk] at hrF hlF ⊢; rw [nat_add_sub_cancel] at hrF hlF
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc]
        have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "of" :: (wrapToks (emitExprToks l) ++ suf)) trivial (hrIH k _ hrF trivial)
        have hu2 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (hlIH k _ hlF trivial)
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ (Token.tWord "of" :: (wrapToks (emitExprToks l) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (a1, r1) =>
            match expectWord "of" r1 with
            | Except.error e => Except.error e
            | Except.ok r2 =>
              match parseUnaryAux (k + 3) r2 with
              | Except.error e => Except.error e
              | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bListGet a2 a1, r3)) = Except.ok (Expr.eBin BinOp.bListGet l r, suf)
        rw [hu1]; dsimp only; change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks l) ++ suf) with
          | Except.error e => Except.error e | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bListGet a2 r, r3)) = _; rw [hu2]
      | .bListPush =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks] at hf
        obtain ⟨h12, hlF, hrF⟩ := parseAtom_prefix2_fuel hf
        have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
        rw [hk] at hrF hlF ⊢; rw [nat_add_sub_cancel] at hrF hlF
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc]
        have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "with" :: (wrapToks (emitExprToks r) ++ suf)) trivial (hlIH k _ hlF trivial)
        have hu2 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (hrIH k _ hrF trivial)
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks l) ++ (Token.tWord "with" :: (wrapToks (emitExprToks r) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (a1, r1) =>
            match expectWord "with" r1 with
            | Except.error e => Except.error e
            | Except.ok r2 =>
              match parseUnaryAux (k + 3) r2 with
              | Except.error e => Except.error e
              | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bListPush a1 a2, r3)) = Except.ok (Expr.eBin BinOp.bListPush l r, suf)
        rw [hu1]; dsimp only; change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ suf) with
          | Except.error e => Except.error e | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bListPush l a2, r3)) = _; rw [hu2]
      | .bListPrepend =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks] at hf
        obtain ⟨h12, hlF, hrF⟩ := parseAtom_prefix2_fuel hf
        have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
        rw [hk] at hrF hlF ⊢; rw [nat_add_sub_cancel] at hrF hlF
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc]
        have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "with" :: (wrapToks (emitExprToks r) ++ suf)) trivial (hlIH k _ hlF trivial)
        have hu2 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (hrIH k _ hrF trivial)
        change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks l) ++ (Token.tWord "with" :: (wrapToks (emitExprToks r) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (a1, r1) =>
            match expectWord "with" r1 with
            | Except.error e => Except.error e
            | Except.ok r2 =>
              match parseUnaryAux (k + 3) r2 with
              | Except.error e => Except.error e
              | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bListPrepend a1 a2, r3)) = Except.ok (Expr.eBin BinOp.bListPrepend l r, suf)
        rw [hu1]; dsimp only; change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks r) ++ suf) with
          | Except.error e => Except.error e | Except.ok (a2, r3) => Except.ok (Expr.eBin BinOp.bListPrepend l a2, r3)) = _; rw [hu2]
    | .eListSet xs pos v =>
      unfold emitExprToks at hf ⊢
      rw [lenAppend, lenAppend, lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks, len_wrapToks] at hf
      have h12 : 12 ≤ fuel := by
        have hpos : 1 ≤ 1 + ((emitExprToks xs).length + 2) + 1 + ((emitExprToks pos).length + 2) + 1 + ((emitExprToks v).length + 2) :=
          Nat.le_trans (Nat.le_add_right 1 _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))))
        exact Nat.le_trans (by decide : 12 ≤ 4 * 1 + 10) (Nat.le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left 4 hpos) 10) hf)
      have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
      rw [hk] at hf ⊢
      have hxsF : 4 * (emitExprToks xs).length + 10 ≤ k := by
        have hstep : 4 * (emitExprToks xs).length + 22 ≤ k + 12 := by
          have : (emitExprToks xs).length + 3 ≤ 1 + ((emitExprToks xs).length + 2) + 1 + ((emitExprToks pos).length + 2) + 1 + ((emitExprToks v).length + 2) := by
            have h0 : 1 + ((emitExprToks xs).length + 2) = (emitExprToks xs).length + 3 := by rw [Nat.add_comm 1, Nat.add_assoc]
            rw [← h0]; exact Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)))
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 this) 10
          rw [Nat.mul_add] at h4
          exact Nat.le_trans h4 hf
        have h12' : (4 * (emitExprToks xs).length + 10) + 12 ≤ k + 12 := by rw [Nat.add_assoc]; exact hstep
        exact nat_le_of_add_le_add_right h12'
      have hposF : 4 * (emitExprToks pos).length + 10 ≤ k := by
        have hstep : 4 * (emitExprToks pos).length + 22 ≤ k + 12 := by
          have : (emitExprToks pos).length + 3 ≤ 1 + ((emitExprToks xs).length + 2) + 1 + ((emitExprToks pos).length + 2) + 1 + ((emitExprToks v).length + 2) := by
            have h0 : 1 + ((emitExprToks pos).length + 2) = (emitExprToks pos).length + 3 := by rw [Nat.add_comm 1, Nat.add_assoc]
            rw [← h0]
            have h1 : 1 + ((emitExprToks pos).length + 2) ≤ (1 + ((emitExprToks xs).length + 2) + 1) + ((emitExprToks pos).length + 2) :=
              Nat.add_le_add_right (Nat.le_add_left 1 _) _
            exact Nat.le_trans h1 (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 this) 10
          rw [Nat.mul_add] at h4
          exact Nat.le_trans h4 hf
        have h12' : (4 * (emitExprToks pos).length + 10) + 12 ≤ k + 12 := by rw [Nat.add_assoc]; exact hstep
        exact nat_le_of_add_le_add_right h12'
      have hvF : 4 * (emitExprToks v).length + 10 ≤ k := by
        have hstep : 4 * (emitExprToks v).length + 22 ≤ k + 12 := by
          have : (emitExprToks v).length + 3 ≤ 1 + ((emitExprToks xs).length + 2) + 1 + ((emitExprToks pos).length + 2) + 1 + ((emitExprToks v).length + 2) := by
            have h0 : 1 + ((emitExprToks v).length + 2) = (emitExprToks v).length + 3 := by rw [Nat.add_comm 1, Nat.add_assoc]
            rw [← h0]
            exact Nat.add_le_add_right (Nat.le_add_left 1 _) _
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 this) 10
          rw [Nat.mul_add] at h4
          exact Nat.le_trans h4 hf
        have h12' : (4 * (emitExprToks v).length + 10) + 12 ≤ k + 12 := by rw [Nat.add_assoc]; exact hstep
        exact nat_le_of_add_le_add_right h12'
      refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
      have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
      rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc]
      have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "at" :: (wrapToks (emitExprToks pos) ++ (Token.tWord "to" :: (wrapToks (emitExprToks v) ++ suf)))) trivial (parseExprAux_emit xs hwf.1 k _ hxsF trivial)
      have hu2 := parseUnary_wrap_k3 (suf := Token.tWord "to" :: (wrapToks (emitExprToks v) ++ suf)) trivial (parseExprAux_emit pos hwf.2.1 k _ hposF trivial)
      have hu3 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (parseExprAux_emit v hwf.2.2 k _ hvF trivial)
      change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks xs) ++ (Token.tWord "at" :: (wrapToks (emitExprToks pos) ++ (Token.tWord "to" :: (wrapToks (emitExprToks v) ++ suf))))) with
        | Except.error e => Except.error e
        | Except.ok (a1, r1) => (match expectWord "at" r1 with
          | Except.error e => Except.error e
          | Except.ok r2 => (match parseUnaryAux (k + 3) r2 with
            | Except.error e => Except.error e
            | Except.ok (a2, r3) => (match expectWord "to" r3 with
              | Except.error e => Except.error e
              | Except.ok r4 => (match parseUnaryAux (k + 3) r4 with
                | Except.error e => Except.error e
                | Except.ok (a3, r5) => Except.ok (Expr.eListSet a1 a2 a3, r5)))))) = _
      rw [hu1]; dsimp only
      change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks pos) ++ (Token.tWord "to" :: (wrapToks (emitExprToks v) ++ suf))) with
        | Except.error e => Except.error e
        | Except.ok (a2, r3) => (match expectWord "to" r3 with
          | Except.error e => Except.error e
          | Except.ok r4 => (match parseUnaryAux (k + 3) r4 with
            | Except.error e => Except.error e
            | Except.ok (a3, r5) => Except.ok (Expr.eListSet xs a2 a3, r5)))) = _
      rw [hu2]; dsimp only
      change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks v) ++ suf) with
        | Except.error e => Except.error e | Except.ok (a3, r5) => Except.ok (Expr.eListSet xs pos a3, r5)) = _
      rw [hu3]
    | .eTextSlice txt st ln =>
      unfold emitExprToks at hf ⊢
      rw [lenAppend, lenAppend, lenAppend, lenAppend, lenAppend, len_wrapToks, len_wrapToks, len_wrapToks] at hf
      have h12 : 12 ≤ fuel := by
        have hpos : 1 ≤ 2 + ((emitExprToks txt).length + 2) + 1 + ((emitExprToks st).length + 2) + 1 + ((emitExprToks ln).length + 2) :=
          Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_trans (Nat.le_add_right 2 _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)))))
        exact Nat.le_trans (by decide : 12 ≤ 4 * 1 + 10) (Nat.le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left 4 hpos) 10) hf)
      have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
      rw [hk] at hf ⊢
      have htxtF : 4 * (emitExprToks txt).length + 10 ≤ k := by
        have hstep : 4 * (emitExprToks txt).length + 22 ≤ k + 12 := by
          have : (emitExprToks txt).length + 3 ≤ 2 + ((emitExprToks txt).length + 2) + 1 + ((emitExprToks st).length + 2) + 1 + ((emitExprToks ln).length + 2) := by
            have h0 : 1 + ((emitExprToks txt).length + 2) = (emitExprToks txt).length + 3 := by rw [Nat.add_comm 1, Nat.add_assoc]
            rw [← h0]
            exact Nat.le_trans (Nat.add_le_add_right (by decide : 1 ≤ 2) _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))))
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 this) 10
          rw [Nat.mul_add] at h4; exact Nat.le_trans h4 hf
        have h12' : (4 * (emitExprToks txt).length + 10) + 12 ≤ k + 12 := by rw [Nat.add_assoc]; exact hstep
        exact nat_le_of_add_le_add_right h12'
      have hstF : 4 * (emitExprToks st).length + 10 ≤ k := by
        have hstep : 4 * (emitExprToks st).length + 22 ≤ k + 12 := by
          have : (emitExprToks st).length + 3 ≤ 2 + ((emitExprToks txt).length + 2) + 1 + ((emitExprToks st).length + 2) + 1 + ((emitExprToks ln).length + 2) := by
            have h0 : 1 + ((emitExprToks st).length + 2) = (emitExprToks st).length + 3 := by rw [Nat.add_comm 1, Nat.add_assoc]
            rw [← h0]
            exact Nat.le_trans (Nat.add_le_add_right (Nat.le_add_left 1 _) _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 this) 10
          rw [Nat.mul_add] at h4; exact Nat.le_trans h4 hf
        have h12' : (4 * (emitExprToks st).length + 10) + 12 ≤ k + 12 := by rw [Nat.add_assoc]; exact hstep
        exact nat_le_of_add_le_add_right h12'
      have hlnF : 4 * (emitExprToks ln).length + 10 ≤ k := by
        have hstep : 4 * (emitExprToks ln).length + 22 ≤ k + 12 := by
          have : (emitExprToks ln).length + 3 ≤ 2 + ((emitExprToks txt).length + 2) + 1 + ((emitExprToks st).length + 2) + 1 + ((emitExprToks ln).length + 2) := by
            have h0 : 1 + ((emitExprToks ln).length + 2) = (emitExprToks ln).length + 3 := by rw [Nat.add_comm 1, Nat.add_assoc]
            rw [← h0]
            exact Nat.add_le_add_right (Nat.le_add_left 1 _) _
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 this) 10
          rw [Nat.mul_add] at h4; exact Nat.le_trans h4 hf
        have h12' : (4 * (emitExprToks ln).length + 10) + 12 ≤ k + 12 := by rw [Nat.add_assoc]; exact hstep
        exact nat_le_of_add_le_add_right h12'
      refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
      have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
      rw [hsub, listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc, listAppendAssoc]
      have hu1 := parseUnary_wrap_k3 (suf := Token.tWord "from" :: (wrapToks (emitExprToks st) ++ (Token.tWord "for" :: (wrapToks (emitExprToks ln) ++ suf)))) trivial (parseExprAux_emit txt hwf.1 k _ htxtF trivial)
      have hu2 := parseUnary_wrap_k3 (suf := Token.tWord "for" :: (wrapToks (emitExprToks ln) ++ suf)) trivial (parseExprAux_emit st hwf.2.1 k _ hstF trivial)
      have hu3 := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (parseExprAux_emit ln hwf.2.2 k _ hlnF trivial)
      change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks txt) ++ (Token.tWord "from" :: (wrapToks (emitExprToks st) ++ (Token.tWord "for" :: (wrapToks (emitExprToks ln) ++ suf))))) with
        | Except.error e => Except.error e
        | Except.ok (a1, r1) => (match expectWord "from" r1 with
          | Except.error e => Except.error e
          | Except.ok r2 => (match parseUnaryAux (k + 3) r2 with
            | Except.error e => Except.error e
            | Except.ok (a2, r3) => (match expectWord "for" r3 with
              | Except.error e => Except.error e
              | Except.ok r4 => (match parseUnaryAux (k + 3) r4 with
                | Except.error e => Except.error e
                | Except.ok (a3, r5) => Except.ok (Expr.eTextSlice a1 a2 a3, r5)))))) = _
      rw [hu1]; dsimp only
      change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks st) ++ (Token.tWord "for" :: (wrapToks (emitExprToks ln) ++ suf))) with
        | Except.error e => Except.error e
        | Except.ok (a2, r3) => (match expectWord "for" r3 with
          | Except.error e => Except.error e
          | Except.ok r4 => (match parseUnaryAux (k + 3) r4 with
            | Except.error e => Except.error e
            | Except.ok (a3, r5) => Except.ok (Expr.eTextSlice txt a2 a3, r5)))) = _
      rw [hu2]; dsimp only
      change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks ln) ++ suf) with
        | Except.error e => Except.error e | Except.ok (a3, r5) => Except.ok (Expr.eTextSlice txt st a3, r5)) = _
      rw [hu3]
    | .eRecord rname fields =>
      unfold emitExprToks at hf ⊢
      rw [lenAppend] at hf
      have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 26) (by
        change 4 * (4 + (joinTokLists [Token.tComma] (emitRecordFieldsToks fields)).length) + 10 ≤ fuel at hf
        rw [Nat.mul_add, Nat.add_comm (4 * 4), Nat.add_assoc] at hf
        exact nat_le_of_add_left hf)
      have ⟨k, hk⟩ : ∃ k, fuel = k + 9 := ⟨fuel - 9, (nat_sub_add_cancel h9).symm⟩
      rw [hk] at hf ⊢
      have hfsFuel : 4 * (joinTokLists [Token.tComma] (emitRecordFieldsToks fields)).length + 10 ≤ k := by
        change 4 * (4 + (joinTokLists [Token.tComma] (emitRecordFieldsToks fields)).length) + 10 ≤ k + 9 at hf
        rw [Nat.mul_add] at hf
        have hstep : 4 * (joinTokLists [Token.tComma] (emitRecordFieldsToks fields)).length + 10 + 9 ≤ k + 9 := by
          have h1 : 4 * 4 + 4 * (joinTokLists [Token.tComma] (emitRecordFieldsToks fields)).length + 10 =
              4 * (joinTokLists [Token.tComma] (emitRecordFieldsToks fields)).length + 10 + 16 := by
            rw [Nat.add_comm (4 * 4), Nat.add_assoc, Nat.add_comm (4 * 4) 10, ← Nat.add_assoc]
          rw [h1] at hf
          exact Nat.le_trans (Nat.add_le_add_left (by decide : 9 ≤ 16) _) hf
        exact nat_le_of_add_le_add_right hstep
      refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
      have hsub : k + 9 - 8 = k + 1 := by change (k + 1) + 8 - 8 = k + 1; exact nat_add_sub_cancel _ 8
      rw [hsub, listAppendAssoc]
      change (match parseRecordArgs k (joinTokLists [Token.tComma] (emitRecordFieldsToks fields) ++ suf) [] with
        | Except.error e => Except.error e
        | Except.ok (fargs, r4) => Except.ok (Expr.eRecord rname fargs, r4)) = Except.ok (Expr.eRecord rname fields, suf)
      rw [parseRecordArgs_emit fields hwf.2.1 hwf.2.2 k suf [] hfsFuel hstop]
      rfl
    | .eField target fname =>
      unfold emitExprToks at hf ⊢
      rw [lenAppend, len_wrapToks] at hf
      have h12 : 12 ≤ fuel := by
        change 4 * (3 + ((emitExprToks target).length + 2)) + 10 ≤ fuel at hf
        rw [Nat.mul_add, Nat.mul_add, Nat.add_comm (4 * 3), Nat.add_assoc] at hf
        exact Nat.le_trans (by decide : 12 ≤ 4 * 3 + 10) (nat_le_of_add_left hf)
      have ⟨k, hk⟩ : ∃ k, fuel = k + 12 := ⟨fuel - 12, (nat_sub_add_cancel h12).symm⟩
      rw [hk] at hf ⊢
      have htFuel : 4 * (emitExprToks target).length + 10 ≤ k := by
        change 4 * (3 + ((emitExprToks target).length + 2)) + 10 ≤ k + 12 at hf
        rw [Nat.mul_add, Nat.mul_add] at hf
        have hstep : 4 * (emitExprToks target).length + 10 + 12 ≤ k + 12 := by
          have h1 : 4 * 3 + (4 * (emitExprToks target).length + 4 * 2) + 10 = 4 * (emitExprToks target).length + 10 + 20 := by
            rw [Nat.add_comm (4 * 3), Nat.add_assoc (4 * _), Nat.add_assoc (4 * _), Nat.add_comm (4 * 2 + 4 * 3) 10, ← Nat.add_assoc]
          rw [h1] at hf
          exact Nat.le_trans (Nat.add_le_add_left (by decide : 12 ≤ 20) _) hf
        exact nat_le_of_add_le_add_right hstep
      refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
      have hsub : k + 12 - 8 = k + 4 := by change (k + 4) + 8 - 8 = k + 4; exact nat_add_sub_cancel _ 8
      rw [hsub, listAppendAssoc]
      have hu := parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (parseExprAux_emit target hwf.2 k _ htFuel trivial)
      change (match parseUnaryAux (k + 3) (wrapToks (emitExprToks target) ++ suf) with
        | Except.error e => Except.error e
        | Except.ok (t, r3) => Except.ok (Expr.eField t fname, r3)) = _
      rw [hu]
    | .eChoice cname vname args =>
      match args with
      | [] =>
        refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 22) hf) hstop (by rfl) ?_
        have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
          have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 22) hf
          have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
          have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
        rw [hk]
        unfold emitExprToks parseAtomAux; dsimp only
        cases suf with
        | nil => exact False.elim hstop
        | cons t _ => cases t <;> first | rfl | exact False.elim hstop
      | a :: arest =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend] at hf
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 26) (by
          change 4 * (4 + (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length) + 10 ≤ fuel at hf
          rw [Nat.mul_add] at hf
          rw [Nat.add_comm (4 * _) (4 * _), Nat.add_assoc] at hf
          exact nat_le_of_add_left hf)
        have ⟨k, hk⟩ : ∃ k, fuel = k + 9 := ⟨fuel - 9, (nat_sub_add_cancel h9).symm⟩
        rw [hk] at hf ⊢
        have haFuel : 4 * (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length + 10 ≤ k := by
          change 4 * (4 + (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length) + 10 ≤ k + 9 at hf
          rw [Nat.mul_add] at hf
          have h1 : 4 * 4 + 4 * (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length + 10 =
              4 * (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length + 10 + 16 := by
            rw [Nat.add_comm (4 * 4), Nat.add_assoc, Nat.add_comm (4 * 4) 10, ← Nat.add_assoc]
          rw [h1] at hf
          exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 9 ≤ 16) _) hf)
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 9 - 8 = k + 1 := by change (k + 1) + 8 - 8 = k + 1; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc]
        change (match parseAndExprList k (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest)) ++ suf) [] with
          | Except.error e => Except.error e
          | Except.ok (args, r4) => Except.ok (Expr.eChoice cname vname args, r4)) = Except.ok (Expr.eChoice cname vname (a :: arest), suf)
        rw [parseAndExprList_emit (a :: arest) (by intro h; cases h) hwf.2.2 k suf [] haFuel hstop]
        rfl
    | .eCall fname args =>
      match args with
      | [] =>
        refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 18) hf) hstop (by rfl) ?_
        have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
          have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 18) hf
          have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
          have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
        rw [hk]
        unfold emitExprToks parseAtomAux; dsimp only
        cases suf with
        | nil => exact False.elim hstop
        | cons t _ => cases t <;> first | rfl | exact False.elim hstop
      | a :: arest =>
        unfold emitExprToks at hf ⊢
        rw [lenAppend] at hf
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 22) (by
          change 4 * (3 + (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length) + 10 ≤ fuel at hf
          rw [Nat.mul_add] at hf
          rw [Nat.add_comm (4 * _) (4 * _), Nat.add_assoc] at hf
          exact nat_le_of_add_left hf)
        have ⟨k, hk⟩ : ∃ k, fuel = k + 9 := ⟨fuel - 9, (nat_sub_add_cancel h9).symm⟩
        rw [hk] at hf ⊢
        have haFuel : 4 * (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length + 10 ≤ k := by
          change 4 * (3 + (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length) + 10 ≤ k + 9 at hf
          rw [Nat.mul_add] at hf
          have h1 : 4 * 3 + 4 * (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length + 10 =
              4 * (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest))).length + 10 + 12 := by
            rw [Nat.add_comm (4 * 3), Nat.add_assoc, Nat.add_comm (4 * 3) 10, ← Nat.add_assoc]
          rw [h1] at hf
          exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 9 ≤ 12) _) hf)
        refine parseExpr_from_atom (nat_le_add_const k (by decide)) hstop (by rfl) ?_
        have hsub : k + 9 - 8 = k + 1 := by change (k + 1) + 8 - 8 = k + 1; exact nat_add_sub_cancel _ 8
        rw [hsub, listAppendAssoc]
        change (match parseAndExprList k (joinTokLists [Token.tWord "and"] (emitExprArgsToks (a :: arest)) ++ suf) [] with
          | Except.error e => Except.error e
          | Except.ok (args, r3) => Except.ok (Expr.eCall fname args, r3)) = Except.ok (Expr.eCall fname (a :: arest), suf)
        rw [parseAndExprList_emit (a :: arest) (by intro h; cases h) hwf.2 k suf [] haFuel hstop]
        rfl
    | .eReadLine =>
      refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 14) hf) hstop (by rfl) ?_
      have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 14) hf
        have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
        have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
      rw [hk]; rfl
    | .eReadSource =>
      refine parseExpr_from_atom (Nat.le_trans (by decide : 8 ≤ 14) hf) hstop (by rfl) ?_
      have ⟨k, hk⟩ : ∃ k, fuel - 8 = k + 1 := ⟨fuel - 9, by
        have h9 : 9 ≤ fuel := Nat.le_trans (by decide : 9 ≤ 14) hf
        have h2 : (fuel - 9 + 1) + 8 = fuel := by rw [Nat.add_assoc]; exact nat_sub_add_cancel h9
        have h3 := congrArg (fun n => n - 8) h2; rw [nat_add_sub_cancel] at h3; exact h3.symm⟩
      rw [hk]; rfl

  private theorem parseAndExprList_emit (es : List Expr) (hne : es ≠ []) (hwf : WellFormedExprList es)
      (fuel : Nat) (suf : List Token) (acc : List Expr)
      (hf : 4 * (joinTokLists [Token.tWord "and"] (emitExprArgsToks es)).length + 10 ≤ fuel)
      (hstop : StopExprTok suf) :
      parseAndExprList fuel (joinTokLists [Token.tWord "and"] (emitExprArgsToks es) ++ suf) acc =
        .ok (acc.reverse ++ es, suf) := by
    match es with
    | [] => exact False.elim (hne rfl)
    | e :: rest =>
      match rest with
      | [] =>
        have h4 : 4 ≤ fuel := Nat.le_trans (by decide : 4 ≤ 18) (by
          change 4 * (wrapToks (emitExprToks e)).length + 10 ≤ fuel at hf
          rw [len_wrapToks, Nat.mul_add] at hf
          rw [Nat.add_assoc] at hf
          exact nat_le_of_add_left hf)
        have ⟨k, hk⟩ : ∃ k, fuel = k + 4 := ⟨fuel - 4, (nat_sub_add_cancel h4).symm⟩
        rw [hk] at hf ⊢
        have heFuel : 4 * (emitExprToks e).length + 10 ≤ k := by
          change 4 * (wrapToks (emitExprToks e)).length + 10 ≤ k + 4 at hf
          rw [len_wrapToks, Nat.mul_add] at hf
          have h1 : 4 * (emitExprToks e).length + 4 * 2 + 10 = 4 * (emitExprToks e).length + 10 + 8 := by
            rw [Nat.add_assoc, Nat.add_comm (4 * 2) 10, ← Nat.add_assoc]
          rw [h1] at hf
          exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 4 ≤ 8) _) hf)
        change parseAndExprList (k + 4) (wrapToks (emitExprToks e) ++ suf) acc = .ok (acc.reverse ++ [e], suf)
        unfold parseAndExprList
        rw [parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (parseExprAux_emit e hwf.1 k _ heFuel trivial)]
        dsimp only
        rw [reverse_cons]
        cases suf with
        | nil => exact False.elim hstop
        | cons t _ => cases t <;> first | rfl | exact False.elim hstop
      | e2 :: er =>
        change 4 * (wrapToks (emitExprToks e) ++ [Token.tWord "and"] ++ joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: er))).length + 10 ≤ fuel at hf
        rw [lenAppend, lenAppend, len_wrapToks] at hf
        have h4 : 4 ≤ fuel := Nat.le_trans (by decide : 4 ≤ 22) (by
          have : 3 ≤ (emitExprToks e).length + 2 + 1 + (joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: er))).length := by
            rw [Nat.add_assoc (emitExprToks e).length 2 1]
            exact Nat.le_trans (Nat.le_add_left 3 (emitExprToks e).length) (Nat.le_add_right _ _)
          have hstep := Nat.add_le_add_right (Nat.mul_le_mul_left 4 this) 10
          exact Nat.le_trans hstep hf)
        have ⟨k, hk⟩ : ∃ k, fuel = k + 4 := ⟨fuel - 4, (nat_sub_add_cancel h4).symm⟩
        rw [hk] at hf ⊢
        have heFuel : 4 * (emitExprToks e).length + 10 ≤ k := by
          have hstep : 4 * (emitExprToks e).length + 10 + 4 ≤ k + 4 := by
            have hle : (emitExprToks e).length + 1 ≤ (emitExprToks e).length + 2 + 1 + (joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: er))).length := by
              rw [Nat.add_assoc (emitExprToks e).length 2 1]
              exact Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 3) _) (Nat.le_add_right _ _)
            have h4' := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 10
            rw [Nat.mul_add] at h4'
            rw [Nat.add_assoc, Nat.add_comm 10 4, ← Nat.add_assoc]
            exact Nat.le_trans h4' hf
          exact nat_le_of_add_le_add_right hstep
        have hrestFuel : 4 * (joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: er))).length + 10 ≤ k + 3 := by
          have hstep : 4 * (joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: er))).length + 10 + 1 ≤ k + 4 := by
            have hle : (joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: er))).length + 1 ≤
                (emitExprToks e).length + 2 + 1 + (joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: er))).length := by
              rw [Nat.add_comm]
              exact Nat.add_le_add_right (Nat.le_add_left 1 _) _
            have h4' := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 10
            rw [Nat.mul_add] at h4'
            exact Nat.le_trans (by rw [Nat.add_assoc, Nat.add_comm 10 1, ← Nat.add_assoc]; exact Nat.add_le_add_right (Nat.add_le_add_left (by decide : 1 ≤ 4 * 1) _) 10) (Nat.le_trans h4' hf)
          exact nat_le_of_add_le_add_right hstep
        change parseAndExprList (k + 4) ((wrapToks (emitExprToks e) ++ [Token.tWord "and"] ++ joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: er))) ++ suf) acc =
          .ok (acc.reverse ++ (e :: e2 :: er), suf)
        rw [listAppendAssoc, listAppendAssoc]
        dsimp only [List.cons_append, List.nil_append]
        unfold parseAndExprList
        rw [parseUnary_wrap_k3 (suf := Token.tWord "and" :: (joinTokLists [Token.tWord "and"] (emitExprArgsToks (e2 :: er)) ++ suf)) trivial (parseExprAux_emit e hwf.1 k _ heFuel trivial)]
        dsimp only
        rw [parseAndExprList_emit (e2 :: er) (by intro h; cases h) hwf.2 (k + 3) suf (e :: acc) hrestFuel hstop]
        rw [reverse_cons, listAppendAssoc]
        rfl

  private theorem parseRecordArgs_emit (fs : List (String × Expr)) (hne : fs ≠ []) (hwf : WellFormedRecordFields fs)
      (fuel : Nat) (suf : List Token) (acc : List (String × Expr))
      (hf : 4 * (joinTokLists [Token.tComma] (emitRecordFieldsToks fs)).length + 10 ≤ fuel)
      (hstop : StopExprTok suf) :
      parseRecordArgs fuel (joinTokLists [Token.tComma] (emitRecordFieldsToks fs) ++ suf) acc =
        .ok (acc.reverse ++ fs, suf) := by
    match fs with
    | [] => exact False.elim (hne rfl)
    | (fn1, fe1) :: rest =>
      match rest with
      | [] =>
        have h4 : 4 ≤ fuel := Nat.le_trans (by decide : 4 ≤ 22) (by
          change 4 * ([Token.tWord fn1] ++ wrapToks (emitExprToks fe1)).length + 10 ≤ fuel at hf
          rw [lenAppend, len_wrapToks, Nat.mul_add, Nat.mul_add] at hf
          have hle : 22 ≤ 4 * 1 + (4 * (emitExprToks fe1).length + 4 * 2) + 10 := by
            rw [Nat.add_comm (4 * (emitExprToks fe1).length) (4 * 2), ← Nat.add_assoc (4 * 1) (4 * 2)]
            rw [Nat.add_comm (4 * 1 + 4 * 2), Nat.add_assoc]
            exact Nat.le_add_left 22 _
          exact Nat.le_trans hle hf)
        have ⟨k, hk⟩ : ∃ k, fuel = k + 4 := ⟨fuel - 4, (nat_sub_add_cancel h4).symm⟩
        rw [hk] at hf ⊢
        have heFuel : 4 * (emitExprToks fe1).length + 10 ≤ k := by
          change 4 * ([Token.tWord fn1] ++ wrapToks (emitExprToks fe1)).length + 10 ≤ k + 4 at hf
          rw [lenAppend, len_wrapToks] at hf
          have hle : (emitExprToks fe1).length + 1 ≤ 1 + ((emitExprToks fe1).length + 2) := by
            rw [Nat.add_comm 1, Nat.add_assoc]; exact Nat.add_le_add_left (by decide : 1 ≤ 3) _
          have h4' := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 10
          rw [Nat.mul_add] at h4'
          have hstep : 4 * (emitExprToks fe1).length + 10 + 4 ≤ k + 4 := by
            rw [Nat.add_assoc, Nat.add_comm 10 4, ← Nat.add_assoc]
            exact Nat.le_trans h4' hf
          exact nat_le_of_add_le_add_right hstep
        change parseRecordArgs (k + 4) (([Token.tWord fn1] ++ wrapToks (emitExprToks fe1)) ++ suf) acc = .ok (acc.reverse ++ [(fn1, fe1)], suf)
        rw [listAppendAssoc]
        dsimp only [List.cons_append, List.nil_append]
        unfold parseRecordArgs
        dsimp only [expectIdent]
        rw [parseUnary_wrap_k3 (suf := suf) (stopExpr_noApos hstop) (parseExprAux_emit fe1 hwf.2.1 k _ heFuel trivial)]
        dsimp only
        rw [reverse_cons]
        cases suf with
        | nil => exact False.elim hstop
        | cons t _ => cases t <;> first | rfl | exact False.elim hstop
      | (fn2, fe2) :: fr =>
        change 4 * (([Token.tWord fn1] ++ wrapToks (emitExprToks fe1)) ++ [Token.tComma] ++ joinTokLists [Token.tComma] (emitRecordFieldsToks ((fn2, fe2) :: fr))).length + 10 ≤ fuel at hf
        rw [lenAppend, lenAppend, lenAppend, len_wrapToks] at hf
        have h4 : 4 ≤ fuel := Nat.le_trans (by decide : 4 ≤ 26) (by
          have : 4 ≤ 1 + ((emitExprToks fe1).length + 2) + 1 + (joinTokLists [Token.tComma] (emitRecordFieldsToks ((fn2, fe2) :: fr))).length := by
            have h0 : 1 + ((emitExprToks fe1).length + 2) + 1 = (emitExprToks fe1).length + 4 := by
              rw [Nat.add_comm 1, Nat.add_assoc, Nat.add_assoc]
            rw [h0]
            exact Nat.le_trans (Nat.le_add_left 4 _) (Nat.le_add_right _ _)
          exact Nat.le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left 4 this) 10) hf)
        have ⟨k, hk⟩ : ∃ k, fuel = k + 4 := ⟨fuel - 4, (nat_sub_add_cancel h4).symm⟩
        rw [hk] at hf ⊢
        have heFuel : 4 * (emitExprToks fe1).length + 10 ≤ k := by
          have hle : (emitExprToks fe1).length + 1 ≤ 1 + ((emitExprToks fe1).length + 2) + 1 + (joinTokLists [Token.tComma] (emitRecordFieldsToks ((fn2, fe2) :: fr))).length := by
            have h0 : 1 + ((emitExprToks fe1).length + 2) + 1 = (emitExprToks fe1).length + 4 := by
              rw [Nat.add_comm 1, Nat.add_assoc, Nat.add_assoc]
            rw [h0]
            exact Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 4) _) (Nat.le_add_right _ _)
          have h4' := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 10
          rw [Nat.mul_add] at h4'
          exact nat_le_of_add_le_add_right (by rw [Nat.add_assoc, Nat.add_comm 10 4, ← Nat.add_assoc]; exact Nat.le_trans h4' hf)
        have hrestFuel : 4 * (joinTokLists [Token.tComma] (emitRecordFieldsToks ((fn2, fe2) :: fr))).length + 10 ≤ k + 3 := by
          have hle : (joinTokLists [Token.tComma] (emitRecordFieldsToks ((fn2, fe2) :: fr))).length + 1 ≤
              1 + ((emitExprToks fe1).length + 2) + 1 + (joinTokLists [Token.tComma] (emitRecordFieldsToks ((fn2, fe2) :: fr))).length := by
            rw [Nat.add_comm]; exact Nat.add_le_add_right (Nat.le_add_left 1 _) _
          have h4' := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 10
          rw [Nat.mul_add] at h4'
          exact nat_le_of_add_le_add_right (Nat.le_trans (by rw [Nat.add_assoc, Nat.add_comm 10 1, ← Nat.add_assoc]; exact Nat.add_le_add_right (Nat.add_le_add_left (by decide : 1 ≤ 4 * 1) _) 10) (Nat.le_trans h4' hf))
        change parseRecordArgs (k + 4) ((([Token.tWord fn1] ++ wrapToks (emitExprToks fe1)) ++ [Token.tComma] ++ joinTokLists [Token.tComma] (emitRecordFieldsToks ((fn2, fe2) :: fr))) ++ suf) acc =
          .ok (acc.reverse ++ ((fn1, fe1) :: (fn2, fe2) :: fr), suf)
        rw [listAppendAssoc, listAppendAssoc, listAppendAssoc]
        dsimp only [List.cons_append, List.nil_append]
        unfold parseRecordArgs
        dsimp only [expectIdent]
        rw [parseUnary_wrap_k3 (suf := Token.tComma :: (joinTokLists [Token.tComma] (emitRecordFieldsToks ((fn2, fe2) :: fr)) ++ suf)) trivial (parseExprAux_emit fe1 hwf.2.1 k _ heFuel trivial)]
        dsimp only
        have hhead2 : ∃ restToks, joinTokLists [Token.tComma] (emitRecordFieldsToks ((fn2, fe2) :: fr)) ++ suf = .tWord fn2 :: restToks := by
          cases fr with
          | nil => exact ⟨wrapToks (emitExprToks fe2) ++ suf, rfl⟩
          | cons f3 fr3 =>
            refine ⟨wrapToks (emitExprToks fe2) ++ ([Token.tComma] ++ (joinTokLists [Token.tComma] (emitRecordFieldsToks (f3 :: fr3)) ++ suf)), ?_⟩
            change (([Token.tWord fn2] ++ wrapToks (emitExprToks fe2)) ++ [Token.tComma] ++ joinTokLists [Token.tComma] (emitRecordFieldsToks (f3 :: fr3))) ++ suf = _
            repeat rw [listAppendAssoc]
            rfl
        obtain ⟨rt, hrt⟩ := hhead2
        have hnotAnd : strEq fn2 "and" = false := not_strEq_of_not_keyword hwf.2.2.1.2 (w := "and") rfl
        have hrec := parseRecordArgs_emit ((fn2, fe2) :: fr) (by intro h; cases h) hwf.2.2 (k + 3) suf ((fn1, fe1) :: acc) hrestFuel hstop
        rw [hrt] at hrec ⊢
        dsimp only
        rw [hnotAnd, ite_false_eq]
        rw [hrec, reverse_cons, listAppendAssoc]
        rfl
end

private theorem parseBinderList_emit (bs : List String) (hne : bs ≠ []) (hwf : AllBindersWF bs) :
    ∀ fuel suf acc, bs.length ≤ fuel →
      IsDotHead suf →
      parseBinderList fuel (joinTokLists [Token.tWord "and"] (bs.map fun b => [.tWord b]) ++ suf) acc =
        .ok (acc.reverse ++ bs, suf) := by
  induction bs with
  | nil => exact False.elim (hne rfl)
  | cons b rest ih =>
    intro fuel suf acc hf hsuf
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ f =>
      cases rest with
      | nil =>
        change parseBinderList (f + 1) (.tWord b :: suf) acc = .ok (acc.reverse ++ [b], suf)
        unfold parseBinderList
        dsimp only [expectIdent]
        rw [reverse_cons]
        cases suf with
        | nil => exact False.elim hsuf
        | cons t _ => cases t <;> first | rfl | exact False.elim hsuf
      | cons b2 br =>
        change parseBinderList (f + 1) (.tWord b :: .tWord "and" :: (joinTokLists [Token.tWord "and"] ((b2 :: br).map fun x => [.tWord x]) ++ suf)) acc =
          .ok (acc.reverse ++ (b :: b2 :: br), suf)
        unfold parseBinderList
        change parseBinderList f (joinTokLists [Token.tWord "and"] ((b2 :: br).map fun b => [Token.tWord b]) ++ suf) (b :: acc) = _
        rw [ih (by intro h; cases h) hwf.2 f suf (b :: acc) (Nat.le_of_succ_le_succ hf) hsuf]
        rw [reverse_cons, listAppendAssoc]
        rfl

private theorem emitExprToks_len_pos (e : Expr) : 1 ≤ (emitExprToks e).length := by
  cases e with
  | eCount _ => exact Nat.le_refl 1
  | ePart _ => exact (by decide : 1 ≤ 4)
  | eRatio _ => exact (by decide : 1 ≤ 4)
  | eEmptyOne => exact Nat.le_refl 1
  | eBool b => cases b <;> exact Nat.le_refl 1
  | eText _ => exact Nat.le_refl 1
  | eEmptyList _ => unfold emitExprToks; rw [lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 3) (Nat.le_add_right 3 _)
  | eVar _ => exact Nat.le_refl 1
  | eUn op _ =>
    unfold emitExprToks; rw [lenAppend]
    have h1 : 1 ≤ (emitUnOpToks op).length := by cases op <;> decide
    exact Nat.le_trans h1 (Nat.le_add_right _ _)
  | eBin op _ _ =>
    cases op <;> (
      unfold emitExprToks
      try rw [len_wrapToks]
      try repeat rw [lenAppend]
      first
      | exact Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_add_left 2 _)
      | exact Nat.le_trans (Nat.le_add_right 1 _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))
      | exact Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_trans (Nat.le_add_right 2 _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))))
  | eListSet _ _ _ =>
    unfold emitExprToks; repeat rw [lenAppend]
    exact Nat.le_trans (Nat.le_add_right 1 _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))))
  | eTextSlice _ _ _ =>
    unfold emitExprToks; repeat rw [lenAppend]
    exact Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_trans (Nat.le_add_right 2 _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)))))
  | eRecord _ _ => unfold emitExprToks; rw [lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 4) (Nat.le_add_right 4 _)
  | eField _ _ => unfold emitExprToks; rw [lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 3) (Nat.le_add_right 3 _)
  | eChoice _ _ args =>
    cases args with
    | nil => exact (by decide : 1 ≤ 3)
    | cons _ _ => unfold emitExprToks; rw [lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 4) (Nat.le_add_right 4 _)
  | eCall _ args =>
    cases args with
    | nil => exact (by decide : 1 ≤ 2)
    | cons _ _ => unfold emitExprToks; rw [lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 3) (Nat.le_add_right 3 _)
  | eReadLine => exact Nat.le_refl 1
  | eReadSource => exact Nat.le_refl 1

private theorem emitStmtToks_len_ge3 (s : Stmt) : 3 ≤ (emitStmtToks s).length := by
  cases s with
  | sLet _ _ => unfold emitStmtToks; rw [lenAppend, lenAppend]; exact Nat.le_trans (Nat.le_add_right 3 _) (Nat.le_add_right _ _)
  | sSet _ _ => unfold emitStmtToks; rw [lenAppend, lenAppend]; exact Nat.le_trans (Nat.le_add_right 3 _) (Nat.le_add_right _ _)
  | sSay e =>
    unfold emitStmtToks; rw [lenAppend, lenAppend]
    change 3 ≤ 1 + (emitExprToks e).length + 1
    exact Nat.add_le_add_right (Nat.add_le_add_left (emitExprToks_len_pos e) 1) 1
  | sReturn _ =>
    unfold emitStmtToks; rw [lenAppend, lenAppend]
    change 3 ≤ 2 + (emitExprToks _).length + 1
    rw [Nat.add_right_comm]; exact Nat.le_add_right 3 _
  | sIf c tb eb =>
    cases eb with
    | nil =>
      change 3 ≤ ([Token.tWord "If"] ++ emitExprToks c ++ [Token.tDot] ++ emitStmtsToks tb ++ [Token.tWord "Done", Token.tDot]).length
      rw [lenAppend, lenAppend, lenAppend, lenAppend]
      exact Nat.le_trans (by decide : 3 ≤ 1 + 0 + 1 + 0 + 2)
        (Nat.add_le_add_right (Nat.add_le_add (Nat.add_le_add_right (Nat.add_le_add_left (Nat.zero_le _) 1) 1) (Nat.zero_le _)) 2)
    | cons e1 er =>
      change 3 ≤ ([Token.tWord "If"] ++ emitExprToks c ++ [Token.tDot] ++ emitStmtsToks tb ++ [Token.tWord "Otherwise", Token.tDot] ++ emitStmtsToks (e1 :: er) ++ [Token.tWord "Done", Token.tDot]).length
      rw [lenAppend, lenAppend, lenAppend, lenAppend, lenAppend, lenAppend]
      exact Nat.le_trans (by decide : 3 ≤ 1 + 0 + 1 + 0 + 2 + 0 + 2)
        (Nat.add_le_add_right (Nat.add_le_add (Nat.add_le_add_right (Nat.add_le_add (Nat.add_le_add_right (Nat.add_le_add_left (Nat.zero_le _) 1) 1) (Nat.zero_le _)) 2) (Nat.zero_le _)) 2)
  | sWhile c b =>
    change 3 ≤ ([Token.tWord "While"] ++ emitExprToks c ++ [Token.tDot] ++ emitStmtsToks b ++ [Token.tWord "Done", Token.tDot]).length
    rw [lenAppend, lenAppend, lenAppend, lenAppend]
    exact Nat.le_trans (by decide : 3 ≤ 1 + 0 + 1 + 0 + 2)
      (Nat.add_le_add_right (Nat.add_le_add (Nat.add_le_add_right (Nat.add_le_add_left (Nat.zero_le _) 1) 1) (Nat.zero_le _)) 2)
  | sCheck sc a =>
    change 3 ≤ ([Token.tWord "Check"] ++ emitExprToks sc ++ [Token.tDot] ++ emitCheckArmsToks a ++ [Token.tWord "Done", Token.tDot]).length
    rw [lenAppend, lenAppend, lenAppend, lenAppend]
    exact Nat.le_trans (by decide : 3 ≤ 1 + 0 + 1 + 0 + 2)
      (Nat.add_le_add_right (Nat.add_le_add (Nat.add_le_add_right (Nat.add_le_add_left (Nat.zero_le _) 1) 1) (Nat.zero_le _)) 2)

private theorem isBlockEndTok_stmt_false (s : Stmt) (suf : List Token) :
    isBlockEndTok (emitStmtToks s ++ suf) = false := by
  cases s with
  | sLet _ _ => rfl
  | sSet _ _ => rfl
  | sSay _ => rfl
  | sReturn _ => rfl
  | sIf _ _ eb => cases eb <;> rfl
  | sWhile _ _ => rfl
  | sCheck _ _ => rfl

mutual
  private theorem parseStmtAux_emit (s : Stmt) (hwf : WellFormedStmt s)
      (fuel : Nat) (suf : List Token)
      (hf : 4 * (emitStmtToks s).length + 12 ≤ fuel) :
      parseStmtAux fuel (emitStmtToks s ++ suf) = .ok (s, suf) := by
    have ⟨f, hfeq⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, (nat_sub_add_cancel (Nat.le_trans (by decide : 1 ≤ 12) (nat_le_of_add_left hf))).symm⟩
    rw [hfeq] at hf ⊢
    match s with
    | .sLet v e =>
      unfold emitStmtToks at hf ⊢
      rw [lenAppend, lenAppend] at hf
      have heFuel : 4 * (emitExprToks e).length + 10 ≤ f + 1 := by
        have hle : (emitExprToks e).length ≤ 3 + (emitExprToks e).length + 1 := Nat.le_trans (Nat.le_add_left _ 3) (Nat.le_add_right _ 1)
        exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 4 hle) (by decide : 10 ≤ 12)) hf
      rw [listAppendAssoc, listAppendAssoc]
      change (match parseExprAux (f + 1) (emitExprToks e ++ (Token.tDot :: suf)) with
        | Except.error e => Except.error e
        | Except.ok (val, r2) => (match expectDot r2 with
          | Except.error e => Except.error e
          | Except.ok r3 => Except.ok (Stmt.sLet v val, r3))) = _
      rw [parseExprAux_emit e hwf.2 (f + 1) (.tDot :: suf) heFuel trivial]; rfl
    | .sSet v e =>
      unfold emitStmtToks at hf ⊢
      rw [lenAppend, lenAppend] at hf
      have heFuel : 4 * (emitExprToks e).length + 10 ≤ f + 1 := by
        have hle : (emitExprToks e).length ≤ 3 + (emitExprToks e).length + 1 := Nat.le_trans (Nat.le_add_left _ 3) (Nat.le_add_right _ 1)
        exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 4 hle) (by decide : 10 ≤ 12)) hf
      rw [listAppendAssoc, listAppendAssoc]
      change (match parseExprAux (f + 1) (emitExprToks e ++ (Token.tDot :: suf)) with
        | Except.error e => Except.error e
        | Except.ok (val, r2) => (match expectDot r2 with
          | Except.error e => Except.error e
          | Except.ok r3 => Except.ok (Stmt.sSet v val, r3))) = _
      rw [parseExprAux_emit e hwf.2 (f + 1) (.tDot :: suf) heFuel trivial]; rfl
    | .sSay e =>
      unfold emitStmtToks at hf ⊢
      rw [lenAppend, lenAppend] at hf
      have heFuel : 4 * (emitExprToks e).length + 10 ≤ f + 1 := by
        have hle : (emitExprToks e).length ≤ 1 + (emitExprToks e).length + 1 := Nat.le_trans (Nat.le_add_left _ 1) (Nat.le_add_right _ 1)
        exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 4 hle) (by decide : 10 ≤ 12)) hf
      rw [listAppendAssoc, listAppendAssoc]
      change (match parseExprAux (f + 1) (emitExprToks e ++ (Token.tDot :: suf)) with
        | Except.error e => Except.error e
        | Except.ok (val, r1) => (match expectDot r1 with
          | Except.error e => Except.error e
          | Except.ok r2 => Except.ok (Stmt.sSay val, r2))) = _
      rw [parseExprAux_emit e hwf (f + 1) (.tDot :: suf) heFuel trivial]; rfl
    | .sReturn e =>
      unfold emitStmtToks at hf ⊢
      rw [lenAppend, lenAppend] at hf
      have heFuel : 4 * (emitExprToks e).length + 10 ≤ f + 1 := by
        have hle : (emitExprToks e).length ≤ 2 + (emitExprToks e).length + 1 := Nat.le_trans (Nat.le_add_left _ 2) (Nat.le_add_right _ 1)
        exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 4 hle) (by decide : 10 ≤ 12)) hf
      rw [listAppendAssoc, listAppendAssoc]
      change (match parseExprAux (f + 1) (emitExprToks e ++ (Token.tDot :: suf)) with
        | Except.error e => Except.error e
        | Except.ok (val, r2) => (match expectDot r2 with
          | Except.error e => Except.error e
          | Except.ok r3 => Except.ok (Stmt.sReturn val, r3))) = _
      rw [parseExprAux_emit e hwf (f + 1) (.tDot :: suf) heFuel trivial]; rfl
    | .sIf cond tb eb =>
      match eb with
      | [] =>
        unfold emitStmtToks at hf ⊢; dsimp only at hf ⊢
        repeat rw [lenAppend] at hf
        have hcFuel : 4 * (emitExprToks cond).length + 10 ≤ f + 1 := by
          have hle : (emitExprToks cond).length ≤ 1 + (emitExprToks cond).length + 1 + (emitStmtsToks tb).length + 2 :=
            Nat.le_trans (Nat.le_add_left _ 1) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ 2)))
          exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 4 hle) (by decide : 10 ≤ 12)) hf
        have htbFuel : 4 * (emitStmtsToks tb).length + 14 ≤ f := by
          have hle : (emitStmtsToks tb).length + 2 ≤ 1 + (emitExprToks cond).length + 1 + (emitStmtsToks tb).length + 2 :=
            Nat.add_le_add_right (Nat.le_add_left _ _) 2
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 12
          rw [Nat.mul_add] at h4
          have hstep : 4 * (emitStmtsToks tb).length + 14 + 1 ≤ f + 1 :=
            Nat.le_trans (by rw [Nat.add_assoc]; exact Nat.add_le_add_left (by decide : 15 ≤ 4 * 2 + 12) _) (by rw [Nat.add_assoc] at h4; exact Nat.le_trans h4 hf)
          exact nat_le_of_add_le_add_right hstep
        repeat rw [listAppendAssoc]
        change (match parseExprAux (f + 1) (emitExprToks cond ++ (Token.tDot :: (emitStmtsToks tb ++ (Token.tWord "Done" :: Token.tDot :: suf)))) with
          | Except.error e => Except.error e
          | Except.ok (c, r1) => (match expectDot r1 with
            | Except.error e => Except.error e
            | Except.ok r2 => (match parseStmtsAux f r2 [] with
              | Except.error e => Except.error e
              | Except.ok (tb', r3) => (match r3 with
                | Token.tWord w :: r4 =>
                  if strEq w "Otherwise" = true then
                    match expectDot r4 with
                    | Except.error err => Except.error err
                    | Except.ok r5 =>
                      match parseStmtsAux f r5 [] with
                      | Except.error err => Except.error err
                      | Except.ok (elseBody, r6) =>
                        match expectWord "Done" r6 with
                        | Except.error err => Except.error err
                        | Except.ok r7 =>
                          match expectDot r7 with
                          | Except.error err => Except.error err
                          | Except.ok r8 => Except.ok (Stmt.sIf c tb' elseBody, r8)
                  else if strEq w "Done" = true then
                    match expectDot r4 with
                    | Except.error err => Except.error err
                    | Except.ok r5 => Except.ok (Stmt.sIf c tb' [], r5)
                  else Except.error "expected 'Otherwise.' or 'Done.' to close If block"
                | [] => Except.error "unterminated If block (expected 'Done.')"
                | Token.tCount _ :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tText _ :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tDot :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tComma :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tLParen :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tRParen :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tAposS :: _ => Except.error "expected 'Done.' to close If block")))) = _
        rw [parseExprAux_emit cond hwf.1 (f + 1) (.tDot :: (emitStmtsToks tb ++ (.tWord "Done" :: .tDot :: suf))) hcFuel trivial]
        dsimp only [expectDot]
        rw [parseStmtsAux_emit tb hwf.2.1 f (.tWord "Done" :: .tDot :: suf) [] htbFuel rfl]
        rfl
      | e1 :: er =>
        unfold emitStmtToks at hf ⊢; dsimp only at hf ⊢
        repeat rw [lenAppend] at hf
        have hcFuel : 4 * (emitExprToks cond).length + 10 ≤ f + 1 := by
          have hle : (emitExprToks cond).length ≤ 1 + (emitExprToks cond).length + 1 + (emitStmtsToks tb).length + 2 + (emitStmtsToks (e1 :: er)).length + 2 :=
            Nat.le_trans (Nat.le_add_left _ 1) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ 2) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ 2)))))
          exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 4 hle) (by decide : 10 ≤ 12)) hf
        have htbFuel : 4 * (emitStmtsToks tb).length + 14 ≤ f := by
          have hle : (emitStmtsToks tb).length + 2 ≤ 1 + (emitExprToks cond).length + 1 + (emitStmtsToks tb).length + 2 + (emitStmtsToks (e1 :: er)).length + 2 :=
            Nat.le_trans (Nat.add_le_add_right (Nat.le_add_left _ _) 2) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ 2))
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 12
          rw [Nat.mul_add] at h4
          have h15 : 4 * (emitStmtsToks _).length + 14 + 1 ≤ f + 1 :=
            Nat.le_trans (by rw [Nat.add_assoc]; exact Nat.add_le_add_left (by decide : 15 ≤ 4 * 2 + 12) _) (by rw [Nat.add_assoc] at h4; exact Nat.le_trans h4 hf)
          exact nat_le_of_add_le_add_right h15
        have hebFuel : 4 * (emitStmtsToks (e1 :: er)).length + 14 ≤ f := by
          have hle : (emitStmtsToks (e1 :: er)).length + 2 ≤ 1 + (emitExprToks cond).length + 1 + (emitStmtsToks tb).length + 2 + (emitStmtsToks (e1 :: er)).length + 2 :=
            Nat.add_le_add_right (Nat.le_add_left _ _) 2
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 12
          rw [Nat.mul_add] at h4
          have h15 : 4 * (emitStmtsToks _).length + 14 + 1 ≤ f + 1 :=
            Nat.le_trans (by rw [Nat.add_assoc]; exact Nat.add_le_add_left (by decide : 15 ≤ 4 * 2 + 12) _) (by rw [Nat.add_assoc] at h4; exact Nat.le_trans h4 hf)
          exact nat_le_of_add_le_add_right h15
        repeat rw [listAppendAssoc]
        have hcond := parseExprAux_emit cond hwf.1 (f + 1) (Token.tDot :: (emitStmtsToks tb ++ (Token.tWord "Otherwise" :: Token.tDot :: (emitStmtsToks (e1 :: er) ++ (Token.tWord "Done" :: Token.tDot :: suf))))) hcFuel trivial
        change (match parseExprAux (f + 1) (emitExprToks cond ++ (Token.tDot :: (emitStmtsToks tb ++ (Token.tWord "Otherwise" :: Token.tDot :: (emitStmtsToks (e1 :: er) ++ (Token.tWord "Done" :: Token.tDot :: suf)))))) with
          | Except.error e => Except.error e
          | Except.ok (c, r1) => (match expectDot r1 with
            | Except.error e => Except.error e
            | Except.ok r2 => (match parseStmtsAux f r2 [] with
              | Except.error e => Except.error e
              | Except.ok (tb', r3) => (match r3 with
                | Token.tWord w :: r4 =>
                  if strEq w "Otherwise" = true then
                    match expectDot r4 with
                    | Except.error err => Except.error err
                    | Except.ok r5 =>
                      match parseStmtsAux f r5 [] with
                      | Except.error err => Except.error err
                      | Except.ok (elseBody, r6) =>
                        match expectWord "Done" r6 with
                        | Except.error err => Except.error err
                        | Except.ok r7 =>
                          match expectDot r7 with
                          | Except.error err => Except.error err
                          | Except.ok r8 => Except.ok (Stmt.sIf c tb' elseBody, r8)
                  else if strEq w "Done" = true then
                    match expectDot r4 with
                    | Except.error err => Except.error err
                    | Except.ok r5 => Except.ok (Stmt.sIf c tb' [], r5)
                  else Except.error "expected 'Otherwise.' or 'Done.' to close If block"
                | [] => Except.error "unterminated If block (expected 'Done.')"
                | Token.tCount _ :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tText _ :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tDot :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tComma :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tLParen :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tRParen :: _ => Except.error "expected 'Done.' to close If block"
                | Token.tAposS :: _ => Except.error "expected 'Done.' to close If block")))) = _
        rw [hcond]
        dsimp only [expectDot]
        rw [parseStmtsAux_emit tb hwf.2.1 f (.tWord "Otherwise" :: .tDot :: (emitStmtsToks (e1 :: er) ++ (.tWord "Done" :: .tDot :: suf))) [] htbFuel rfl]
        change (match parseStmtsAux f (emitStmtsToks (e1 :: er) ++ (Token.tWord "Done" :: Token.tDot :: suf)) [] with
          | Except.error e => Except.error e
          | Except.ok (eb', r6) => (match expectWord "Done" r6 with
            | Except.error e => Except.error e
            | Except.ok r7 => (match expectDot r7 with
              | Except.error e => Except.error e
              | Except.ok r8 => Except.ok (Stmt.sIf cond tb eb', r8)))) = _
        rw [parseStmtsAux_emit (e1 :: er) hwf.2.2 f (.tWord "Done" :: .tDot :: suf) [] hebFuel rfl]
        rfl
    | .sWhile cond body =>
      unfold emitStmtToks at hf ⊢
      repeat rw [lenAppend] at hf
      have hcFuel : 4 * (emitExprToks cond).length + 10 ≤ f + 1 := by
        have hle : (emitExprToks cond).length ≤ 1 + (emitExprToks cond).length + 1 + (emitStmtsToks body).length + 2 :=
          Nat.le_trans (Nat.le_add_left _ 1) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ 2)))
        exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 4 hle) (by decide : 10 ≤ 12)) hf
      have hbFuel : 4 * (emitStmtsToks body).length + 14 ≤ f := by
        have hle : (emitStmtsToks body).length + 2 ≤ 1 + (emitExprToks cond).length + 1 + (emitStmtsToks body).length + 2 :=
          Nat.add_le_add_right (Nat.le_add_left _ _) 2
        have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 12
        rw [Nat.mul_add] at h4
        have h15 : 4 * (emitStmtsToks body).length + 14 + 1 ≤ f + 1 :=
          Nat.le_trans (by rw [Nat.add_assoc]; exact Nat.add_le_add_left (by decide : 15 ≤ 4 * 2 + 12) _) (by rw [Nat.add_assoc] at h4; exact Nat.le_trans h4 hf)
        exact nat_le_of_add_le_add_right h15
      repeat rw [listAppendAssoc]
      have hcond := parseExprAux_emit cond hwf.1 (f + 1) (Token.tDot :: (emitStmtsToks body ++ (Token.tWord "Done" :: Token.tDot :: suf))) hcFuel trivial
      change (match parseExprAux (f + 1) (emitExprToks cond ++ (Token.tDot :: (emitStmtsToks body ++ (Token.tWord "Done" :: Token.tDot :: suf)))) with
        | Except.error e => Except.error e
        | Except.ok (c, r1) => (match expectDot r1 with
          | Except.error e => Except.error e
          | Except.ok r2 => (match parseStmtsAux f r2 [] with
            | Except.error e => Except.error e
            | Except.ok (bd, r3) => (match expectWord "Done" r3 with
              | Except.error e => Except.error e
              | Except.ok r4 => (match expectDot r4 with
                | Except.error e => Except.error e
                | Except.ok r5 => Except.ok (Stmt.sWhile c bd, r5)))))) = _
      rw [hcond]
      dsimp only [expectDot]
      rw [parseStmtsAux_emit body hwf.2 f (.tWord "Done" :: .tDot :: suf) [] hbFuel rfl]
      rfl
    | .sCheck scrut arms =>
      unfold emitStmtToks at hf ⊢
      repeat rw [lenAppend] at hf
      have hsFuel : 4 * (emitExprToks scrut).length + 10 ≤ f + 1 := by
        have hle : (emitExprToks scrut).length ≤ 1 + (emitExprToks scrut).length + 1 + (emitCheckArmsToks arms).length + 2 :=
          Nat.le_trans (Nat.le_add_left _ 1) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ 2)))
        exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 4 hle) (by decide : 10 ≤ 12)) hf
      have haFuel : 4 * (emitCheckArmsToks arms).length + 14 ≤ f := by
        have hle : (emitCheckArmsToks arms).length + 2 ≤ 1 + (emitExprToks scrut).length + 1 + (emitCheckArmsToks arms).length + 2 :=
          Nat.add_le_add_right (Nat.le_add_left _ _) 2
        have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 12
        rw [Nat.mul_add] at h4
        have h15 : 4 * (emitCheckArmsToks arms).length + 14 + 1 ≤ f + 1 :=
          Nat.le_trans (by rw [Nat.add_assoc]; exact Nat.add_le_add_left (by decide : 15 ≤ 4 * 2 + 12) _) (by rw [Nat.add_assoc] at h4; exact Nat.le_trans h4 hf)
        exact nat_le_of_add_le_add_right h15
      repeat rw [listAppendAssoc]
      have hscrut := parseExprAux_emit scrut hwf.1 (f + 1) (Token.tDot :: (emitCheckArmsToks arms ++ (Token.tWord "Done" :: Token.tDot :: suf))) hsFuel trivial
      change (match parseExprAux (f + 1) (emitExprToks scrut ++ (Token.tDot :: (emitCheckArmsToks arms ++ (Token.tWord "Done" :: Token.tDot :: suf)))) with
        | Except.error e => Except.error e
        | Except.ok (sc, r1) => (match expectDot r1 with
          | Except.error e => Except.error e
          | Except.ok r2 => (match parseCheckArms f r2 [] with
            | Except.error e => Except.error e
            | Except.ok (as', r3) => (match expectWord "Done" r3 with
              | Except.error e => Except.error e
              | Except.ok r4 => (match expectDot r4 with
                | Except.error e => Except.error e
                | Except.ok r5 => Except.ok (Stmt.sCheck sc as', r5)))))) = _
      rw [hscrut]
      dsimp only [expectDot]
      rw [parseCheckArms_emit arms hwf.2 f (.tWord "Done" :: .tDot :: suf) [] haFuel ⟨rfl, rfl⟩]
      rfl

  private theorem parseStmtsAux_emit (ss : List Stmt) (hwf : WellFormedStmts ss)
      (fuel : Nat) (suf : List Token) (acc : List Stmt)
      (hf : 4 * (emitStmtsToks ss).length + 14 ≤ fuel)
      (hend : isBlockEndTok suf = true) :
      parseStmtsAux fuel (emitStmtsToks ss ++ suf) acc = .ok (acc.reverse ++ ss, suf) := by
    have ⟨f, hfeq⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, (nat_sub_add_cancel (Nat.le_trans (by decide : 1 ≤ 14) (nat_le_of_add_left hf))).symm⟩
    rw [hfeq] at hf ⊢
    match ss with
    | [] =>
      change (if isBlockEndTok suf = true then Except.ok (acc.reverse, suf)
        else match parseStmtAux f suf with
          | Except.error e => Except.error e
          | Except.ok (st, rest) => parseStmtsAux f rest (st :: acc)) = Except.ok (acc.reverse ++ [], suf)
      rw [hend, ite_true_eq, listAppendNil]
    | s :: rest =>
      unfold emitStmtsToks at hf ⊢
      rw [lenAppend] at hf
      have hsFuel : 4 * (emitStmtToks s).length + 12 ≤ f := by
        have hle : (emitStmtToks s).length ≤ (emitStmtToks s).length + (emitStmtsToks rest).length := Nat.le_add_right _ _
        have hstep : 4 * (emitStmtToks s).length + 12 + 1 ≤ f + 1 :=
          Nat.le_trans (by rw [Nat.add_assoc]; exact Nat.add_le_add (Nat.mul_le_mul_left 4 hle) (by decide : 13 ≤ 14)) hf
        exact nat_le_of_add_le_add_right hstep
      have hrFuel : 4 * (emitStmtsToks rest).length + 14 ≤ f := by
        have hge3 := emitStmtToks_len_ge3 s
        have hle : 3 + (emitStmtsToks rest).length ≤ (emitStmtToks s).length + (emitStmtsToks rest).length := Nat.add_le_add_right hge3 _
        have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 14
        rw [Nat.mul_add] at h4
        have hstep : 4 * (emitStmtsToks rest).length + 14 + 1 ≤ f + 1 := by
          have h1 : 4 * 3 + 4 * (emitStmtsToks rest).length + 14 = 4 * (emitStmtsToks rest).length + 14 + 12 := by
            rw [Nat.add_comm (4 * 3), Nat.add_assoc, Nat.add_comm (4 * 3) 14, ← Nat.add_assoc]
          rw [h1] at h4
          exact Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 12) _) (Nat.le_trans h4 hf)
        exact nat_le_of_add_le_add_right hstep
      rw [listAppendAssoc]
      unfold parseStmtsAux
      rw [isBlockEndTok_stmt_false s _, ite_false_eq]
      rw [parseStmtAux_emit s hwf.1 f (emitStmtsToks rest ++ suf) hsFuel]
      dsimp only
      rw [parseStmtsAux_emit rest hwf.2 f suf (s :: acc) hrFuel hend]
      rw [reverse_cons, listAppendAssoc]
      rfl

  private theorem parseCheckArms_emit (arms : List (String × List String × List Stmt))
      (hwf : WellFormedCheckArms arms)
      (fuel : Nat) (suf : List Token) (acc : List (String × List String × List Stmt))
      (hf : 4 * (emitCheckArmsToks arms).length + 14 ≤ fuel)
      (hend : isBlockEndTok suf = true ∧ NotWhenHead suf) :
      parseCheckArms fuel (emitCheckArmsToks arms ++ suf) acc = .ok (acc.reverse ++ arms, suf) := by
    have ⟨f, hfeq⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, (nat_sub_add_cancel (Nat.le_trans (by decide : 1 ≤ 14) (nat_le_of_add_left hf))).symm⟩
    rw [hfeq] at hf ⊢
    match arms with
    | [] =>
      unfold emitCheckArmsToks parseCheckArms
      dsimp only [List.nil_append]
      rw [listAppendNil]
      cases suf with
      | nil => rfl
      | cons t r =>
        cases t with
        | tWord w => have hnw := hend.2; dsimp only at hnw ⊢; rw [hnw, ite_false_eq]
        | _ => rfl
    | (vn, bs, body) :: rest =>
      have hrestEnd : isBlockEndTok (emitCheckArmsToks rest ++ suf) = true := by
        cases rest with
        | nil => exact hend.1
        | cons a _ =>
          cases a with
          | mk _ r2 =>
            cases r2 with
            | mk bs2 _ => cases bs2 <;> rfl
      match bs with
      | [] =>
        unfold emitCheckArmsToks at hf ⊢; dsimp only at hf ⊢
        rw [lenAppend, lenAppend] at hf
        have hbFuel : 4 * (emitStmtsToks body).length + 14 ≤ f := by
          have hle : 3 + (emitStmtsToks body).length ≤ 3 + (emitStmtsToks body).length + (emitCheckArmsToks rest).length := Nat.le_add_right _ _
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 14
          rw [Nat.mul_add] at h4
          have h1 : 4 * 3 + 4 * (emitStmtsToks body).length + 14 = 4 * (emitStmtsToks body).length + 14 + 12 := by
            rw [Nat.add_comm (4 * 3), Nat.add_assoc, Nat.add_comm (4 * 3) 14, ← Nat.add_assoc]
          rw [h1] at h4
          exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 12) _) (Nat.le_trans h4 hf))
        have hrFuel : 4 * (emitCheckArmsToks rest).length + 14 ≤ f := by
          have hle : 3 + (emitCheckArmsToks rest).length ≤ 3 + (emitStmtsToks body).length + (emitCheckArmsToks rest).length :=
            Nat.add_le_add_right (Nat.le_add_right 3 _) _
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 14
          rw [Nat.mul_add] at h4
          have h1 : 4 * 3 + 4 * (emitCheckArmsToks rest).length + 14 = 4 * (emitCheckArmsToks rest).length + 14 + 12 := by
            rw [Nat.add_comm (4 * 3), Nat.add_assoc, Nat.add_comm (4 * 3) 14, ← Nat.add_assoc]
          rw [h1] at h4
          exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 12) _) (Nat.le_trans h4 hf))
        repeat rw [listAppendAssoc]
        change (match parseStmtsAux f (emitStmtsToks body ++ (emitCheckArmsToks rest ++ suf)) [] with
          | Except.error e => Except.error e
          | Except.ok (bd, r5) => parseCheckArms f r5 ((vn, [], bd) :: acc)) = _
        rw [parseStmtsAux_emit body hwf.2.2.1 f (emitCheckArmsToks rest ++ suf) [] hbFuel hrestEnd]
        change parseCheckArms f (emitCheckArmsToks rest ++ suf) ((vn, [], body) :: acc) = _
        rw [parseCheckArms_emit rest hwf.2.2.2 f suf ((vn, [], body) :: acc) hrFuel hend]
        rw [reverse_cons, listAppendAssoc]
        rfl
      | b1 :: br =>
        unfold emitCheckArmsToks at hf ⊢; dsimp only at hf ⊢
        repeat rw [lenAppend] at hf
        have hlenB : (b1 :: br).length ≤ (joinTokLists [Token.tWord "and"] ((b1 :: br).map fun b => [.tWord b])).length := by
          clear hf hrestEnd hfeq hwf
          induction br generalizing b1 with
          | nil => exact Nat.le_refl 1
          | cons b2 br2 ihb =>
            change (b2 :: br2).length + 1 ≤ ([Token.tWord b1] ++ [Token.tWord "and"] ++ joinTokLists [Token.tWord "and"] ((b2 :: br2).map fun b => [Token.tWord b])).length
            rw [lenAppend, lenAppend]
            exact Nat.le_trans (Nat.add_le_add_right (ihb b2) 1) (by
              change (joinTokLists [Token.tWord "and"] ((b2 :: br2).map fun b => [.tWord b])).length + 1 ≤ 1 + 1 + (joinTokLists [Token.tWord "and"] ((b2 :: br2).map fun b => [.tWord b])).length
              rw [Nat.add_comm 2]; exact Nat.add_le_add_left (by decide : 1 ≤ 2) _)
        have hbListFuel : (b1 :: br).length ≤ f + 1 := by
          have hle1 : (b1 :: br).length ≤ 3 + (joinTokLists [Token.tWord "and"] ((b1 :: br).map fun b => [.tWord b])).length + 1 + (emitStmtsToks body).length + (emitCheckArmsToks rest).length :=
            Nat.le_trans hlenB (Nat.le_trans (Nat.le_add_left _ 3) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))))
          have hle4 : (b1 :: br).length ≤ 4 * (3 + (joinTokLists [Token.tWord "and"] ((b1 :: br).map fun b => [.tWord b])).length + 1 + (emitStmtsToks body).length + (emitCheckArmsToks rest).length) := by
            refine Nat.le_trans hle1 ?_
            exact nat_le_mul4 _
          exact Nat.le_trans hle4 (Nat.le_trans (Nat.le_add_right _ 14) hf)
        have hbFuel : 4 * (emitStmtsToks body).length + 14 ≤ f := by
          have hle : 3 + (emitStmtsToks body).length ≤ 3 + (joinTokLists [Token.tWord "and"] ((b1 :: br).map fun b => [.tWord b])).length + 1 + (emitStmtsToks body).length + (emitCheckArmsToks rest).length :=
            Nat.le_trans (Nat.add_le_add_right (Nat.le_trans (Nat.le_add_right 3 _) (Nat.le_add_right _ 1)) _) (Nat.le_add_right _ _)
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 14
          rw [Nat.mul_add] at h4
          have h1 : 4 * 3 + 4 * (emitStmtsToks body).length + 14 = 4 * (emitStmtsToks body).length + 14 + 12 := by
            rw [Nat.add_comm (4 * 3), Nat.add_assoc, Nat.add_comm (4 * 3) 14, ← Nat.add_assoc]
          rw [h1] at h4
          exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 12) _) (Nat.le_trans h4 hf))
        have hrFuel : 4 * (emitCheckArmsToks rest).length + 14 ≤ f := by
          have hle : 3 + (emitCheckArmsToks rest).length ≤ 3 + (joinTokLists [Token.tWord "and"] ((b1 :: br).map fun b => [.tWord b])).length + 1 + (emitStmtsToks body).length + (emitCheckArmsToks rest).length :=
            Nat.add_le_add_right (Nat.le_trans (Nat.le_add_right 3 _) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_add_right _ _))) _
          have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 14
          rw [Nat.mul_add] at h4
          have h1 : 4 * 3 + 4 * (emitCheckArmsToks rest).length + 14 = 4 * (emitCheckArmsToks rest).length + 14 + 12 := by
            rw [Nat.add_comm (4 * 3), Nat.add_assoc, Nat.add_comm (4 * 3) 14, ← Nat.add_assoc]
          rw [h1] at h4
          exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 12) _) (Nat.le_trans h4 hf))
        repeat rw [listAppendAssoc]
        change (match parseBinderList (f + 1) (joinTokLists [Token.tWord "and"] ((b1 :: br).map fun b => [Token.tWord b]) ++ (Token.tDot :: (emitStmtsToks body ++ (emitCheckArmsToks rest ++ suf)))) [] with
          | Except.error e => Except.error e
          | Except.ok (bs', r3) => (match expectDot r3 with
            | Except.error e => Except.error e
            | Except.ok r4 => (match parseStmtsAux f r4 [] with
              | Except.error e => Except.error e
              | Except.ok (bd, r5) => parseCheckArms f r5 ((vn, bs', bd) :: acc)))) = _
        rw [parseBinderList_emit (b1 :: br) (by intro h; cases h) hwf.2.1 (f + 1) (.tDot :: (emitStmtsToks body ++ (emitCheckArmsToks rest ++ suf))) [] hbListFuel trivial]
        change (match parseStmtsAux f (emitStmtsToks body ++ (emitCheckArmsToks rest ++ suf)) [] with
          | Except.error e => Except.error e
          | Except.ok (bd, r5) => parseCheckArms f r5 ((vn, b1 :: br, bd) :: acc)) = _
        rw [parseStmtsAux_emit body hwf.2.2.1 f (emitCheckArmsToks rest ++ suf) [] hbFuel hrestEnd]
        change parseCheckArms f (emitCheckArmsToks rest ++ suf) ((vn, b1 :: br, body) :: acc) = _
        rw [parseCheckArms_emit rest hwf.2.2.2 f suf ((vn, b1 :: br, body) :: acc) hrFuel hend]
        rw [reverse_cons, listAppendAssoc]
        rfl
end

/-! #### Top-Level Declaration & Whole-Program Parser Inversion -/

/-- Suffixes that cleanly terminate `parseFieldDecls`: `.tDot :: _`, `.tWord "returning" :: _`, or `.tComma :: .tWord "or" :: _`. -/
def StopFieldDecls : List Token → Prop
  | [] => False
  | .tWord w :: _ => strEq w "and" = false
  | .tCount _ :: _ => False
  | .tText _ :: _ => False
  | .tDot :: _ => True
  | .tComma :: r =>
    match r with
    | [] => False
    | .tWord w :: _ => strEq w "or" = true
    | .tCount _ :: _ => False
    | .tText _ :: _ => False
    | .tDot :: _ => False
    | .tComma :: _ => False
    | .tLParen :: _ => False
    | .tRParen :: _ => False
    | .tAposS :: _ => False
  | .tLParen :: _ => False
  | .tRParen :: _ => False
  | .tAposS :: _ => False

private theorem parseFieldDecls_emit (sep : List Token)
    (hsep : sep = [.tComma] ∨ sep = [.tWord "and"])
    (fs : List (String × FType)) (hne : fs ≠ []) (hwf : AllFieldDeclsWF fs) :
    ∀ fuel suf acc,
      (joinTokLists sep (fs.map emitFieldDeclToks)).length ≤ fuel →
      StopFieldDecls suf →
      parseFieldDecls fuel (joinTokLists sep (fs.map emitFieldDeclToks) ++ suf) acc =
        .ok (acc.reverse ++ fs, suf) := by
  induction fs with
  | nil => exact False.elim (hne rfl)
  | cons p rest ih =>
    intro fuel suf acc hf hstop
    cases fuel with
    | zero =>
      cases rest with
      | nil =>
        change (emitFieldDeclToks p).length ≤ 0 at hf
        unfold emitFieldDeclToks at hf; rw [lenAppend] at hf
        exact False.elim (Nat.not_succ_le_zero _ (Nat.le_trans (Nat.le_add_right 2 _) hf))
      | cons _ _ =>
        change (emitFieldDeclToks p ++ sep ++ _).length ≤ 0 at hf
        rw [lenAppend, lenAppend] at hf; unfold emitFieldDeclToks at hf; rw [lenAppend] at hf
        exact False.elim (Nat.not_succ_le_zero _ (Nat.le_trans (Nat.le_trans (Nat.le_trans (Nat.le_add_right 2 _) (Nat.le_add_right _ _)) (Nat.le_add_right _ _)) hf))
    | succ f =>
      cases rest with
      | nil =>
        have htyFuel : (emitTypeToks p.2).length ≤ f + 1 := by
          change ([Token.tWord p.1, Token.tWord "as"] ++ emitTypeToks p.2).length ≤ f + 1 at hf
          rw [lenAppend] at hf
          exact Nat.le_trans (Nat.le_add_left _ 2) hf
        change parseFieldDecls (f + 1) (([Token.tWord p.1, Token.tWord "as"] ++ emitTypeToks p.2) ++ suf) acc = .ok (acc.reverse ++ [p], suf)
        rw [listAppendAssoc]
        dsimp only [List.cons_append, List.nil_append]
        unfold parseFieldDecls
        change (match parseTypeAux (f + 1) (emitTypeToks p.2 ++ suf) with
          | Except.error e => Except.error e
          | Except.ok (fty, r3) => (match r3 with
            | Token.tComma :: r4 =>
              match r4 with
              | Token.tWord w :: r5 =>
                if strEq w "or" = true then Except.ok (((p.1, fty) :: acc).reverse, r3)
                else if strEq w "and" = true then parseFieldDecls f r5 ((p.1, fty) :: acc)
                else parseFieldDecls f r4 ((p.1, fty) :: acc)
              | [] => Except.error "unexpected end after ',' in field list"
              | Token.tCount _ :: _ => Except.error "expected field name after ','"
              | Token.tText _ :: _ => Except.error "expected field name after ','"
              | Token.tDot :: _ => Except.error "expected field name after ','"
              | Token.tComma :: _ => Except.error "expected field name after ','"
              | Token.tLParen :: _ => Except.error "expected field name after ','"
              | Token.tRParen :: _ => Except.error "expected field name after ','"
              | Token.tAposS :: _ => Except.error "expected field name after ','"
            | Token.tWord w :: r4 =>
              if strEq w "and" = true then parseFieldDecls f r4 ((p.1, fty) :: acc)
              else Except.ok (((p.1, fty) :: acc).reverse, r3)
            | [] => Except.ok (((p.1, fty) :: acc).reverse, [])
            | Token.tCount _ :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tText _ :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tDot :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tLParen :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tRParen :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tAposS :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3))) = _
        rw [parseTypeAux_emit p.2 hwf.2.1 (f + 1) suf htyFuel]
        dsimp only
        rw [reverse_cons]
        cases suf with
        | nil => exact False.elim hstop
        | cons t r =>
          cases t with
          | tDot => rfl
          | tWord w =>
            dsimp only
            rw [hstop, ite_false_eq]
          | tComma =>
            cases r with
            | nil => exact False.elim hstop
            | cons t2 r2 =>
              cases t2 with
              | tWord w => dsimp only; rw [hstop, ite_true_eq]
              | _ => exact False.elim hstop
          | _ => exact False.elim hstop
      | cons p2 pr =>
        change (([Token.tWord p.1, Token.tWord "as"] ++ emitTypeToks p.2) ++ sep ++ joinTokLists sep ((p2 :: pr).map emitFieldDeclToks)).length ≤ f + 1 at hf
        rw [lenAppend, lenAppend, lenAppend] at hf
        have htyFuel : (emitTypeToks p.2).length ≤ f + 1 :=
          Nat.le_trans (Nat.le_add_left _ 2) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) hf))
        have hrestFuel : (joinTokLists sep ((p2 :: pr).map emitFieldDeclToks)).length ≤ f := by
          have h1 : 1 + (joinTokLists sep ((p2 :: pr).map emitFieldDeclToks)).length ≤ f + 1 :=
            Nat.le_trans (Nat.add_le_add_right (Nat.le_trans (Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_add_right 2 _)) (Nat.le_add_right _ _)) _) hf
          rw [Nat.add_comm 1] at h1
          exact Nat.le_of_succ_le_succ h1
        change parseFieldDecls (f + 1) ((([Token.tWord p.1, Token.tWord "as"] ++ emitTypeToks p.2) ++ sep ++ joinTokLists sep ((p2 :: pr).map emitFieldDeclToks)) ++ suf) acc =
          .ok (acc.reverse ++ (p :: p2 :: pr), suf)
        rw [listAppendAssoc, listAppendAssoc, listAppendAssoc]
        dsimp only [List.cons_append, List.nil_append]
        unfold parseFieldDecls
        change (match parseTypeAux (f + 1) (emitTypeToks p.2 ++ (sep ++ (joinTokLists sep ((p2 :: pr).map emitFieldDeclToks) ++ suf))) with
          | Except.error e => Except.error e
          | Except.ok (fty, r3) => (match r3 with
            | Token.tComma :: r4 =>
              match r4 with
              | Token.tWord w :: r5 =>
                if strEq w "or" = true then Except.ok (((p.1, fty) :: acc).reverse, r3)
                else if strEq w "and" = true then parseFieldDecls f r5 ((p.1, fty) :: acc)
                else parseFieldDecls f r4 ((p.1, fty) :: acc)
              | [] => Except.error "unexpected end after ',' in field list"
              | Token.tCount _ :: _ => Except.error "expected field name after ','"
              | Token.tText _ :: _ => Except.error "expected field name after ','"
              | Token.tDot :: _ => Except.error "expected field name after ','"
              | Token.tComma :: _ => Except.error "expected field name after ','"
              | Token.tLParen :: _ => Except.error "expected field name after ','"
              | Token.tRParen :: _ => Except.error "expected field name after ','"
              | Token.tAposS :: _ => Except.error "expected field name after ','"
            | Token.tWord w :: r4 =>
              if strEq w "and" = true then parseFieldDecls f r4 ((p.1, fty) :: acc)
              else Except.ok (((p.1, fty) :: acc).reverse, r3)
            | [] => Except.ok (((p.1, fty) :: acc).reverse, [])
            | Token.tCount _ :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tText _ :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tDot :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tLParen :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tRParen :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3)
            | Token.tAposS :: _ => Except.ok (((p.1, fty) :: acc).reverse, r3))) = _
        rw [parseTypeAux_emit p.2 hwf.2.1 (f + 1) _ htyFuel]
        dsimp only
        cases hsep with
        | inl hcomma =>
          cases hcomma
          have hhead2 : ∃ rt, joinTokLists [Token.tComma] ((p2 :: pr).map emitFieldDeclToks) ++ suf = .tWord p2.1 :: rt := by
            cases pr with
            | nil => exact ⟨.tWord "as" :: emitTypeToks p2.2 ++ suf, rfl⟩
            | cons p3 pr3 =>
              refine ⟨.tWord "as" :: (emitTypeToks p2.2 ++ ([Token.tComma] ++ (joinTokLists [Token.tComma] ((p3 :: pr3).map emitFieldDeclToks) ++ suf))), ?_⟩
              change (([Token.tWord p2.1, Token.tWord "as"] ++ emitTypeToks p2.2) ++ [Token.tComma] ++ joinTokLists [Token.tComma] ((p3 :: pr3).map emitFieldDeclToks)) ++ suf = _
              repeat rw [listAppendAssoc]
              rfl
          obtain ⟨rt, hrt⟩ := hhead2
          have hnotOr : strEq p2.1 "or" = false := not_strEq_of_not_keyword hwf.2.2.1.2 (w := "or") rfl
          have hnotAnd : strEq p2.1 "and" = false := not_strEq_of_not_keyword hwf.2.2.1.2 (w := "and") rfl
          have hrec := ih (by intro h; cases h) hwf.2.2 f suf (p :: acc) hrestFuel hstop
          dsimp only [List.cons_append, List.nil_append]
          rw [hrt] at hrec ⊢
          dsimp only
          rw [hnotOr, ite_false_eq, hnotAnd, ite_false_eq]
          rw [hrec, reverse_cons, listAppendAssoc]
          rfl
        | inr hand =>
          cases hand
          change parseFieldDecls f (joinTokLists [Token.tWord "and"] ((p2 :: pr).map emitFieldDeclToks) ++ suf) (p :: acc) = _
          rw [ih (by intro h; cases h) hwf.2.2 f suf (p :: acc) hrestFuel hstop]
          rw [reverse_cons, listAppendAssoc]
          rfl

private theorem parseVariantDecls_emit (vs : List VariantDef) (hne : vs ≠ []) (hwf : AllVariantsWF vs) :
    ∀ fuel suf acc,
      (joinTokLists [Token.tComma, Token.tWord "or"] (vs.map emitVariantDefToks)).length ≤ fuel →
      IsDotHead suf →
      parseVariantDecls fuel (joinTokLists [Token.tComma, Token.tWord "or"] (vs.map emitVariantDefToks) ++ suf) acc =
        .ok (acc.reverse ++ vs, suf) := by
  induction vs with
  | nil => exact False.elim (hne rfl)
  | cons v rest ih =>
    intro fuel suf acc hf hsuf
    cases fuel with
    | zero =>
      have hvPos : 1 ≤ (emitVariantDefToks v).length := by
        unfold emitVariantDefToks
        cases v.payload with
        | nil => exact Nat.le_refl 1
        | cons _ _ => rw [lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_add_right 2 _)
      cases rest with
      | nil => exact False.elim (Nat.not_succ_le_zero _ (Nat.le_trans hvPos hf))
      | cons _ _ =>
        change (emitVariantDefToks v ++ [Token.tComma, Token.tWord "or"] ++ _).length ≤ 0 at hf
        rw [lenAppend, lenAppend] at hf
        exact False.elim (Nat.not_succ_le_zero _ (Nat.le_trans hvPos (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) hf))))
    | succ f =>
      cases rest with
      | nil =>
        change parseVariantDecls (f + 1) (emitVariantDefToks v ++ suf) acc = .ok (acc.reverse ++ [v], suf)
        cases hp : v.payload with
        | nil =>
          unfold emitVariantDefToks; rw [hp]
          dsimp only [List.cons_append, List.nil_append]
          cases v with
          | mk vn vp =>
            cases hp
            cases suf with
            | nil => exact False.elim hsuf
            | cons t r =>
              cases t with
              | tDot =>
                unfold parseVariantDecls; dsimp only [expectIdent]
                rw [reverse_cons]
              | _ => exact False.elim hsuf
        | cons p1 pr =>
          have hwfP : AllFieldDeclsWF (p1 :: pr) := by rw [← hp]; exact hwf.1.2
          have hpfFuel : (joinTokLists [Token.tWord "and"] ((p1 :: pr).map emitFieldDeclToks)).length ≤ f + 1 := by
            change (emitVariantDefToks v).length ≤ f + 1 at hf
            unfold emitVariantDefToks at hf; rw [hp, lenAppend] at hf
            exact Nat.le_trans (Nat.le_add_left _ 2) hf
          unfold emitVariantDefToks; rw [hp, listAppendAssoc]
          dsimp only [List.cons_append, List.nil_append]
          have hstopSuf : StopFieldDecls suf := by
            cases suf with
            | nil => exact False.elim hsuf
            | cons t _ => cases t <;> first | trivial | exact False.elim hsuf
          change (match parseFieldDecls (f + 1) (joinTokLists [Token.tWord "and"] ((p1 :: pr).map emitFieldDeclToks) ++ suf) [] with
            | Except.error e => Except.error e
            | Except.ok (payload, r2) =>
              let vd : VariantDef := ⟨v.name, payload⟩
              (match r2 with
              | Token.tComma :: r3 =>
                match r3 with
                | Token.tWord w :: r4 =>
                  if strEq w "or" = true then parseVariantDecls f r4 (vd :: acc)
                  else parseVariantDecls f r3 (vd :: acc)
                | [] => Except.error "unexpected end after ',' in choice"
                | Token.tCount _ :: _ => Except.error "expected variant after ','"
                | Token.tText _ :: _ => Except.error "expected variant after ','"
                | Token.tDot :: _ => Except.error "expected variant after ','"
                | Token.tComma :: _ => Except.error "expected variant after ','"
                | Token.tLParen :: _ => Except.error "expected variant after ','"
                | Token.tRParen :: _ => Except.error "expected variant after ','"
                | Token.tAposS :: _ => Except.error "expected variant after ','"
              | Token.tWord w :: r3 =>
                if strEq w "or" = true then parseVariantDecls f r3 (vd :: acc)
                else Except.ok ((vd :: acc).reverse, r2)
              | [] => Except.ok ((vd :: acc).reverse, [])
              | Token.tCount _ :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tText _ :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tDot :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tLParen :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tRParen :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tAposS :: _ => Except.ok ((vd :: acc).reverse, r2))) = _
          rw [parseFieldDecls_emit [.tWord "and"] (Or.inr rfl) (p1 :: pr) (by intro h; cases h) hwfP (f + 1) suf [] hpfFuel hstopSuf]
          dsimp only
          rw [reverse_cons]
          cases v with
          | mk vn vp =>
            cases hp
            cases suf with
            | nil => exact False.elim hsuf
            | cons t _ => cases t <;> first | rfl | exact False.elim hsuf
      | cons v2 vr =>
        change (emitVariantDefToks v ++ [Token.tComma, Token.tWord "or"] ++ joinTokLists [Token.tComma, Token.tWord "or"] ((v2 :: vr).map emitVariantDefToks)).length ≤ f + 1 at hf
        rw [lenAppend, lenAppend] at hf
        have hrestFuel : (joinTokLists [Token.tComma, Token.tWord "or"] ((v2 :: vr).map emitVariantDefToks)).length ≤ f := by
          have h1 : 1 + (joinTokLists [Token.tComma, Token.tWord "or"] ((v2 :: vr).map emitVariantDefToks)).length ≤ f + 1 :=
            Nat.le_trans (Nat.add_le_add_right (Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_add_left 2 _)) _) hf
          rw [Nat.add_comm 1] at h1
          exact Nat.le_of_succ_le_succ h1
        change parseVariantDecls (f + 1) ((emitVariantDefToks v ++ [Token.tComma, Token.tWord "or"] ++ joinTokLists [Token.tComma, Token.tWord "or"] ((v2 :: vr).map emitVariantDefToks)) ++ suf) acc =
          .ok (acc.reverse ++ (v :: v2 :: vr), suf)
        rw [listAppendAssoc, listAppendAssoc]
        cases hp : v.payload with
        | nil =>
          unfold emitVariantDefToks; rw [hp]
          cases v with
          | mk vn vp =>
            cases hp
            change parseVariantDecls f (joinTokLists [Token.tComma, Token.tWord "or"] ((v2 :: vr).map emitVariantDefToks) ++ suf) (⟨vn, []⟩ :: acc) = _
            rw [ih (by intro h; cases h) hwf.2 f suf (⟨vn, []⟩ :: acc) hrestFuel hsuf]
            rw [reverse_cons, listAppendAssoc]
            rfl
        | cons p1 pr =>
          have hwfP : AllFieldDeclsWF (p1 :: pr) := by rw [← hp]; exact hwf.1.2
          have hpfFuel : (joinTokLists [Token.tWord "and"] ((p1 :: pr).map emitFieldDeclToks)).length ≤ f + 1 := by
            unfold emitVariantDefToks at hf; rw [hp, lenAppend] at hf
            exact Nat.le_trans (Nat.le_add_left _ 2) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ _) hf))
          unfold emitVariantDefToks; rw [hp, listAppendAssoc]
          dsimp only [List.cons_append, List.nil_append]
          change (match parseFieldDecls (f + 1) (joinTokLists [Token.tWord "and"] ((p1 :: pr).map emitFieldDeclToks) ++ (Token.tComma :: Token.tWord "or" :: (joinTokLists [Token.tComma, Token.tWord "or"] ((v2 :: vr).map emitVariantDefToks) ++ suf))) [] with
            | Except.error e => Except.error e
            | Except.ok (payload, r2) =>
              let vd : VariantDef := ⟨v.name, payload⟩
              (match r2 with
              | Token.tComma :: r3 =>
                match r3 with
                | Token.tWord w :: r4 =>
                  if strEq w "or" = true then parseVariantDecls f r4 (vd :: acc)
                  else parseVariantDecls f r3 (vd :: acc)
                | [] => Except.error "unexpected end after ',' in choice"
                | Token.tCount _ :: _ => Except.error "expected variant after ','"
                | Token.tText _ :: _ => Except.error "expected variant after ','"
                | Token.tDot :: _ => Except.error "expected variant after ','"
                | Token.tComma :: _ => Except.error "expected variant after ','"
                | Token.tLParen :: _ => Except.error "expected variant after ','"
                | Token.tRParen :: _ => Except.error "expected variant after ','"
                | Token.tAposS :: _ => Except.error "expected variant after ','"
              | Token.tWord w :: r3 =>
                if strEq w "or" = true then parseVariantDecls f r3 (vd :: acc)
                else Except.ok ((vd :: acc).reverse, r2)
              | [] => Except.ok ((vd :: acc).reverse, [])
              | Token.tCount _ :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tText _ :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tDot :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tLParen :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tRParen :: _ => Except.ok ((vd :: acc).reverse, r2)
              | Token.tAposS :: _ => Except.ok ((vd :: acc).reverse, r2))) = _
          rw [parseFieldDecls_emit [.tWord "and"] (Or.inr rfl) (p1 :: pr) (by intro h; cases h) hwfP (f + 1)
            (.tComma :: .tWord "or" :: (joinTokLists [Token.tComma, Token.tWord "or"] ((v2 :: vr).map emitVariantDefToks) ++ suf)) [] hpfFuel rfl]
          cases v with
          | mk vn vp =>
            cases hp
            change parseVariantDecls f (joinTokLists [Token.tComma, Token.tWord "or"] ((v2 :: vr).map emitVariantDefToks) ++ suf) (⟨vn, p1 :: pr⟩ :: acc) = _
            rw [ih (by intro h; cases h) hwf.2 f suf (⟨vn, p1 :: pr⟩ :: acc) hrestFuel hsuf]
            rw [reverse_cons, listAppendAssoc]
            rfl

private theorem parseProgramAux_records (rs : List RecordDef) (hwf : AllRecordsWF rs) :
    ∀ fuel suf recs chs fns,
      4 * ((rs.map emitRecordDefToks).flatten ++ suf).length + 16 ≤ fuel →
      parseProgramAux fuel ((rs.map emitRecordDefToks).flatten ++ suf) recs chs fns =
        parseProgramAux (fuel - rs.length) suf (rs.reverse ++ recs) chs fns := by
  induction rs with
  | nil => intro fuel suf recs chs fns _; rfl
  | cons r rest ih =>
    intro fuel suf recs chs fns hf
    have ⟨f, hfeq⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, (nat_sub_add_cancel (Nat.le_trans (by decide : 1 ≤ 16) (nat_le_of_add_left hf))).symm⟩
    rw [hfeq] at hf ⊢
    change parseProgramAux (f + 1) ((emitRecordDefToks r ++ (rest.map emitRecordDefToks).flatten) ++ suf) recs chs fns =
      parseProgramAux (f + 1 - (rest.length + 1)) suf ((r :: rest).reverse ++ recs) chs fns
    rw [Nat.succ_sub_succ, listAppendAssoc]
    have hfsFuel : (joinTokLists [Token.tComma] (r.fields.map emitFieldDeclToks)).length ≤ f + 1 := by
      change 4 * ((emitRecordDefToks r ++ (rest.map emitRecordDefToks).flatten) ++ suf).length + 16 ≤ f + 1 at hf
      rw [lenAppend, lenAppend] at hf
      unfold emitRecordDefToks at hf; rw [lenAppend, lenAppend] at hf
      have hle : (joinTokLists [Token.tComma] (r.fields.map emitFieldDeclToks)).length ≤
          3 + (joinTokLists [Token.tComma] (r.fields.map emitFieldDeclToks)).length + 1 + (rest.map emitRecordDefToks).flatten.length + suf.length :=
        Nat.le_trans (Nat.le_add_left _ 3) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)))
      have hle4 : (joinTokLists [Token.tComma] (r.fields.map emitFieldDeclToks)).length ≤
          4 * (3 + (joinTokLists [Token.tComma] (r.fields.map emitFieldDeclToks)).length + 1 + (rest.map emitRecordDefToks).flatten.length + suf.length) := by
        refine Nat.le_trans hle ?_; exact nat_le_mul4 _
      exact Nat.le_trans hle4 (Nat.le_trans (Nat.le_add_right _ 16) hf)
    have hrestFuel : 4 * ((rest.map emitRecordDefToks).flatten ++ suf).length + 16 ≤ f := by
      change 4 * ((emitRecordDefToks r ++ (rest.map emitRecordDefToks).flatten) ++ suf).length + 16 ≤ f + 1 at hf
      rw [listAppendAssoc, lenAppend] at hf
      have hrPos : 1 ≤ (emitRecordDefToks r).length := by
        unfold emitRecordDefToks; rw [lenAppend, lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 3) (Nat.le_trans (Nat.le_add_right 3 _) (Nat.le_add_right _ 1))
      have hle : 1 + ((rest.map emitRecordDefToks).flatten ++ suf).length ≤ (emitRecordDefToks r).length + ((rest.map emitRecordDefToks).flatten ++ suf).length :=
        Nat.add_le_add_right hrPos _
      have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 16
      rw [Nat.mul_add] at h4
      have h1 : 4 * 1 + 4 * ((rest.map emitRecordDefToks).flatten ++ suf).length + 16 =
          4 * ((rest.map emitRecordDefToks).flatten ++ suf).length + 16 + 4 := by
        rw [Nat.add_comm (4 * 1), Nat.add_assoc, Nat.add_comm (4 * 1) 16, ← Nat.add_assoc]
      rw [h1] at h4
      exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 4) _) (Nat.le_trans h4 hf))
    unfold emitRecordDefToks
    rw [listAppendAssoc, listAppendAssoc]
    dsimp only [List.cons_append, List.nil_append]
    change (match parseFieldDecls (f + 1) (joinTokLists [Token.tComma] (r.fields.map emitFieldDeclToks) ++ (Token.tDot :: ((rest.map emitRecordDefToks).flatten ++ suf))) [] with
      | Except.error e => Except.error e
      | Except.ok (fields, r3) => match expectDot r3 with | Except.error e => Except.error e | Except.ok r4 => parseProgramAux f r4 (⟨r.name, fields⟩ :: recs) chs fns) = _
    rw [parseFieldDecls_emit [.tComma] (Or.inl rfl) r.fields hwf.1.2.1 hwf.1.2.2 (f + 1) (.tDot :: ((rest.map emitRecordDefToks).flatten ++ suf)) [] hfsFuel trivial]
    change parseProgramAux f ((rest.map emitRecordDefToks).flatten ++ suf) (⟨r.name, r.fields⟩ :: recs) chs fns = _
    rw [ih hwf.2 f suf (⟨r.name, r.fields⟩ :: recs) chs fns hrestFuel]
    rw [reverse_cons, listAppendAssoc]
    rfl

private theorem parseProgramAux_choices (cs : List ChoiceDef) (hwf : AllChoicesWF cs) :
    ∀ fuel suf recs chs fns,
      4 * ((cs.map emitChoiceDefToks).flatten ++ suf).length + 16 ≤ fuel →
      parseProgramAux fuel ((cs.map emitChoiceDefToks).flatten ++ suf) recs chs fns =
        parseProgramAux (fuel - cs.length) suf recs (cs.reverse ++ chs) fns := by
  induction cs with
  | nil => intro fuel suf recs chs fns _; rfl
  | cons c rest ih =>
    intro fuel suf recs chs fns hf
    have ⟨f, hfeq⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, (nat_sub_add_cancel (Nat.le_trans (by decide : 1 ≤ 16) (nat_le_of_add_left hf))).symm⟩
    rw [hfeq] at hf ⊢
    change parseProgramAux (f + 1) ((emitChoiceDefToks c ++ (rest.map emitChoiceDefToks).flatten) ++ suf) recs chs fns =
      parseProgramAux (f + 1 - (rest.length + 1)) suf recs ((c :: rest).reverse ++ chs) fns
    rw [Nat.succ_sub_succ, listAppendAssoc]
    have hvsFuel : (joinTokLists [Token.tComma, Token.tWord "or"] (c.variants.map emitVariantDefToks)).length ≤ f + 1 := by
      change 4 * ((emitChoiceDefToks c ++ (rest.map emitChoiceDefToks).flatten) ++ suf).length + 16 ≤ f + 1 at hf
      rw [lenAppend, lenAppend] at hf
      unfold emitChoiceDefToks at hf; rw [lenAppend, lenAppend] at hf
      have hle : (joinTokLists [Token.tComma, Token.tWord "or"] (c.variants.map emitVariantDefToks)).length ≤
          4 + (joinTokLists [Token.tComma, Token.tWord "or"] (c.variants.map emitVariantDefToks)).length + 1 + (rest.map emitChoiceDefToks).flatten.length + suf.length :=
        Nat.le_trans (Nat.le_add_left _ 4) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)))
      have hle4 : (joinTokLists [Token.tComma, Token.tWord "or"] (c.variants.map emitVariantDefToks)).length ≤
          4 * (4 + (joinTokLists [Token.tComma, Token.tWord "or"] (c.variants.map emitVariantDefToks)).length + 1 + (rest.map emitChoiceDefToks).flatten.length + suf.length) := by
        refine Nat.le_trans hle ?_; exact nat_le_mul4 _
      exact Nat.le_trans hle4 (Nat.le_trans (Nat.le_add_right _ 16) hf)
    have hrestFuel : 4 * ((rest.map emitChoiceDefToks).flatten ++ suf).length + 16 ≤ f := by
      change 4 * ((emitChoiceDefToks c ++ (rest.map emitChoiceDefToks).flatten) ++ suf).length + 16 ≤ f + 1 at hf
      rw [listAppendAssoc, lenAppend] at hf
      have hcPos : 1 ≤ (emitChoiceDefToks c).length := by
        unfold emitChoiceDefToks; rw [lenAppend, lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 4) (Nat.le_trans (Nat.le_add_right 4 _) (Nat.le_add_right _ 1))
      have hle : 1 + ((rest.map emitChoiceDefToks).flatten ++ suf).length ≤ (emitChoiceDefToks c).length + ((rest.map emitChoiceDefToks).flatten ++ suf).length :=
        Nat.add_le_add_right hcPos _
      have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 16
      rw [Nat.mul_add] at h4
      have h1 : 4 * 1 + 4 * ((rest.map emitChoiceDefToks).flatten ++ suf).length + 16 =
          4 * ((rest.map emitChoiceDefToks).flatten ++ suf).length + 16 + 4 := by
        rw [Nat.add_comm (4 * 1), Nat.add_assoc, Nat.add_comm (4 * 1) 16, ← Nat.add_assoc]
      rw [h1] at h4
      exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 4) _) (Nat.le_trans h4 hf))
    unfold emitChoiceDefToks
    rw [listAppendAssoc, listAppendAssoc]
    dsimp only [List.cons_append, List.nil_append]
    change (match parseVariantDecls (f + 1) (joinTokLists [Token.tComma, Token.tWord "or"] (c.variants.map emitVariantDefToks) ++ (Token.tDot :: ((rest.map emitChoiceDefToks).flatten ++ suf))) [] with
      | Except.error e => Except.error e
      | Except.ok (vars, r4) => match expectDot r4 with | Except.error e => Except.error e | Except.ok r5 => parseProgramAux f r5 recs (⟨c.name, vars⟩ :: chs) fns) = _
    rw [parseVariantDecls_emit c.variants hwf.1.2.1 hwf.1.2.2 (f + 1) (.tDot :: ((rest.map emitChoiceDefToks).flatten ++ suf)) [] hvsFuel trivial]
    change parseProgramAux f ((rest.map emitChoiceDefToks).flatten ++ suf) recs (⟨c.name, c.variants⟩ :: chs) fns = _
    rw [ih hwf.2 f suf recs (⟨c.name, c.variants⟩ :: chs) fns hrestFuel]
    rw [reverse_cons, listAppendAssoc]
    rfl

private theorem parseProgramAux_fns (fs : List FnDef) (hwf : AllFnsWF fs) :
    ∀ fuel suf recs chs fns,
      4 * ((fs.map emitFnDefToks).flatten ++ suf).length + 16 ≤ fuel →
      parseProgramAux fuel ((fs.map emitFnDefToks).flatten ++ suf) recs chs fns =
        parseProgramAux (fuel - fs.length) suf recs chs (fs.reverse ++ fns) := by
  induction fs with
  | nil => intro fuel suf recs chs fns _; rfl
  | cons fn rest ih =>
    intro fuel suf recs chs fns hf
    have ⟨f, hfeq⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, (nat_sub_add_cancel (Nat.le_trans (by decide : 1 ≤ 16) (nat_le_of_add_left hf))).symm⟩
    rw [hfeq] at hf ⊢
    change parseProgramAux (f + 1) ((emitFnDefToks fn ++ (rest.map emitFnDefToks).flatten) ++ suf) recs chs fns =
      parseProgramAux (f + 1 - (rest.length + 1)) suf recs chs ((fn :: rest).reverse ++ fns)
    rw [Nat.succ_sub_succ, listAppendAssoc]
    have hrestFuel : 4 * ((rest.map emitFnDefToks).flatten ++ suf).length + 16 ≤ f := by
      change 4 * ((emitFnDefToks fn ++ (rest.map emitFnDefToks).flatten) ++ suf).length + 16 ≤ f + 1 at hf
      rw [listAppendAssoc, lenAppend] at hf
      have hfPos : 1 ≤ (emitFnDefToks fn).length := by
        unfold emitFnDefToks; dsimp only
        cases fn.params with
        | nil => dsimp only; repeat rw [lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_add_left 2 _)
        | cons _ _ => dsimp only; repeat rw [lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_add_left 2 _)
      have hle : 1 + ((rest.map emitFnDefToks).flatten ++ suf).length ≤ (emitFnDefToks fn).length + ((rest.map emitFnDefToks).flatten ++ suf).length :=
        Nat.add_le_add_right hfPos _
      have h4 := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hle) 16
      rw [Nat.mul_add] at h4
      have h1 : 4 * 1 + 4 * ((rest.map emitFnDefToks).flatten ++ suf).length + 16 =
          4 * ((rest.map emitFnDefToks).flatten ++ suf).length + 16 + 4 := by
        rw [Nat.add_comm (4 * 1), Nat.add_assoc, Nat.add_comm (4 * 1) 16, ← Nat.add_assoc]
      rw [h1] at h4
      exact nat_le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_left (by decide : 1 ≤ 4) _) (Nat.le_trans h4 hf))
    have hbodyFuel : 4 * (emitStmtsToks fn.body).length + 14 ≤ f + 1 := by
      change 4 * ((emitFnDefToks fn ++ (rest.map emitFnDefToks).flatten) ++ suf).length + 16 ≤ f + 1 at hf
      rw [lenAppend, lenAppend] at hf
      have hle : (emitStmtsToks fn.body).length ≤ (emitFnDefToks fn).length := by
        unfold emitFnDefToks; dsimp only; rw [lenAppend, lenAppend]
        exact Nat.le_trans (Nat.le_add_left _ _) (Nat.le_add_right _ 2)
      exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left 4 (Nat.le_trans hle (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)))) (by decide : 14 ≤ 16)) hf
    have hretFuel : (emitTypeToks fn.retType).length ≤ f + 1 := by
      change 4 * ((emitFnDefToks fn ++ (rest.map emitFnDefToks).flatten) ++ suf).length + 16 ≤ f + 1 at hf
      rw [lenAppend, lenAppend] at hf
      have hle : (emitTypeToks fn.retType).length ≤ (emitFnDefToks fn).length := by
        unfold emitFnDefToks; dsimp only
        cases fn.params with
        | nil =>
          dsimp only
          repeat rw [lenAppend]
          dsimp only [List.length]
          exact Nat.le_trans (Nat.le_add_left _ 3) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ 2)))
        | cons _ _ =>
          dsimp only
          repeat rw [lenAppend]
          dsimp only [List.length]
          exact Nat.le_trans (Nat.le_add_left _ _) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ 2)))
      have hle4 : (emitTypeToks fn.retType).length ≤ 4 * ((emitFnDefToks fn).length + (rest.map emitFnDefToks).flatten.length + suf.length) :=
        Nat.le_trans (Nat.le_trans hle (Nat.le_trans (Nat.le_add_right _ (rest.map emitFnDefToks).flatten.length) (Nat.le_add_right _ suf.length))) (nat_le_mul4 _)
      exact Nat.le_trans hle4 (Nat.le_trans (Nat.le_add_right _ 16) hf)
    cases hp : fn.params with
    | nil =>
      unfold emitFnDefToks; rw [hp]; dsimp only
      repeat rw [listAppendAssoc]
      change (match parseTypeAux (f + 1) (emitTypeToks fn.retType ++ (Token.tDot :: (emitStmtsToks fn.body ++ (Token.tWord "Done" :: Token.tDot :: ((rest.map emitFnDefToks).flatten ++ suf))))) with
        | Except.error e => Except.error e
        | Except.ok (retTy, r4) => (match expectDot r4 with
          | Except.error e => Except.error e
          | Except.ok r5 => (match parseStmtsAux (f + 1) r5 [] with
            | Except.error e => Except.error e
            | Except.ok (body, r6) => (match expectWord "Done" r6 with
              | Except.error e => Except.error e
              | Except.ok r7 => (match expectDot r7 with
                | Except.error e => Except.error e
                | Except.ok r8 => parseProgramAux f r8 recs chs (⟨fn.name, [], retTy, body⟩ :: fns)))))) = _
      rw [parseTypeAux_emit fn.retType hwf.1.2.2.1 (f + 1) _ hretFuel]
      dsimp only [expectDot]
      rw [parseStmtsAux_emit fn.body hwf.1.2.2.2 (f + 1) (.tWord "Done" :: .tDot :: ((rest.map emitFnDefToks).flatten ++ suf)) [] hbodyFuel rfl]
      change parseProgramAux f ((rest.map emitFnDefToks).flatten ++ suf) recs chs (⟨fn.name, [], fn.retType, fn.body⟩ :: fns) = _
      cases fn with
      | mk fnName fnParams fnRet fnBody =>
        cases hp
        rw [ih hwf.2 f suf recs chs (⟨fnName, [], fnRet, fnBody⟩ :: fns) hrestFuel]
        rw [reverse_cons, listAppendAssoc]
        rfl
    | cons p1 pr =>
      have hwfP : AllFieldDeclsWF (p1 :: pr) := by rw [← hp]; exact hwf.1.2.1
      have hpFuel : (joinTokLists [Token.tWord "and"] ((p1 :: pr).map emitFieldDeclToks)).length ≤ f + 1 := by
        change 4 * ((emitFnDefToks fn ++ (rest.map emitFnDefToks).flatten) ++ suf).length + 16 ≤ f + 1 at hf
        rw [lenAppend, lenAppend] at hf
        have hle : (joinTokLists [Token.tWord "and"] ((p1 :: pr).map emitFieldDeclToks)).length ≤ (emitFnDefToks fn).length := by
          unfold emitFnDefToks; rw [hp]; dsimp only
          repeat rw [lenAppend]
          exact Nat.le_trans (Nat.le_add_left _ 3) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ 2)))))
        have hle4 : (joinTokLists [Token.tWord "and"] ((p1 :: pr).map emitFieldDeclToks)).length ≤ 4 * ((emitFnDefToks fn).length + (rest.map emitFnDefToks).flatten.length + suf.length) :=
          Nat.le_trans (Nat.le_trans hle (Nat.le_trans (Nat.le_add_right _ (rest.map emitFnDefToks).flatten.length) (Nat.le_add_right _ suf.length))) (nat_le_mul4 _)
        exact Nat.le_trans hle4 (Nat.le_trans (Nat.le_add_right _ 16) hf)
      unfold emitFnDefToks; rw [hp]; dsimp only
      repeat rw [listAppendAssoc]
      have hpfSuf := parseFieldDecls_emit [Token.tWord "and"] (Or.inr rfl) (p1 :: pr) (by intro h; cases h) hwfP (f + 1)
        (Token.tWord "returning" :: (emitTypeToks fn.retType ++ (Token.tDot :: (emitStmtsToks fn.body ++ (Token.tWord "Done" :: Token.tDot :: ((rest.map emitFnDefToks).flatten ++ suf)))))) [] hpFuel rfl
      change (match parseFieldDecls (f + 1) (joinTokLists [Token.tWord "and"] ((p1 :: pr).map emitFieldDeclToks) ++ (Token.tWord "returning" :: (emitTypeToks fn.retType ++ (Token.tDot :: (emitStmtsToks fn.body ++ (Token.tWord "Done" :: Token.tDot :: ((rest.map emitFnDefToks).flatten ++ suf))))))) [] with
        | Except.error e => Except.error e
        | Except.ok (params, r2) => (match expectWord "returning" r2 with
          | Except.error e => Except.error e
          | Except.ok r3 => (match parseTypeAux (f + 1) r3 with
            | Except.error e => Except.error e
            | Except.ok (retTy, r4) => (match expectDot r4 with
              | Except.error e => Except.error e
              | Except.ok r5 => (match parseStmtsAux (f + 1) r5 [] with
                | Except.error e => Except.error e
                | Except.ok (body, r6) => (match expectWord "Done" r6 with
                  | Except.error e => Except.error e
                  | Except.ok r7 => (match expectDot r7 with
                    | Except.error e => Except.error e
                    | Except.ok r8 => parseProgramAux f r8 recs chs (⟨fn.name, params, retTy, body⟩ :: fns)))))))) = _
      rw [hpfSuf]
      change (match parseTypeAux (f + 1) (emitTypeToks fn.retType ++ (Token.tDot :: (emitStmtsToks fn.body ++ (Token.tWord "Done" :: Token.tDot :: ((rest.map emitFnDefToks).flatten ++ suf))))) with
        | Except.error e => Except.error e
        | Except.ok (retTy, r4) => (match expectDot r4 with
          | Except.error e => Except.error e
          | Except.ok r5 => (match parseStmtsAux (f + 1) r5 [] with
            | Except.error e => Except.error e
            | Except.ok (body, r6) => (match expectWord "Done" r6 with
              | Except.error e => Except.error e
              | Except.ok r7 => (match expectDot r7 with
                | Except.error e => Except.error e
                | Except.ok r8 => parseProgramAux f r8 recs chs (⟨fn.name, p1 :: pr, retTy, body⟩ :: fns)))))) = _
      rw [parseTypeAux_emit fn.retType hwf.1.2.2.1 (f + 1) _ hretFuel]
      dsimp only [expectDot]
      rw [parseStmtsAux_emit fn.body hwf.1.2.2.2 (f + 1) (.tWord "Done" :: .tDot :: ((rest.map emitFnDefToks).flatten ++ suf)) [] hbodyFuel rfl]
      change parseProgramAux f ((rest.map emitFnDefToks).flatten ++ suf) recs chs (⟨fn.name, p1 :: pr, fn.retType, fn.body⟩ :: fns) = _
      cases fn with
      | mk fnName fnParams fnRet fnBody =>
        cases hp
        rw [ih hwf.2 f suf recs chs (⟨fnName, p1 :: pr, fnRet, fnBody⟩ :: fns) hrestFuel]
        rw [reverse_cons, listAppendAssoc]
        rfl

private theorem flatten_append {α : Type} (a b : List (List α)) :
    (a ++ b).flatten = a.flatten ++ b.flatten := by
  induction a with
  | nil => rfl
  | cons x xs ih =>
    change x ++ (xs ++ b).flatten = (x ++ xs.flatten) ++ b.flatten
    rw [ih, listAppendAssoc]

/-- **Stage B Theorem (Zero Axioms)**: Every canonical token stream `emitProgramToks p`
    parses identically back to `p`. -/
theorem parseTokens_emitProgramToks (p : Program) (hwf : WellFormedProseProgram p) :
    parseTokens (emitProgramToks p) = .ok p := by
  unfold parseTokens emitProgramToks
  rw [joinTokLists_nil_eq, flatten_append, flatten_append]
  have hlenR : p.records.length ≤ (p.records.map emitRecordDefToks).flatten.length := by
    induction p.records with
    | nil => exact Nat.le_refl 0
    | cons r rest ihr =>
      change rest.length + 1 ≤ (emitRecordDefToks r ++ (rest.map emitRecordDefToks).flatten).length
      rw [lenAppend]
      have hrPos : 1 ≤ (emitRecordDefToks r).length := by
        unfold emitRecordDefToks; rw [lenAppend, lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 3) (Nat.le_trans (Nat.le_add_right 3 _) (Nat.le_add_right _ 1))
      rw [Nat.add_comm rest.length 1]
      exact Nat.add_le_add hrPos ihr
  have hlenC : p.choices.length ≤ (p.choices.map emitChoiceDefToks).flatten.length := by
    induction p.choices with
    | nil => exact Nat.le_refl 0
    | cons c rest ihc =>
      change rest.length + 1 ≤ (emitChoiceDefToks c ++ (rest.map emitChoiceDefToks).flatten).length
      rw [lenAppend]
      have hcPos : 1 ≤ (emitChoiceDefToks c).length := by
        unfold emitChoiceDefToks; rw [lenAppend, lenAppend]; exact Nat.le_trans (by decide : 1 ≤ 4) (Nat.le_trans (Nat.le_add_right 4 _) (Nat.le_add_right _ 1))
      rw [Nat.add_comm rest.length 1]
      exact Nat.add_le_add hcPos ihc
  let rt := (p.records.map emitRecordDefToks).flatten
  let ct := (p.choices.map emitChoiceDefToks).flatten
  let ft := (p.functions.map emitFnDefToks).flatten
  rw [listAppendAssoc]
  have hfAll : 4 * (rt ++ (ct ++ ft)).length + 16 ≤ (rt ++ (ct ++ ft)).length * 4 + 16 := by
    rw [nat_mul_comm_four]
    exact Nat.le_refl _
  rw [parseProgramAux_records p.records hwf.1 _ (ct ++ ft) [] [] [] hfAll]
  have hfC : 4 * (ct ++ ft).length + 16 ≤ ((rt ++ (ct ++ ft)).length * 4 + 16) - p.records.length := by
    refine nat_sub_le_sub ?_
    rw [lenAppend rt (ct ++ ft), nat_add_mul, nat_mul_comm_four rt.length, nat_mul_comm_four (ct ++ ft).length]
    have h4r : p.records.length ≤ 4 * rt.length := by
      refine Nat.le_trans hlenR ?_; exact nat_le_mul4 rt.length
    rw [Nat.add_assoc (4 * (ct ++ ft).length) 16 p.records.length, Nat.add_comm 16 p.records.length]
    rw [← Nat.add_assoc, Nat.add_comm (4 * (ct ++ ft).length) p.records.length]
    exact Nat.add_le_add_right (Nat.add_le_add_right h4r _) 16
  rw [parseProgramAux_choices p.choices hwf.2.1 _ ft (p.records.reverse ++ []) [] [] hfC]
  have hfF : 4 * (ft ++ []).length + 16 ≤ (((rt ++ (ct ++ ft)).length * 4 + 16) - p.records.length) - p.choices.length := by
    refine nat_sub_le_sub ?_
    refine nat_sub_le_sub ?_
    rw [listAppendNil, lenAppend, lenAppend, nat_add_mul, nat_add_mul]
    rw [nat_mul_comm_four rt.length, nat_mul_comm_four ct.length, nat_mul_comm_four ft.length]
    have h4r : p.records.length ≤ 4 * rt.length := by
      refine Nat.le_trans hlenR ?_; exact nat_le_mul4 rt.length
    have h4c : p.choices.length ≤ 4 * ct.length := by
      refine Nat.le_trans hlenC ?_; exact nat_le_mul4 ct.length
    have hsum : (4 * ft.length + 16 + p.choices.length) + p.records.length =
        p.records.length + (p.choices.length + 4 * ft.length) + 16 := by
      rw [Nat.add_assoc (4 * ft.length) 16 p.choices.length, Nat.add_comm 16 p.choices.length]
      rw [← Nat.add_assoc, Nat.add_comm (4 * ft.length) p.choices.length]
      rw [Nat.add_assoc (p.choices.length + 4 * ft.length) 16 p.records.length, Nat.add_comm 16 p.records.length]
      rw [← Nat.add_assoc, Nat.add_comm (p.choices.length + 4 * ft.length) p.records.length]
    rw [hsum]
    exact Nat.add_le_add_right (Nat.add_le_add h4r (Nat.add_le_add_right h4c _)) 16
  have hstep := parseProgramAux_fns p.functions hwf.2.2 _ [] (p.records.reverse ++ []) (p.choices.reverse ++ []) [] hfF
  rw [listAppendNil] at hstep
  rw [hstep]
  cases (((((rt ++ (ct ++ ft)).length * 4 + 16) - p.records.length) - p.choices.length) - p.functions.length) with
  | zero =>
    change Except.ok (Program.mk (p.records.reverse ++ []).reverse (p.choices.reverse ++ []).reverse (p.functions.reverse ++ []).reverse) = Except.ok p
    rw [listAppendNil, listAppendNil, listAppendNil, reverse_reverse, reverse_reverse, reverse_reverse]
  | succ _ =>
    change Except.ok (Program.mk (p.records.reverse ++ []).reverse (p.choices.reverse ++ []).reverse (p.functions.reverse ++ []).reverse) = Except.ok p
    rw [listAppendNil, listAppendNil, listAppendNil, reverse_reverse, reverse_reverse, reverse_reverse]

/-! ### 6. Main Universal Fluid Prose Round-Trip & Checker Idempotence Theorems (Zero Axioms) -/

/-- **Main Universal `Parser` / `EmitProse` Round-Trip Theorem (Zero Axioms)**:
    For EVERY well-formed FoldProse AST `p` (arbitrary records, choices, functions,
    statements, nested SFT expressions, positive counts/parts/ratios, and full multi-byte
    UTF-8 NUL-free string literals), emitting `p` into plain-English Fluid Prose and
    re-parsing via `Parser.parseSource` recovers `p` identically. -/
theorem parseSource_emitProgram_universal (p : Program) (hwf : WellFormedProseProgram p) :
    parseSource (emitProgram p) = .ok p := by
  unfold parseSource
  rw [lex_emitProgram_eq p hwf]
  exact parseTokens_emitProgramToks p hwf

/-! #### Preservation Across `Checker.normalizeProgram` & `Checker.checkProgram` -/

private theorem ftypeToProse_unresolve (ty : FType) :
    ftypeToProse (unresolveType ty) = ftypeToProse ty := by
  induction ty with
  | tList inner ih => unfold unresolveType ftypeToProse; rw [ih]
  | _ => rfl

mutual
  private theorem emitExpr_unresolve (e : Expr) :
      emitExpr (unresolveExpr e) = emitExpr e := by
    match e with
    | .eCount _ => rfl
    | .ePart _ => rfl
    | .eRatio _ => rfl
    | .eEmptyOne => rfl
    | .eBool _ => rfl
    | .eText _ => rfl
    | .eEmptyList ty => unfold unresolveExpr emitExpr; rw [ftypeToProse_unresolve]
    | .eVar _ => rfl
    | .eUn op arg => unfold unresolveExpr emitExpr; rw [emitExpr_unresolve arg]
    | .eBin op l r => unfold unresolveExpr emitExpr; rw [emitExpr_unresolve l, emitExpr_unresolve r]
    | .eListSet xs p v => unfold unresolveExpr emitExpr; rw [emitExpr_unresolve xs, emitExpr_unresolve p, emitExpr_unresolve v]
    | .eTextSlice t s l => unfold unresolveExpr emitExpr; rw [emitExpr_unresolve t, emitExpr_unresolve s, emitExpr_unresolve l]
    | .eRecord rn fs => unfold unresolveExpr emitExpr; rw [emitRecordFields_unresolve fs]
    | .eField t f => unfold unresolveExpr emitExpr; rw [emitExpr_unresolve t]
    | .eChoice cn vn args =>
      cases args with
      | nil => rfl
      | cons a ar =>
        change strApp "choice " (strApp cn (strApp " " (strApp vn (strApp " with " (joinTexts " and " (emitExprArgs (unresolveExprList (a :: ar)))))))) =
               strApp "choice " (strApp cn (strApp " " (strApp vn (strApp " with " (joinTexts " and " (emitExprArgs (a :: ar)))))))
        rw [emitExprArgs_unresolve (a :: ar)]
    | .eCall fn args =>
      cases args with
      | nil => rfl
      | cons a ar =>
        change strApp "call " (strApp fn (strApp " with " (joinTexts " and " (emitExprArgs (unresolveExprList (a :: ar)))))) =
               strApp "call " (strApp fn (strApp " with " (joinTexts " and " (emitExprArgs (a :: ar)))))
        rw [emitExprArgs_unresolve (a :: ar)]
    | .eReadLine => rfl
    | .eReadSource => rfl

  private theorem emitRecordFields_unresolve (fs : List (String × Expr)) :
      emitRecordFields (unresolveRecordFields fs) = emitRecordFields fs := by
    match fs with
    | [] => rfl
    | (k, e) :: rest =>
      unfold unresolveRecordFields emitRecordFields
      rw [emitExpr_unresolve e, emitRecordFields_unresolve rest]

  private theorem emitExprArgs_unresolve (es : List Expr) :
      emitExprArgs (unresolveExprList es) = emitExprArgs es := by
    match es with
    | [] => rfl
    | e :: rest =>
      unfold unresolveExprList emitExprArgs
      rw [emitExpr_unresolve e, emitExprArgs_unresolve rest]
end

mutual
  private theorem emitStmt_unresolve (s : Stmt) :
      emitStmt (unresolveStmt s) = emitStmt s := by
    match s with
    | .sLet v e => unfold unresolveStmt emitStmt; rw [emitExpr_unresolve e]
    | .sSet v e => unfold unresolveStmt emitStmt; rw [emitExpr_unresolve e]
    | .sSay e => unfold unresolveStmt emitStmt; rw [emitExpr_unresolve e]
    | .sReturn e => unfold unresolveStmt emitStmt; rw [emitExpr_unresolve e]
    | .sIf c tb eb =>
      cases eb with
      | nil =>
        change strApp (strApp "If " (strApp (emitExpr (unresolveExpr c)) (strApp ".\n" (emitStmts (unresolveStmts tb))))) "Done." =
               strApp (strApp "If " (strApp (emitExpr c) (strApp ".\n" (emitStmts tb)))) "Done."
        rw [emitExpr_unresolve c, emitStmts_unresolve tb]
      | cons e1 er =>
        change strApp (strApp "If " (strApp (emitExpr (unresolveExpr c)) (strApp ".\n" (emitStmts (unresolveStmts tb))))) (strApp "Otherwise.\n" (strApp (emitStmts (unresolveStmts (e1 :: er))) "Done.")) =
               strApp (strApp "If " (strApp (emitExpr c) (strApp ".\n" (emitStmts tb)))) (strApp "Otherwise.\n" (strApp (emitStmts (e1 :: er)) "Done."))
        rw [emitExpr_unresolve c, emitStmts_unresolve tb, emitStmts_unresolve (e1 :: er)]
    | .sWhile c b => unfold unresolveStmt emitStmt; rw [emitExpr_unresolve c, emitStmts_unresolve b]
    | .sCheck s arms => unfold unresolveStmt emitStmt; rw [emitExpr_unresolve s, emitCheckArms_unresolve arms]

  private theorem emitStmts_unresolve (ss : List Stmt) :
      emitStmts (unresolveStmts ss) = emitStmts ss := by
    match ss with
    | [] => rfl
    | s :: rest => unfold unresolveStmts emitStmts; rw [emitStmt_unresolve s, emitStmts_unresolve rest]

  private theorem emitCheckArms_unresolve (arms : List (String × List String × List Stmt)) :
      emitCheckArms (unresolveCheckArms arms) = emitCheckArms arms := by
    match arms with
    | [] => rfl
    | (vn, bs, body) :: rest =>
      unfold unresolveCheckArms emitCheckArms
      rw [emitStmts_unresolve body, emitCheckArms_unresolve rest]
end

private theorem map_emitFieldDecl_unresolve (ps : List (String × FType)) :
    (unresolveTypedPairs ps).map emitFieldDecl = ps.map emitFieldDecl := by
  induction ps with
  | nil => rfl
  | cons p rest ih =>
    unfold unresolveTypedPairs
    dsimp only [List.map]
    have h1 : emitFieldDecl (p.1, unresolveType p.2) = emitFieldDecl p := by
      unfold emitFieldDecl; dsimp only; rw [ftypeToProse_unresolve]
    rw [h1, ih]

theorem emitProgram_unresolveProgram (p : Program) :
    emitProgram (unresolveProgram p) = emitProgram p := by
  have hr : (p.records.map unresolveRecordDef).map emitRecordDef = p.records.map emitRecordDef := by
    induction p.records with
    | nil => rfl
    | cons r rest ih =>
      change emitRecordDef (unresolveRecordDef r) :: (rest.map unresolveRecordDef).map emitRecordDef = emitRecordDef r :: rest.map emitRecordDef
      have hr1 : emitRecordDef (unresolveRecordDef r) = emitRecordDef r := by
        unfold unresolveRecordDef emitRecordDef; dsimp only; rw [map_emitFieldDecl_unresolve]
      rw [hr1, ih]
  have hc : (p.choices.map unresolveChoiceDef).map emitChoiceDef = p.choices.map emitChoiceDef := by
    induction p.choices with
    | nil => rfl
    | cons c rest ih =>
      have hv : (c.variants.map unresolveVariantDef).map emitVariantDef = c.variants.map emitVariantDef := by
        induction c.variants with
        | nil => rfl
        | cons v vrest ihv =>
          change emitVariantDef (unresolveVariantDef v) :: (vrest.map unresolveVariantDef).map emitVariantDef = emitVariantDef v :: vrest.map emitVariantDef
          have hv1 : emitVariantDef (unresolveVariantDef v) = emitVariantDef v := by
            unfold unresolveVariantDef emitVariantDef
            cases v.payload with
            | nil => rfl
            | cons p1 pr => change strApp v.name (strApp " with " (joinTexts " and " ((unresolveTypedPairs (p1 :: pr)).map emitFieldDecl))) = _; rw [map_emitFieldDecl_unresolve]
          rw [hv1, ihv]
      change emitChoiceDef (unresolveChoiceDef c) :: (rest.map unresolveChoiceDef).map emitChoiceDef = emitChoiceDef c :: rest.map emitChoiceDef
      have hc1 : emitChoiceDef (unresolveChoiceDef c) = emitChoiceDef c := by
        unfold unresolveChoiceDef emitChoiceDef; dsimp only; rw [hv]
      rw [hc1, ih]
  have hf : (p.functions.map unresolveFnDef).map emitFnDef = p.functions.map emitFnDef := by
    induction p.functions with
    | nil => rfl
    | cons f rest ih =>
      change emitFnDef (unresolveFnDef f) :: (rest.map unresolveFnDef).map emitFnDef = emitFnDef f :: rest.map emitFnDef
      have hf1 : emitFnDef (unresolveFnDef f) = emitFnDef f := by
        unfold unresolveFnDef emitFnDef
        cases f.params with
        | nil => dsimp only [unresolveTypedPairs]; rw [ftypeToProse_unresolve, emitStmts_unresolve]
        | cons p1 pr =>
          change strApp (strApp "To " (strApp f.name (strApp " with " (strApp (joinTexts " and " ((unresolveTypedPairs (p1 :: pr)).map emitFieldDecl)) (strApp " returning " (strApp (ftypeToProse (unresolveType f.retType)) ".\n")))))) (strApp (emitStmts (unresolveStmts f.body)) "Done.") = _
          rw [map_emitFieldDecl_unresolve, ftypeToProse_unresolve, emitStmts_unresolve]
      rw [hf1, ih]
  unfold unresolveProgram emitProgram
  dsimp only
  rw [hr, hc, hf]

/-! #### Resolution Idempotence (`normalizeProgram (unresolveProgram p') = .ok p'`) -/

private theorem lookupRecord_map_names {recs1 recs2 : List RecordDef} {name : String}
    (h : recs1.map RecordDef.name = recs2.map RecordDef.name) :
    (lookupRecord recs1 name).isSome = (lookupRecord recs2 name).isSome := by
  induction recs1 generalizing recs2 with
  | nil => cases recs2 with | nil => rfl | cons _ _ => cases h
  | cons r1 rest1 ih =>
    cases recs2 with
    | nil => cases h
    | cons r2 rest2 =>
      injection h with hn hrest
      unfold lookupRecord
      rw [hn]
      cases strEq r2.name name with
      | true => rfl
      | false => exact ih hrest

private theorem lookupChoice_map_names {chs1 chs2 : List ChoiceDef} {name : String}
    (h : chs1.map ChoiceDef.name = chs2.map ChoiceDef.name) :
    (lookupChoice chs1 name).isSome = (lookupChoice chs2 name).isSome := by
  induction chs1 generalizing chs2 with
  | nil => cases chs2 with | nil => rfl | cons _ _ => cases h
  | cons c1 rest1 ih =>
    cases chs2 with
    | nil => cases h
    | cons c2 rest2 =>
      injection h with hn hrest
      unfold lookupChoice
      rw [hn]
      cases strEq c2.name name with
      | true => rfl
      | false => exact ih hrest

private theorem resolveType_eq_of_names {r1 r2 : List RecordDef} {c1 c2 : List ChoiceDef}
    (hr : r1.map RecordDef.name = r2.map RecordDef.name)
    (hc : c1.map ChoiceDef.name = c2.map ChoiceDef.name)
    (ty : FType) :
    resolveType r1 c1 ty = resolveType r2 c2 ty := by
  induction ty with
  | tList inner ih =>
    unfold resolveType; rw [ih]
  | tRecord name =>
    unfold resolveType
    have h1 := lookupRecord_map_names (name := name) hr
    have h2 := lookupChoice_map_names (name := name) hc
    cases lr1 : lookupRecord r1 name with
    | some _ =>
      cases lr2 : lookupRecord r2 name with
      | some _ => rfl
      | none => rw [lr1, lr2] at h1; cases h1
    | none =>
      cases lr2 : lookupRecord r2 name with
      | some _ => rw [lr1, lr2] at h1; cases h1
      | none =>
        cases lc1 : lookupChoice c1 name with
        | some _ =>
          cases lc2 : lookupChoice c2 name with
          | some _ => rfl
          | none => rw [lc1, lc2] at h2; cases h2
        | none =>
          cases lc2 : lookupChoice c2 name with
          | some _ => rw [lc1, lc2] at h2; cases h2
          | none => rfl
  | tChoice name =>
    unfold resolveType
    have h2 := lookupChoice_map_names (name := name) hc
    cases lc1 : lookupChoice c1 name with
    | some _ =>
      cases lc2 : lookupChoice c2 name with
      | some _ => rfl
      | none => rw [lc1, lc2] at h2; cases h2
    | none =>
      cases lc2 : lookupChoice c2 name with
      | some _ => rw [lc1, lc2] at h2; cases h2
      | none => rfl
  | _ => rfl

private theorem lookupRecord_none_of_disjoint {recs : List RecordDef} {chs : List ChoiceDef}
    (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
    {name : String} {cdef : ChoiceDef} (hlc : lookupChoice chs name = some cdef) :
    lookupRecord recs name = none := by
  have hmemC : listContainsStr name (chs.map ChoiceDef.name) = true := by
    clear hdisj
    induction chs with
    | nil => cases hlc
    | cons c cr ih =>
      unfold lookupChoice at hlc
      change (if strEq c.name name = true then true else listContainsStr name (cr.map ChoiceDef.name)) = true
      cases heq : strEq c.name name with
      | true => rfl
      | false => rw [heq] at hlc; exact ih hlc
  induction recs with
  | nil => rfl
  | cons r rr ih =>
    dsimp only [List.map] at hdisj
    unfold checkDisjointNames at hdisj
    cases hc : listContainsStr r.name (chs.map ChoiceDef.name) with
    | true => rw [hc] at hdisj; cases hdisj
    | false =>
      rw [hc] at hdisj
      unfold lookupRecord
      cases heq : strEq r.name name with
      | true => cases strEq_eq heq; rw [hmemC] at hc; cases hc
      | false => exact ih hdisj

private theorem resolveType_unresolve_idempotent {recs : List RecordDef} {chs : List ChoiceDef}
    (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
    {ty ty' : FType} (hres : resolveType recs chs ty = .ok ty') :
    resolveType recs chs (unresolveType ty') = .ok ty' := by
  induction ty generalizing ty' with
  | tCount => cases hres; rfl
  | tPart => cases hres; rfl
  | tRatio => cases hres; rfl
  | tScalar => cases hres; rfl
  | tBool => cases hres; rfl
  | tText => cases hres; rfl
  | tList inner ih =>
    unfold resolveType at hres
    cases hi : resolveType recs chs inner with
    | error _ => rw [hi] at hres; cases hres
    | ok inner' =>
      rw [hi] at hres; cases hres
      unfold unresolveType resolveType
      rw [ih hi]
  | tRecord name =>
    unfold resolveType at hres
    cases lr : lookupRecord recs name with
    | some _ =>
      rw [lr] at hres; cases hres
      unfold unresolveType resolveType
      rw [lr]
    | none =>
      rw [lr] at hres
      cases lc : lookupChoice chs name with
      | none => rw [lc] at hres; cases hres
      | some cdef =>
        rw [lc] at hres; cases hres
        unfold unresolveType resolveType
        rw [lr, lc]
  | tChoice name =>
    unfold resolveType at hres
    cases lc : lookupChoice chs name with
    | none => rw [lc] at hres; cases hres
    | some cdef =>
      rw [lc] at hres; cases hres
      unfold unresolveType resolveType
      rw [lookupRecord_none_of_disjoint hdisj lc, lc]

private theorem resolveTypedPairs_unresolve_idempotent {recs : List RecordDef} {chs : List ChoiceDef}
    (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
    {ps ps' : List (String × FType)} (hres : resolveTypedPairs recs chs ps = .ok ps') :
    resolveTypedPairs recs chs (unresolveTypedPairs ps') = .ok ps' := by
  induction ps generalizing ps' with
  | nil => cases hres; rfl
  | cons kv rest ih =>
    unfold resolveTypedPairs at hres
    cases ht : resolveType recs chs kv.2 with
    | error _ => rw [ht] at hres; cases hres
    | ok t' =>
      rw [ht] at hres; dsimp only at hres
      cases hr : resolveTypedPairs recs chs rest with
      | error _ => rw [hr] at hres; cases hres
      | ok rest' =>
        rw [hr] at hres; cases hres
        unfold unresolveTypedPairs resolveTypedPairs
        rw [resolveType_unresolve_idempotent hdisj ht]
        dsimp only
        rw [ih hr]

mutual
  private theorem resolveExpr_unresolve_idempotent (recs : List RecordDef) (chs : List ChoiceDef)
      (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
      (e e' : Expr) (hres : resolveExpr recs chs e = .ok e') :
      resolveExpr recs chs (unresolveExpr e') = .ok e' := by
    match e with
    | .eCount _ => cases hres; rfl
    | .ePart _ => cases hres; rfl
    | .eRatio _ => cases hres; rfl
    | .eEmptyOne => cases hres; rfl
    | .eBool _ => cases hres; rfl
    | .eText _ => cases hres; rfl
    | .eVar _ => cases hres; rfl
    | .eReadLine => cases hres; rfl
    | .eReadSource => cases hres; rfl
    | .eEmptyList ty =>
      unfold resolveExpr at hres
      cases ht : resolveType recs chs ty with
      | error _ => rw [ht] at hres; cases hres
      | ok t' => rw [ht] at hres; cases hres; unfold unresolveExpr resolveExpr; rw [resolveType_unresolve_idempotent hdisj ht]
    | .eUn op arg =>
      unfold resolveExpr at hres
      cases ha : resolveExpr recs chs arg with
      | error _ => rw [ha] at hres; cases hres
      | ok a' => rw [ha] at hres; cases hres; unfold unresolveExpr resolveExpr; rw [resolveExpr_unresolve_idempotent recs chs hdisj arg a' ha]
    | .eBin op l r =>
      unfold resolveExpr at hres
      cases hl : resolveExpr recs chs l with
      | error _ => rw [hl] at hres; cases hres
      | ok l' =>
        rw [hl] at hres; dsimp only at hres
        cases hr : resolveExpr recs chs r with
        | error _ => rw [hr] at hres; cases hres
        | ok r' =>
          rw [hr] at hres; cases hres
          unfold unresolveExpr resolveExpr
          rw [resolveExpr_unresolve_idempotent recs chs hdisj l l' hl]
          dsimp only
          rw [resolveExpr_unresolve_idempotent recs chs hdisj r r' hr]
    | .eListSet xs p v =>
      unfold resolveExpr at hres
      cases h1 : resolveExpr recs chs xs with
      | error _ => rw [h1] at hres; cases hres
      | ok x' =>
        rw [h1] at hres; dsimp only at hres
        cases h2 : resolveExpr recs chs p with
        | error _ => rw [h2] at hres; cases hres
        | ok p' =>
          rw [h2] at hres; dsimp only at hres
          cases h3 : resolveExpr recs chs v with
          | error _ => rw [h3] at hres; cases hres
          | ok v' =>
            rw [h3] at hres; cases hres
            unfold unresolveExpr resolveExpr
            rw [resolveExpr_unresolve_idempotent recs chs hdisj xs x' h1]; dsimp only
            rw [resolveExpr_unresolve_idempotent recs chs hdisj p p' h2]; dsimp only
            rw [resolveExpr_unresolve_idempotent recs chs hdisj v v' h3]
    | .eTextSlice t s l =>
      unfold resolveExpr at hres
      cases h1 : resolveExpr recs chs t with
      | error _ => rw [h1] at hres; cases hres
      | ok t' =>
        rw [h1] at hres; dsimp only at hres
        cases h2 : resolveExpr recs chs s with
        | error _ => rw [h2] at hres; cases hres
        | ok s' =>
          rw [h2] at hres; dsimp only at hres
          cases h3 : resolveExpr recs chs l with
          | error _ => rw [h3] at hres; cases hres
          | ok l' =>
            rw [h3] at hres; cases hres
            unfold unresolveExpr resolveExpr
            rw [resolveExpr_unresolve_idempotent recs chs hdisj t t' h1]; dsimp only
            rw [resolveExpr_unresolve_idempotent recs chs hdisj s s' h2]; dsimp only
            rw [resolveExpr_unresolve_idempotent recs chs hdisj l l' h3]
    | .eRecord rn fs =>
      unfold resolveExpr at hres
      cases hf : resolveFieldExprs recs chs fs with
      | error _ => rw [hf] at hres; cases hres
      | ok fs' => rw [hf] at hres; cases hres; unfold unresolveExpr resolveExpr; rw [resolveFieldExprs_unresolve_idempotent recs chs hdisj fs fs' hf]
    | .eField t f =>
      unfold resolveExpr at hres
      cases ht : resolveExpr recs chs t with
      | error _ => rw [ht] at hres; cases hres
      | ok t' => rw [ht] at hres; cases hres; unfold unresolveExpr resolveExpr; rw [resolveExpr_unresolve_idempotent recs chs hdisj t t' ht]
    | .eChoice cn vn args =>
      unfold resolveExpr at hres
      cases ha : resolveExprList recs chs args with
      | error _ => rw [ha] at hres; cases hres
      | ok args' => rw [ha] at hres; cases hres; unfold unresolveExpr resolveExpr; rw [resolveExprList_unresolve_idempotent recs chs hdisj args args' ha]
    | .eCall fn args =>
      unfold resolveExpr at hres
      cases ha : resolveExprList recs chs args with
      | error _ => rw [ha] at hres; cases hres
      | ok args' => rw [ha] at hres; cases hres; unfold unresolveExpr resolveExpr; rw [resolveExprList_unresolve_idempotent recs chs hdisj args args' ha]

  private theorem resolveFieldExprs_unresolve_idempotent (recs : List RecordDef) (chs : List ChoiceDef)
      (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
      (fs fs' : List (String × Expr)) (hres : resolveFieldExprs recs chs fs = .ok fs') :
      resolveFieldExprs recs chs (unresolveRecordFields fs') = .ok fs' := by
    match fs with
    | [] => cases hres; rfl
    | (k, e) :: rest =>
      unfold resolveFieldExprs at hres
      cases he : resolveExpr recs chs e with
      | error _ => rw [he] at hres; cases hres
      | ok e' =>
        rw [he] at hres; dsimp only at hres
        cases hr : resolveFieldExprs recs chs rest with
        | error _ => rw [hr] at hres; cases hres
        | ok rest' =>
          rw [hr] at hres; cases hres
          unfold unresolveRecordFields resolveFieldExprs
          rw [resolveExpr_unresolve_idempotent recs chs hdisj e e' he]; dsimp only
          rw [resolveFieldExprs_unresolve_idempotent recs chs hdisj rest rest' hr]

  private theorem resolveExprList_unresolve_idempotent (recs : List RecordDef) (chs : List ChoiceDef)
      (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
      (es es' : List Expr) (hres : resolveExprList recs chs es = .ok es') :
      resolveExprList recs chs (unresolveExprList es') = .ok es' := by
    match es with
    | [] => cases hres; rfl
    | e :: rest =>
      unfold resolveExprList at hres
      cases he : resolveExpr recs chs e with
      | error _ => rw [he] at hres; cases hres
      | ok e' =>
        rw [he] at hres; dsimp only at hres
        cases hr : resolveExprList recs chs rest with
        | error _ => rw [hr] at hres; cases hres
        | ok rest' =>
          rw [hr] at hres; cases hres
          unfold unresolveExprList resolveExprList
          rw [resolveExpr_unresolve_idempotent recs chs hdisj e e' he]; dsimp only
          rw [resolveExprList_unresolve_idempotent recs chs hdisj rest rest' hr]
end

mutual
  private theorem resolveStmt_unresolve_idempotent (recs : List RecordDef) (chs : List ChoiceDef)
      (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
      (s s' : Stmt) (hres : resolveStmt recs chs s = .ok s') :
      resolveStmt recs chs (unresolveStmt s') = .ok s' := by
    match s with
    | .sLet v e =>
      unfold resolveStmt at hres
      cases he : resolveExpr recs chs e with
      | error _ => rw [he] at hres; cases hres
      | ok e' => rw [he] at hres; cases hres; unfold unresolveStmt resolveStmt; rw [resolveExpr_unresolve_idempotent recs chs hdisj e e' he]
    | .sSet v e =>
      unfold resolveStmt at hres
      cases he : resolveExpr recs chs e with
      | error _ => rw [he] at hres; cases hres
      | ok e' => rw [he] at hres; cases hres; unfold unresolveStmt resolveStmt; rw [resolveExpr_unresolve_idempotent recs chs hdisj e e' he]
    | .sSay e =>
      unfold resolveStmt at hres
      cases he : resolveExpr recs chs e with
      | error _ => rw [he] at hres; cases hres
      | ok e' => rw [he] at hres; cases hres; unfold unresolveStmt resolveStmt; rw [resolveExpr_unresolve_idempotent recs chs hdisj e e' he]
    | .sReturn e =>
      unfold resolveStmt at hres
      cases he : resolveExpr recs chs e with
      | error _ => rw [he] at hres; cases hres
      | ok e' => rw [he] at hres; cases hres; unfold unresolveStmt resolveStmt; rw [resolveExpr_unresolve_idempotent recs chs hdisj e e' he]
    | .sIf c tb eb =>
      unfold resolveStmt at hres
      cases hc : resolveExpr recs chs c with
      | error _ => rw [hc] at hres; cases hres
      | ok c' =>
        rw [hc] at hres; dsimp only at hres
        cases h1 : resolveStmts recs chs tb with
        | error _ => rw [h1] at hres; cases hres
        | ok tb' =>
          rw [h1] at hres; dsimp only at hres
          cases h2 : resolveStmts recs chs eb with
          | error _ => rw [h2] at hres; cases hres
          | ok eb' =>
            rw [h2] at hres; cases hres
            unfold unresolveStmt resolveStmt
            rw [resolveExpr_unresolve_idempotent recs chs hdisj c c' hc]; dsimp only
            rw [resolveStmts_unresolve_idempotent recs chs hdisj tb tb' h1]; dsimp only
            rw [resolveStmts_unresolve_idempotent recs chs hdisj eb eb' h2]
    | .sWhile c b =>
      unfold resolveStmt at hres
      cases hc : resolveExpr recs chs c with
      | error _ => rw [hc] at hres; cases hres
      | ok c' =>
        rw [hc] at hres; dsimp only at hres
        cases hb : resolveStmts recs chs b with
        | error _ => rw [hb] at hres; cases hres
        | ok b' =>
          rw [hb] at hres; cases hres
          unfold unresolveStmt resolveStmt
          rw [resolveExpr_unresolve_idempotent recs chs hdisj c c' hc]; dsimp only
          rw [resolveStmts_unresolve_idempotent recs chs hdisj b b' hb]
    | .sCheck sc arms =>
      unfold resolveStmt at hres
      cases hs : resolveExpr recs chs sc with
      | error _ => rw [hs] at hres; cases hres
      | ok sc' =>
        rw [hs] at hres; dsimp only at hres
        cases ha : resolveCheckArms recs chs arms with
        | error _ => rw [ha] at hres; cases hres
        | ok arms' =>
          rw [ha] at hres; cases hres
          unfold unresolveStmt resolveStmt
          rw [resolveExpr_unresolve_idempotent recs chs hdisj sc sc' hs]; dsimp only
          rw [resolveCheckArms_unresolve_idempotent recs chs hdisj arms arms' ha]

  private theorem resolveStmts_unresolve_idempotent (recs : List RecordDef) (chs : List ChoiceDef)
      (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
      (ss ss' : List Stmt) (hres : resolveStmts recs chs ss = .ok ss') :
      resolveStmts recs chs (unresolveStmts ss') = .ok ss' := by
    match ss with
    | [] => cases hres; rfl
    | s :: rest =>
      unfold resolveStmts at hres
      cases hs : resolveStmt recs chs s with
      | error _ => rw [hs] at hres; cases hres
      | ok s' =>
        rw [hs] at hres; dsimp only at hres
        cases hr : resolveStmts recs chs rest with
        | error _ => rw [hr] at hres; cases hres
        | ok rest' =>
          rw [hr] at hres; cases hres
          unfold unresolveStmts resolveStmts
          rw [resolveStmt_unresolve_idempotent recs chs hdisj s s' hs]; dsimp only
          rw [resolveStmts_unresolve_idempotent recs chs hdisj rest rest' hr]

  private theorem resolveCheckArms_unresolve_idempotent (recs : List RecordDef) (chs : List ChoiceDef)
      (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
      (arms arms' : List (String × List String × List Stmt)) (hres : resolveCheckArms recs chs arms = .ok arms') :
      resolveCheckArms recs chs (unresolveCheckArms arms') = .ok arms' := by
    match arms with
    | [] => cases hres; rfl
    | (vn, bs, body) :: rest =>
      unfold resolveCheckArms at hres
      cases hb : resolveStmts recs chs body with
      | error _ => rw [hb] at hres; cases hres
      | ok b' =>
        rw [hb] at hres; dsimp only at hres
        cases hr : resolveCheckArms recs chs rest with
        | error _ => rw [hr] at hres; cases hres
        | ok rest' =>
          rw [hr] at hres; cases hres
          unfold unresolveCheckArms resolveCheckArms
          rw [resolveStmts_unresolve_idempotent recs chs hdisj body b' hb]; dsimp only
          rw [resolveCheckArms_unresolve_idempotent recs chs hdisj rest rest' hr]
end

private theorem resolveTypedPairs_names_eq {recs chs ps ps'}
    (h : resolveTypedPairs recs chs ps = .ok ps') :
    ps'.map Prod.fst = ps.map Prod.fst := by
  induction ps generalizing ps' with
  | nil => cases h; rfl
  | cons kv rest ih =>
    unfold resolveTypedPairs at h
    cases ht : resolveType recs chs kv.2 with
    | error _ => rw [ht] at h; cases h
    | ok _ =>
      rw [ht] at h; dsimp only at h
      cases hr : resolveTypedPairs recs chs rest with
      | error _ => rw [hr] at h; cases h
      | ok r' => rw [hr] at h; cases h; exact congrArg (List.cons kv.1) (ih hr)

private theorem unresolveTypedPairs_names_eq (ps : List (String × FType)) :
    (unresolveTypedPairs ps).map Prod.fst = ps.map Prod.fst := by
  induction ps with
  | nil => rfl
  | cons kv rest ih => exact congrArg (List.cons kv.1) ih

private theorem resolveRecordDefs_names_eq {recs chs rs rs'}
    (h : resolveRecordDefs recs chs rs = .ok rs') :
    rs'.map RecordDef.name = rs.map RecordDef.name := by
  induction rs generalizing rs' with
  | nil => cases h; rfl
  | cons r rest ih =>
    unfold resolveRecordDefs at h
    cases hr : resolveRecordDef recs chs r with
    | error _ => rw [hr] at h; cases h
    | ok r' =>
      rw [hr] at h; dsimp only at h
      cases hrr : resolveRecordDefs recs chs rest with
      | error _ => rw [hrr] at h; cases h
      | ok rest' =>
        rw [hrr] at h; cases h
        have hname : r'.name = r.name := by
          unfold resolveRecordDef at hr
          cases hu : checkUniqueNames "field" (r.fields.map Prod.fst) [] with
          | error _ => rw [hu] at hr; cases hr
          | ok _ =>
            rw [hu] at hr; dsimp only at hr
            cases hp : resolveTypedPairs recs chs r.fields with
            | error _ => rw [hp] at hr; cases hr
            | ok _ => rw [hp] at hr; cases hr; rfl
        dsimp only [List.map]; rw [hname, ih hrr]

private theorem resolveChoiceDefs_names_eq {recs chs cs cs'}
    (h : resolveChoiceDefs recs chs cs = .ok cs') :
    cs'.map ChoiceDef.name = cs.map ChoiceDef.name := by
  induction cs generalizing cs' with
  | nil => cases h; rfl
  | cons c rest ih =>
    unfold resolveChoiceDefs at h
    cases hc : resolveChoiceDef recs chs c with
    | error _ => rw [hc] at h; cases h
    | ok c' =>
      rw [hc] at h; dsimp only at h
      cases hcr : resolveChoiceDefs recs chs rest with
      | error _ => rw [hcr] at h; cases h
      | ok rest' =>
        rw [hcr] at h; cases h
        have hname : c'.name = c.name := by
          unfold resolveChoiceDef at hc
          cases hu : checkUniqueNames "variant" (c.variants.map VariantDef.name) [] with
          | error _ => rw [hu] at hc; cases hc
          | ok _ =>
            rw [hu] at hc; dsimp only at hc
            cases hv : resolveVariantDefs recs chs c.variants with
            | error _ => rw [hv] at hc; cases hc
            | ok _ => rw [hv] at hc; cases hc; rfl
        dsimp only [List.map]; rw [hname, ih hcr]

private theorem resolveFnDefs_names_eq {recs chs fs fs'}
    (h : resolveFnDefs recs chs fs = .ok fs') :
    fs'.map FnDef.name = fs.map FnDef.name := by
  induction fs generalizing fs' with
  | nil => cases h; rfl
  | cons f rest ih =>
    unfold resolveFnDefs at h
    cases hf : resolveFnDef recs chs f with
    | error _ => rw [hf] at h; cases h
    | ok f' =>
      rw [hf] at h; dsimp only at h
      cases hfr : resolveFnDefs recs chs rest with
      | error _ => rw [hfr] at h; cases h
      | ok rest' =>
        rw [hfr] at h; cases h
        have hname : f'.name = f.name := by
          unfold resolveFnDef at hf
          cases hu : checkUniqueNames "parameter" (f.params.map Prod.fst) [] with
          | error _ => rw [hu] at hf; cases hf
          | ok _ =>
            rw [hu] at hf; dsimp only at hf
            cases hp : resolveTypedPairs recs chs f.params with
            | error _ => rw [hp] at hf; cases hf
            | ok _ =>
              rw [hp] at hf; dsimp only at hf
              cases hrt : resolveType recs chs f.retType with
              | error _ => rw [hrt] at hf; cases hf
              | ok _ =>
                rw [hrt] at hf; dsimp only at hf
                cases hbd : resolveStmts recs chs f.body with
                | error _ => rw [hbd] at hf; cases hf
                | ok _ => rw [hbd] at hf; cases hf; rfl
        dsimp only [List.map]; rw [hname, ih hfr]

private theorem resolveVariantDefs_names_eq {recs chs vs vs'}
    (h : resolveVariantDefs recs chs vs = .ok vs') :
    vs'.map VariantDef.name = vs.map VariantDef.name := by
  induction vs generalizing vs' with
  | nil => cases h; rfl
  | cons v rest ih =>
    unfold resolveVariantDefs at h
    cases hv : resolveVariantDef recs chs v with
    | error _ => rw [hv] at h; cases h
    | ok v' =>
      rw [hv] at h; dsimp only at h
      cases hvr : resolveVariantDefs recs chs rest with
      | error _ => rw [hvr] at h; cases h
      | ok rest' =>
        rw [hvr] at h; cases h
        have hname : v'.name = v.name := by
          unfold resolveVariantDef at hv
          cases hu : checkUniqueNames "payload field" (v.payload.map Prod.fst) [] with
          | error _ => rw [hu] at hv; cases hv
          | ok _ =>
            rw [hu] at hv; dsimp only at hv
            cases hp : resolveTypedPairs recs chs v.payload with
            | error _ => rw [hp] at hv; cases hv
            | ok _ => rw [hp] at hv; cases hv; rfl
        dsimp only [List.map]; rw [hname, ih hvr]

private theorem resolveTypedPairs_eq_of_names {r1 r2 : List RecordDef} {c1 c2 : List ChoiceDef}
    (hrn : r1.map RecordDef.name = r2.map RecordDef.name)
    (hcn : c1.map ChoiceDef.name = c2.map ChoiceDef.name)
    {ps ps' : List (String × FType)} (hp : resolveTypedPairs r1 c1 ps = .ok ps') :
    resolveTypedPairs r2 c2 ps = .ok ps' := by
  induction ps generalizing ps' with
  | nil => cases hp; rfl
  | cons kv prest ihp =>
    unfold resolveTypedPairs at hp ⊢
    rw [← resolveType_eq_of_names hrn hcn kv.2]
    cases ht : resolveType r1 c1 kv.2 with
    | error _ => rw [ht] at hp; cases hp
    | ok t' =>
      rw [ht] at hp; dsimp only at hp ⊢
      cases hpr : resolveTypedPairs r1 c1 prest with
      | error _ => rw [hpr] at hp; cases hp
      | ok r'' => rw [hpr] at hp; cases hp; rw [ihp hpr]

private theorem resolveVariantDefs_unresolve_idempotent {r1 r2 : List RecordDef} {c1 c2 : List ChoiceDef}
    (hrn : r1.map RecordDef.name = r2.map RecordDef.name)
    (hcn : c1.map ChoiceDef.name = c2.map ChoiceDef.name)
    (hdisj : checkDisjointNames (r2.map RecordDef.name) (c2.map ChoiceDef.name) = .ok ())
    {vs vs' : List VariantDef} (hv : resolveVariantDefs r1 c1 vs = .ok vs') :
    resolveVariantDefs r2 c2 (vs'.map unresolveVariantDef) = .ok vs' := by
  induction vs generalizing vs' with
  | nil => cases hv; rfl
  | cons v vr ihv =>
    unfold resolveVariantDefs at hv
    cases h1 : resolveVariantDef r1 c1 v with
    | error _ => rw [h1] at hv; cases hv
    | ok v' =>
      rw [h1] at hv; dsimp only at hv
      cases h2 : resolveVariantDefs r1 c1 vr with
      | error _ => rw [h2] at hv; cases hv
      | ok vr' =>
        rw [h2] at hv; cases hv
        unfold resolveVariantDef at h1
        cases hu1 : checkUniqueNames "payload field" (v.payload.map Prod.fst) [] with
        | error _ => rw [hu1] at h1; cases h1
        | ok _ =>
          rw [hu1] at h1; dsimp only at h1
          cases hp : resolveTypedPairs r1 c1 v.payload with
          | error _ => rw [hp] at h1; cases h1
          | ok ps' =>
            rw [hp] at h1; cases h1
            have hp2 := resolveTypedPairs_eq_of_names hrn hcn hp
            dsimp only [List.map]
            unfold resolveVariantDefs
            unfold resolveVariantDef unresolveVariantDef; dsimp only
            rw [unresolveTypedPairs_names_eq, resolveTypedPairs_names_eq hp2, hu1]
            dsimp only
            rw [resolveTypedPairs_unresolve_idempotent hdisj hp2]
            change (match resolveVariantDefs r2 c2 (vr'.map unresolveVariantDef) with
              | Except.error e => Except.error e
              | Except.ok vs' => Except.ok (VariantDef.mk v.name ps' :: vs')) = _
            rw [ihv h2]

private theorem resolveRecordDefs_unresolve_idempotent {r1 r2 : List RecordDef} {c1 c2 : List ChoiceDef}
    (hrn : r1.map RecordDef.name = r2.map RecordDef.name)
    (hcn : c1.map ChoiceDef.name = c2.map ChoiceDef.name)
    (hdisj : checkDisjointNames (r2.map RecordDef.name) (c2.map ChoiceDef.name) = .ok ())
    {rs rs' : List RecordDef} (hres : resolveRecordDefs r1 c1 rs = .ok rs') :
    resolveRecordDefs r2 c2 (rs'.map unresolveRecordDef) = .ok rs' := by
  induction rs generalizing rs' with
  | nil => cases hres; rfl
  | cons r rest ih =>
    unfold resolveRecordDefs at hres
    cases hr : resolveRecordDef r1 c1 r with
    | error _ => rw [hr] at hres; cases hres
    | ok r' =>
      rw [hr] at hres; dsimp only at hres
      cases hrr : resolveRecordDefs r1 c1 rest with
      | error _ => rw [hrr] at hres; cases hres
      | ok rest' =>
        rw [hrr] at hres; cases hres
        unfold resolveRecordDef at hr
        cases hu : checkUniqueNames "field" (r.fields.map Prod.fst) [] with
        | error _ => rw [hu] at hr; cases hr
        | ok _ =>
          rw [hu] at hr; dsimp only at hr
          cases hp : resolveTypedPairs r1 c1 r.fields with
          | error _ => rw [hp] at hr; cases hr
          | ok fs' =>
            rw [hp] at hr; cases hr
            have hp2 : resolveTypedPairs r2 c2 r.fields = .ok fs' :=
              resolveTypedPairs_eq_of_names hrn hcn hp
            dsimp only [List.map]
            unfold resolveRecordDefs
            unfold resolveRecordDef unresolveRecordDef; dsimp only
            rw [unresolveTypedPairs_names_eq, resolveTypedPairs_names_eq hp2, hu]
            dsimp only
            rw [resolveTypedPairs_unresolve_idempotent hdisj hp2]
            change (match resolveRecordDefs r2 c2 (rest'.map unresolveRecordDef) with
              | Except.error e => Except.error e
              | Except.ok rs' => Except.ok (RecordDef.mk r.name fs' :: rs')) = _
            rw [ih hrr]

private theorem resolveChoiceDefs_unresolve_idempotent {r1 r2 : List RecordDef} {c1 c2 : List ChoiceDef}
    (hrn : r1.map RecordDef.name = r2.map RecordDef.name)
    (hcn : c1.map ChoiceDef.name = c2.map ChoiceDef.name)
    (hdisj : checkDisjointNames (r2.map RecordDef.name) (c2.map ChoiceDef.name) = .ok ())
    {cs cs' : List ChoiceDef} (hres : resolveChoiceDefs r1 c1 cs = .ok cs') :
    resolveChoiceDefs r2 c2 (cs'.map unresolveChoiceDef) = .ok cs' := by
  induction cs generalizing cs' with
  | nil => cases hres; rfl
  | cons c rest ih =>
    unfold resolveChoiceDefs at hres
    cases hc : resolveChoiceDef r1 c1 c with
    | error _ => rw [hc] at hres; cases hres
    | ok c' =>
      rw [hc] at hres; dsimp only at hres
      cases hcr : resolveChoiceDefs r1 c1 rest with
      | error _ => rw [hcr] at hres; cases hres
      | ok rest' =>
        rw [hcr] at hres; cases hres
        unfold resolveChoiceDef at hc
        cases hu : checkUniqueNames "variant" (c.variants.map VariantDef.name) [] with
        | error _ => rw [hu] at hc; cases hc
        | ok _ =>
          rw [hu] at hc; dsimp only at hc
          cases hv : resolveVariantDefs r1 c1 c.variants with
          | error _ => rw [hv] at hc; cases hc
          | ok vs' =>
            rw [hv] at hc; cases hc
            have hvn : (vs'.map unresolveVariantDef).map VariantDef.name = c.variants.map VariantDef.name := by
              have h1 : (vs'.map unresolveVariantDef).map VariantDef.name = vs'.map VariantDef.name := by
                clear hv hu hcr; induction vs' with | nil => rfl | cons _ _ ihv => exact congrArg (List.cons _) ihv
              exact h1.trans (resolveVariantDefs_names_eq hv)
            have hv2 : resolveVariantDefs r2 c2 (vs'.map unresolveVariantDef) = .ok vs' :=
              resolveVariantDefs_unresolve_idempotent hrn hcn hdisj hv
            dsimp only [List.map]
            unfold resolveChoiceDefs
            unfold resolveChoiceDef unresolveChoiceDef; dsimp only
            rw [hvn, hu]; dsimp only
            rw [hv2]
            change (match resolveChoiceDefs r2 c2 (rest'.map unresolveChoiceDef) with
              | Except.error e => Except.error e
              | Except.ok cs' => Except.ok (ChoiceDef.mk c.name vs' :: cs')) = _
            rw [ih hcr]

private theorem resolveFnDefs_unresolve_idempotent {recs : List RecordDef} {chs : List ChoiceDef}
    (hdisj : checkDisjointNames (recs.map RecordDef.name) (chs.map ChoiceDef.name) = .ok ())
    {fs fs' : List FnDef} (hres : resolveFnDefs recs chs fs = .ok fs') :
    resolveFnDefs recs chs (fs'.map unresolveFnDef) = .ok fs' := by
  induction fs generalizing fs' with
  | nil => cases hres; rfl
  | cons f rest ih =>
    unfold resolveFnDefs at hres
    cases hf : resolveFnDef recs chs f with
    | error _ => rw [hf] at hres; cases hres
    | ok f' =>
      rw [hf] at hres; dsimp only at hres
      cases hfr : resolveFnDefs recs chs rest with
      | error _ => rw [hfr] at hres; cases hres
      | ok rest' =>
        rw [hfr] at hres; cases hres
        unfold resolveFnDef at hf
        cases hu : checkUniqueNames "parameter" (f.params.map Prod.fst) [] with
        | error _ => rw [hu] at hf; cases hf
        | ok _ =>
          rw [hu] at hf; dsimp only at hf
          cases hp : resolveTypedPairs recs chs f.params with
          | error _ => rw [hp] at hf; cases hf
          | ok ps' =>
            rw [hp] at hf; dsimp only at hf
            cases hrt : resolveType recs chs f.retType with
            | error _ => rw [hrt] at hf; cases hf
            | ok rt' =>
              rw [hrt] at hf; dsimp only at hf
              cases hbd : resolveStmts recs chs f.body with
              | error _ => rw [hbd] at hf; cases hf
              | ok bd' =>
                rw [hbd] at hf; cases hf
                dsimp only [List.map]
                unfold resolveFnDefs
                unfold resolveFnDef unresolveFnDef; dsimp only
                rw [unresolveTypedPairs_names_eq, resolveTypedPairs_names_eq hp, hu]; dsimp only
                rw [resolveTypedPairs_unresolve_idempotent hdisj hp]; dsimp only
                rw [resolveType_unresolve_idempotent hdisj hrt]; dsimp only
                rw [resolveStmts_unresolve_idempotent recs chs hdisj f.body bd' hbd]
                change (match resolveFnDefs recs chs (rest'.map unresolveFnDef) with
                  | Except.error e => Except.error e
                  | Except.ok fs' => Except.ok (FnDef.mk f.name ps' rt' bd' :: fs')) = _
                rw [ih hfr]

theorem normalizeProgram_unresolve_idempotent (p p' : Program)
    (hnorm : normalizeProgram p = .ok p') :
    normalizeProgram (unresolveProgram p') = .ok p' := by
  unfold normalizeProgram at hnorm
  dsimp only at hnorm
  cases h1 : checkUniqueNames "record" (p.records.map RecordDef.name) [] with
  | error _ => rw [h1] at hnorm; cases hnorm
  | ok _ =>
    rw [h1] at hnorm; dsimp only at hnorm
    cases h2 : checkUniqueNames "choice" (p.choices.map ChoiceDef.name) [] with
    | error _ => rw [h2] at hnorm; cases hnorm
    | ok _ =>
      rw [h2] at hnorm; dsimp only at hnorm
      cases h3 : checkDisjointNames (p.records.map RecordDef.name) (p.choices.map ChoiceDef.name) with
      | error _ => rw [h3] at hnorm; cases hnorm
      | ok _ =>
        rw [h3] at hnorm; dsimp only at hnorm
        cases h4 : checkUniqueNames "function" (p.functions.map FnDef.name) [] with
        | error _ => rw [h4] at hnorm; cases hnorm
        | ok _ =>
          rw [h4] at hnorm; dsimp only at hnorm
          cases h5 : resolveRecordDefs p.records p.choices p.records with
          | error _ => rw [h5] at hnorm; cases hnorm
          | ok recs' =>
            rw [h5] at hnorm; dsimp only at hnorm
            cases h6 : resolveChoiceDefs recs' p.choices p.choices with
            | error _ => rw [h6] at hnorm; cases hnorm
            | ok chs' =>
              rw [h6] at hnorm; dsimp only at hnorm
              cases h7 : resolveFnDefs recs' chs' p.functions with
              | error _ => rw [h7] at hnorm; cases hnorm
              | ok fns' =>
                rw [h7] at hnorm; cases hnorm
                have hrn : recs'.map RecordDef.name = p.records.map RecordDef.name := resolveRecordDefs_names_eq h5
                have hcn : chs'.map ChoiceDef.name = p.choices.map ChoiceDef.name := resolveChoiceDefs_names_eq h6
                have hfn : fns'.map FnDef.name = p.functions.map FnDef.name := resolveFnDefs_names_eq h7
                have hur : (recs'.map unresolveRecordDef).map RecordDef.name = recs'.map RecordDef.name := by
                  clear h1 h2 h3 h4 h5 h6 h7 hrn hcn hfn
                  induction recs' with | nil => rfl | cons _ _ ih => exact congrArg (List.cons _) ih
                have huc : (chs'.map unresolveChoiceDef).map ChoiceDef.name = chs'.map ChoiceDef.name := by
                  clear h1 h2 h3 h4 h5 h6 h7 hrn hcn hfn hur
                  induction chs' with | nil => rfl | cons _ _ ih => exact congrArg (List.cons _) ih
                have huf : (fns'.map unresolveFnDef).map FnDef.name = fns'.map FnDef.name := by
                  clear h1 h2 h3 h4 h5 h6 h7 hrn hcn hfn hur huc
                  induction fns' with | nil => rfl | cons _ _ ih => exact congrArg (List.cons _) ih
                have hdisj' : checkDisjointNames (recs'.map RecordDef.name) (chs'.map ChoiceDef.name) = .ok () := by
                  rw [hrn, hcn]; exact h3
                have hdisjU : checkDisjointNames ((recs'.map unresolveRecordDef).map RecordDef.name) ((chs'.map unresolveChoiceDef).map ChoiceDef.name) = .ok () := by
                  rw [hur, huc]; exact hdisj'
                have h5' : resolveRecordDefs (recs'.map unresolveRecordDef) (chs'.map unresolveChoiceDef) (recs'.map unresolveRecordDef) = .ok recs' :=
                  resolveRecordDefs_unresolve_idempotent (hrn.symm.trans hur.symm) (hcn.symm.trans huc.symm) hdisjU h5
                have hdisjRC : checkDisjointNames (recs'.map RecordDef.name) ((chs'.map unresolveChoiceDef).map ChoiceDef.name) = .ok () := by
                  rw [huc]; exact hdisj'
                have h6' : resolveChoiceDefs recs' (chs'.map unresolveChoiceDef) (chs'.map unresolveChoiceDef) = .ok chs' :=
                  resolveChoiceDefs_unresolve_idempotent rfl (hcn.symm.trans huc.symm) hdisjRC h6
                have h7' : resolveFnDefs recs' chs' (fns'.map unresolveFnDef) = .ok fns' :=
                  resolveFnDefs_unresolve_idempotent hdisj' h7
                unfold normalizeProgram unresolveProgram; dsimp only
                rw [hur, huc, huf, hrn, hcn, hfn, h1, h2, h3, h4]; dsimp only
                rw [h5']; dsimp only
                rw [h6']; dsimp only
                rw [h7']

theorem checkProgram_unresolve_idempotent (p p' : Program)
    (hchk : checkProgram p = .ok p') :
    checkProgram (unresolveProgram p') = .ok p' := by
  unfold checkProgram at hchk ⊢
  cases hnorm : normalizeProgram p with
  | error _ => rw [hnorm] at hchk; cases hchk
  | ok pn =>
    rw [hnorm] at hchk; dsimp only at hchk
    cases hmain : lookupFnSig (programFnSigs pn) "main" with
    | none => rw [hmain] at hchk; cases hchk
    | some mainSig =>
      rw [hmain] at hchk; dsimp only at hchk
      cases hmp : mainSig.params with
      | cons _ _ => rw [hmp] at hchk; cases hchk
      | nil =>
        rw [hmp] at hchk; dsimp only at hchk
        cases hfchk : checkFnDefs pn.records pn.choices (programFnSigs pn) pn.functions with
        | error _ => rw [hfchk] at hchk; cases hchk
        | ok _ =>
          rw [hfchk] at hchk; cases hchk
          rw [normalizeProgram_unresolve_idempotent p p' hnorm]
          dsimp only
          rw [hmain]; dsimp only
          rw [hmp]; dsimp only
          rw [hfchk]

/-- **Universal Checked-Program Fluid Prose Round-Trip Theorem (Zero Axioms)**:
    For EVERY checked FoldProse program `p` (`checkProgram p = .ok p'`) whose unresolved
    AST satisfies `WellFormedProseProgram (unresolveProgram p')`, emitting `p'` back to
    Fluid Prose via `EmitProse.emitProgram`, re-parsing via `Parser.parseSource`, and
    re-checking via `Checker.checkProgram` recovers `p'` identically. -/
theorem parseSource_checkProgram_emitProgram_universal (p p' : Program)
    (hchk : checkProgram p = .ok p')
    (hwf : WellFormedProseProgram (unresolveProgram p')) :
    (match parseSource (emitProgram p') with
     | .error e => Except.error e
     | .ok ast => checkProgram ast) = .ok p' := by
  rw [← emitProgram_unresolveProgram p']
  rw [parseSource_emitProgram_universal (unresolveProgram p') hwf]
  exact checkProgram_unresolve_idempotent p p' hchk

/-- **End-to-End Fluid Prose Emit -> Parse -> Check -> Compile -> Single-String `.sftbc` Codec -> SFT-VM Soundness (Zero Axioms)**:
    Full universal chain from plain-English Fluid Prose source all the way to `SFT-VM` execution. -/
theorem emitProgram_parse_check_compile_vm_sound (p p' : Program) (fuel : Nat) (io : IOState)
    (hchk : checkProgram p = .ok p')
    (hwfProse : WellFormedProseProgram (unresolveProgram p'))
    (hwfVM : WellFormedVMProgram (compileProgram p')) :
    (match parseSource (emitProgram p') with
     | .error e => Except.error e
     | .ok ast =>
       match checkProgram ast with
       | .error e => Except.error e
       | .ok checked =>
         match decodeProgram (encodeProgram (compileProgram checked)) with
         | .error e => Except.error e
         | .ok vmp => runVM vmp fuel io) = evalProgram p' fuel io := by
  rw [← emitProgram_unresolveProgram p']
  rw [parseSource_emitProgram_universal (unresolveProgram p') hwfProse]
  dsimp only
  rw [checkProgram_unresolve_idempotent p p' hchk]
  exact compile_encodeProgram_decodeProgram_run_sound p' fuel io hwfVM

end SFT.Applications.FoldProse.ProseSoundness
