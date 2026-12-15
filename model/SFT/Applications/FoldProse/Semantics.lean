import SFT.Applications.FoldProse.Checker

/-!
# FoldProse Layer 8: Deterministic SFT-Native Source Operational Semantics

Zero-axiom constructive big-step evaluator over strictly SFT-native values (`SFTVal`):
- Shared primitive evaluators `evalUnOp`, `evalBinOp`, `evalListSet`, `evalTextSlice`
  used identically by both the source semantics and the `SFT-VM` bytecode machine.
- Pure structural recursion on `Expr` and `Stmt` parameterized by fuel-bounded
  `Call` and `While` steps, ensuring zero axioms and zero expression-depth fuel decay.
-/

namespace SFT.Applications.FoldProse.Semantics

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Foundation.FoldDynamics
open SFT.Foundation.FoldFibres
open SFT.Foundation.HalfOneDerivation
open SFT.Mathematics.FoldScalar
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Checker

/-! ### 1. Runtime Environment & IO State -/

abbrev Env := List (String × SFTVal)

def envLookup : Env → String → Option SFTVal
  | [], _ => none
  | (k, v) :: rest, name => if strEq k name then some v else envLookup rest name

def envSet : Env → String → SFTVal → Except String Env
  | [], name, _ => .error (strApp "undeclared variable in Set: " name)
  | (k, old) :: rest, name, v =>
    if strEq k name then .ok ((k, v) :: rest)
    else
      match envSet rest name v with
      | .error e => .error e
      | .ok rest' => .ok ((k, old) :: rest')

def envBind (env : Env) (name : String) (v : SFTVal) : Env :=
  (name, v) :: env

def envBindMany (env : Env) : List String → List SFTVal → Except String Env
  | [], [] => .ok env
  | [], _ :: _ => .error "too many values for binders"
  | _ :: _, [] => .error "too few values for binders"
  | n :: ns, v :: vs => envBindMany ((n, v) :: env) ns vs

def envTrim (outerLen : Nat) (env : Env) : Env :=
  env.drop (env.length - outerLen)

set_option genInjectivity false in
structure IOState where
  outputRev : List String
  inputLines : List String
  sourceText : String

theorem IOState.mk.inj {o1 o2 i1 i2 : List String} {s1 s2 : String}
    (h : IOState.mk o1 i1 s1 = IOState.mk o2 i2 s2) : o1 = o2 ∧ i1 = i2 ∧ s1 = s2 := by
  cases h; exact ⟨rfl, rfl, rfl⟩

def emptyIO (inputLines : List String) (sourceText : String) : IOState :=
  ⟨[], inputLines, sourceText⟩

def ioSay (io : IOState) (line : String) : IOState :=
  ⟨line :: io.outputRev, io.inputLines, io.sourceText⟩

def ioReadLine (io : IOState) : String × IOState :=
  match io.inputLines with
  | [] => ("", io)
  | line :: rest => (line, ⟨io.outputRev, rest, io.sourceText⟩)

set_option genInjectivity false in
inductive StmtRes where
  | next : Env → IOState → StmtRes
  | ret : SFTVal → IOState → StmtRes

set_option genInjectivity false in
structure EvalOutcome where
  value : SFTVal
  output : List String
  remainingInput : List String

theorem EvalOutcome.mk.inj {v1 v2 : SFTVal} {o1 o2 r1 r2 : List String}
    (h : EvalOutcome.mk v1 o1 r1 = EvalOutcome.mk v2 o2 r2) : v1 = v2 ∧ o1 = o2 ∧ r1 = r2 := by
  cases h; exact ⟨rfl, rfl, rfl⟩

/-! ### 2. Shared Pure SFT Primitive Evaluators -/

def extractTextVals : List SFTVal → Except String (List String)
  | [] => .ok []
  | v :: vs =>
    match v with
    | .vText s =>
      match extractTextVals vs with
      | .error e => .error e
      | .ok rest => .ok (s :: rest)
    | .vCount _ => .error "text_join requires a List of Text"
    | .vPart _ => .error "text_join requires a List of Text"
    | .vRatio _ => .error "text_join requires a List of Text"
    | .vScalar _ => .error "text_join requires a List of Text"
    | .vBool _ => .error "text_join requires a List of Text"
    | .vList _ => .error "text_join requires a List of Text"
    | .vRecord _ _ => .error "text_join requires a List of Text"
    | .vChoice _ _ _ => .error "text_join requires a List of Text"

def evalUnOp (op : UnOp) (v : SFTVal) : Except String SFTVal :=
  match op with
  | .uNot =>
    match v with
    | .vBool b => .ok (.vBool (!b))
    | .vCount _ => .error "not requires Bool"
    | .vPart _ => .error "not requires Bool"
    | .vRatio _ => .error "not requires Bool"
    | .vScalar _ => .error "not requires Bool"
    | .vText _ => .error "not requires Bool"
    | .vList _ => .error "not requires Bool"
    | .vRecord _ _ => .error "not requires Bool"
    | .vChoice _ _ _ => .error "not requires Bool"
  | .uFold =>
    match v with
    | .vPart p => .ok (.vPart (foldPart p))
    | .vCount _ => .error "fold requires Part"
    | .vRatio _ => .error "fold requires Part"
    | .vScalar _ => .error "fold requires Part"
    | .vBool _ => .error "fold requires Part"
    | .vText _ => .error "fold requires Part"
    | .vList _ => .error "fold requires Part"
    | .vRecord _ _ => .error "fold requires Part"
    | .vChoice _ _ _ => .error "fold requires Part"
  | .uLowerPreimage =>
    match v with
    | .vPart p => .ok (.vPart (preimages p).1)
    | .vCount _ => .error "lower_preimage requires Part"
    | .vRatio _ => .error "lower_preimage requires Part"
    | .vScalar _ => .error "lower_preimage requires Part"
    | .vBool _ => .error "lower_preimage requires Part"
    | .vText _ => .error "lower_preimage requires Part"
    | .vList _ => .error "lower_preimage requires Part"
    | .vRecord _ _ => .error "lower_preimage requires Part"
    | .vChoice _ _ _ => .error "lower_preimage requires Part"
  | .uUpperPreimage =>
    match v with
    | .vPart p => .ok (.vPart (preimages p).2)
    | .vCount _ => .error "upper_preimage requires Part"
    | .vRatio _ => .error "upper_preimage requires Part"
    | .vScalar _ => .error "upper_preimage requires Part"
    | .vBool _ => .error "upper_preimage requires Part"
    | .vText _ => .error "upper_preimage requires Part"
    | .vList _ => .error "upper_preimage requires Part"
    | .vRecord _ _ => .error "upper_preimage requires Part"
    | .vChoice _ _ _ => .error "upper_preimage requires Part"
  | .uMirror =>
    match v with
    | .vPart p =>
      match complement p with
      | .error e => .error e
      | .ok q => .ok (.vPart q)
    | .vCount _ => .error "mirror requires Part"
    | .vRatio _ => .error "mirror requires Part"
    | .vScalar _ => .error "mirror requires Part"
    | .vBool _ => .error "mirror requires Part"
    | .vText _ => .error "mirror requires Part"
    | .vList _ => .error "mirror requires Part"
    | .vRecord _ _ => .error "mirror requires Part"
    | .vChoice _ _ _ => .error "mirror requires Part"
  | .uIsProper =>
    match v with
    | .vPart p => .ok (.vBool (partIsProper p))
    | .vCount _ => .error "is_proper requires Part"
    | .vRatio _ => .error "is_proper requires Part"
    | .vScalar _ => .error "is_proper requires Part"
    | .vBool _ => .error "is_proper requires Part"
    | .vText _ => .error "is_proper requires Part"
    | .vList _ => .error "is_proper requires Part"
    | .vRecord _ _ => .error "is_proper requires Part"
    | .vChoice _ _ _ => .error "is_proper requires Part"
  | .uPartNum =>
    match v with
    | .vPart p => .ok (.vCount (partNumCount p))
    | .vCount _ => .error "part_num requires Part"
    | .vRatio _ => .error "part_num requires Part"
    | .vScalar _ => .error "part_num requires Part"
    | .vBool _ => .error "part_num requires Part"
    | .vText _ => .error "part_num requires Part"
    | .vList _ => .error "part_num requires Part"
    | .vRecord _ _ => .error "part_num requires Part"
    | .vChoice _ _ _ => .error "part_num requires Part"
  | .uPartDen =>
    match v with
    | .vPart p => .ok (.vCount (partDenCount p))
    | .vCount _ => .error "part_den requires Part"
    | .vRatio _ => .error "part_den requires Part"
    | .vScalar _ => .error "part_den requires Part"
    | .vBool _ => .error "part_den requires Part"
    | .vText _ => .error "part_den requires Part"
    | .vList _ => .error "part_den requires Part"
    | .vRecord _ _ => .error "part_den requires Part"
    | .vChoice _ _ _ => .error "part_den requires Part"
  | .uPartToRatio =>
    match v with
    | .vPart p => .ok (.vRatio (partToRatio p))
    | .vCount _ => .error "part_to_ratio requires Part"
    | .vRatio _ => .error "part_to_ratio requires Part"
    | .vScalar _ => .error "part_to_ratio requires Part"
    | .vBool _ => .error "part_to_ratio requires Part"
    | .vText _ => .error "part_to_ratio requires Part"
    | .vList _ => .error "part_to_ratio requires Part"
    | .vRecord _ _ => .error "part_to_ratio requires Part"
    | .vChoice _ _ _ => .error "part_to_ratio requires Part"
  | .uRatioNum =>
    match v with
    | .vRatio r => .ok (.vCount (ratioNumCount r))
    | .vCount _ => .error "ratio_num requires Ratio"
    | .vPart _ => .error "ratio_num requires Ratio"
    | .vScalar _ => .error "ratio_num requires Ratio"
    | .vBool _ => .error "ratio_num requires Ratio"
    | .vText _ => .error "ratio_num requires Ratio"
    | .vList _ => .error "ratio_num requires Ratio"
    | .vRecord _ _ => .error "ratio_num requires Ratio"
    | .vChoice _ _ _ => .error "ratio_num requires Ratio"
  | .uRatioDen =>
    match v with
    | .vRatio r => .ok (.vCount (ratioDenCount r))
    | .vCount _ => .error "ratio_den requires Ratio"
    | .vPart _ => .error "ratio_den requires Ratio"
    | .vScalar _ => .error "ratio_den requires Ratio"
    | .vBool _ => .error "ratio_den requires Ratio"
    | .vText _ => .error "ratio_den requires Ratio"
    | .vList _ => .error "ratio_den requires Ratio"
    | .vRecord _ _ => .error "ratio_den requires Ratio"
    | .vChoice _ _ _ => .error "ratio_den requires Ratio"
  | .uReciprocal =>
    match v with
    | .vRatio r => .ok (.vRatio (ratioReciprocal r))
    | .vCount _ => .error "reciprocal requires Ratio"
    | .vPart _ => .error "reciprocal requires Ratio"
    | .vScalar _ => .error "reciprocal requires Ratio"
    | .vBool _ => .error "reciprocal requires Ratio"
    | .vText _ => .error "reciprocal requires Ratio"
    | .vList _ => .error "reciprocal requires Ratio"
    | .vRecord _ _ => .error "reciprocal requires Ratio"
    | .vChoice _ _ _ => .error "reciprocal requires Ratio"
  | .uForward =>
    match v with
    | .vRatio r => .ok (.vScalar (.positive .forward r))
    | .vCount _ => .error "forward requires Ratio"
    | .vPart _ => .error "forward requires Ratio"
    | .vScalar _ => .error "forward requires Ratio"
    | .vBool _ => .error "forward requires Ratio"
    | .vText _ => .error "forward requires Ratio"
    | .vList _ => .error "forward requires Ratio"
    | .vRecord _ _ => .error "forward requires Ratio"
    | .vChoice _ _ _ => .error "forward requires Ratio"
  | .uCounter =>
    match v with
    | .vRatio r => .ok (.vScalar (.positive .counter r))
    | .vCount _ => .error "counter requires Ratio"
    | .vPart _ => .error "counter requires Ratio"
    | .vScalar _ => .error "counter requires Ratio"
    | .vBool _ => .error "counter requires Ratio"
    | .vText _ => .error "counter requires Ratio"
    | .vList _ => .error "counter requires Ratio"
    | .vRecord _ _ => .error "counter requires Ratio"
    | .vChoice _ _ _ => .error "counter requires Ratio"
  | .uNegate =>
    match v with
    | .vScalar s => .ok (.vScalar (SFT.Mathematics.FoldScalar.reverse s))
    | .vCount _ => .error "negate requires Scalar"
    | .vPart _ => .error "negate requires Scalar"
    | .vRatio _ => .error "negate requires Scalar"
    | .vBool _ => .error "negate requires Scalar"
    | .vText _ => .error "negate requires Scalar"
    | .vList _ => .error "negate requires Scalar"
    | .vRecord _ _ => .error "negate requires Scalar"
    | .vChoice _ _ _ => .error "negate requires Scalar"
  | .uIsEmptyOne =>
    match v with
    | .vScalar s => .ok (.vBool (scalarIsEmptyOne s))
    | .vCount _ => .error "is_empty_one requires Scalar"
    | .vPart _ => .error "is_empty_one requires Scalar"
    | .vRatio _ => .error "is_empty_one requires Scalar"
    | .vBool _ => .error "is_empty_one requires Scalar"
    | .vText _ => .error "is_empty_one requires Scalar"
    | .vList _ => .error "is_empty_one requires Scalar"
    | .vRecord _ _ => .error "is_empty_one requires Scalar"
    | .vChoice _ _ _ => .error "is_empty_one requires Scalar"
  | .uShow => .ok (.vText (showVal v))
  | .uTextEmpty =>
    match v with
    | .vText s => .ok (.vBool (decide (s.toByteArray.size = 0)))
    | .vCount _ => .error "text_empty requires Text"
    | .vPart _ => .error "text_empty requires Text"
    | .vRatio _ => .error "text_empty requires Text"
    | .vScalar _ => .error "text_empty requires Text"
    | .vBool _ => .error "text_empty requires Text"
    | .vList _ => .error "text_empty requires Text"
    | .vRecord _ _ => .error "text_empty requires Text"
    | .vChoice _ _ _ => .error "text_empty requires Text"
  | .uListEmpty =>
    match v with
    | .vList xs =>
      match xs with
      | [] => .ok (.vBool true)
      | _ :: _ => .ok (.vBool false)
    | .vCount _ => .error "list_empty requires List"
    | .vPart _ => .error "list_empty requires List"
    | .vRatio _ => .error "list_empty requires List"
    | .vScalar _ => .error "list_empty requires List"
    | .vBool _ => .error "list_empty requires List"
    | .vText _ => .error "list_empty requires List"
    | .vRecord _ _ => .error "list_empty requires List"
    | .vChoice _ _ _ => .error "list_empty requires List"
  | .uCharFromCode =>
    match v with
    | .vCount c =>
      match charFromCountGuarded c with
      | .error e => .error e
      | .ok s => .ok (.vText s)
    | .vPart _ => .error "char_from_code requires Count"
    | .vRatio _ => .error "char_from_code requires Count"
    | .vScalar _ => .error "char_from_code requires Count"
    | .vBool _ => .error "char_from_code requires Count"
    | .vText _ => .error "char_from_code requires Count"
    | .vList _ => .error "char_from_code requires Count"
    | .vRecord _ _ => .error "char_from_code requires Count"
    | .vChoice _ _ _ => .error "char_from_code requires Count"
  | .uListHead =>
    match v with
    | .vList xs => listHead xs
    | .vCount _ => .error "list_head requires List"
    | .vPart _ => .error "list_head requires List"
    | .vRatio _ => .error "list_head requires List"
    | .vScalar _ => .error "list_head requires List"
    | .vBool _ => .error "list_head requires List"
    | .vText _ => .error "list_head requires List"
    | .vRecord _ _ => .error "list_head requires List"
    | .vChoice _ _ _ => .error "list_head requires List"
  | .uListTail =>
    match v with
    | .vList xs =>
      match listTail xs with
      | .error e => .error e
      | .ok ys => .ok (.vList ys)
    | .vCount _ => .error "list_tail requires List"
    | .vPart _ => .error "list_tail requires List"
    | .vRatio _ => .error "list_tail requires List"
    | .vScalar _ => .error "list_tail requires List"
    | .vBool _ => .error "list_tail requires List"
    | .vText _ => .error "list_tail requires List"
    | .vRecord _ _ => .error "list_tail requires List"
    | .vChoice _ _ _ => .error "list_tail requires List"
  | .uListReverse =>
    match v with
    | .vList xs => .ok (.vList (listReverse xs))
    | .vCount _ => .error "list_reverse requires List"
    | .vPart _ => .error "list_reverse requires List"
    | .vRatio _ => .error "list_reverse requires List"
    | .vScalar _ => .error "list_reverse requires List"
    | .vBool _ => .error "list_reverse requires List"
    | .vText _ => .error "list_reverse requires List"
    | .vRecord _ _ => .error "list_reverse requires List"
    | .vChoice _ _ _ => .error "list_reverse requires List"
  | .uTextJoin =>
    match v with
    | .vList xs =>
      match extractTextVals xs with
      | .error e => .error e
      | .ok ss => .ok (.vText (textJoinList ss))
    | .vCount _ => .error "text_join requires List of Text"
    | .vPart _ => .error "text_join requires List of Text"
    | .vRatio _ => .error "text_join requires List of Text"
    | .vScalar _ => .error "text_join requires List of Text"
    | .vBool _ => .error "text_join requires List of Text"
    | .vText _ => .error "text_join requires List of Text"
    | .vRecord _ _ => .error "text_join requires List of Text"
    | .vChoice _ _ _ => .error "text_join requires List of Text"

def evalCountPair (ctx : String) (l r : SFTVal) (f : Count → Count → Except String SFTVal) :
    Except String SFTVal :=
  match l with
  | .vCount a =>
    match r with
    | .vCount b => f a b
    | .vPart _ => .error (strApp ctx " requires Count operands")
    | .vRatio _ => .error (strApp ctx " requires Count operands")
    | .vScalar _ => .error (strApp ctx " requires Count operands")
    | .vBool _ => .error (strApp ctx " requires Count operands")
    | .vText _ => .error (strApp ctx " requires Count operands")
    | .vList _ => .error (strApp ctx " requires Count operands")
    | .vRecord _ _ => .error (strApp ctx " requires Count operands")
    | .vChoice _ _ _ => .error (strApp ctx " requires Count operands")
  | .vPart _ => .error (strApp ctx " requires Count operands")
  | .vRatio _ => .error (strApp ctx " requires Count operands")
  | .vScalar _ => .error (strApp ctx " requires Count operands")
  | .vBool _ => .error (strApp ctx " requires Count operands")
  | .vText _ => .error (strApp ctx " requires Count operands")
  | .vList _ => .error (strApp ctx " requires Count operands")
  | .vRecord _ _ => .error (strApp ctx " requires Count operands")
  | .vChoice _ _ _ => .error (strApp ctx " requires Count operands")

def evalBinOp (op : BinOp) (l r : SFTVal) : Except String SFTVal :=
  match op with
  | .bAdd =>
    match l with
    | .vCount a =>
      match r with
      | .vCount b => .ok (.vCount (countAdd a b))
      | .vPart _ => .error "plus type mismatch"
      | .vRatio _ => .error "plus type mismatch"
      | .vScalar _ => .error "plus type mismatch"
      | .vBool _ => .error "plus type mismatch"
      | .vText _ => .error "plus type mismatch"
      | .vList _ => .error "plus type mismatch"
      | .vRecord _ _ => .error "plus type mismatch"
      | .vChoice _ _ _ => .error "plus type mismatch"
    | .vRatio a =>
      match r with
      | .vRatio b => .ok (.vRatio (ratioAdd a b))
      | .vCount _ => .error "plus type mismatch"
      | .vPart _ => .error "plus type mismatch"
      | .vScalar _ => .error "plus type mismatch"
      | .vBool _ => .error "plus type mismatch"
      | .vText _ => .error "plus type mismatch"
      | .vList _ => .error "plus type mismatch"
      | .vRecord _ _ => .error "plus type mismatch"
      | .vChoice _ _ _ => .error "plus type mismatch"
    | .vScalar a =>
      match r with
      | .vScalar b => .ok (.vScalar (SFT.Mathematics.FoldScalar.add a b))
      | .vCount _ => .error "plus type mismatch"
      | .vPart _ => .error "plus type mismatch"
      | .vRatio _ => .error "plus type mismatch"
      | .vBool _ => .error "plus type mismatch"
      | .vText _ => .error "plus type mismatch"
      | .vList _ => .error "plus type mismatch"
      | .vRecord _ _ => .error "plus type mismatch"
      | .vChoice _ _ _ => .error "plus type mismatch"
    | .vPart _ => .error "plus unsupported operand"
    | .vBool _ => .error "plus unsupported operand"
    | .vText _ => .error "plus unsupported operand"
    | .vList _ => .error "plus unsupported operand"
    | .vRecord _ _ => .error "plus unsupported operand"
    | .vChoice _ _ _ => .error "plus unsupported operand"
  | .bSub =>
    match l with
    | .vCount a =>
      match r with
      | .vCount b =>
        match countSubGuarded a b with
        | .error e => .error e
        | .ok c => .ok (.vCount c)
      | .vPart _ => .error "minus type mismatch"
      | .vRatio _ => .error "minus type mismatch"
      | .vScalar _ => .error "minus type mismatch"
      | .vBool _ => .error "minus type mismatch"
      | .vText _ => .error "minus type mismatch"
      | .vList _ => .error "minus type mismatch"
      | .vRecord _ _ => .error "minus type mismatch"
      | .vChoice _ _ _ => .error "minus type mismatch"
    | .vScalar a =>
      match r with
      | .vScalar b => .ok (.vScalar (SFT.Mathematics.FoldScalar.subtract a b))
      | .vCount _ => .error "minus type mismatch"
      | .vPart _ => .error "minus type mismatch"
      | .vRatio _ => .error "minus type mismatch"
      | .vBool _ => .error "minus type mismatch"
      | .vText _ => .error "minus type mismatch"
      | .vList _ => .error "minus type mismatch"
      | .vRecord _ _ => .error "minus type mismatch"
      | .vChoice _ _ _ => .error "minus type mismatch"
    | .vPart _ => .error "minus unsupported operand"
    | .vRatio _ => .error "minus unsupported operand"
    | .vBool _ => .error "minus unsupported operand"
    | .vText _ => .error "minus unsupported operand"
    | .vList _ => .error "minus unsupported operand"
    | .vRecord _ _ => .error "minus unsupported operand"
    | .vChoice _ _ _ => .error "minus unsupported operand"
  | .bMul =>
    match l with
    | .vCount a =>
      match r with
      | .vCount b => .ok (.vCount (countMul a b))
      | .vPart _ => .error "times type mismatch"
      | .vRatio _ => .error "times type mismatch"
      | .vScalar _ => .error "times type mismatch"
      | .vBool _ => .error "times type mismatch"
      | .vText _ => .error "times type mismatch"
      | .vList _ => .error "times type mismatch"
      | .vRecord _ _ => .error "times type mismatch"
      | .vChoice _ _ _ => .error "times type mismatch"
    | .vRatio a =>
      match r with
      | .vRatio b => .ok (.vRatio (ratioMul a b))
      | .vCount _ => .error "times type mismatch"
      | .vPart _ => .error "times type mismatch"
      | .vScalar _ => .error "times type mismatch"
      | .vBool _ => .error "times type mismatch"
      | .vText _ => .error "times type mismatch"
      | .vList _ => .error "times type mismatch"
      | .vRecord _ _ => .error "times type mismatch"
      | .vChoice _ _ _ => .error "times type mismatch"
    | .vPart _ => .error "times unsupported operand"
    | .vScalar _ => .error "times unsupported operand"
    | .vBool _ => .error "times unsupported operand"
    | .vText _ => .error "times unsupported operand"
    | .vList _ => .error "times unsupported operand"
    | .vRecord _ _ => .error "times unsupported operand"
    | .vChoice _ _ _ => .error "times unsupported operand"
  | .bDiv =>
    match l with
    | .vRatio a =>
      match r with
      | .vRatio b => .ok (.vRatio (ratioDiv a b))
      | .vCount _ => .error "divided_by requires Ratio"
      | .vPart _ => .error "divided_by requires Ratio"
      | .vScalar _ => .error "divided_by requires Ratio"
      | .vBool _ => .error "divided_by requires Ratio"
      | .vText _ => .error "divided_by requires Ratio"
      | .vList _ => .error "divided_by requires Ratio"
      | .vRecord _ _ => .error "divided_by requires Ratio"
      | .vChoice _ _ _ => .error "divided_by requires Ratio"
    | .vCount _ => .error "divided_by requires Ratio"
    | .vPart _ => .error "divided_by requires Ratio"
    | .vScalar _ => .error "divided_by requires Ratio"
    | .vBool _ => .error "divided_by requires Ratio"
    | .vText _ => .error "divided_by requires Ratio"
    | .vList _ => .error "divided_by requires Ratio"
    | .vRecord _ _ => .error "divided_by requires Ratio"
    | .vChoice _ _ _ => .error "divided_by requires Ratio"
  | .bQuo =>
    evalCountPair "quotient_by" l r fun a b =>
      match countQuoGuarded a b with
      | .error e => .error e
      | .ok q => .ok (.vCount q)
  | .bHeldRem =>
    evalCountPair "held_remainder_by" l r fun a b => .ok (.vCount (countHeldRem a b))
  | .bIsMultiple =>
    evalCountPair "is_multiple_of" l r fun a b => .ok (.vBool (countIsMultiple a b))
  | .bTake =>
    match l with
    | .vPart large =>
      match r with
      | .vPart small =>
        match takePart large small with
        | .error e => .error e
        | .ok res => .ok (.vPart res)
      | .vCount _ => .error "take requires Part"
      | .vRatio _ => .error "take requires Part"
      | .vScalar _ => .error "take requires Part"
      | .vBool _ => .error "take requires Part"
      | .vText _ => .error "take requires Part"
      | .vList _ => .error "take requires Part"
      | .vRecord _ _ => .error "take requires Part"
      | .vChoice _ _ _ => .error "take requires Part"
    | .vCount _ => .error "take requires Part"
    | .vRatio _ => .error "take requires Part"
    | .vScalar _ => .error "take requires Part"
    | .vBool _ => .error "take requires Part"
    | .vText _ => .error "take requires Part"
    | .vList _ => .error "take requires Part"
    | .vRecord _ _ => .error "take requires Part"
    | .vChoice _ _ _ => .error "take requires Part"
  | .bMakePart =>
    evalCountPair "make_part" l r fun n d =>
      match partFromCounts n d with
      | .error e => .error e
      | .ok p => .ok (.vPart p)
  | .bMakeRatio =>
    evalCountPair "make_ratio" l r fun n d => .ok (.vRatio (ratioFromCounts n d))
  | .bEq => .ok (.vBool (valBeq l r))
  | .bNeq => .ok (.vBool (!(valBeq l r)))
  | .bLt =>
    match l with
    | .vCount a =>
      match r with
      | .vCount b => .ok (.vBool (decide (a.val < b.val)))
      | .vPart _ => .error "is_below type mismatch"
      | .vRatio _ => .error "is_below type mismatch"
      | .vScalar _ => .error "is_below type mismatch"
      | .vBool _ => .error "is_below type mismatch"
      | .vText _ => .error "is_below type mismatch"
      | .vList _ => .error "is_below type mismatch"
      | .vRecord _ _ => .error "is_below type mismatch"
      | .vChoice _ _ _ => .error "is_below type mismatch"
    | .vPart a =>
      match r with
      | .vPart b => .ok (.vBool (partLt a b))
      | .vCount _ => .error "is_below type mismatch"
      | .vRatio _ => .error "is_below type mismatch"
      | .vScalar _ => .error "is_below type mismatch"
      | .vBool _ => .error "is_below type mismatch"
      | .vText _ => .error "is_below type mismatch"
      | .vList _ => .error "is_below type mismatch"
      | .vRecord _ _ => .error "is_below type mismatch"
      | .vChoice _ _ _ => .error "is_below type mismatch"
    | .vRatio a =>
      match r with
      | .vRatio b => .ok (.vBool (ratioLt a b))
      | .vCount _ => .error "is_below type mismatch"
      | .vPart _ => .error "is_below type mismatch"
      | .vScalar _ => .error "is_below type mismatch"
      | .vBool _ => .error "is_below type mismatch"
      | .vText _ => .error "is_below type mismatch"
      | .vList _ => .error "is_below type mismatch"
      | .vRecord _ _ => .error "is_below type mismatch"
      | .vChoice _ _ _ => .error "is_below type mismatch"
    | .vScalar _ => .error "is_below unsupported operand"
    | .vBool _ => .error "is_below unsupported operand"
    | .vText _ => .error "is_below unsupported operand"
    | .vList _ => .error "is_below unsupported operand"
    | .vRecord _ _ => .error "is_below unsupported operand"
    | .vChoice _ _ _ => .error "is_below unsupported operand"
  | .bGt =>
    match l with
    | .vCount a =>
      match r with
      | .vCount b => .ok (.vBool (decide (b.val < a.val)))
      | .vPart _ => .error "is_above type mismatch"
      | .vRatio _ => .error "is_above type mismatch"
      | .vScalar _ => .error "is_above type mismatch"
      | .vBool _ => .error "is_above type mismatch"
      | .vText _ => .error "is_above type mismatch"
      | .vList _ => .error "is_above type mismatch"
      | .vRecord _ _ => .error "is_above type mismatch"
      | .vChoice _ _ _ => .error "is_above type mismatch"
    | .vPart a =>
      match r with
      | .vPart b => .ok (.vBool (partLt b a))
      | .vCount _ => .error "is_above type mismatch"
      | .vRatio _ => .error "is_above type mismatch"
      | .vScalar _ => .error "is_above type mismatch"
      | .vBool _ => .error "is_above type mismatch"
      | .vText _ => .error "is_above type mismatch"
      | .vList _ => .error "is_above type mismatch"
      | .vRecord _ _ => .error "is_above type mismatch"
      | .vChoice _ _ _ => .error "is_above type mismatch"
    | .vRatio a =>
      match r with
      | .vRatio b => .ok (.vBool (ratioLt b a))
      | .vCount _ => .error "is_above type mismatch"
      | .vPart _ => .error "is_above type mismatch"
      | .vScalar _ => .error "is_above type mismatch"
      | .vBool _ => .error "is_above type mismatch"
      | .vText _ => .error "is_above type mismatch"
      | .vList _ => .error "is_above type mismatch"
      | .vRecord _ _ => .error "is_above type mismatch"
      | .vChoice _ _ _ => .error "is_above type mismatch"
    | .vScalar _ => .error "is_above unsupported operand"
    | .vBool _ => .error "is_above unsupported operand"
    | .vText _ => .error "is_above unsupported operand"
    | .vList _ => .error "is_above unsupported operand"
    | .vRecord _ _ => .error "is_above unsupported operand"
    | .vChoice _ _ _ => .error "is_above unsupported operand"
  | .bLe =>
    match l with
    | .vCount a =>
      match r with
      | .vCount b => .ok (.vBool (decide (a.val ≤ b.val)))
      | .vPart _ => .error "is_at_most type mismatch"
      | .vRatio _ => .error "is_at_most type mismatch"
      | .vScalar _ => .error "is_at_most type mismatch"
      | .vBool _ => .error "is_at_most type mismatch"
      | .vText _ => .error "is_at_most type mismatch"
      | .vList _ => .error "is_at_most type mismatch"
      | .vRecord _ _ => .error "is_at_most type mismatch"
      | .vChoice _ _ _ => .error "is_at_most type mismatch"
    | .vPart a =>
      match r with
      | .vPart b => .ok (.vBool (partLe a b))
      | .vCount _ => .error "is_at_most type mismatch"
      | .vRatio _ => .error "is_at_most type mismatch"
      | .vScalar _ => .error "is_at_most type mismatch"
      | .vBool _ => .error "is_at_most type mismatch"
      | .vText _ => .error "is_at_most type mismatch"
      | .vList _ => .error "is_at_most type mismatch"
      | .vRecord _ _ => .error "is_at_most type mismatch"
      | .vChoice _ _ _ => .error "is_at_most type mismatch"
    | .vRatio a =>
      match r with
      | .vRatio b => .ok (.vBool (ratioLe a b))
      | .vCount _ => .error "is_at_most type mismatch"
      | .vPart _ => .error "is_at_most type mismatch"
      | .vScalar _ => .error "is_at_most type mismatch"
      | .vBool _ => .error "is_at_most type mismatch"
      | .vText _ => .error "is_at_most type mismatch"
      | .vList _ => .error "is_at_most type mismatch"
      | .vRecord _ _ => .error "is_at_most type mismatch"
      | .vChoice _ _ _ => .error "is_at_most type mismatch"
    | .vScalar _ => .error "is_at_most unsupported operand"
    | .vBool _ => .error "is_at_most unsupported operand"
    | .vText _ => .error "is_at_most unsupported operand"
    | .vList _ => .error "is_at_most unsupported operand"
    | .vRecord _ _ => .error "is_at_most unsupported operand"
    | .vChoice _ _ _ => .error "is_at_most unsupported operand"
  | .bGe =>
    match l with
    | .vCount a =>
      match r with
      | .vCount b => .ok (.vBool (decide (b.val ≤ a.val)))
      | .vPart _ => .error "is_at_least type mismatch"
      | .vRatio _ => .error "is_at_least type mismatch"
      | .vScalar _ => .error "is_at_least type mismatch"
      | .vBool _ => .error "is_at_least type mismatch"
      | .vText _ => .error "is_at_least type mismatch"
      | .vList _ => .error "is_at_least type mismatch"
      | .vRecord _ _ => .error "is_at_least type mismatch"
      | .vChoice _ _ _ => .error "is_at_least type mismatch"
    | .vPart a =>
      match r with
      | .vPart b => .ok (.vBool (partLe b a))
      | .vCount _ => .error "is_at_least type mismatch"
      | .vRatio _ => .error "is_at_least type mismatch"
      | .vScalar _ => .error "is_at_least type mismatch"
      | .vBool _ => .error "is_at_least type mismatch"
      | .vText _ => .error "is_at_least type mismatch"
      | .vList _ => .error "is_at_least type mismatch"
      | .vRecord _ _ => .error "is_at_least type mismatch"
      | .vChoice _ _ _ => .error "is_at_least type mismatch"
    | .vRatio a =>
      match r with
      | .vRatio b => .ok (.vBool (ratioLe b a))
      | .vCount _ => .error "is_at_least type mismatch"
      | .vPart _ => .error "is_at_least type mismatch"
      | .vScalar _ => .error "is_at_least type mismatch"
      | .vBool _ => .error "is_at_least type mismatch"
      | .vText _ => .error "is_at_least type mismatch"
      | .vList _ => .error "is_at_least type mismatch"
      | .vRecord _ _ => .error "is_at_least type mismatch"
      | .vChoice _ _ _ => .error "is_at_least type mismatch"
    | .vScalar _ => .error "is_at_least unsupported operand"
    | .vBool _ => .error "is_at_least unsupported operand"
    | .vText _ => .error "is_at_least unsupported operand"
    | .vList _ => .error "is_at_least unsupported operand"
    | .vRecord _ _ => .error "is_at_least unsupported operand"
    | .vChoice _ _ _ => .error "is_at_least unsupported operand"
  | .bAnd =>
    match l with
    | .vBool a =>
      match r with
      | .vBool b => .ok (.vBool (a && b))
      | .vCount _ => .error "and_also requires Bool"
      | .vPart _ => .error "and_also requires Bool"
      | .vRatio _ => .error "and_also requires Bool"
      | .vScalar _ => .error "and_also requires Bool"
      | .vText _ => .error "and_also requires Bool"
      | .vList _ => .error "and_also requires Bool"
      | .vRecord _ _ => .error "and_also requires Bool"
      | .vChoice _ _ _ => .error "and_also requires Bool"
    | .vCount _ => .error "and_also requires Bool"
    | .vPart _ => .error "and_also requires Bool"
    | .vRatio _ => .error "and_also requires Bool"
    | .vScalar _ => .error "and_also requires Bool"
    | .vText _ => .error "and_also requires Bool"
    | .vList _ => .error "and_also requires Bool"
    | .vRecord _ _ => .error "and_also requires Bool"
    | .vChoice _ _ _ => .error "and_also requires Bool"
  | .bOr =>
    match l with
    | .vBool a =>
      match r with
      | .vBool b => .ok (.vBool (a || b))
      | .vCount _ => .error "or_else requires Bool"
      | .vPart _ => .error "or_else requires Bool"
      | .vRatio _ => .error "or_else requires Bool"
      | .vScalar _ => .error "or_else requires Bool"
      | .vText _ => .error "or_else requires Bool"
      | .vList _ => .error "or_else requires Bool"
      | .vRecord _ _ => .error "or_else requires Bool"
      | .vChoice _ _ _ => .error "or_else requires Bool"
    | .vCount _ => .error "or_else requires Bool"
    | .vPart _ => .error "or_else requires Bool"
    | .vRatio _ => .error "or_else requires Bool"
    | .vScalar _ => .error "or_else requires Bool"
    | .vText _ => .error "or_else requires Bool"
    | .vList _ => .error "or_else requires Bool"
    | .vRecord _ _ => .error "or_else requires Bool"
    | .vChoice _ _ _ => .error "or_else requires Bool"
  | .bJoin =>
    match l with
    | .vText a =>
      match r with
      | .vText b => .ok (.vText (strApp a b))
      | .vCount _ => .error "joined_with requires Text"
      | .vPart _ => .error "joined_with requires Text"
      | .vRatio _ => .error "joined_with requires Text"
      | .vScalar _ => .error "joined_with requires Text"
      | .vBool _ => .error "joined_with requires Text"
      | .vList _ => .error "joined_with requires Text"
      | .vRecord _ _ => .error "joined_with requires Text"
      | .vChoice _ _ _ => .error "joined_with requires Text"
    | .vCount _ => .error "joined_with requires Text"
    | .vPart _ => .error "joined_with requires Text"
    | .vRatio _ => .error "joined_with requires Text"
    | .vScalar _ => .error "joined_with requires Text"
    | .vBool _ => .error "joined_with requires Text"
    | .vList _ => .error "joined_with requires Text"
    | .vRecord _ _ => .error "joined_with requires Text"
    | .vChoice _ _ _ => .error "joined_with requires Text"
  | .bTextHas =>
    match l with
    | .vText s =>
      match r with
      | .vCount pos => .ok (.vBool (textHasOneBased s pos))
      | .vPart _ => .error "text_has requires Count index"
      | .vRatio _ => .error "text_has requires Count index"
      | .vScalar _ => .error "text_has requires Count index"
      | .vBool _ => .error "text_has requires Count index"
      | .vText _ => .error "text_has requires Count index"
      | .vList _ => .error "text_has requires Count index"
      | .vRecord _ _ => .error "text_has requires Count index"
      | .vChoice _ _ _ => .error "text_has requires Count index"
    | .vCount _ => .error "text_has requires Text"
    | .vPart _ => .error "text_has requires Text"
    | .vRatio _ => .error "text_has requires Text"
    | .vScalar _ => .error "text_has requires Text"
    | .vBool _ => .error "text_has requires Text"
    | .vList _ => .error "text_has requires Text"
    | .vRecord _ _ => .error "text_has requires Text"
    | .vChoice _ _ _ => .error "text_has requires Text"
  | .bCharCode =>
    match l with
    | .vText s =>
      match r with
      | .vCount pos =>
        match textCharCodeOneBased s pos with
        | .error e => .error e
        | .ok c => .ok (.vCount c)
      | .vPart _ => .error "char_code requires Count index"
      | .vRatio _ => .error "char_code requires Count index"
      | .vScalar _ => .error "char_code requires Count index"
      | .vBool _ => .error "char_code requires Count index"
      | .vText _ => .error "char_code requires Count index"
      | .vList _ => .error "char_code requires Count index"
      | .vRecord _ _ => .error "char_code requires Count index"
      | .vChoice _ _ _ => .error "char_code requires Count index"
    | .vCount _ => .error "char_code requires Text"
    | .vPart _ => .error "char_code requires Text"
    | .vRatio _ => .error "char_code requires Text"
    | .vScalar _ => .error "char_code requires Text"
    | .vBool _ => .error "char_code requires Text"
    | .vList _ => .error "char_code requires Text"
    | .vRecord _ _ => .error "char_code requires Text"
    | .vChoice _ _ _ => .error "char_code requires Text"
  | .bListHas =>
    match l with
    | .vList xs =>
      match r with
      | .vCount pos => .ok (.vBool (listHasOneBased xs pos))
      | .vPart _ => .error "list_has requires Count index"
      | .vRatio _ => .error "list_has requires Count index"
      | .vScalar _ => .error "list_has requires Count index"
      | .vBool _ => .error "list_has requires Count index"
      | .vText _ => .error "list_has requires Count index"
      | .vList _ => .error "list_has requires Count index"
      | .vRecord _ _ => .error "list_has requires Count index"
      | .vChoice _ _ _ => .error "list_has requires Count index"
    | .vCount _ => .error "list_has requires List"
    | .vPart _ => .error "list_has requires List"
    | .vRatio _ => .error "list_has requires List"
    | .vScalar _ => .error "list_has requires List"
    | .vBool _ => .error "list_has requires List"
    | .vText _ => .error "list_has requires List"
    | .vRecord _ _ => .error "list_has requires List"
    | .vChoice _ _ _ => .error "list_has requires List"
  | .bListGet =>
    match l with
    | .vList xs =>
      match r with
      | .vCount pos =>
        match listGetOneBased xs pos.val with
        | none => .error "list index out of bounds"
        | some v => .ok v
      | .vPart _ => .error "item requires Count index"
      | .vRatio _ => .error "item requires Count index"
      | .vScalar _ => .error "item requires Count index"
      | .vBool _ => .error "item requires Count index"
      | .vText _ => .error "item requires Count index"
      | .vList _ => .error "item requires Count index"
      | .vRecord _ _ => .error "item requires Count index"
      | .vChoice _ _ _ => .error "item requires Count index"
    | .vCount _ => .error "item requires List"
    | .vPart _ => .error "item requires List"
    | .vRatio _ => .error "item requires List"
    | .vScalar _ => .error "item requires List"
    | .vBool _ => .error "item requires List"
    | .vText _ => .error "item requires List"
    | .vRecord _ _ => .error "item requires List"
    | .vChoice _ _ _ => .error "item requires List"
  | .bListPush =>
    match l with
    | .vList xs => .ok (.vList (listPush xs r))
    | .vCount _ => .error "list_push requires List"
    | .vPart _ => .error "list_push requires List"
    | .vRatio _ => .error "list_push requires List"
    | .vScalar _ => .error "list_push requires List"
    | .vBool _ => .error "list_push requires List"
    | .vText _ => .error "list_push requires List"
    | .vRecord _ _ => .error "list_push requires List"
    | .vChoice _ _ _ => .error "list_push requires List"
  | .bListPrepend =>
    match l with
    | .vList xs => .ok (.vList (listPrepend xs r))
    | .vCount _ => .error "list_prepend requires List"
    | .vPart _ => .error "list_prepend requires List"
    | .vRatio _ => .error "list_prepend requires List"
    | .vScalar _ => .error "list_prepend requires List"
    | .vBool _ => .error "list_prepend requires List"
    | .vText _ => .error "list_prepend requires List"
    | .vRecord _ _ => .error "list_prepend requires List"
    | .vChoice _ _ _ => .error "list_prepend requires List"

def evalListSet (xsVal posVal itemVal : SFTVal) : Except String SFTVal :=
  match xsVal with
  | .vList xs =>
    match posVal with
    | .vCount pos =>
      match listSetOneBased xs pos.val itemVal with
      | none => .error "list_set index out of bounds"
      | some xs' => .ok (.vList xs')
    | .vPart _ => .error "list_set requires Count index"
    | .vRatio _ => .error "list_set requires Count index"
    | .vScalar _ => .error "list_set requires Count index"
    | .vBool _ => .error "list_set requires Count index"
    | .vText _ => .error "list_set requires Count index"
    | .vList _ => .error "list_set requires Count index"
    | .vRecord _ _ => .error "list_set requires Count index"
    | .vChoice _ _ _ => .error "list_set requires Count index"
  | .vCount _ => .error "list_set requires List"
  | .vPart _ => .error "list_set requires List"
  | .vRatio _ => .error "list_set requires List"
  | .vScalar _ => .error "list_set requires List"
  | .vBool _ => .error "list_set requires List"
  | .vText _ => .error "list_set requires List"
  | .vRecord _ _ => .error "list_set requires List"
  | .vChoice _ _ _ => .error "list_set requires List"

def evalTextSlice (txtVal startVal lenVal : SFTVal) : Except String SFTVal :=
  match txtVal with
  | .vText s =>
    match startVal with
    | .vCount st =>
      match lenVal with
      | .vCount ln =>
        match textSliceOneBased s st ln with
        | .error e => .error e
        | .ok sub => .ok (.vText sub)
      | .vPart _ => .error "text_slice length requires Count"
      | .vRatio _ => .error "text_slice length requires Count"
      | .vScalar _ => .error "text_slice length requires Count"
      | .vBool _ => .error "text_slice length requires Count"
      | .vText _ => .error "text_slice length requires Count"
      | .vList _ => .error "text_slice length requires Count"
      | .vRecord _ _ => .error "text_slice length requires Count"
      | .vChoice _ _ _ => .error "text_slice length requires Count"
    | .vPart _ => .error "text_slice start requires Count"
    | .vRatio _ => .error "text_slice start requires Count"
    | .vScalar _ => .error "text_slice start requires Count"
    | .vBool _ => .error "text_slice start requires Count"
    | .vText _ => .error "text_slice start requires Count"
    | .vList _ => .error "text_slice start requires Count"
    | .vRecord _ _ => .error "text_slice start requires Count"
    | .vChoice _ _ _ => .error "text_slice start requires Count"
  | .vCount _ => .error "text_slice requires Text"
  | .vPart _ => .error "text_slice requires Text"
  | .vRatio _ => .error "text_slice requires Text"
  | .vScalar _ => .error "text_slice requires Text"
  | .vBool _ => .error "text_slice requires Text"
  | .vList _ => .error "text_slice requires Text"
  | .vRecord _ _ => .error "text_slice requires Text"
  | .vChoice _ _ _ => .error "text_slice requires Text"

def evalGetField (target : SFTVal) (fname : String) : Except String SFTVal :=
  match target with
  | .vRecord _ fields =>
    match lookupField fields fname with
    | none => .error (strApp "missing record field at runtime: " fname)
    | some v => .ok v
  | .vCount _ => .error "field access requires Record"
  | .vPart _ => .error "field access requires Record"
  | .vRatio _ => .error "field access requires Record"
  | .vScalar _ => .error "field access requires Record"
  | .vBool _ => .error "field access requires Record"
  | .vText _ => .error "field access requires Record"
  | .vList _ => .error "field access requires Record"
  | .vChoice _ _ _ => .error "field access requires Record"

/-! ### 3. Structurally Recursive Expression & Statement Evaluators -/

abbrev CallFn := String → List SFTVal → IOState → Except String (SFTVal × IOState)
abbrev WhileFn := Expr → List Stmt → Env → IOState → Except String StmtRes

mutual
  def evalExprWith (callFn : CallFn) (env : Env) (io : IOState) :
      Expr → Except String (SFTVal × IOState)
    | .eCount c => .ok (.vCount c, io)
    | .ePart p => .ok (.vPart p, io)
    | .eRatio r => .ok (.vRatio r, io)
    | .eEmptyOne => .ok (.vScalar .emptyOne, io)
    | .eBool b => .ok (.vBool b, io)
    | .eText s => .ok (.vText s, io)
    | .eEmptyList _ => .ok (.vList [], io)
    | .eVar name =>
      match envLookup env name with
      | none => .error (strApp "unbound variable at runtime: " name)
      | some v => .ok (v, io)
    | .eUn op arg =>
      match evalExprWith callFn env io arg with
      | .error e => .error e
      | .ok (v, io1) =>
        match evalUnOp op v with
        | .error e => .error e
        | .ok res => .ok (res, io1)
    | .eBin op l r =>
      match evalExprWith callFn env io l with
      | .error e => .error e
      | .ok (lv, io1) =>
        match evalExprWith callFn env io1 r with
        | .error e => .error e
        | .ok (rv, io2) =>
          match evalBinOp op lv rv with
          | .error e => .error e
          | .ok res => .ok (res, io2)
    | .eListSet xs pos v =>
      match evalExprWith callFn env io xs with
      | .error e => .error e
      | .ok (xsv, io1) =>
        match evalExprWith callFn env io1 pos with
        | .error e => .error e
        | .ok (pv, io2) =>
          match evalExprWith callFn env io2 v with
          | .error e => .error e
          | .ok (vv, io3) =>
            match evalListSet xsv pv vv with
            | .error e => .error e
            | .ok res => .ok (res, io3)
    | .eTextSlice txt start len =>
      match evalExprWith callFn env io txt with
      | .error e => .error e
      | .ok (tv, io1) =>
        match evalExprWith callFn env io1 start with
        | .error e => .error e
        | .ok (sv, io2) =>
          match evalExprWith callFn env io2 len with
          | .error e => .error e
          | .ok (lv, io3) =>
            match evalTextSlice tv sv lv with
            | .error e => .error e
            | .ok res => .ok (res, io3)
    | .eRecord rname fargs =>
      match evalFieldExprsWith callFn env io fargs with
      | .error e => .error e
      | .ok (fvals, io1) => .ok (.vRecord rname fvals, io1)
    | .eField target fname =>
      match evalExprWith callFn env io target with
      | .error e => .error e
      | .ok (tv, io1) =>
        match evalGetField tv fname with
        | .error e => .error e
        | .ok res => .ok (res, io1)
    | .eChoice cname vname args =>
      match evalExprListWith callFn env io args with
      | .error e => .error e
      | .ok (vals, io1) => .ok (.vChoice cname vname vals, io1)
    | .eCall fname args =>
      match evalExprListWith callFn env io args with
      | .error e => .error e
      | .ok (vals, io1) => callFn fname vals io1
    | .eReadLine =>
      let res := ioReadLine io
      .ok (.vText res.1, res.2)
    | .eReadSource => .ok (.vText io.sourceText, io)

  def evalFieldExprsWith (callFn : CallFn) (env : Env) (io : IOState) :
      List (String × Expr) → Except String (List (String × SFTVal) × IOState)
    | [] => .ok ([], io)
    | (k, e) :: rest =>
      match evalExprWith callFn env io e with
      | .error err => .error err
      | .ok (v, io1) =>
        match evalFieldExprsWith callFn env io1 rest with
        | .error err => .error err
        | .ok (restVals, io2) => .ok ((k, v) :: restVals, io2)

  def evalExprListWith (callFn : CallFn) (env : Env) (io : IOState) :
      List Expr → Except String (List SFTVal × IOState)
    | [] => .ok ([], io)
    | e :: rest =>
      match evalExprWith callFn env io e with
      | .error err => .error err
      | .ok (v, io1) =>
        match evalExprListWith callFn env io1 rest with
        | .error err => .error err
        | .ok (restVals, io2) => .ok (v :: restVals, io2)
end

def lookupArm : List (String × List String × List Stmt) → String →
    Option (List String × List Stmt)
  | [], _ => none
  | (vn, bs, body) :: rest, target =>
    if strEq vn target then some (bs, body) else lookupArm rest target

mutual
  def evalStmtWith (callFn : CallFn) (whileFn : WhileFn) (env : Env) (io : IOState) :
      Stmt → Except String StmtRes
    | .sLet v e =>
      match evalExprWith callFn env io e with
      | .error err => .error err
      | .ok (val, io1) => .ok (.next (envBind env v val) io1)
    | .sSet v e =>
      match evalExprWith callFn env io e with
      | .error err => .error err
      | .ok (val, io1) =>
        match envSet env v val with
        | .error err => .error err
        | .ok env1 => .ok (.next env1 io1)
    | .sSay e =>
      match evalExprWith callFn env io e with
      | .error err => .error err
      | .ok (val, io1) => .ok (.next env (ioSay io1 (showVal val)))
    | .sReturn e =>
      match evalExprWith callFn env io e with
      | .error err => .error err
      | .ok (val, io1) => .ok (.ret val io1)
    | .sIf cond tb eb =>
      match evalExprWith callFn env io cond with
      | .error err => .error err
      | .ok (cv, io1) =>
        match cv with
        | .vBool true =>
          match evalStmtsWith callFn whileFn env io1 tb with
          | .error err => .error err
          | .ok (.ret rv io2) => .ok (.ret rv io2)
          | .ok (.next env2 io2) => .ok (.next (envTrim env.length env2) io2)
        | .vBool false =>
          match evalStmtsWith callFn whileFn env io1 eb with
          | .error err => .error err
          | .ok (.ret rv io2) => .ok (.ret rv io2)
          | .ok (.next env2 io2) => .ok (.next (envTrim env.length env2) io2)
        | .vCount _ => .error "If condition requires Bool"
        | .vPart _ => .error "If condition requires Bool"
        | .vRatio _ => .error "If condition requires Bool"
        | .vScalar _ => .error "If condition requires Bool"
        | .vText _ => .error "If condition requires Bool"
        | .vList _ => .error "If condition requires Bool"
        | .vRecord _ _ => .error "If condition requires Bool"
        | .vChoice _ _ _ => .error "If condition requires Bool"
    | .sWhile cond body => whileFn cond body env io
    | .sCheck scrut arms =>
      match evalExprWith callFn env io scrut with
      | .error err => .error err
      | .ok (sv, io1) =>
        match sv with
        | .vChoice _ vname payload =>
          evalCheckArmWith callFn whileFn env io1 vname payload arms
        | .vCount _ => .error "Check scrutinee requires Choice"
        | .vPart _ => .error "Check scrutinee requires Choice"
        | .vRatio _ => .error "Check scrutinee requires Choice"
        | .vScalar _ => .error "Check scrutinee requires Choice"
        | .vBool _ => .error "Check scrutinee requires Choice"
        | .vText _ => .error "Check scrutinee requires Choice"
        | .vList _ => .error "Check scrutinee requires Choice"
        | .vRecord _ _ => .error "Check scrutinee requires Choice"

  def evalStmtsWith (callFn : CallFn) (whileFn : WhileFn) (env : Env) (io : IOState) :
      List Stmt → Except String StmtRes
    | [] => .ok (.next env io)
    | s :: rest =>
      match evalStmtWith callFn whileFn env io s with
      | .error err => .error err
      | .ok (.ret rv io1) => .ok (.ret rv io1)
      | .ok (.next env1 io1) => evalStmtsWith callFn whileFn env1 io1 rest

  def evalCheckArmWith (callFn : CallFn) (whileFn : WhileFn) (env : Env) (io : IOState)
      (vname : String) (payload : List SFTVal) :
      List (String × List String × List Stmt) → Except String StmtRes
    | [] => .error (strApp "no matching Check arm for variant: " vname)
    | (armName, binders, body) :: rest =>
      if strEq armName vname then
        match envBindMany env binders payload with
        | .error err => .error err
        | .ok env1 =>
          match evalStmtsWith callFn whileFn env1 io body with
          | .error err => .error err
          | .ok (.ret rv io2) => .ok (.ret rv io2)
          | .ok (.next env2 io2) => .ok (.next (envTrim env.length env2) io2)
      else
        evalCheckArmWith callFn whileFn env io vname payload rest
end

/-! ### 4. Fuel-Driven Program Evaluator -/

mutual
  def evalCallFuel (fns : List FnDef) : Nat → CallFn
    | 0, _, _, _ => .error "call fuel exhausted"
    | fuel + 1, fname, args, io =>
      match lookupFn fns fname with
      | none => .error (strApp "unknown function at runtime: " fname)
      | some fn =>
        match envBindMany [] (fn.params.map Prod.fst) args with
        | .error err => .error err
        | .ok initEnv =>
          match evalStmtsWith (evalCallFuel fns fuel) (evalWhileFuel fns fuel) initEnv io fn.body with
          | .error err => .error err
          | .ok (.ret rv io1) => .ok (rv, io1)
          | .ok (.next _ _) => .error (strApp "function exited without Give back: " fname)

  def evalWhileFuel (fns : List FnDef) : Nat → WhileFn
    | 0, _, _, _, _ => .error "while loop fuel exhausted"
    | fuel + 1, cond, body, env, io =>
      match evalExprWith (evalCallFuel fns fuel) env io cond with
      | .error err => .error err
      | .ok (cv, io1) =>
        match cv with
        | .vBool false => .ok (.next env io1)
        | .vBool true =>
          match evalStmtsWith (evalCallFuel fns fuel) (evalWhileFuel fns fuel) env io1 body with
          | .error err => .error err
          | .ok (.ret rv io2) => .ok (.ret rv io2)
          | .ok (.next env2 io2) =>
            evalWhileFuel fns fuel cond body (envTrim env.length env2) io2
        | .vCount _ => .error "While condition requires Bool"
        | .vPart _ => .error "While condition requires Bool"
        | .vRatio _ => .error "While condition requires Bool"
        | .vScalar _ => .error "While condition requires Bool"
        | .vText _ => .error "While condition requires Bool"
        | .vList _ => .error "While condition requires Bool"
        | .vRecord _ _ => .error "While condition requires Bool"
        | .vChoice _ _ _ => .error "While condition requires Bool"
end

def evalProgram (p : Program) (fuel : Nat) (io : IOState) : Except String EvalOutcome :=
  match evalCallFuel p.functions fuel "main" [] io with
  | .error e => .error e
  | .ok (v, ioFinal) => .ok ⟨v, ioFinal.outputRev.reverse, ioFinal.inputLines⟩

/-! ### 5. Zero-Axiom Source Evaluation Witnesses -/

theorem evalSampleHello :
    evalProgram SFT.Applications.FoldProse.EmitProse.sampleHelloAst 10 (emptyIO [] "") =
    .ok ⟨.vCount countOne, ["Hello, FoldProse!"], []⟩ := rfl

end SFT.Applications.FoldProse.Semantics
