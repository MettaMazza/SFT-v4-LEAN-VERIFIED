import SFT.Applications.FoldProse.ProseSoundness

/-!
# FoldProse Layer 12e: Verified Self-Hosted Compiler AST (`selfHostCompiler`)

Defines the complete self-hosted FoldProse compiler AST (`selfHostCompilerNorm` and its
pre-normalization form `selfHostCompiler = unresolveProgram selfHostCompilerNorm`) directly
inside zero-axiom Lean 4.35.0, together with a universal pure `List Char` reflective
checker and zero-axiom kernel proofs of:
1. `selfHostCompiler_wfProse : WellFormedProseProgram selfHostCompiler`
2. `selfHostCompiler_normalize : normalizeProgram selfHostCompiler = .ok selfHostCompilerNorm`
3. `selfHostCompiler_checks : checkProgram selfHostCompiler = .ok selfHostCompilerNorm`
4. `selfHostSource_parse_check : (parseSource selfHostSource >>= checkProgram) = .ok selfHostCompilerNorm`
5. `wellFormedVMProgram_of_wellFormedProse` (universal bridge) &
   `selfHostCompiler_wfVM : WellFormedVMProgram (compileProgram selfHostCompilerNorm)`
6. Fast O(1) public `lkFn_<name>` function-table lookups for all 86 self-hosted functions.
-/

namespace SFT.Applications.FoldProse.SelfHostCompiler

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Lexer
open SFT.Applications.FoldProse.Parser
open SFT.Applications.FoldProse.Checker
open SFT.Applications.FoldProse.EmitProse
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.Compiler
open SFT.Applications.FoldProse.CodecSoundness
open SFT.Applications.FoldProse.CheckerSoundness
open SFT.Applications.FoldProse.ProseSoundness

private def mkC (n : Nat) : Count :=
  match n with
  | 0 => countOne
  | k + 1 => ⟨k + 1, Nat.succ_pos k⟩

/-! ### 1. Zero-Axiom `List Char` Fast Equality & Reflection Bridge -/

private theorem and_true_of_bool {a b : Bool} (h : (a && b) = true) : a = true ∧ b = true := by
  cases a with
  | false => cases h
  | true => exact ⟨rfl, h⟩

private theorem not_true_of_bool {a : Bool} (h : (!a) = true) : a = false := by
  cases a with
  | true => cases h
  | false => rfl

def listCharBeq : List Char → List Char → Bool
  | [], [] => true
  | c1 :: r1, c2 :: r2 => (c1.toNat == c2.toNat) && listCharBeq r1 r2
  | [], _ :: _ => false
  | _ :: _, [] => false

private theorem eq_of_listCharBeq_true : ∀ a b, listCharBeq a b = true → a = b
  | [], [], _ => rfl
  | c1 :: r1, c2 :: r2, h => by
    change ((c1.toNat == c2.toNat) && listCharBeq r1 r2) = true at h
    have hp := and_true_of_bool h
    have hc : c1 = c2 := by
      have hn : c1.toNat = c2.toNat := of_decide_eq_true hp.1
      rw [← charOfNat_eq_any c1, ← charOfNat_eq_any c2]
      exact congrArg Char.ofNat hn
    rw [hc, eq_of_listCharBeq_true r1 r2 hp.2]
  | [], _ :: _, h => by cases h
  | _ :: _, [], h => by cases h

private theorem listCharBeq_refl : ∀ a, listCharBeq a a = true
  | [] => rfl
  | c :: r => by
    change ((c.toNat == c.toNat) && listCharBeq r r) = true
    have h1 : (c.toNat == c.toNat) = true := decide_eq_true rfl
    rw [h1, listCharBeq_refl r]; rfl

theorem strEq_ofList_eq (a b : List Char) :
    strEq (String.ofList a) (String.ofList b) = listCharBeq a b := by
  cases h : listCharBeq a b with
  | true =>
    rw [eq_of_listCharBeq_true a b h]
    exact strEq_refl_val (String.ofList b)
  | false =>
    cases hs : strEq (String.ofList a) (String.ofList b) with
    | false => rfl
    | true =>
      have heq : String.ofList a = String.ofList b := strEq_eq hs
      have hcs : a = b := by
        have hc := congrArg SFT.Host.Text.chars heq
        rw [chars_ofList_any, chars_ofList_any] at hc
        exact hc
      rw [hcs, listCharBeq_refl] at h
      cases h

private def allIdentContB : List Char → Bool
  | [] => true
  | c :: cs => isIdentContChar c && allIdentContB cs

private theorem allIdentContB_sound : ∀ cs, allIdentContB cs = true → AllIdentContChars cs
  | [], _ => trivial
  | _ :: cs, h =>
    let hp := and_true_of_bool h
    ⟨hp.1, allIdentContB_sound cs hp.2⟩

private def isIdentCharsB : List Char → Bool
  | [] => false
  | c :: cs => isAlphaChar c && allIdentContB cs

private theorem isIdentCharsB_sound : ∀ cs, isIdentCharsB cs = true → IsIdentChars cs
  | [], h => by cases h
  | _ :: cs, h =>
    let hp := and_true_of_bool h
    ⟨hp.1, allIdentContB_sound cs hp.2⟩

private def noNulCharsB : List Char → Bool
  | [] => true
  | c :: cs => !(c.toNat == 0) && noNulCharsB cs

private theorem noNulCharsB_sound : ∀ cs, noNulCharsB cs = true → NoNulChars cs
  | [], _ => trivial
  | c :: cs, h => by
    have hp := and_true_of_bool h
    have hn0 : (c.toNat == 0) = false := not_true_of_bool hp.1
    refine ⟨?_, noNulCharsB_sound cs hp.2⟩
    intro hz
    rw [hz] at hn0
    exact Bool.noConfusion hn0

private theorem isValidProseText_ofList (cs : List Char) (h : noNulCharsB cs = true) :
    IsValidProseText (String.ofList cs) := by
  unfold IsValidProseText
  rw [chars_ofList_any]
  exact noNulCharsB_sound cs h

private def isKeywordChars (cs : List Char) : Bool :=
  listCharBeq cs ['C','o','u','n','t'] ||
  listCharBeq cs ['P','a','r','t'] ||
  listCharBeq cs ['R','a','t','i','o'] ||
  listCharBeq cs ['S','c','a','l','a','r'] ||
  listCharBeq cs ['B','o','o','l'] ||
  listCharBeq cs ['T','e','x','t'] ||
  listCharBeq cs ['L','i','s','t'] ||
  listCharBeq cs ['A'] ||
  listCharBeq cs ['A','n'] ||
  listCharBeq cs ['T','o'] ||
  listCharBeq cs ['L','e','t'] ||
  listCharBeq cs ['S','e','t'] ||
  listCharBeq cs ['S','a','y'] ||
  listCharBeq cs ['G','i','v','e'] ||
  listCharBeq cs ['I','f'] ||
  listCharBeq cs ['O','t','h','e','r','w','i','s','e'] ||
  listCharBeq cs ['W','h','i','l','e'] ||
  listCharBeq cs ['C','h','e','c','k'] ||
  listCharBeq cs ['W','h','e','n'] ||
  listCharBeq cs ['D','o','n','e'] ||
  listCharBeq cs ['n','o','t'] ||
  listCharBeq cs ['f','o','l','d'] ||
  listCharBeq cs ['l','o','w','e','r','_','p','r','e','i','m','a','g','e'] ||
  listCharBeq cs ['u','p','p','e','r','_','p','r','e','i','m','a','g','e'] ||
  listCharBeq cs ['m','i','r','r','o','r'] ||
  listCharBeq cs ['i','s','_','p','r','o','p','e','r'] ||
  listCharBeq cs ['p','a','r','t','_','n','u','m'] ||
  listCharBeq cs ['p','a','r','t','_','d','e','n'] ||
  listCharBeq cs ['p','a','r','t','_','t','o','_','r','a','t','i','o'] ||
  listCharBeq cs ['r','a','t','i','o','_','n','u','m'] ||
  listCharBeq cs ['r','a','t','i','o','_','d','e','n'] ||
  listCharBeq cs ['r','e','c','i','p','r','o','c','a','l'] ||
  listCharBeq cs ['f','o','r','w','a','r','d'] ||
  listCharBeq cs ['c','o','u','n','t','e','r'] ||
  listCharBeq cs ['n','e','g','a','t','e'] ||
  listCharBeq cs ['i','s','_','e','m','p','t','y','_','o','n','e'] ||
  listCharBeq cs ['s','h','o','w'] ||
  listCharBeq cs ['t','e','x','t','_','e','m','p','t','y'] ||
  listCharBeq cs ['l','i','s','t','_','e','m','p','t','y'] ||
  listCharBeq cs ['c','h','a','r','_','f','r','o','m','_','c','o','d','e'] ||
  listCharBeq cs ['l','i','s','t','_','h','e','a','d'] ||
  listCharBeq cs ['l','i','s','t','_','t','a','i','l'] ||
  listCharBeq cs ['l','i','s','t','_','r','e','v','e','r','s','e'] ||
  listCharBeq cs ['t','e','x','t','_','j','o','i','n'] ||
  listCharBeq cs ['t','r','u','e'] ||
  listCharBeq cs ['f','a','l','s','e'] ||
  listCharBeq cs ['e','m','p','t','y','_','o','n','e'] ||
  listCharBeq cs ['r','e','a','d','_','l','i','n','e'] ||
  listCharBeq cs ['r','e','a','d','_','s','o','u','r','c','e'] ||
  listCharBeq cs ['p','a','r','t'] ||
  listCharBeq cs ['r','a','t','i','o'] ||
  listCharBeq cs ['e','m','p','t','y'] ||
  listCharBeq cs ['l','i','s','t'] ||
  listCharBeq cs ['a'] ||
  listCharBeq cs ['n','e','w'] ||
  listCharBeq cs ['c','h','o','i','c','e'] ||
  listCharBeq cs ['c','a','l','l'] ||
  listCharBeq cs ['f','i','e','l','d'] ||
  listCharBeq cs ['t','a','k','e'] ||
  listCharBeq cs ['m','a','k','e','_','p','a','r','t'] ||
  listCharBeq cs ['m','a','k','e','_','r','a','t','i','o'] ||
  listCharBeq cs ['t','e','x','t','_','h','a','s'] ||
  listCharBeq cs ['c','h','a','r','_','c','o','d','e'] ||
  listCharBeq cs ['t','e','x','t','_','s','l','i','c','e'] ||
  listCharBeq cs ['l','i','s','t','_','h','a','s'] ||
  listCharBeq cs ['i','t','e','m'] ||
  listCharBeq cs ['l','i','s','t','_','p','u','s','h'] ||
  listCharBeq cs ['l','i','s','t','_','p','r','e','p','e','n','d'] ||
  listCharBeq cs ['l','i','s','t','_','s','e','t'] ||
  listCharBeq cs ['p','l','u','s'] ||
  listCharBeq cs ['m','i','n','u','s'] ||
  listCharBeq cs ['t','i','m','e','s'] ||
  listCharBeq cs ['d','i','v','i','d','e','d','_','b','y'] ||
  listCharBeq cs ['q','u','o','t','i','e','n','t','_','b','y'] ||
  listCharBeq cs ['h','e','l','d','_','r','e','m','a','i','n','d','e','r','_','b','y'] ||
  listCharBeq cs ['i','s','_','m','u','l','t','i','p','l','e','_','o','f'] ||
  listCharBeq cs ['e','q','u','a','l','s'] ||
  listCharBeq cs ['d','i','f','f','e','r','s','_','f','r','o','m'] ||
  listCharBeq cs ['i','s','_','b','e','l','o','w'] ||
  listCharBeq cs ['i','s','_','a','b','o','v','e'] ||
  listCharBeq cs ['i','s','_','a','t','_','m','o','s','t'] ||
  listCharBeq cs ['i','s','_','a','t','_','l','e','a','s','t'] ||
  listCharBeq cs ['a','n','d','_','a','l','s','o'] ||
  listCharBeq cs ['o','r','_','e','l','s','e'] ||
  listCharBeq cs ['j','o','i','n','e','d','_','w','i','t','h'] ||
  listCharBeq cs ['o','f'] ||
  listCharBeq cs ['o','v','e','r'] ||
  listCharBeq cs ['f','r','o','m'] ||
  listCharBeq cs ['a','t'] ||
  listCharBeq cs ['t','o'] ||
  listCharBeq cs ['w','i','t','h'] ||
  listCharBeq cs ['f','o','r'] ||
  listCharBeq cs ['a','n','d'] ||
  listCharBeq cs ['o','r'] ||
  listCharBeq cs ['a','s'] ||
  listCharBeq cs ['h','a','s'] ||
  listCharBeq cs ['c','a','n'] ||
  listCharBeq cs ['b','e'] ||
  listCharBeq cs ['b','a','c','k'] ||
  listCharBeq cs ['r','e','t','u','r','n','i','n','g']

private theorem isKeyword_ofList (cs : List Char) :
    isKeyword (String.ofList cs) = isKeywordChars cs := by
  unfold isKeyword isKeywordChars
  repeat rw [strEq_ofList_eq]

private def isUserIdentC (cs : List Char) : Bool :=
  isIdentCharsB cs && !(isKeywordChars cs)

private theorem isUserIdentC_sound (cs : List Char) (h : isUserIdentC cs = true) :
    IsUserIdent (String.ofList cs) := by
  have hp := and_true_of_bool h
  refine ⟨?_, ?_⟩
  · unfold IsIdentStr
    rw [chars_ofList_any]
    exact isIdentCharsB_sound cs hp.1
  · rw [isKeyword_ofList]
    exact not_true_of_bool hp.2

private def listContainsChars (t : List Char) : List (List Char) → Bool
  | [] => false
  | x :: xs => listCharBeq x t || listContainsChars t xs

private theorem listContainsStr_ofList (t : List Char) : ∀ (xs : List (List Char)),
    listContainsStr (String.ofList t) (xs.map String.ofList) = listContainsChars t xs
  | [] => rfl
  | x :: xs => by
    change (if strEq (String.ofList x) (String.ofList t) = true then true else listContainsStr (String.ofList t) (xs.map String.ofList)) =
      (listCharBeq x t || listContainsChars t xs)
    rw [strEq_ofList_eq, listContainsStr_ofList t xs]
    cases listCharBeq x t <;> rfl

private def checkUniqueChars : List (List Char) → List (List Char) → Bool
  | [], _ => true
  | x :: xs, seen => !(listContainsChars x seen) && checkUniqueChars xs (x :: seen)

private theorem checkUniqueNames_ofList (kind : String) :
    ∀ (xs seen : List (List Char)), checkUniqueChars xs seen = true →
      checkUniqueNames kind (xs.map String.ofList) (seen.map String.ofList) = Except.ok ()
  | [], _, _ => rfl
  | x :: xs, seen, h => by
    have hp := and_true_of_bool h
    have hnot : listContainsChars x seen = false := not_true_of_bool hp.1
    change (if listContainsStr (String.ofList x) (seen.map String.ofList) = true then _
      else checkUniqueNames kind (xs.map String.ofList) ((x :: seen).map String.ofList)) = Except.ok ()
    rw [listContainsStr_ofList, hnot]
    exact checkUniqueNames_ofList kind xs (x :: seen) hp.2

private def checkDisjointChars : List (List Char) → List (List Char) → Bool
  | [], _ => true
  | x :: xs, ys => !(listContainsChars x ys) && checkDisjointChars xs ys

private theorem checkDisjointNames_ofList :
    ∀ (xs ys : List (List Char)), checkDisjointChars xs ys = true →
      checkDisjointNames (xs.map String.ofList) (ys.map String.ofList) = Except.ok ()
  | [], _, _ => rfl
  | x :: xs, ys, h => by
    have hp := and_true_of_bool h
    have hnot : listContainsChars x ys = false := not_true_of_bool hp.1
    change (if listContainsStr (String.ofList x) (ys.map String.ofList) = true then _
      else checkDisjointNames (xs.map String.ofList) (ys.map String.ofList)) = Except.ok ()
    rw [listContainsStr_ofList, hnot]
    exact checkDisjointNames_ofList xs ys hp.2

private def checkAllCovChars (anames : List (List Char)) : List (List Char) → Bool
  | [] => true
  | v :: vs => listContainsChars v anames && checkAllCovChars anames vs

private theorem checkAllVariantsCovered_ofList (cname : String) (anames : List (List Char)) :
    ∀ (vs : List VariantDef) (vnames : List (List Char)),
      vs.map VariantDef.name = vnames.map String.ofList →
      checkAllCovChars anames vnames = true →
      checkAllVariantsCovered cname (anames.map String.ofList) vs = Except.ok ()
  | [], [], _, _ => rfl
  | [], _ :: _, hv, _ => by cases hv
  | _ :: _, [], hv, _ => by cases hv
  | v :: vs, vn :: vns, hv, h => by
    have hhead : v.name = String.ofList vn := List.cons.inj hv |>.1
    have htail : vs.map VariantDef.name = vns.map String.ofList := List.cons.inj hv |>.2
    have hp := and_true_of_bool h
    change (if listContainsStr v.name (anames.map String.ofList) = true then
      checkAllVariantsCovered cname (anames.map String.ofList) vs else _) = Except.ok ()
    rw [hhead, listContainsStr_ofList, hp.1]
    exact checkAllVariantsCovered_ofList cname anames vs vns htail hp.2

def lookupByChars {α : Type} : List α → List (List Char) → List Char → Option α
  | [], _, _ => none
  | _, [], _ => none
  | x :: xs, n :: ns, t => if listCharBeq n t then some x else lookupByChars xs ns t

theorem lookupFn_ofList :
    ∀ (fs : List FnDef) (ns : List (List Char)) (t : List Char),
      fs.map FnDef.name = ns.map String.ofList →
      lookupFn fs (String.ofList t) = lookupByChars fs ns t
  | [], [], _, _ => rfl
  | [], _ :: _, _, h => by cases h
  | _ :: _, [], _, h => by cases h
  | f :: fs, n :: ns, t, h => by
    have h1 := List.cons.inj h
    change (if strEq f.name (String.ofList t) = true then some f else lookupFn fs (String.ofList t)) =
      (if listCharBeq n t = true then some f else lookupByChars fs ns t)
    rw [h1.1, strEq_ofList_eq, lookupFn_ofList fs ns t h1.2]

/-! ### 2. Pure `List Char` Reflective AST Mirror & Universal Soundness Proofs -/

private abbrev StrC := List Char

set_option genInjectivity false in
private inductive FTypeC where
  | tCount | tPart | tRatio | tScalar | tBool | tText
  | tList (inner : FTypeC)
  | tRecord (name : StrC)
  | tChoice (name : StrC)

set_option genInjectivity false in
private structure RecordDefC where
  name : StrC
  fields : List (StrC × FTypeC)

set_option genInjectivity false in
private structure VariantDefC where
  name : StrC
  payload : List (StrC × FTypeC)

set_option genInjectivity false in
private structure ChoiceDefC where
  name : StrC
  variants : List VariantDefC

set_option genInjectivity false in
private structure FnSigC where
  name : StrC
  params : List (StrC × FTypeC)
  retType : FTypeC

set_option genInjectivity false in
private inductive ExprC where
  | eCount (c : Count)
  | ePart (p : Part)
  | eRatio (r : PositiveFraction)
  | eEmptyOne
  | eBool (b : Bool)
  | eText (s : StrC)
  | eEmptyList (ty : FTypeC)
  | eVar (name : StrC)
  | eUn (op : UnOp) (arg : ExprC)
  | eBin (op : BinOp) (l r : ExprC)
  | eListSet (xs pos val : ExprC)
  | eTextSlice (txt start len : ExprC)
  | eRecord (rname : StrC) (fields : List (StrC × ExprC))
  | eField (target : ExprC) (fname : StrC)
  | eChoice (cname vname : StrC) (args : List ExprC)
  | eCall (fname : StrC) (args : List ExprC)
  | eReadLine
  | eReadSource

set_option genInjectivity false in
private inductive StmtC where
  | sLet (v : StrC) (e : ExprC)
  | sSet (v : StrC) (e : ExprC)
  | sSay (e : ExprC)
  | sReturn (e : ExprC)
  | sIf (c : ExprC) (tb eb : List StmtC)
  | sWhile (c : ExprC) (b : List StmtC)
  | sCheck (sc : ExprC) (arms : List (StrC × List StrC × List StmtC))

set_option genInjectivity false in
private structure FnDefC where
  name : StrC
  params : List (StrC × FTypeC)
  retType : FTypeC
  body : List StmtC

set_option genInjectivity false in
private structure ProgC where
  records : List RecordDefC
  choices : List ChoiceDefC
  functions : List FnDefC

private def toFType : FTypeC → FType
  | .tCount => .tCount | .tPart => .tPart | .tRatio => .tRatio
  | .tScalar => .tScalar | .tBool => .tBool | .tText => .tText
  | .tList i => .tList (toFType i)
  | .tRecord n => .tRecord (String.ofList n)
  | .tChoice n => .tChoice (String.ofList n)

private def toTypedPairs : List (StrC × FTypeC) → List (String × FType)
  | [] => []
  | (k, t) :: rest => (String.ofList k, toFType t) :: toTypedPairs rest

private def toRecordDef (r : RecordDefC) : RecordDef := ⟨String.ofList r.name, toTypedPairs r.fields⟩
private def toVariantDef (v : VariantDefC) : VariantDef := ⟨String.ofList v.name, toTypedPairs v.payload⟩
private def toChoiceDef (c : ChoiceDefC) : ChoiceDef := ⟨String.ofList c.name, c.variants.map toVariantDef⟩
private def toFnSig (s : FnSigC) : FnSig := ⟨String.ofList s.name, toTypedPairs s.params, toFType s.retType⟩

mutual
  private def toExpr : ExprC → Expr
    | .eCount c => .eCount c
    | .ePart p => .ePart p
    | .eRatio r => .eRatio r
    | .eEmptyOne => .eEmptyOne
    | .eBool b => .eBool b
    | .eText s => .eText (String.ofList s)
    | .eEmptyList ty => .eEmptyList (toFType ty)
    | .eVar n => .eVar (String.ofList n)
    | .eUn op a => .eUn op (toExpr a)
    | .eBin op l r => .eBin op (toExpr l) (toExpr r)
    | .eListSet x p v => .eListSet (toExpr x) (toExpr p) (toExpr v)
    | .eTextSlice t s l => .eTextSlice (toExpr t) (toExpr s) (toExpr l)
    | .eRecord rn fs => .eRecord (String.ofList rn) (toFieldExprs fs)
    | .eField t fn => .eField (toExpr t) (String.ofList fn)
    | .eChoice cn vn args => .eChoice (String.ofList cn) (String.ofList vn) (toExprList args)
    | .eCall fn args => .eCall (String.ofList fn) (toExprList args)
    | .eReadLine => .eReadLine
    | .eReadSource => .eReadSource

  private def toFieldExprs : List (StrC × ExprC) → List (String × Expr)
    | [] => []
    | (k, e) :: rest => (String.ofList k, toExpr e) :: toFieldExprs rest

  private def toExprList : List ExprC → List Expr
    | [] => []
    | e :: rest => toExpr e :: toExprList rest
end

mutual
  private def toStmt : StmtC → Stmt
    | .sLet v e => .sLet (String.ofList v) (toExpr e)
    | .sSet v e => .sSet (String.ofList v) (toExpr e)
    | .sSay e => .sSay (toExpr e)
    | .sReturn e => .sReturn (toExpr e)
    | .sIf c tb eb => .sIf (toExpr c) (toStmts tb) (toStmts eb)
    | .sWhile c b => .sWhile (toExpr c) (toStmts b)
    | .sCheck sc arms => .sCheck (toExpr sc) (toCheckArms arms)

  private def toStmts : List StmtC → List Stmt
    | [] => []
    | s :: rest => toStmt s :: toStmts rest

  private def toCheckArms : List (StrC × List StrC × List StmtC) → List (String × List String × List Stmt)
    | [] => []
    | (vn, bs, bd) :: rest => (String.ofList vn, bs.map String.ofList, toStmts bd) :: toCheckArms rest
end

private def toFnDef (f : FnDefC) : FnDef :=
  ⟨String.ofList f.name, toTypedPairs f.params, toFType f.retType, toStmts f.body⟩

private def toProg (p : ProgC) : Program :=
  ⟨p.records.map toRecordDef, p.choices.map toChoiceDef, p.functions.map toFnDef⟩

private def unresolveFTypeC : FTypeC → FTypeC
  | .tCount => .tCount | .tPart => .tPart | .tRatio => .tRatio
  | .tScalar => .tScalar | .tBool => .tBool | .tText => .tText
  | .tList i => .tList (unresolveFTypeC i)
  | .tRecord n => .tRecord n
  | .tChoice n => .tRecord n

private def unresolveTypedPairsC : List (StrC × FTypeC) → List (StrC × FTypeC)
  | [] => []
  | (k, t) :: rest => (k, unresolveFTypeC t) :: unresolveTypedPairsC rest

private def unresolveRecordDefC (r : RecordDefC) : RecordDefC := ⟨r.name, unresolveTypedPairsC r.fields⟩
private def unresolveVariantDefC (v : VariantDefC) : VariantDefC := ⟨v.name, unresolveTypedPairsC v.payload⟩
private def unresolveChoiceDefC (c : ChoiceDefC) : ChoiceDefC := ⟨c.name, c.variants.map unresolveVariantDefC⟩

mutual
  private def unresolveExprC : ExprC → ExprC
    | .eCount c => .eCount c
    | .ePart p => .ePart p
    | .eRatio r => .eRatio r
    | .eEmptyOne => .eEmptyOne
    | .eBool b => .eBool b
    | .eText s => .eText s
    | .eEmptyList ty => .eEmptyList (unresolveFTypeC ty)
    | .eVar n => .eVar n
    | .eUn op a => .eUn op (unresolveExprC a)
    | .eBin op l r => .eBin op (unresolveExprC l) (unresolveExprC r)
    | .eListSet x p v => .eListSet (unresolveExprC x) (unresolveExprC p) (unresolveExprC v)
    | .eTextSlice t s l => .eTextSlice (unresolveExprC t) (unresolveExprC s) (unresolveExprC l)
    | .eRecord rn fs => .eRecord rn (unresolveFieldExprsC fs)
    | .eField t fn => .eField (unresolveExprC t) fn
    | .eChoice cn vn args => .eChoice cn vn (unresolveExprListC args)
    | .eCall fn args => .eCall fn (unresolveExprListC args)
    | .eReadLine => .eReadLine
    | .eReadSource => .eReadSource

  private def unresolveFieldExprsC : List (StrC × ExprC) → List (StrC × ExprC)
    | [] => []
    | (k, e) :: rest => (k, unresolveExprC e) :: unresolveFieldExprsC rest

  private def unresolveExprListC : List ExprC → List ExprC
    | [] => []
    | e :: rest => unresolveExprC e :: unresolveExprListC rest
end

mutual
  private def unresolveStmtC : StmtC → StmtC
    | .sLet v e => .sLet v (unresolveExprC e)
    | .sSet v e => .sSet v (unresolveExprC e)
    | .sSay e => .sSay (unresolveExprC e)
    | .sReturn e => .sReturn (unresolveExprC e)
    | .sIf c tb eb => .sIf (unresolveExprC c) (unresolveStmtsC tb) (unresolveStmtsC eb)
    | .sWhile c b => .sWhile (unresolveExprC c) (unresolveStmtsC b)
    | .sCheck sc arms => .sCheck (unresolveExprC sc) (unresolveCheckArmsC arms)

  private def unresolveStmtsC : List StmtC → List StmtC
    | [] => []
    | s :: rest => unresolveStmtC s :: unresolveStmtsC rest

  private def unresolveCheckArmsC : List (StrC × List StrC × List StmtC) → List (StrC × List StrC × List StmtC)
    | [] => []
    | (vn, bs, bd) :: rest => (vn, bs, unresolveStmtsC bd) :: unresolveCheckArmsC rest
end

private def unresolveFnDefC (f : FnDefC) : FnDefC :=
  ⟨f.name, unresolveTypedPairsC f.params, unresolveFTypeC f.retType, unresolveStmtsC f.body⟩

private theorem toFType_unresolve : ∀ t, toFType (unresolveFTypeC t) = unresolveType (toFType t)
  | .tCount => rfl | .tPart => rfl | .tRatio => rfl | .tScalar => rfl | .tBool => rfl | .tText => rfl
  | .tList i => congrArg FType.tList (toFType_unresolve i)
  | .tRecord _ => rfl | .tChoice _ => rfl

private theorem toTypedPairs_unresolve : ∀ ps, toTypedPairs (unresolveTypedPairsC ps) = unresolveTypedPairs (toTypedPairs ps)
  | [] => rfl
  | (k, t) :: rest => by
    change (String.ofList k, toFType (unresolveFTypeC t)) :: toTypedPairs (unresolveTypedPairsC rest) =
      (String.ofList k, unresolveType (toFType t)) :: unresolveTypedPairs (toTypedPairs rest)
    rw [toFType_unresolve, toTypedPairs_unresolve]

private theorem toRecordDef_unresolve (r : RecordDefC) :
    toRecordDef (unresolveRecordDefC r) = unresolveRecordDef (toRecordDef r) := by
  unfold toRecordDef unresolveRecordDefC unresolveRecordDef; dsimp only; rw [toTypedPairs_unresolve]

private theorem toVariantDef_unresolve (v : VariantDefC) :
    toVariantDef (unresolveVariantDefC v) = unresolveVariantDef (toVariantDef v) := by
  unfold toVariantDef unresolveVariantDefC unresolveVariantDef; dsimp only; rw [toTypedPairs_unresolve]

private theorem map_toVariantDef_unresolve : ∀ (vs : List VariantDefC),
    (vs.map unresolveVariantDefC).map toVariantDef = (vs.map toVariantDef).map unresolveVariantDef
  | [] => rfl
  | v :: vs => by change toVariantDef (unresolveVariantDefC v) :: _ = unresolveVariantDef (toVariantDef v) :: _; rw [toVariantDef_unresolve v, map_toVariantDef_unresolve vs]

private theorem toChoiceDef_unresolve (c : ChoiceDefC) :
    toChoiceDef (unresolveChoiceDefC c) = unresolveChoiceDef (toChoiceDef c) := by
  unfold toChoiceDef unresolveChoiceDefC unresolveChoiceDef; dsimp only; rw [map_toVariantDef_unresolve]

private theorem map_toRecordDef_unresolve : ∀ (rs : List RecordDefC),
    (rs.map unresolveRecordDefC).map toRecordDef = (rs.map toRecordDef).map unresolveRecordDef
  | [] => rfl
  | r :: rs => by change toRecordDef (unresolveRecordDefC r) :: _ = unresolveRecordDef (toRecordDef r) :: _; rw [toRecordDef_unresolve r, map_toRecordDef_unresolve rs]

private theorem map_toChoiceDef_unresolve : ∀ (cs : List ChoiceDefC),
    (cs.map unresolveChoiceDefC).map toChoiceDef = (cs.map toChoiceDef).map unresolveChoiceDef
  | [] => rfl
  | c :: cs => by change toChoiceDef (unresolveChoiceDefC c) :: _ = unresolveChoiceDef (toChoiceDef c) :: _; rw [toChoiceDef_unresolve c, map_toChoiceDef_unresolve cs]

mutual
  private theorem toExpr_unresolve : ∀ e, toExpr (unresolveExprC e) = unresolveExpr (toExpr e)
    | .eCount _ => rfl | .ePart _ => rfl | .eRatio _ => rfl | .eEmptyOne => rfl
    | .eBool _ => rfl | .eText _ => rfl | .eVar _ => rfl | .eReadLine => rfl | .eReadSource => rfl
    | .eEmptyList ty => congrArg Expr.eEmptyList (toFType_unresolve ty)
    | .eUn op a => congrArg (Expr.eUn op) (toExpr_unresolve a)
    | .eBin op l r => by change Expr.eBin op (toExpr (unresolveExprC l)) (toExpr (unresolveExprC r)) = _; rw [toExpr_unresolve l, toExpr_unresolve r]; rfl
    | .eListSet x p v => by
      change Expr.eListSet (toExpr (unresolveExprC x)) (toExpr (unresolveExprC p)) (toExpr (unresolveExprC v)) = _
      rw [toExpr_unresolve x, toExpr_unresolve p, toExpr_unresolve v]; rfl
    | .eTextSlice t s l => by
      change Expr.eTextSlice (toExpr (unresolveExprC t)) (toExpr (unresolveExprC s)) (toExpr (unresolveExprC l)) = _
      rw [toExpr_unresolve t, toExpr_unresolve s, toExpr_unresolve l]; rfl
    | .eRecord rn fs => congrArg (Expr.eRecord (String.ofList rn)) (toFieldExprs_unresolve fs)
    | .eField t fn => congrArg (fun x => Expr.eField x (String.ofList fn)) (toExpr_unresolve t)
    | .eChoice cn vn args => congrArg (Expr.eChoice (String.ofList cn) (String.ofList vn)) (toExprList_unresolve args)
    | .eCall fn args => congrArg (Expr.eCall (String.ofList fn)) (toExprList_unresolve args)

  private theorem toFieldExprs_unresolve : ∀ fs,
      toFieldExprs (unresolveFieldExprsC fs) = unresolveRecordFields (toFieldExprs fs)
    | [] => rfl
    | (k, e) :: rest => by
      change (String.ofList k, toExpr (unresolveExprC e)) :: toFieldExprs (unresolveFieldExprsC rest) = _
      rw [toExpr_unresolve e, toFieldExprs_unresolve rest]; rfl

  private theorem toExprList_unresolve : ∀ es,
      toExprList (unresolveExprListC es) = unresolveExprList (toExprList es)
    | [] => rfl
    | e :: rest => by
      change toExpr (unresolveExprC e) :: toExprList (unresolveExprListC rest) = _
      rw [toExpr_unresolve e, toExprList_unresolve rest]; rfl
end

mutual
  private theorem toStmt_unresolve : ∀ s, toStmt (unresolveStmtC s) = unresolveStmt (toStmt s)
    | .sLet v e => congrArg (Stmt.sLet (String.ofList v)) (toExpr_unresolve e)
    | .sSet v e => congrArg (Stmt.sSet (String.ofList v)) (toExpr_unresolve e)
    | .sSay e => congrArg Stmt.sSay (toExpr_unresolve e)
    | .sReturn e => congrArg Stmt.sReturn (toExpr_unresolve e)
    | .sIf c tb eb => by
      change Stmt.sIf (toExpr (unresolveExprC c)) (toStmts (unresolveStmtsC tb)) (toStmts (unresolveStmtsC eb)) = _
      rw [toExpr_unresolve c, toStmts_unresolve tb, toStmts_unresolve eb]; rfl
    | .sWhile c b => by change Stmt.sWhile (toExpr (unresolveExprC c)) (toStmts (unresolveStmtsC b)) = _; rw [toExpr_unresolve c, toStmts_unresolve b]; rfl
    | .sCheck sc arms => by change Stmt.sCheck (toExpr (unresolveExprC sc)) (toCheckArms (unresolveCheckArmsC arms)) = _; rw [toExpr_unresolve sc, toCheckArms_unresolve arms]; rfl

  private theorem toStmts_unresolve : ∀ ss, toStmts (unresolveStmtsC ss) = unresolveStmts (toStmts ss)
    | [] => rfl
    | s :: rest => by
      change toStmt (unresolveStmtC s) :: toStmts (unresolveStmtsC rest) = _
      rw [toStmt_unresolve s, toStmts_unresolve rest]; rfl

  private theorem toCheckArms_unresolve : ∀ arms,
      toCheckArms (unresolveCheckArmsC arms) = unresolveCheckArms (toCheckArms arms)
    | [] => rfl
    | (vn, bs, bd) :: rest => by
      change (String.ofList vn, bs.map String.ofList, toStmts (unresolveStmtsC bd)) :: toCheckArms (unresolveCheckArmsC rest) = _
      rw [toStmts_unresolve bd, toCheckArms_unresolve rest]; rfl
end

private theorem toFnDef_unresolve (f : FnDefC) :
    toFnDef (unresolveFnDefC f) = unresolveFnDef (toFnDef f) := by
  unfold toFnDef unresolveFnDefC unresolveFnDef; dsimp only
  rw [toTypedPairs_unresolve, toFType_unresolve, toStmts_unresolve]

/-! #### 2a. Pure `List Char` Well-Formedness Checker & Universal Soundness -/

private def wfTypeC : FTypeC → Bool
  | .tCount => true | .tPart => true | .tRatio => true
  | .tScalar => true | .tBool => true | .tText => true
  | .tList i => wfTypeC i
  | .tRecord n => isUserIdentC n
  | .tChoice n => isUserIdentC n

private def wfFieldDeclsC : List (StrC × FTypeC) → Bool
  | [] => true
  | (k, t) :: rest => isUserIdentC k && wfTypeC t && wfFieldDeclsC rest

private def wfBindersC : List StrC → Bool
  | [] => true
  | b :: rest => isUserIdentC b && wfBindersC rest

private def wfRecordDefC (r : RecordDefC) : Bool :=
  isUserIdentC r.name && !(r.fields.isEmpty) && wfFieldDeclsC r.fields

private def wfRecordsC : List RecordDefC → Bool
  | [] => true
  | r :: rest => wfRecordDefC r && wfRecordsC rest

private def wfVariantDefC (v : VariantDefC) : Bool :=
  isUserIdentC v.name && wfFieldDeclsC v.payload

private def wfVariantsC : List VariantDefC → Bool
  | [] => true
  | v :: rest => wfVariantDefC v && wfVariantsC rest

private def wfChoiceDefC (c : ChoiceDefC) : Bool :=
  isUserIdentC c.name && !(c.variants.isEmpty) && wfVariantsC c.variants

private def wfChoicesC : List ChoiceDefC → Bool
  | [] => true
  | c :: rest => wfChoiceDefC c && wfChoicesC rest

mutual
  private def wfExprC : ExprC → Bool
    | .eCount _ => true | .ePart _ => true | .eRatio _ => true | .eEmptyOne => true
    | .eBool _ => true | .eReadLine => true | .eReadSource => true
    | .eText s => noNulCharsB s
    | .eEmptyList ty => wfTypeC ty
    | .eVar n => isUserIdentC n
    | .eUn _ a => wfExprC a
    | .eBin _ l r => wfExprC l && wfExprC r
    | .eListSet x p v => wfExprC x && wfExprC p && wfExprC v
    | .eTextSlice t s l => wfExprC t && wfExprC s && wfExprC l
    | .eRecord rn fs => isUserIdentC rn && !(fs.isEmpty) && wfRecFieldsC fs
    | .eField t fn => isUserIdentC fn && wfExprC t
    | .eChoice cn vn args => isUserIdentC cn && isUserIdentC vn && wfExprListC args
    | .eCall fn args => isUserIdentC fn && wfExprListC args

  private def wfRecFieldsC : List (StrC × ExprC) → Bool
    | [] => true
    | (k, e) :: rest => isUserIdentC k && wfExprC e && wfRecFieldsC rest

  private def wfExprListC : List ExprC → Bool
    | [] => true
    | e :: rest => wfExprC e && wfExprListC rest
end

mutual
  private def wfStmtC : StmtC → Bool
    | .sLet v e => isUserIdentC v && wfExprC e
    | .sSet v e => isUserIdentC v && wfExprC e
    | .sSay e => wfExprC e
    | .sReturn e => wfExprC e
    | .sIf c tb eb => wfExprC c && wfStmtsC tb && wfStmtsC eb
    | .sWhile c b => wfExprC c && wfStmtsC b
    | .sCheck sc arms => wfExprC sc && wfArmsC arms

  private def wfStmtsC : List StmtC → Bool
    | [] => true
    | s :: rest => wfStmtC s && wfStmtsC rest

  private def wfArmsC : List (StrC × List StrC × List StmtC) → Bool
    | [] => true
    | (vn, bs, bd) :: rest => isUserIdentC vn && wfBindersC bs && wfStmtsC bd && wfArmsC rest
end

private def wfFnDefC (f : FnDefC) : Bool :=
  isUserIdentC f.name && wfFieldDeclsC f.params && wfTypeC f.retType && wfStmtsC f.body

private theorem wfTypeC_sound : ∀ t, wfTypeC t = true → IsParsedType (unresolveType (toFType t))
  | .tCount, _ => trivial | .tPart, _ => trivial | .tRatio, _ => trivial
  | .tScalar, _ => trivial | .tBool, _ => trivial | .tText, _ => trivial
  | .tList i, h => wfTypeC_sound i h
  | .tRecord n, h => isUserIdentC_sound n h
  | .tChoice n, h => isUserIdentC_sound n h

private theorem wfFieldDeclsC_sound : ∀ fs,
    wfFieldDeclsC fs = true → AllFieldDeclsWF (unresolveTypedPairs (toTypedPairs fs))
  | [], _ => trivial
  | (k, t) :: rest, h => by
    have h1 := and_true_of_bool h
    have h2 := and_true_of_bool h1.1
    exact ⟨isUserIdentC_sound k h2.1, wfTypeC_sound t h2.2, wfFieldDeclsC_sound rest h1.2⟩

private theorem wfBindersC_sound : ∀ bs, wfBindersC bs = true → AllBindersWF (bs.map String.ofList)
  | [], _ => trivial
  | b :: rest, h => by
    have hp := and_true_of_bool h
    exact ⟨isUserIdentC_sound b hp.1, wfBindersC_sound rest hp.2⟩

private theorem wfRecordsC_sound : ∀ rs,
    wfRecordsC rs = true → AllRecordsWF ((rs.map toRecordDef).map unresolveRecordDef)
  | [], _ => trivial
  | r :: rest, h => by
    have hp := and_true_of_bool h
    have hr := and_true_of_bool hp.1
    have hr2 := and_true_of_bool hr.1
    have hne : unresolveTypedPairs (toTypedPairs r.fields) ≠ [] := by
      cases hf : r.fields with
      | nil => rw [hf] at hr2; cases hr2.2
      | cons x xs => intro hz; cases hz
    exact ⟨⟨isUserIdentC_sound r.name hr2.1, hne, wfFieldDeclsC_sound r.fields hr.2⟩,
      wfRecordsC_sound rest hp.2⟩

private theorem wfVariantsC_sound : ∀ vs,
    wfVariantsC vs = true → AllVariantsWF ((vs.map toVariantDef).map unresolveVariantDef)
  | [], _ => trivial
  | v :: rest, h => by
    have hp := and_true_of_bool h
    have hv := and_true_of_bool hp.1
    exact ⟨⟨isUserIdentC_sound v.name hv.1, wfFieldDeclsC_sound v.payload hv.2⟩,
      wfVariantsC_sound rest hp.2⟩

private theorem wfChoicesC_sound : ∀ cs,
    wfChoicesC cs = true → AllChoicesWF ((cs.map toChoiceDef).map unresolveChoiceDef)
  | [], _ => trivial
  | c :: rest, h => by
    have hp := and_true_of_bool h
    have hc := and_true_of_bool hp.1
    have hc2 := and_true_of_bool hc.1
    have hne : (c.variants.map toVariantDef).map unresolveVariantDef ≠ [] := by
      cases hv : c.variants with
      | nil => rw [hv] at hc2; cases hc2.2
      | cons x xs => intro hz; cases hz
    exact ⟨⟨isUserIdentC_sound c.name hc2.1, hne, wfVariantsC_sound c.variants hc.2⟩,
      wfChoicesC_sound rest hp.2⟩

mutual
  private theorem wfExprC_sound : ∀ e, wfExprC e = true → WellFormedExpr (unresolveExpr (toExpr e))
    | .eCount _, _ => trivial | .ePart _, _ => trivial | .eRatio _, _ => trivial
    | .eEmptyOne, _ => trivial | .eBool _, _ => trivial | .eReadLine, _ => trivial | .eReadSource, _ => trivial
    | .eText s, h => isValidProseText_ofList s h
    | .eEmptyList ty, h => wfTypeC_sound ty h
    | .eVar n, h => isUserIdentC_sound n h
    | .eUn _ a, h => wfExprC_sound a h
    | .eBin _ l r, h => by
      have hp := and_true_of_bool h
      exact ⟨wfExprC_sound l hp.1, wfExprC_sound r hp.2⟩
    | .eListSet x p v, h => by
      have h1 := and_true_of_bool h; have h2 := and_true_of_bool h1.1
      exact ⟨wfExprC_sound x h2.1, wfExprC_sound p h2.2, wfExprC_sound v h1.2⟩
    | .eTextSlice t s l, h => by
      have h1 := and_true_of_bool h; have h2 := and_true_of_bool h1.1
      exact ⟨wfExprC_sound t h2.1, wfExprC_sound s h2.2, wfExprC_sound l h1.2⟩
    | .eRecord rn fs, h => by
      have h1 := and_true_of_bool h; have h2 := and_true_of_bool h1.1
      have hne : unresolveRecordFields (toFieldExprs fs) ≠ [] := by
        cases hfs : fs with
        | nil => rw [hfs] at h2; cases h2.2
        | cons x xs => intro hz; cases hz
      exact ⟨isUserIdentC_sound rn h2.1, hne, wfRecFieldsC_sound fs h1.2⟩
    | .eField t fn, h => by
      have hp := and_true_of_bool h
      exact ⟨isUserIdentC_sound fn hp.1, wfExprC_sound t hp.2⟩
    | .eChoice cn vn args, h => by
      have h1 := and_true_of_bool h; have h2 := and_true_of_bool h1.1
      exact ⟨isUserIdentC_sound cn h2.1, isUserIdentC_sound vn h2.2, wfExprListC_sound args h1.2⟩
    | .eCall fn args, h => by
      have hp := and_true_of_bool h
      exact ⟨isUserIdentC_sound fn hp.1, wfExprListC_sound args hp.2⟩

  private theorem wfRecFieldsC_sound : ∀ fs,
      wfRecFieldsC fs = true → WellFormedRecordFields (unresolveRecordFields (toFieldExprs fs))
    | [], _ => trivial
    | (k, e) :: rest, h => by
      have h1 := and_true_of_bool h; have h2 := and_true_of_bool h1.1
      exact ⟨isUserIdentC_sound k h2.1, wfExprC_sound e h2.2, wfRecFieldsC_sound rest h1.2⟩

  private theorem wfExprListC_sound : ∀ es,
      wfExprListC es = true → WellFormedExprList (unresolveExprList (toExprList es))
    | [], _ => trivial
    | e :: rest, h => by
      have hp := and_true_of_bool h
      exact ⟨wfExprC_sound e hp.1, wfExprListC_sound rest hp.2⟩
end

mutual
  private theorem wfStmtC_sound : ∀ s, wfStmtC s = true → WellFormedStmt (unresolveStmt (toStmt s))
    | .sLet v e, h => by
      have hp := and_true_of_bool h
      exact ⟨isUserIdentC_sound v hp.1, wfExprC_sound e hp.2⟩
    | .sSet v e, h => by
      have hp := and_true_of_bool h
      exact ⟨isUserIdentC_sound v hp.1, wfExprC_sound e hp.2⟩
    | .sSay e, h => wfExprC_sound e h
    | .sReturn e, h => wfExprC_sound e h
    | .sIf c tb eb, h => by
      have h1 := and_true_of_bool h; have h2 := and_true_of_bool h1.1
      exact ⟨wfExprC_sound c h2.1, wfStmtsC_sound tb h2.2, wfStmtsC_sound eb h1.2⟩
    | .sWhile c b, h => by
      have hp := and_true_of_bool h
      exact ⟨wfExprC_sound c hp.1, wfStmtsC_sound b hp.2⟩
    | .sCheck sc arms, h => by
      have hp := and_true_of_bool h
      exact ⟨wfExprC_sound sc hp.1, wfArmsC_sound arms hp.2⟩

  private theorem wfStmtsC_sound : ∀ ss, wfStmtsC ss = true → WellFormedStmts (unresolveStmts (toStmts ss))
    | [], _ => trivial
    | s :: rest, h => by
      have hp := and_true_of_bool h
      exact ⟨wfStmtC_sound s hp.1, wfStmtsC_sound rest hp.2⟩

  private theorem wfArmsC_sound : ∀ arms,
      wfArmsC arms = true → WellFormedCheckArms (unresolveCheckArms (toCheckArms arms))
    | [], _ => trivial
    | (vn, bs, bd) :: rest, h => by
      have h1 := and_true_of_bool h
      have h2 := and_true_of_bool h1.1
      have h3 := and_true_of_bool h2.1
      exact ⟨isUserIdentC_sound vn h3.1, wfBindersC_sound bs h3.2, wfStmtsC_sound bd h2.2, wfArmsC_sound rest h1.2⟩
end

private theorem wfFnDefC_sound (f : FnDefC) (h : wfFnDefC f = true) :
    WellFormedFnDef (unresolveFnDef (toFnDef f)) := by
  have h1 := and_true_of_bool h
  have h2 := and_true_of_bool h1.1
  have h3 := and_true_of_bool h2.1
  exact ⟨isUserIdentC_sound f.name h3.1, wfFieldDeclsC_sound f.params h3.2,
    wfTypeC_sound f.retType h2.2, wfStmtsC_sound f.body h1.2⟩

/-! #### 2b. Pure `List Char` Lookups, Equality, Resolution & Type-Checking Reflection -/

private def ftypeBeqC : FTypeC → FTypeC → Bool
  | .tCount, .tCount => true
  | .tPart, .tPart => true
  | .tRatio, .tRatio => true
  | .tScalar, .tScalar => true
  | .tBool, .tBool => true
  | .tText, .tText => true
  | .tList a, .tList b => ftypeBeqC a b
  | .tRecord a, .tRecord b => listCharBeq a b
  | .tChoice a, .tChoice b => listCharBeq a b
  | .tCount, .tPart => false | .tCount, .tRatio => false | .tCount, .tScalar => false | .tCount, .tBool => false | .tCount, .tText => false | .tCount, .tList _ => false | .tCount, .tRecord _ => false | .tCount, .tChoice _ => false
  | .tPart, .tCount => false | .tPart, .tRatio => false | .tPart, .tScalar => false | .tPart, .tBool => false | .tPart, .tText => false | .tPart, .tList _ => false | .tPart, .tRecord _ => false | .tPart, .tChoice _ => false
  | .tRatio, .tCount => false | .tRatio, .tPart => false | .tRatio, .tScalar => false | .tRatio, .tBool => false | .tRatio, .tText => false | .tRatio, .tList _ => false | .tRatio, .tRecord _ => false | .tRatio, .tChoice _ => false
  | .tScalar, .tCount => false | .tScalar, .tPart => false | .tScalar, .tRatio => false | .tScalar, .tBool => false | .tScalar, .tText => false | .tScalar, .tList _ => false | .tScalar, .tRecord _ => false | .tScalar, .tChoice _ => false
  | .tBool, .tCount => false | .tBool, .tPart => false | .tBool, .tRatio => false | .tBool, .tScalar => false | .tBool, .tText => false | .tBool, .tList _ => false | .tBool, .tRecord _ => false | .tBool, .tChoice _ => false
  | .tText, .tCount => false | .tText, .tPart => false | .tText, .tRatio => false | .tText, .tScalar => false | .tText, .tBool => false | .tText, .tList _ => false | .tText, .tRecord _ => false | .tText, .tChoice _ => false
  | .tList _, .tCount => false | .tList _, .tPart => false | .tList _, .tRatio => false | .tList _, .tScalar => false | .tList _, .tBool => false | .tList _, .tText => false | .tList _, .tRecord _ => false | .tList _, .tChoice _ => false
  | .tRecord _, .tCount => false | .tRecord _, .tPart => false | .tRecord _, .tRatio => false | .tRecord _, .tScalar => false | .tRecord _, .tBool => false | .tRecord _, .tText => false | .tRecord _, .tList _ => false | .tRecord _, .tChoice _ => false
  | .tChoice _, .tCount => false | .tChoice _, .tPart => false | .tChoice _, .tRatio => false | .tChoice _, .tScalar => false | .tChoice _, .tBool => false | .tChoice _, .tText => false | .tChoice _, .tList _ => false | .tChoice _, .tRecord _ => false

private theorem ftypeBeq_toFType : ∀ a b, ftypeBeq (toFType a) (toFType b) = ftypeBeqC a b
  | .tCount, .tCount => rfl | .tPart, .tPart => rfl | .tRatio, .tRatio => rfl
  | .tScalar, .tScalar => rfl | .tBool, .tBool => rfl | .tText, .tText => rfl
  | .tList a, .tList b => ftypeBeq_toFType a b
  | .tRecord a, .tRecord b => strEq_ofList_eq a b
  | .tChoice a, .tChoice b => strEq_ofList_eq a b
  | .tCount, .tPart => rfl | .tCount, .tRatio => rfl | .tCount, .tScalar => rfl | .tCount, .tBool => rfl | .tCount, .tText => rfl | .tCount, .tList _ => rfl | .tCount, .tRecord _ => rfl | .tCount, .tChoice _ => rfl
  | .tPart, .tCount => rfl | .tPart, .tRatio => rfl | .tPart, .tScalar => rfl | .tPart, .tBool => rfl | .tPart, .tText => rfl | .tPart, .tList _ => rfl | .tPart, .tRecord _ => rfl | .tPart, .tChoice _ => rfl
  | .tRatio, .tCount => rfl | .tRatio, .tPart => rfl | .tRatio, .tScalar => rfl | .tRatio, .tBool => rfl | .tRatio, .tText => rfl | .tRatio, .tList _ => rfl | .tRatio, .tRecord _ => rfl | .tRatio, .tChoice _ => rfl
  | .tScalar, .tCount => rfl | .tScalar, .tPart => rfl | .tScalar, .tRatio => rfl | .tScalar, .tBool => rfl | .tScalar, .tText => rfl | .tScalar, .tList _ => rfl | .tScalar, .tRecord _ => rfl | .tScalar, .tChoice _ => rfl
  | .tBool, .tCount => rfl | .tBool, .tPart => rfl | .tBool, .tRatio => rfl | .tBool, .tScalar => rfl | .tBool, .tText => rfl | .tBool, .tList _ => rfl | .tBool, .tRecord _ => rfl | .tBool, .tChoice _ => rfl
  | .tText, .tCount => rfl | .tText, .tPart => rfl | .tText, .tRatio => rfl | .tText, .tScalar => rfl | .tText, .tBool => rfl | .tText, .tList _ => rfl | .tText, .tRecord _ => rfl | .tText, .tChoice _ => rfl
  | .tList _, .tCount => rfl | .tList _, .tPart => rfl | .tList _, .tRatio => rfl | .tList _, .tScalar => rfl | .tList _, .tBool => rfl | .tList _, .tText => rfl | .tList _, .tRecord _ => rfl | .tList _, .tChoice _ => rfl
  | .tRecord _, .tCount => rfl | .tRecord _, .tPart => rfl | .tRecord _, .tRatio => rfl | .tRecord _, .tScalar => rfl | .tRecord _, .tBool => rfl | .tRecord _, .tText => rfl | .tRecord _, .tList _ => rfl | .tRecord _, .tChoice _ => rfl
  | .tChoice _, .tCount => rfl | .tChoice _, .tPart => rfl | .tChoice _, .tRatio => rfl | .tChoice _, .tScalar => rfl | .tChoice _, .tBool => rfl | .tChoice _, .tText => rfl | .tChoice _, .tList _ => rfl | .tChoice _, .tRecord _ => rfl

private theorem expectTy_of_ftypeBeqC (ctx : String) (a b : FTypeC) (h : ftypeBeqC a b = true) :
    expectTy ctx (toFType a) (toFType b) = Except.ok () := by
  unfold expectTy; rw [ftypeBeq_toFType, h]; rfl

private theorem expectTy_eqC (ctx : String) (a : FType) (aC bC : FTypeC)
    (ha : toFType aC = a) (h : ftypeBeqC aC bC = true) :
    expectTy ctx a (toFType bC) = Except.ok () := by
  rw [← ha]; exact expectTy_of_ftypeBeqC ctx aC bC h

private theorem expectTy_c (ctx : String) (b : FTypeC) (h : ftypeBeqC .tCount b = true) : expectTy ctx .tCount (toFType b) = Except.ok () := expectTy_eqC ctx .tCount .tCount b rfl h
private theorem expectTy_p (ctx : String) (b : FTypeC) (h : ftypeBeqC .tPart b = true) : expectTy ctx .tPart (toFType b) = Except.ok () := expectTy_eqC ctx .tPart .tPart b rfl h
private theorem expectTy_r (ctx : String) (b : FTypeC) (h : ftypeBeqC .tRatio b = true) : expectTy ctx .tRatio (toFType b) = Except.ok () := expectTy_eqC ctx .tRatio .tRatio b rfl h
private theorem expectTy_s (ctx : String) (b : FTypeC) (h : ftypeBeqC .tScalar b = true) : expectTy ctx .tScalar (toFType b) = Except.ok () := expectTy_eqC ctx .tScalar .tScalar b rfl h
private theorem expectTy_b (ctx : String) (b : FTypeC) (h : ftypeBeqC .tBool b = true) : expectTy ctx .tBool (toFType b) = Except.ok () := expectTy_eqC ctx .tBool .tBool b rfl h
private theorem expectTy_t (ctx : String) (b : FTypeC) (h : ftypeBeqC .tText b = true) : expectTy ctx .tText (toFType b) = Except.ok () := expectTy_eqC ctx .tText .tText b rfl h
private theorem expectTy_lt (ctx : String) (b : FTypeC) (h : ftypeBeqC (.tList .tText) b = true) : expectTy ctx (.tList .tText) (toFType b) = Except.ok () := expectTy_eqC ctx (.tList .tText) (.tList .tText) b rfl h

private def lookupRecordC : List RecordDefC → StrC → Option RecordDefC
  | [], _ => none
  | r :: rs, n => if listCharBeq r.name n then some r else lookupRecordC rs n

private def lookupChoiceC : List ChoiceDefC → StrC → Option ChoiceDefC
  | [], _ => none
  | c :: cs, n => if listCharBeq c.name n then some c else lookupChoiceC cs n

private def lookupVariantC : List VariantDefC → StrC → Option VariantDefC
  | [], _ => none
  | v :: vs, n => if listCharBeq v.name n then some v else lookupVariantC vs n

private def lookupFnSigC : List FnSigC → StrC → Option FnSigC
  | [], _ => none
  | s :: ss, n => if listCharBeq s.name n then some s else lookupFnSigC ss n

private def lookupPairC : List (StrC × FTypeC) → StrC → Option FTypeC
  | [], _ => none
  | (k, t) :: rest, n => if listCharBeq k n then some t else lookupPairC rest n

private theorem lookupRecord_map : ∀ rs n,
    lookupRecord (rs.map toRecordDef) (String.ofList n) = (lookupRecordC rs n).map toRecordDef
  | [], _ => rfl
  | r :: rs, n => by
    change (if strEq (String.ofList r.name) (String.ofList n) = true then some (toRecordDef r) else lookupRecord (rs.map toRecordDef) (String.ofList n)) =
      (if listCharBeq r.name n = true then some r else lookupRecordC rs n).map toRecordDef
    rw [strEq_ofList_eq, lookupRecord_map rs n]
    cases listCharBeq r.name n <;> rfl

private theorem lookupChoice_map : ∀ cs n,
    lookupChoice (cs.map toChoiceDef) (String.ofList n) = (lookupChoiceC cs n).map toChoiceDef
  | [], _ => rfl
  | c :: cs, n => by
    change (if strEq (String.ofList c.name) (String.ofList n) = true then some (toChoiceDef c) else lookupChoice (cs.map toChoiceDef) (String.ofList n)) =
      (if listCharBeq c.name n = true then some c else lookupChoiceC cs n).map toChoiceDef
    rw [strEq_ofList_eq, lookupChoice_map cs n]
    cases listCharBeq c.name n <;> rfl

private theorem lookupVariant_map : ∀ vs n,
    lookupVariant (vs.map toVariantDef) (String.ofList n) = (lookupVariantC vs n).map toVariantDef
  | [], _ => rfl
  | v :: vs, n => by
    change (if strEq (String.ofList v.name) (String.ofList n) = true then some (toVariantDef v) else lookupVariant (vs.map toVariantDef) (String.ofList n)) =
      (if listCharBeq v.name n = true then some v else lookupVariantC vs n).map toVariantDef
    rw [strEq_ofList_eq, lookupVariant_map vs n]
    cases listCharBeq v.name n <;> rfl

private theorem lookupFnSig_map : ∀ ss n,
    lookupFnSig (ss.map toFnSig) (String.ofList n) = (lookupFnSigC ss n).map toFnSig
  | [], _ => rfl
  | s :: ss, n => by
    change (if strEq (String.ofList s.name) (String.ofList n) = true then some (toFnSig s) else lookupFnSig (ss.map toFnSig) (String.ofList n)) =
      (if listCharBeq s.name n = true then some s else lookupFnSigC ss n).map toFnSig
    rw [strEq_ofList_eq, lookupFnSig_map ss n]
    cases listCharBeq s.name n <;> rfl

private theorem lookupFieldType_map : ∀ fs n,
    lookupFieldType (toTypedPairs fs) (String.ofList n) = (lookupPairC fs n).map toFType
  | [], _ => rfl
  | (k, t) :: rest, n => by
    change (if strEq (String.ofList k) (String.ofList n) = true then some (toFType t) else lookupFieldType (toTypedPairs rest) (String.ofList n)) =
      (if listCharBeq k n = true then some t else lookupPairC rest n).map toFType
    rw [strEq_ofList_eq, lookupFieldType_map rest n]
    cases listCharBeq k n <;> rfl

private theorem lookupVarType_map : ∀ env n,
    lookupVarType (toTypedPairs env) (String.ofList n) = (lookupPairC env n).map toFType
  | [], _ => rfl
  | (k, t) :: rest, n => by
    change (if strEq (String.ofList k) (String.ofList n) = true then some (toFType t) else lookupVarType (toTypedPairs rest) (String.ofList n)) =
      (if listCharBeq k n = true then some t else lookupPairC rest n).map toFType
    rw [strEq_ofList_eq, lookupVarType_map rest n]
    cases listCharBeq k n <;> rfl

private theorem map_fst_toTypedPairs : ∀ fs, (toTypedPairs fs).map Prod.fst = (fs.map Prod.fst).map String.ofList
  | [] => rfl
  | (_, _) :: rest => congrArg (List.cons _) (map_fst_toTypedPairs rest)

private theorem map_name_toVariants : ∀ (vs : List VariantDefC), (vs.map toVariantDef).map VariantDef.name = (vs.map VariantDefC.name).map String.ofList
  | [] => rfl
  | _ :: rest => congrArg (List.cons _) (map_name_toVariants rest)

private theorem map_fst_toCheckArms : ∀ arms, (toCheckArms arms).map Prod.fst = (arms.map Prod.fst).map String.ofList
  | [] => rfl
  | (_, _, _) :: rest => congrArg (List.cons _) (map_fst_toCheckArms rest)

/-! #### 2c. Pure `List Char` Resolution Reflection -/

private def resolveTypeC (recs : List RecordDefC) (chs : List ChoiceDefC) : FTypeC → Option FTypeC
  | .tCount => some .tCount | .tPart => some .tPart | .tRatio => some .tRatio
  | .tScalar => some .tScalar | .tBool => some .tBool | .tText => some .tText
  | .tList i =>
    match resolveTypeC recs chs i with
    | none => none
    | some i' => some (.tList i')
  | .tRecord n =>
    match lookupRecordC recs n with
    | some _ => some (.tRecord n)
    | none =>
      match lookupChoiceC chs n with
      | some _ => some (.tChoice n)
      | none => none
  | .tChoice n =>
    match lookupChoiceC chs n with
    | some _ => some (.tChoice n)
    | none => none

private def resolveTypedPairsC (recs : List RecordDefC) (chs : List ChoiceDefC) :
    List (StrC × FTypeC) → Option (List (StrC × FTypeC))
  | [] => some []
  | (k, t) :: rest =>
    match resolveTypeC recs chs t with
    | none => none
    | some t' =>
      match resolveTypedPairsC recs chs rest with
      | none => none
      | some r' => some ((k, t') :: r')

private def resolveRecordDefsC (recs : List RecordDefC) (chs : List ChoiceDefC) :
    List RecordDefC → Option (List RecordDefC)
  | [] => some []
  | r :: rs =>
    match checkUniqueChars (r.fields.map Prod.fst) [] with
    | false => none
    | true =>
      match resolveTypedPairsC recs chs r.fields with
      | none => none
      | some fs' =>
        match resolveRecordDefsC recs chs rs with
        | none => none
        | some rs' => some (⟨r.name, fs'⟩ :: rs')

private def resolveVariantDefsC (recs : List RecordDefC) (chs : List ChoiceDefC) :
    List VariantDefC → Option (List VariantDefC)
  | [] => some []
  | v :: vs =>
    match checkUniqueChars (v.payload.map Prod.fst) [] with
    | false => none
    | true =>
      match resolveTypedPairsC recs chs v.payload with
      | none => none
      | some ps' =>
        match resolveVariantDefsC recs chs vs with
        | none => none
        | some vs' => some (⟨v.name, ps'⟩ :: vs')

private def resolveChoiceDefsC (recs : List RecordDefC) (chs : List ChoiceDefC) :
    List ChoiceDefC → Option (List ChoiceDefC)
  | [] => some []
  | c :: cs =>
    match checkUniqueChars (c.variants.map VariantDefC.name) [] with
    | false => none
    | true =>
      match resolveVariantDefsC recs chs c.variants with
      | none => none
      | some vs' =>
        match resolveChoiceDefsC recs chs cs with
        | none => none
        | some cs' => some (⟨c.name, vs'⟩ :: cs')

mutual
  private def resolveExprC (recs : List RecordDefC) (chs : List ChoiceDefC) : ExprC → Option ExprC
    | .eCount c => some (.eCount c) | .ePart p => some (.ePart p) | .eRatio r => some (.eRatio r)
    | .eEmptyOne => some .eEmptyOne | .eBool b => some (.eBool b) | .eText s => some (.eText s)
    | .eVar n => some (.eVar n) | .eReadLine => some .eReadLine | .eReadSource => some .eReadSource
    | .eEmptyList ty =>
      match resolveTypeC recs chs ty with | none => none | some ty' => some (.eEmptyList ty')
    | .eUn op a =>
      match resolveExprC recs chs a with | none => none | some a' => some (.eUn op a')
    | .eBin op l r =>
      match resolveExprC recs chs l with
      | none => none
      | some l' => match resolveExprC recs chs r with | none => none | some r' => some (.eBin op l' r')
    | .eListSet x p v =>
      match resolveExprC recs chs x with
      | none => none
      | some x' => match resolveExprC recs chs p with
        | none => none
        | some p' => match resolveExprC recs chs v with | none => none | some v' => some (.eListSet x' p' v')
    | .eTextSlice t s l =>
      match resolveExprC recs chs t with
      | none => none
      | some t' => match resolveExprC recs chs s with
        | none => none
        | some s' => match resolveExprC recs chs l with | none => none | some l' => some (.eTextSlice t' s' l')
    | .eRecord rn fs =>
      match resolveFieldExprsC recs chs fs with | none => none | some fs' => some (.eRecord rn fs')
    | .eField t fn =>
      match resolveExprC recs chs t with | none => none | some t' => some (.eField t' fn)
    | .eChoice cn vn args =>
      match resolveExprListC recs chs args with | none => none | some a' => some (.eChoice cn vn a')
    | .eCall fn args =>
      match resolveExprListC recs chs args with | none => none | some a' => some (.eCall fn a')

  private def resolveFieldExprsC (recs : List RecordDefC) (chs : List ChoiceDefC) :
      List (StrC × ExprC) → Option (List (StrC × ExprC))
    | [] => some []
    | (k, e) :: rest =>
      match resolveExprC recs chs e with
      | none => none
      | some e' => match resolveFieldExprsC recs chs rest with | none => none | some r' => some ((k, e') :: r')

  private def resolveExprListC (recs : List RecordDefC) (chs : List ChoiceDefC) :
      List ExprC → Option (List ExprC)
    | [] => some []
    | e :: rest =>
      match resolveExprC recs chs e with
      | none => none
      | some e' => match resolveExprListC recs chs rest with | none => none | some r' => some (e' :: r')
end

mutual
  private def resolveStmtC (recs : List RecordDefC) (chs : List ChoiceDefC) : StmtC → Option StmtC
    | .sLet v e => match resolveExprC recs chs e with | none => none | some e' => some (.sLet v e')
    | .sSet v e => match resolveExprC recs chs e with | none => none | some e' => some (.sSet v e')
    | .sSay e => match resolveExprC recs chs e with | none => none | some e' => some (.sSay e')
    | .sReturn e => match resolveExprC recs chs e with | none => none | some e' => some (.sReturn e')
    | .sIf c tb eb =>
      match resolveExprC recs chs c with
      | none => none
      | some c' => match resolveStmtsC recs chs tb with
        | none => none
        | some tb' => match resolveStmtsC recs chs eb with | none => none | some eb' => some (.sIf c' tb' eb')
    | .sWhile c b =>
      match resolveExprC recs chs c with
      | none => none
      | some c' => match resolveStmtsC recs chs b with | none => none | some b' => some (.sWhile c' b')
    | .sCheck sc arms =>
      match resolveExprC recs chs sc with
      | none => none
      | some sc' => match resolveCheckArmsC recs chs arms with | none => none | some a' => some (.sCheck sc' a')

  private def resolveStmtsC (recs : List RecordDefC) (chs : List ChoiceDefC) :
      List StmtC → Option (List StmtC)
    | [] => some []
    | s :: rest =>
      match resolveStmtC recs chs s with
      | none => none
      | some s' => match resolveStmtsC recs chs rest with | none => none | some r' => some (s' :: r')

  private def resolveCheckArmsC (recs : List RecordDefC) (chs : List ChoiceDefC) :
      List (StrC × List StrC × List StmtC) → Option (List (StrC × List StrC × List StmtC))
    | [] => some []
    | (vn, bs, bd) :: rest =>
      match resolveStmtsC recs chs bd with
      | none => none
      | some bd' => match resolveCheckArmsC recs chs rest with | none => none | some r' => some ((vn, bs, bd') :: r')
end

private def resolveFnDefC (recs : List RecordDefC) (chs : List ChoiceDefC) (f : FnDefC) : Option FnDefC :=
  match checkUniqueChars (f.params.map Prod.fst) [] with
  | false => none
  | true =>
    match resolveTypedPairsC recs chs f.params with
    | none => none
    | some ps' =>
      match resolveTypeC recs chs f.retType with
      | none => none
      | some rt' =>
        match resolveStmtsC recs chs f.body with
        | none => none
        | some bd' => some ⟨f.name, ps', rt', bd'⟩

private theorem resolveTypeC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
    ∀ t t', resolveTypeC recs chs t = some t' →
      resolveType (recs.map toRecordDef) (chs.map toChoiceDef) (toFType t) = Except.ok (toFType t')
  | .tCount, t', h => by cases h; rfl
  | .tPart, t', h => by cases h; rfl
  | .tRatio, t', h => by cases h; rfl
  | .tScalar, t', h => by cases h; rfl
  | .tBool, t', h => by cases h; rfl
  | .tText, t', h => by cases h; rfl
  | .tList i, t', h => by
    change (match resolveTypeC recs chs i with | none => none | some x => some (FTypeC.tList x)) = some t' at h
    cases hi : resolveTypeC recs chs i with
    | none => rw [hi] at h; cases h
    | some i' =>
      rw [hi] at h; cases h
      change (match resolveType (recs.map toRecordDef) (chs.map toChoiceDef) (toFType i) with | Except.error e => Except.error e | Except.ok x => Except.ok (FType.tList x)) = _
      rw [resolveTypeC_sound recs chs i i' hi]; rfl
  | .tRecord n, t', h => by
    change (match lookupRecordC recs n with | some _ => some (FTypeC.tRecord n) | none => match lookupChoiceC chs n with | some _ => some (FTypeC.tChoice n) | none => none) = some t' at h
    change (match lookupRecord (recs.map toRecordDef) (String.ofList n) with | some _ => Except.ok (FType.tRecord (String.ofList n)) | none => match lookupChoice (chs.map toChoiceDef) (String.ofList n) with | some _ => Except.ok (FType.tChoice (String.ofList n)) | none => _) = _
    rw [lookupRecord_map, lookupChoice_map]
    cases hr : lookupRecordC recs n with
    | some r => rw [hr] at h; cases h; rfl
    | none =>
      rw [hr] at h; dsimp only at h
      cases hc : lookupChoiceC chs n with
      | some c => rw [hc] at h; cases h; rfl
      | none => rw [hc] at h; cases h
  | .tChoice n, t', h => by
    change (match lookupChoiceC chs n with | some _ => some (FTypeC.tChoice n) | none => none) = some t' at h
    change (match lookupChoice (chs.map toChoiceDef) (String.ofList n) with | some _ => Except.ok (FType.tChoice (String.ofList n)) | none => _) = _
    rw [lookupChoice_map]
    cases hc : lookupChoiceC chs n with
    | some c => rw [hc] at h; cases h; rfl
    | none => rw [hc] at h; cases h

private theorem resolveTypedPairsC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
    ∀ ps ps', resolveTypedPairsC recs chs ps = some ps' →
      resolveTypedPairs (recs.map toRecordDef) (chs.map toChoiceDef) (toTypedPairs ps) = Except.ok (toTypedPairs ps')
  | [], ps', h => by cases h; rfl
  | (k, t) :: rest, ps', h => by
    change (match resolveTypeC recs chs t with | none => none | some t' => match resolveTypedPairsC recs chs rest with | none => none | some r' => some ((k, t') :: r')) = some ps' at h
    cases ht : resolveTypeC recs chs t with
    | none => rw [ht] at h; cases h
    | some t' =>
      rw [ht] at h; dsimp only at h
      cases hr : resolveTypedPairsC recs chs rest with
      | none => rw [hr] at h; cases h
      | some r' =>
        rw [hr] at h; cases h
        change (match resolveType (recs.map toRecordDef) (chs.map toChoiceDef) (toFType t) with | Except.error e => Except.error e | Except.ok x => match resolveTypedPairs (recs.map toRecordDef) (chs.map toChoiceDef) (toTypedPairs rest) with | Except.error e => Except.error e | Except.ok y => Except.ok ((String.ofList k, x) :: y)) = _
        rw [resolveTypeC_sound recs chs t t' ht, resolveTypedPairsC_sound recs chs rest r' hr]; rfl

private theorem resolveRecordDefsC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
    ∀ rs rs', resolveRecordDefsC recs chs rs = some rs' →
      resolveRecordDefs (recs.map toRecordDef) (chs.map toChoiceDef) (rs.map toRecordDef) = Except.ok (rs'.map toRecordDef)
  | [], rs', h => by cases h; rfl
  | r :: rs, rs', h => by
    change (match checkUniqueChars (r.fields.map Prod.fst) [] with | false => none | true => match resolveTypedPairsC recs chs r.fields with | none => none | some fs' => match resolveRecordDefsC recs chs rs with | none => none | some r' => some (RecordDefC.mk r.name fs' :: r')) = some rs' at h
    cases hu : checkUniqueChars (r.fields.map Prod.fst) [] with
    | false => rw [hu] at h; cases h
    | true =>
      rw [hu] at h; dsimp only at h
      cases hf : resolveTypedPairsC recs chs r.fields with
      | none => rw [hf] at h; cases h
      | some fs' =>
        rw [hf] at h; dsimp only at h
        cases hr : resolveRecordDefsC recs chs rs with
        | none => rw [hr] at h; cases h
        | some r' =>
          rw [hr] at h; cases h
          change (match resolveRecordDef (recs.map toRecordDef) (chs.map toChoiceDef) (toRecordDef r) with | Except.error e => Except.error e | Except.ok x => match resolveRecordDefs (recs.map toRecordDef) (chs.map toChoiceDef) (rs.map toRecordDef) with | Except.error e => Except.error e | Except.ok y => Except.ok (x :: y)) = _
          unfold resolveRecordDef; dsimp only [toRecordDef]
          have huniq : checkUniqueNames "field" ((toTypedPairs r.fields).map Prod.fst) [] = Except.ok () := by
            rw [map_fst_toTypedPairs]; exact checkUniqueNames_ofList "field" (r.fields.map Prod.fst) [] hu
          rw [huniq]; dsimp only
          rw [resolveTypedPairsC_sound recs chs r.fields fs' hf]; dsimp only
          rw [resolveRecordDefsC_sound recs chs rs r' hr]; all_goals rfl

private theorem resolveVariantDefsC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
    ∀ vs vs', resolveVariantDefsC recs chs vs = some vs' →
      resolveVariantDefs (recs.map toRecordDef) (chs.map toChoiceDef) (vs.map toVariantDef) = Except.ok (vs'.map toVariantDef)
  | [], vs', h => by cases h; rfl
  | v :: vs, vs', h => by
    change (match checkUniqueChars (v.payload.map Prod.fst) [] with | false => none | true => match resolveTypedPairsC recs chs v.payload with | none => none | some ps' => match resolveVariantDefsC recs chs vs with | none => none | some v' => some (VariantDefC.mk v.name ps' :: v')) = some vs' at h
    cases hu : checkUniqueChars (v.payload.map Prod.fst) [] with
    | false => rw [hu] at h; cases h
    | true =>
      rw [hu] at h; dsimp only at h
      cases hp : resolveTypedPairsC recs chs v.payload with
      | none => rw [hp] at h; cases h
      | some ps' =>
        rw [hp] at h; dsimp only at h
        cases hr : resolveVariantDefsC recs chs vs with
        | none => rw [hr] at h; cases h
        | some v' =>
          rw [hr] at h; cases h
          change (match resolveVariantDef (recs.map toRecordDef) (chs.map toChoiceDef) (toVariantDef v) with | Except.error e => Except.error e | Except.ok x => match resolveVariantDefs (recs.map toRecordDef) (chs.map toChoiceDef) (vs.map toVariantDef) with | Except.error e => Except.error e | Except.ok y => Except.ok (x :: y)) = _
          unfold resolveVariantDef; dsimp only [toVariantDef]
          have huniq : checkUniqueNames "payload field" ((toTypedPairs v.payload).map Prod.fst) [] = Except.ok () := by
            rw [map_fst_toTypedPairs]; exact checkUniqueNames_ofList "payload field" (v.payload.map Prod.fst) [] hu
          rw [huniq]; dsimp only
          rw [resolveTypedPairsC_sound recs chs v.payload ps' hp]; dsimp only
          rw [resolveVariantDefsC_sound recs chs vs v' hr]; all_goals rfl

private theorem resolveChoiceDefsC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
    ∀ cs cs', resolveChoiceDefsC recs chs cs = some cs' →
      resolveChoiceDefs (recs.map toRecordDef) (chs.map toChoiceDef) (cs.map toChoiceDef) = Except.ok (cs'.map toChoiceDef)
  | [], cs', h => by cases h; rfl
  | c :: cs, cs', h => by
    change (match checkUniqueChars (c.variants.map VariantDefC.name) [] with | false => none | true => match resolveVariantDefsC recs chs c.variants with | none => none | some vs' => match resolveChoiceDefsC recs chs cs with | none => none | some c' => some (ChoiceDefC.mk c.name vs' :: c')) = some cs' at h
    cases hu : checkUniqueChars (c.variants.map VariantDefC.name) [] with
    | false => rw [hu] at h; cases h
    | true =>
      rw [hu] at h; dsimp only at h
      cases hv : resolveVariantDefsC recs chs c.variants with
      | none => rw [hv] at h; cases h
      | some vs' =>
        rw [hv] at h; dsimp only at h
        cases hr : resolveChoiceDefsC recs chs cs with
        | none => rw [hr] at h; cases h
        | some c' =>
          rw [hr] at h; cases h
          change (match resolveChoiceDef (recs.map toRecordDef) (chs.map toChoiceDef) (toChoiceDef c) with | Except.error e => Except.error e | Except.ok x => match resolveChoiceDefs (recs.map toRecordDef) (chs.map toChoiceDef) (cs.map toChoiceDef) with | Except.error e => Except.error e | Except.ok y => Except.ok (x :: y)) = _
          unfold resolveChoiceDef; dsimp only [toChoiceDef]
          have huniq : checkUniqueNames "variant" ((c.variants.map toVariantDef).map VariantDef.name) [] = Except.ok () := by
            rw [map_name_toVariants]; exact checkUniqueNames_ofList "variant" (c.variants.map VariantDefC.name) [] hu
          rw [huniq]; dsimp only
          rw [resolveVariantDefsC_sound recs chs c.variants vs' hv]; dsimp only
          rw [resolveChoiceDefsC_sound recs chs cs c' hr]; all_goals rfl

mutual
  private theorem resolveExprC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
      ∀ e e', resolveExprC recs chs e = some e' →
        resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr e) = Except.ok (toExpr e')
    | .eCount _, e', h => by cases h; rfl
    | .ePart _, e', h => by cases h; rfl
    | .eRatio _, e', h => by cases h; rfl
    | .eEmptyOne, e', h => by cases h; rfl
    | .eBool _, e', h => by cases h; rfl
    | .eText _, e', h => by cases h; rfl
    | .eVar _, e', h => by cases h; rfl
    | .eReadLine, e', h => by cases h; rfl
    | .eReadSource, e', h => by cases h; rfl
    | .eEmptyList ty, e', h => by
      change (match resolveTypeC recs chs ty with | none => none | some x => some (ExprC.eEmptyList x)) = some e' at h
      cases ht : resolveTypeC recs chs ty with
      | none => rw [ht] at h; cases h
      | some ty' =>
        rw [ht] at h; cases h
        change (match resolveType (recs.map toRecordDef) (chs.map toChoiceDef) (toFType ty) with | Except.error e => Except.error e | Except.ok x => Except.ok (Expr.eEmptyList x)) = _
        rw [resolveTypeC_sound recs chs ty ty' ht]; rfl
    | .eUn op a, e', h => by
      change (match resolveExprC recs chs a with | none => none | some x => some (ExprC.eUn op x)) = some e' at h
      cases ha : resolveExprC recs chs a with
      | none => rw [ha] at h; cases h
      | some a' =>
        rw [ha] at h; cases h
        change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr a) with | Except.error e => Except.error e | Except.ok x => Except.ok (Expr.eUn op x)) = _
        rw [resolveExprC_sound recs chs a a' ha]; rfl
    | .eBin op l r, e', h => by
      change (match resolveExprC recs chs l with | none => none | some x => match resolveExprC recs chs r with | none => none | some y => some (ExprC.eBin op x y)) = some e' at h
      cases hl : resolveExprC recs chs l with
      | none => rw [hl] at h; cases h
      | some l' =>
        rw [hl] at h; dsimp only at h
        cases hr : resolveExprC recs chs r with
        | none => rw [hr] at h; cases h
        | some r' =>
          rw [hr] at h; cases h
          change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr l) with | Except.error e => Except.error e | Except.ok x => match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr r) with | Except.error e => Except.error e | Except.ok y => Except.ok (Expr.eBin op x y)) = _
          rw [resolveExprC_sound recs chs l l' hl, resolveExprC_sound recs chs r r' hr]; rfl
    | .eListSet x p v, e', h => by
      change (match resolveExprC recs chs x with | none => none | some a => match resolveExprC recs chs p with | none => none | some b => match resolveExprC recs chs v with | none => none | some c => some (ExprC.eListSet a b c)) = some e' at h
      cases h1 : resolveExprC recs chs x with
      | none => rw [h1] at h; cases h
      | some x' =>
        rw [h1] at h; dsimp only at h
        cases h2 : resolveExprC recs chs p with
        | none => rw [h2] at h; cases h
        | some p' =>
          rw [h2] at h; dsimp only at h
          cases h3 : resolveExprC recs chs v with
          | none => rw [h3] at h; cases h
          | some v' =>
            rw [h3] at h; cases h
            change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr x) with | Except.error e => Except.error e | Except.ok a => match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr p) with | Except.error e => Except.error e | Except.ok b => match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr v) with | Except.error e => Except.error e | Except.ok c => Except.ok (Expr.eListSet a b c)) = _
            rw [resolveExprC_sound recs chs x x' h1, resolveExprC_sound recs chs p p' h2, resolveExprC_sound recs chs v v' h3]; rfl
    | .eTextSlice t s l, e', h => by
      change (match resolveExprC recs chs t with | none => none | some a => match resolveExprC recs chs s with | none => none | some b => match resolveExprC recs chs l with | none => none | some c => some (ExprC.eTextSlice a b c)) = some e' at h
      cases h1 : resolveExprC recs chs t with
      | none => rw [h1] at h; cases h
      | some t' =>
        rw [h1] at h; dsimp only at h
        cases h2 : resolveExprC recs chs s with
        | none => rw [h2] at h; cases h
        | some s' =>
          rw [h2] at h; dsimp only at h
          cases h3 : resolveExprC recs chs l with
          | none => rw [h3] at h; cases h
          | some l' =>
            rw [h3] at h; cases h
            change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr t) with | Except.error e => Except.error e | Except.ok a => match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr s) with | Except.error e => Except.error e | Except.ok b => match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr l) with | Except.error e => Except.error e | Except.ok c => Except.ok (Expr.eTextSlice a b c)) = _
            rw [resolveExprC_sound recs chs t t' h1, resolveExprC_sound recs chs s s' h2, resolveExprC_sound recs chs l l' h3]; rfl
    | .eRecord rn fs, e', h => by
      change (match resolveFieldExprsC recs chs fs with | none => none | some x => some (ExprC.eRecord rn x)) = some e' at h
      cases hf : resolveFieldExprsC recs chs fs with
      | none => rw [hf] at h; cases h
      | some fs' =>
        rw [hf] at h; cases h
        change (match resolveFieldExprs (recs.map toRecordDef) (chs.map toChoiceDef) (toFieldExprs fs) with | Except.error e => Except.error e | Except.ok x => Except.ok (Expr.eRecord (String.ofList rn) x)) = _
        rw [resolveFieldExprsC_sound recs chs fs fs' hf]; rfl
    | .eField t fn, e', h => by
      change (match resolveExprC recs chs t with | none => none | some x => some (ExprC.eField x fn)) = some e' at h
      cases ht : resolveExprC recs chs t with
      | none => rw [ht] at h; cases h
      | some t' =>
        rw [ht] at h; cases h
        change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr t) with | Except.error e => Except.error e | Except.ok x => Except.ok (Expr.eField x (String.ofList fn))) = _
        rw [resolveExprC_sound recs chs t t' ht]; rfl
    | .eChoice cn vn args, e', h => by
      change (match resolveExprListC recs chs args with | none => none | some x => some (ExprC.eChoice cn vn x)) = some e' at h
      cases ha : resolveExprListC recs chs args with
      | none => rw [ha] at h; cases h
      | some a' =>
        rw [ha] at h; cases h
        change (match resolveExprList (recs.map toRecordDef) (chs.map toChoiceDef) (toExprList args) with | Except.error e => Except.error e | Except.ok x => Except.ok (Expr.eChoice (String.ofList cn) (String.ofList vn) x)) = _
        rw [resolveExprListC_sound recs chs args a' ha]; rfl
    | .eCall fn args, e', h => by
      change (match resolveExprListC recs chs args with | none => none | some x => some (ExprC.eCall fn x)) = some e' at h
      cases ha : resolveExprListC recs chs args with
      | none => rw [ha] at h; cases h
      | some a' =>
        rw [ha] at h; cases h
        change (match resolveExprList (recs.map toRecordDef) (chs.map toChoiceDef) (toExprList args) with | Except.error e => Except.error e | Except.ok x => Except.ok (Expr.eCall (String.ofList fn) x)) = _
        rw [resolveExprListC_sound recs chs args a' ha]; rfl

  private theorem resolveFieldExprsC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
      ∀ fs fs', resolveFieldExprsC recs chs fs = some fs' →
        resolveFieldExprs (recs.map toRecordDef) (chs.map toChoiceDef) (toFieldExprs fs) = Except.ok (toFieldExprs fs')
    | [], fs', h => by cases h; rfl
    | (k, e) :: rest, fs', h => by
      change (match resolveExprC recs chs e with | none => none | some e' => match resolveFieldExprsC recs chs rest with | none => none | some r' => some ((k, e') :: r')) = some fs' at h
      cases he : resolveExprC recs chs e with
      | none => rw [he] at h; cases h
      | some e' =>
        rw [he] at h; dsimp only at h
        cases hr : resolveFieldExprsC recs chs rest with
        | none => rw [hr] at h; cases h
        | some r' =>
          rw [hr] at h; cases h
          change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr e) with | Except.error err => Except.error err | Except.ok x => match resolveFieldExprs (recs.map toRecordDef) (chs.map toChoiceDef) (toFieldExprs rest) with | Except.error err => Except.error err | Except.ok y => Except.ok ((String.ofList k, x) :: y)) = _
          rw [resolveExprC_sound recs chs e e' he, resolveFieldExprsC_sound recs chs rest r' hr]; rfl

  private theorem resolveExprListC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
      ∀ es es', resolveExprListC recs chs es = some es' →
        resolveExprList (recs.map toRecordDef) (chs.map toChoiceDef) (toExprList es) = Except.ok (toExprList es')
    | [], es', h => by cases h; rfl
    | e :: rest, es', h => by
      change (match resolveExprC recs chs e with | none => none | some e' => match resolveExprListC recs chs rest with | none => none | some r' => some (e' :: r')) = some es' at h
      cases he : resolveExprC recs chs e with
      | none => rw [he] at h; cases h
      | some e' =>
        rw [he] at h; dsimp only at h
        cases hr : resolveExprListC recs chs rest with
        | none => rw [hr] at h; cases h
        | some r' =>
          rw [hr] at h; cases h
          change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr e) with | Except.error err => Except.error err | Except.ok x => match resolveExprList (recs.map toRecordDef) (chs.map toChoiceDef) (toExprList rest) with | Except.error err => Except.error err | Except.ok y => Except.ok (x :: y)) = _
          rw [resolveExprC_sound recs chs e e' he, resolveExprListC_sound recs chs rest r' hr]; rfl
end

mutual
  private theorem resolveStmtC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
      ∀ s s', resolveStmtC recs chs s = some s' →
        resolveStmt (recs.map toRecordDef) (chs.map toChoiceDef) (toStmt s) = Except.ok (toStmt s')
    | .sLet v e, s', h => by
      change (match resolveExprC recs chs e with | none => none | some x => some (StmtC.sLet v x)) = some s' at h
      cases he : resolveExprC recs chs e with
      | none => rw [he] at h; cases h
      | some e' =>
        rw [he] at h; cases h
        change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr e) with | Except.error err => Except.error err | Except.ok x => Except.ok (Stmt.sLet (String.ofList v) x)) = _
        rw [resolveExprC_sound recs chs e e' he]; rfl
    | .sSet v e, s', h => by
      change (match resolveExprC recs chs e with | none => none | some x => some (StmtC.sSet v x)) = some s' at h
      cases he : resolveExprC recs chs e with
      | none => rw [he] at h; cases h
      | some e' =>
        rw [he] at h; cases h
        change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr e) with | Except.error err => Except.error err | Except.ok x => Except.ok (Stmt.sSet (String.ofList v) x)) = _
        rw [resolveExprC_sound recs chs e e' he]; rfl
    | .sSay e, s', h => by
      change (match resolveExprC recs chs e with | none => none | some x => some (StmtC.sSay x)) = some s' at h
      cases he : resolveExprC recs chs e with
      | none => rw [he] at h; cases h
      | some e' =>
        rw [he] at h; cases h
        change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr e) with | Except.error err => Except.error err | Except.ok x => Except.ok (Stmt.sSay x)) = _
        rw [resolveExprC_sound recs chs e e' he]; rfl
    | .sReturn e, s', h => by
      change (match resolveExprC recs chs e with | none => none | some x => some (StmtC.sReturn x)) = some s' at h
      cases he : resolveExprC recs chs e with
      | none => rw [he] at h; cases h
      | some e' =>
        rw [he] at h; cases h
        change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr e) with | Except.error err => Except.error err | Except.ok x => Except.ok (Stmt.sReturn x)) = _
        rw [resolveExprC_sound recs chs e e' he]; rfl
    | .sIf c tb eb, s', h => by
      change (match resolveExprC recs chs c with | none => none | some a => match resolveStmtsC recs chs tb with | none => none | some b => match resolveStmtsC recs chs eb with | none => none | some d => some (StmtC.sIf a b d)) = some s' at h
      cases hc : resolveExprC recs chs c with
      | none => rw [hc] at h; cases h
      | some c' =>
        rw [hc] at h; dsimp only at h
        cases ht : resolveStmtsC recs chs tb with
        | none => rw [ht] at h; cases h
        | some tb' =>
          rw [ht] at h; dsimp only at h
          cases he : resolveStmtsC recs chs eb with
          | none => rw [he] at h; cases h
          | some eb' =>
            rw [he] at h; cases h
            change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr c) with | Except.error err => Except.error err | Except.ok a => match resolveStmts (recs.map toRecordDef) (chs.map toChoiceDef) (toStmts tb) with | Except.error err => Except.error err | Except.ok b => match resolveStmts (recs.map toRecordDef) (chs.map toChoiceDef) (toStmts eb) with | Except.error err => Except.error err | Except.ok d => Except.ok (Stmt.sIf a b d)) = _
            rw [resolveExprC_sound recs chs c c' hc, resolveStmtsC_sound recs chs tb tb' ht, resolveStmtsC_sound recs chs eb eb' he]; rfl
    | .sWhile c b, s', h => by
      change (match resolveExprC recs chs c with | none => none | some a => match resolveStmtsC recs chs b with | none => none | some d => some (StmtC.sWhile a d)) = some s' at h
      cases hc : resolveExprC recs chs c with
      | none => rw [hc] at h; cases h
      | some c' =>
        rw [hc] at h; dsimp only at h
        cases hb : resolveStmtsC recs chs b with
        | none => rw [hb] at h; cases h
        | some b' =>
          rw [hb] at h; cases h
          change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr c) with | Except.error err => Except.error err | Except.ok a => match resolveStmts (recs.map toRecordDef) (chs.map toChoiceDef) (toStmts b) with | Except.error err => Except.error err | Except.ok d => Except.ok (Stmt.sWhile a d)) = _
          rw [resolveExprC_sound recs chs c c' hc, resolveStmtsC_sound recs chs b b' hb]; rfl
    | .sCheck sc arms, s', h => by
      change (match resolveExprC recs chs sc with | none => none | some a => match resolveCheckArmsC recs chs arms with | none => none | some d => some (StmtC.sCheck a d)) = some s' at h
      cases hs : resolveExprC recs chs sc with
      | none => rw [hs] at h; cases h
      | some sc' =>
        rw [hs] at h; dsimp only at h
        cases ha : resolveCheckArmsC recs chs arms with
        | none => rw [ha] at h; cases h
        | some arms' =>
          rw [ha] at h; cases h
          change (match resolveExpr (recs.map toRecordDef) (chs.map toChoiceDef) (toExpr sc) with | Except.error err => Except.error err | Except.ok a => match resolveCheckArms (recs.map toRecordDef) (chs.map toChoiceDef) (toCheckArms arms) with | Except.error err => Except.error err | Except.ok d => Except.ok (Stmt.sCheck a d)) = _
          rw [resolveExprC_sound recs chs sc sc' hs, resolveCheckArmsC_sound recs chs arms arms' ha]; rfl

  private theorem resolveStmtsC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
      ∀ ss ss', resolveStmtsC recs chs ss = some ss' →
        resolveStmts (recs.map toRecordDef) (chs.map toChoiceDef) (toStmts ss) = Except.ok (toStmts ss')
    | [], ss', h => by cases h; rfl
    | s :: rest, ss', h => by
      change (match resolveStmtC recs chs s with | none => none | some x => match resolveStmtsC recs chs rest with | none => none | some y => some (x :: y)) = some ss' at h
      cases hs : resolveStmtC recs chs s with
      | none => rw [hs] at h; cases h
      | some s' =>
        rw [hs] at h; dsimp only at h
        cases hr : resolveStmtsC recs chs rest with
        | none => rw [hr] at h; cases h
        | some r' =>
          rw [hr] at h; cases h
          change (match resolveStmt (recs.map toRecordDef) (chs.map toChoiceDef) (toStmt s) with | Except.error err => Except.error err | Except.ok x => match resolveStmts (recs.map toRecordDef) (chs.map toChoiceDef) (toStmts rest) with | Except.error err => Except.error err | Except.ok y => Except.ok (x :: y)) = _
          rw [resolveStmtC_sound recs chs s s' hs, resolveStmtsC_sound recs chs rest r' hr]; rfl

  private theorem resolveCheckArmsC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) :
      ∀ arms arms', resolveCheckArmsC recs chs arms = some arms' →
        resolveCheckArms (recs.map toRecordDef) (chs.map toChoiceDef) (toCheckArms arms) = Except.ok (toCheckArms arms')
    | [], arms', h => by cases h; rfl
    | (vn, bs, bd) :: rest, arms', h => by
      change (match resolveStmtsC recs chs bd with | none => none | some x => match resolveCheckArmsC recs chs rest with | none => none | some y => some ((vn, bs, x) :: y)) = some arms' at h
      cases hb : resolveStmtsC recs chs bd with
      | none => rw [hb] at h; cases h
      | some bd' =>
        rw [hb] at h; dsimp only at h
        cases hr : resolveCheckArmsC recs chs rest with
        | none => rw [hr] at h; cases h
        | some r' =>
          rw [hr] at h; cases h
          change (match resolveStmts (recs.map toRecordDef) (chs.map toChoiceDef) (toStmts bd) with | Except.error err => Except.error err | Except.ok x => match resolveCheckArms (recs.map toRecordDef) (chs.map toChoiceDef) (toCheckArms rest) with | Except.error err => Except.error err | Except.ok y => Except.ok ((String.ofList vn, bs.map String.ofList, x) :: y)) = _
          rw [resolveStmtsC_sound recs chs bd bd' hb, resolveCheckArmsC_sound recs chs rest r' hr]; rfl
end

private theorem resolveFnDefC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) (f f' : FnDefC)
    (h : resolveFnDefC recs chs f = some f') :
    resolveFnDef (recs.map toRecordDef) (chs.map toChoiceDef) (toFnDef f) = Except.ok (toFnDef f') := by
  unfold resolveFnDefC at h
  cases hu : checkUniqueChars (f.params.map Prod.fst) [] with
  | false => rw [hu] at h; cases h
  | true =>
    rw [hu] at h; dsimp only at h
    cases hp : resolveTypedPairsC recs chs f.params with
    | none => rw [hp] at h; cases h
    | some ps' =>
      rw [hp] at h; dsimp only at h
      cases hrt : resolveTypeC recs chs f.retType with
      | none => rw [hrt] at h; cases h
      | some rt' =>
        rw [hrt] at h; dsimp only at h
        cases hbd : resolveStmtsC recs chs f.body with
        | none => rw [hbd] at h; cases h
        | some bd' =>
          rw [hbd] at h; cases h
          unfold resolveFnDef toFnDef; dsimp only
          have huniq : checkUniqueNames "parameter" ((toTypedPairs f.params).map Prod.fst) [] = Except.ok () := by
            rw [map_fst_toTypedPairs]; exact checkUniqueNames_ofList "parameter" (f.params.map Prod.fst) [] hu
          rw [huniq]; dsimp only
          rw [resolveTypedPairsC_sound recs chs f.params ps' hp]; dsimp only
          rw [resolveTypeC_sound recs chs f.retType rt' hrt]; dsimp only
          rw [resolveStmtsC_sound recs chs f.body bd' hbd]

/-! #### 2d. Pure `List Char` Static Type Checker Reflection & Universal Soundness -/

set_option genInjectivity false in
private structure CheckCtxC where
  records : List RecordDefC
  choices : List ChoiceDefC
  fnSigs : List FnSigC
  retType : FTypeC

private def toCheckCtx (c : CheckCtxC) : CheckCtx :=
  ⟨c.records.map toRecordDef, c.choices.map toChoiceDef, c.fnSigs.map toFnSig, toFType c.retType⟩

private def checkUnOpC (op : UnOp) (argTy : FTypeC) : Option FTypeC :=
  match op with
  | .uNot => if ftypeBeqC .tBool argTy then some .tBool else none
  | .uFold => if ftypeBeqC .tPart argTy then some .tPart else none
  | .uLowerPreimage => if ftypeBeqC .tPart argTy then some .tPart else none
  | .uUpperPreimage => if ftypeBeqC .tPart argTy then some .tPart else none
  | .uMirror => if ftypeBeqC .tPart argTy then some .tPart else none
  | .uIsProper => if ftypeBeqC .tPart argTy then some .tBool else none
  | .uPartNum => if ftypeBeqC .tPart argTy then some .tCount else none
  | .uPartDen => if ftypeBeqC .tPart argTy then some .tCount else none
  | .uPartToRatio => if ftypeBeqC .tPart argTy then some .tRatio else none
  | .uRatioNum => if ftypeBeqC .tRatio argTy then some .tCount else none
  | .uRatioDen => if ftypeBeqC .tRatio argTy then some .tCount else none
  | .uReciprocal => if ftypeBeqC .tRatio argTy then some .tRatio else none
  | .uForward => if ftypeBeqC .tRatio argTy then some .tScalar else none
  | .uCounter => if ftypeBeqC .tRatio argTy then some .tScalar else none
  | .uNegate => if ftypeBeqC .tScalar argTy then some .tScalar else none
  | .uIsEmptyOne => if ftypeBeqC .tScalar argTy then some .tBool else none
  | .uShow => some .tText
  | .uTextEmpty => if ftypeBeqC .tText argTy then some .tBool else none
  | .uListEmpty =>
    match argTy with
    | .tList _ => some .tBool
    | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none
  | .uCharFromCode => if ftypeBeqC .tCount argTy then some .tText else none
  | .uListHead =>
    match argTy with
    | .tList i => some i
    | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none
  | .uListTail =>
    match argTy with
    | .tList i => some (.tList i)
    | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none
  | .uListReverse =>
    match argTy with
    | .tList i => some (.tList i)
    | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none
  | .uTextJoin => if ftypeBeqC (.tList .tText) argTy then some .tText else none

private theorem checkUnOpC_sound (op : UnOp) (argTy out : FTypeC) (h : checkUnOpC op argTy = some out) :
    checkUnOp op (toFType argTy) = Except.ok (toFType out) := by
  cases op with
  | uShow => cases h; rfl
  | uListEmpty =>
    cases argTy with
    | tList i => cases h; rfl
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
    | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
  | uListHead =>
    cases argTy with
    | tList i => cases h; rfl
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
    | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
  | uListTail =>
    cases argTy with
    | tList i => cases h; rfl
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
    | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
  | uListReverse =>
    cases argTy with
    | tList i => cases h; rfl
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
    | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
  | uNot => unfold checkUnOpC at h; cases hb : ftypeBeqC .tBool argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_b _ argTy hb]; rfl
  | uFold => unfold checkUnOpC at h; cases hb : ftypeBeqC .tPart argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_p _ argTy hb]; rfl
  | uLowerPreimage => unfold checkUnOpC at h; cases hb : ftypeBeqC .tPart argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_p _ argTy hb]; rfl
  | uUpperPreimage => unfold checkUnOpC at h; cases hb : ftypeBeqC .tPart argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_p _ argTy hb]; rfl
  | uMirror => unfold checkUnOpC at h; cases hb : ftypeBeqC .tPart argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_p _ argTy hb]; rfl
  | uIsProper => unfold checkUnOpC at h; cases hb : ftypeBeqC .tPart argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_p _ argTy hb]; rfl
  | uPartNum => unfold checkUnOpC at h; cases hb : ftypeBeqC .tPart argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_p _ argTy hb]; rfl
  | uPartDen => unfold checkUnOpC at h; cases hb : ftypeBeqC .tPart argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_p _ argTy hb]; rfl
  | uPartToRatio => unfold checkUnOpC at h; cases hb : ftypeBeqC .tPart argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_p _ argTy hb]; rfl
  | uRatioNum => unfold checkUnOpC at h; cases hb : ftypeBeqC .tRatio argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_r _ argTy hb]; rfl
  | uRatioDen => unfold checkUnOpC at h; cases hb : ftypeBeqC .tRatio argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_r _ argTy hb]; rfl
  | uReciprocal => unfold checkUnOpC at h; cases hb : ftypeBeqC .tRatio argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_r _ argTy hb]; rfl
  | uForward => unfold checkUnOpC at h; cases hb : ftypeBeqC .tRatio argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_r _ argTy hb]; rfl
  | uCounter => unfold checkUnOpC at h; cases hb : ftypeBeqC .tRatio argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_r _ argTy hb]; rfl
  | uNegate => unfold checkUnOpC at h; cases hb : ftypeBeqC .tScalar argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_s _ argTy hb]; rfl
  | uIsEmptyOne => unfold checkUnOpC at h; cases hb : ftypeBeqC .tScalar argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_s _ argTy hb]; rfl
  | uTextEmpty => unfold checkUnOpC at h; cases hb : ftypeBeqC .tText argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_t _ argTy hb]; rfl
  | uCharFromCode => unfold checkUnOpC at h; cases hb : ftypeBeqC .tCount argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_c _ argTy hb]; rfl
  | uTextJoin => unfold checkUnOpC at h; cases hb : ftypeBeqC (.tList .tText) argTy with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkUnOp; dsimp only; rw [expectTy_lt _ argTy hb]; rfl

private def checkOrderCmpC (lt rt : FTypeC) : Option FTypeC :=
  match lt with
  | .tCount => if ftypeBeqC .tCount rt then some .tBool else none
  | .tPart => if ftypeBeqC .tPart rt then some .tBool else none
  | .tRatio => if ftypeBeqC .tRatio rt then some .tBool else none
  | .tScalar => none | .tBool => none | .tText => none | .tList _ => none | .tRecord _ => none | .tChoice _ => none

private theorem checkOrderCmpC_sound (ctx : String) (lt rt out : FTypeC) (h : checkOrderCmpC lt rt = some out) :
    checkOrderCmp ctx (toFType lt) (toFType rt) = Except.ok (toFType out) := by
  cases lt with
  | tCount => unfold checkOrderCmpC at h; cases hb : ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkOrderCmp; rw [expectTy_c _ rt hb]; rfl
  | tPart => unfold checkOrderCmpC at h; cases hb : ftypeBeqC .tPart rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkOrderCmp; rw [expectTy_p _ rt hb]; rfl
  | tRatio => unfold checkOrderCmpC at h; cases hb : ftypeBeqC .tRatio rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkOrderCmp; rw [expectTy_r _ rt hb]; rfl
  | tScalar => cases h | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h | tChoice _ => cases h

private def checkBinOpC (op : BinOp) (lt rt : FTypeC) : Option FTypeC :=
  match op with
  | .bAdd =>
    match lt with
    | .tCount => if ftypeBeqC .tCount rt then some .tCount else none
    | .tRatio => if ftypeBeqC .tRatio rt then some .tRatio else none
    | .tScalar => if ftypeBeqC .tScalar rt then some .tScalar else none
    | .tPart => none | .tBool => none | .tText => none | .tList _ => none | .tRecord _ => none | .tChoice _ => none
  | .bSub =>
    match lt with
    | .tCount => if ftypeBeqC .tCount rt then some .tCount else none
    | .tScalar => if ftypeBeqC .tScalar rt then some .tScalar else none
    | .tPart => none | .tRatio => none | .tBool => none | .tText => none | .tList _ => none | .tRecord _ => none | .tChoice _ => none
  | .bMul =>
    match lt with
    | .tCount => if ftypeBeqC .tCount rt then some .tCount else none
    | .tRatio => if ftypeBeqC .tRatio rt then some .tRatio else none
    | .tPart => none | .tScalar => none | .tBool => none | .tText => none | .tList _ => none | .tRecord _ => none | .tChoice _ => none
  | .bDiv => if ftypeBeqC .tRatio lt && ftypeBeqC .tRatio rt then some .tRatio else none
  | .bQuo => if ftypeBeqC .tCount lt && ftypeBeqC .tCount rt then some .tCount else none
  | .bHeldRem => if ftypeBeqC .tCount lt && ftypeBeqC .tCount rt then some .tCount else none
  | .bIsMultiple => if ftypeBeqC .tCount lt && ftypeBeqC .tCount rt then some .tBool else none
  | .bTake => if ftypeBeqC .tPart lt && ftypeBeqC .tPart rt then some .tPart else none
  | .bMakePart => if ftypeBeqC .tCount lt && ftypeBeqC .tCount rt then some .tPart else none
  | .bMakeRatio => if ftypeBeqC .tCount lt && ftypeBeqC .tCount rt then some .tRatio else none
  | .bEq => if ftypeBeqC lt rt then some .tBool else none
  | .bNeq => if ftypeBeqC lt rt then some .tBool else none
  | .bLt => checkOrderCmpC lt rt
  | .bGt => checkOrderCmpC lt rt
  | .bLe => checkOrderCmpC lt rt
  | .bGe => checkOrderCmpC lt rt
  | .bAnd => if ftypeBeqC .tBool lt && ftypeBeqC .tBool rt then some .tBool else none
  | .bOr => if ftypeBeqC .tBool lt && ftypeBeqC .tBool rt then some .tBool else none
  | .bJoin => if ftypeBeqC .tText lt && ftypeBeqC .tText rt then some .tText else none
  | .bTextHas => if ftypeBeqC .tText lt && ftypeBeqC .tCount rt then some .tBool else none
  | .bCharCode => if ftypeBeqC .tText lt && ftypeBeqC .tCount rt then some .tCount else none
  | .bListHas =>
    match lt with
    | .tList _ => if ftypeBeqC .tCount rt then some .tBool else none
    | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none
  | .bListGet =>
    match lt with
    | .tList i => if ftypeBeqC .tCount rt then some i else none
    | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none
  | .bListPush =>
    match lt with
    | .tList i => if ftypeBeqC i rt then some (.tList i) else none
    | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none
  | .bListPrepend =>
    match lt with
    | .tList i => if ftypeBeqC i rt then some (.tList i) else none
    | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none

private theorem checkBinOpC_sound (op : BinOp) (lt rt out : FTypeC) (h : checkBinOpC op lt rt = some out) :
    checkBinOp op (toFType lt) (toFType rt) = Except.ok (toFType out) := by
  cases op with
  | bLt => exact checkOrderCmpC_sound "is_below" lt rt out h
  | bGt => exact checkOrderCmpC_sound "is_above" lt rt out h
  | bLe => exact checkOrderCmpC_sound "is_at_most" lt rt out h
  | bGe => exact checkOrderCmpC_sound "is_at_least" lt rt out h
  | bAdd =>
    cases lt with
    | tCount => unfold checkBinOpC at h; cases hb : ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_c _ rt hb]; rfl
    | tRatio => unfold checkBinOpC at h; cases hb : ftypeBeqC .tRatio rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_r _ rt hb]; rfl
    | tScalar => unfold checkBinOpC at h; cases hb : ftypeBeqC .tScalar rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_s _ rt hb]; rfl
    | tPart => cases h | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bSub =>
    cases lt with
    | tCount => unfold checkBinOpC at h; cases hb : ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_c _ rt hb]; rfl
    | tScalar => unfold checkBinOpC at h; cases hb : ftypeBeqC .tScalar rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_s _ rt hb]; rfl
    | tPart => cases h | tRatio => cases h | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bMul =>
    cases lt with
    | tCount => unfold checkBinOpC at h; cases hb : ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_c _ rt hb]; rfl
    | tRatio => unfold checkBinOpC at h; cases hb : ftypeBeqC .tRatio rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_r _ rt hb]; rfl
    | tPart => cases h | tScalar => cases h | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bDiv => unfold checkBinOpC at h; cases hb : ftypeBeqC .tRatio lt && ftypeBeqC .tRatio rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_r _ lt hp.1]; dsimp only; rw [expectTy_r _ rt hp.2]; rfl
  | bQuo => unfold checkBinOpC at h; cases hb : ftypeBeqC .tCount lt && ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_c _ lt hp.1]; dsimp only; rw [expectTy_c _ rt hp.2]; rfl
  | bHeldRem => unfold checkBinOpC at h; cases hb : ftypeBeqC .tCount lt && ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_c _ lt hp.1]; dsimp only; rw [expectTy_c _ rt hp.2]; rfl
  | bIsMultiple => unfold checkBinOpC at h; cases hb : ftypeBeqC .tCount lt && ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_c _ lt hp.1]; dsimp only; rw [expectTy_c _ rt hp.2]; rfl
  | bTake => unfold checkBinOpC at h; cases hb : ftypeBeqC .tPart lt && ftypeBeqC .tPart rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_p _ lt hp.1]; dsimp only; rw [expectTy_p _ rt hp.2]; rfl
  | bMakePart => unfold checkBinOpC at h; cases hb : ftypeBeqC .tCount lt && ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_c _ lt hp.1]; dsimp only; rw [expectTy_c _ rt hp.2]; rfl
  | bMakeRatio => unfold checkBinOpC at h; cases hb : ftypeBeqC .tCount lt && ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_c _ lt hp.1]; dsimp only; rw [expectTy_c _ rt hp.2]; rfl
  | bEq => unfold checkBinOpC at h; cases hb : ftypeBeqC lt rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_of_ftypeBeqC _ lt rt hb]; rfl
  | bNeq => unfold checkBinOpC at h; cases hb : ftypeBeqC lt rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_of_ftypeBeqC _ lt rt hb]; rfl
  | bAnd => unfold checkBinOpC at h; cases hb : ftypeBeqC .tBool lt && ftypeBeqC .tBool rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_b _ lt hp.1]; dsimp only; rw [expectTy_b _ rt hp.2]; rfl
  | bOr => unfold checkBinOpC at h; cases hb : ftypeBeqC .tBool lt && ftypeBeqC .tBool rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_b _ lt hp.1]; dsimp only; rw [expectTy_b _ rt hp.2]; rfl
  | bJoin => unfold checkBinOpC at h; cases hb : ftypeBeqC .tText lt && ftypeBeqC .tText rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_t _ lt hp.1]; dsimp only; rw [expectTy_t _ rt hp.2]; rfl
  | bTextHas => unfold checkBinOpC at h; cases hb : ftypeBeqC .tText lt && ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_t _ lt hp.1]; dsimp only; rw [expectTy_c _ rt hp.2]; rfl
  | bCharCode => unfold checkBinOpC at h; cases hb : ftypeBeqC .tText lt && ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; have hp := and_true_of_bool hb; unfold checkBinOp; dsimp only; rw [expectTy_t _ lt hp.1]; dsimp only; rw [expectTy_c _ rt hp.2]; rfl
  | bListHas =>
    cases lt with
    | tList i => unfold checkBinOpC at h; dsimp only at h; cases hb : ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_c _ rt hb]; rfl
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bListGet =>
    cases lt with
    | tList i => unfold checkBinOpC at h; dsimp only at h; cases hb : ftypeBeqC .tCount rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only; rw [expectTy_c _ rt hb]; rfl
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bListPush =>
    cases lt with
    | tList i => unfold checkBinOpC at h; dsimp only at h; cases hb : ftypeBeqC i rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only [toFType]; rw [expectTy_of_ftypeBeqC _ i rt hb]; all_goals rfl
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bListPrepend =>
    cases lt with
    | tList i => unfold checkBinOpC at h; dsimp only at h; cases hb : ftypeBeqC i rt with | false => rw [hb] at h; cases h | true => rw [hb] at h; cases h; unfold checkBinOp; dsimp only [toFType]; rw [expectTy_of_ftypeBeqC _ i rt hb]; all_goals rfl
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h

mutual
  private def checkExprC (ctx : CheckCtxC) (env : List (StrC × FTypeC)) : ExprC → Option FTypeC
    | .eCount _ => some .tCount | .ePart _ => some .tPart | .eRatio _ => some .tRatio
    | .eEmptyOne => some .tScalar | .eBool _ => some .tBool | .eText _ => some .tText
    | .eEmptyList ty => some (.tList ty)
    | .eVar n => lookupPairC env n
    | .eUn op a => match checkExprC ctx env a with | none => none | some t => checkUnOpC op t
    | .eBin op l r =>
      match checkExprC ctx env l with
      | none => none
      | some lt => match checkExprC ctx env r with | none => none | some rt => checkBinOpC op lt rt
    | .eListSet xs pos v =>
      match checkExprC ctx env xs with
      | none => none
      | some xsty =>
        match xsty with
        | .tList inner =>
          match checkExprC ctx env pos with
          | none => none
          | some pty =>
            match ftypeBeqC .tCount pty with
            | false => none
            | true =>
              match checkExprC ctx env v with
              | none => none
              | some vty => match ftypeBeqC inner vty with | false => none | true => some (.tList inner)
        | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none
    | .eTextSlice t s l =>
      match checkExprC ctx env t with
      | none => none
      | some tty =>
        match ftypeBeqC .tText tty with
        | false => none
        | true =>
          match checkExprC ctx env s with
          | none => none
          | some sty =>
            match ftypeBeqC .tCount sty with
            | false => none
            | true =>
              match checkExprC ctx env l with
              | none => none
              | some lty => match ftypeBeqC .tCount lty with | false => none | true => some .tText
    | .eRecord rn fs =>
      match lookupRecordC ctx.records rn with
      | none => none
      | some rdef =>
        match checkRecordFieldArgsC ctx env rdef.fields fs with | false => none | true => some (.tRecord rn)
    | .eField target fn =>
      match checkExprC ctx env target with
      | none => none
      | some tty =>
        match tty with
        | .tRecord rn =>
          match lookupRecordC ctx.records rn with
          | none => none
          | some rdef => lookupPairC rdef.fields fn
        | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tList _ => none | .tChoice _ => none
    | .eChoice cn vn args =>
      match lookupChoiceC ctx.choices cn with
      | none => none
      | some cdef =>
        match lookupVariantC cdef.variants vn with
        | none => none
        | some vdef =>
          match checkArgTypesC ctx env vdef.payload args with | false => none | true => some (.tChoice cn)
    | .eCall fn args =>
      match lookupFnSigC ctx.fnSigs fn with
      | none => none
      | some sig =>
        match checkArgTypesC ctx env sig.params args with | false => none | true => some sig.retType
    | .eReadLine => some .tText
    | .eReadSource => some .tText

  private def checkRecordFieldArgsC (ctx : CheckCtxC) (env : List (StrC × FTypeC)) :
      List (StrC × FTypeC) → List (StrC × ExprC) → Bool
    | [], [] => true
    | [], _ :: _ => false
    | _ :: _, [] => false
    | (fn1, ft1) :: rrest, (fn2, fe2) :: arest =>
      match listCharBeq fn1 fn2 with
      | false => false
      | true =>
        match checkExprC ctx env fe2 with
        | none => false
        | some aty => match ftypeBeqC ft1 aty with | false => false | true => checkRecordFieldArgsC ctx env rrest arest

  private def checkArgTypesC (ctx : CheckCtxC) (env : List (StrC × FTypeC)) :
      List (StrC × FTypeC) → List ExprC → Bool
    | [], [] => true
    | [], _ :: _ => false
    | _ :: _, [] => false
    | (_, pt) :: prest, e :: erest =>
      match checkExprC ctx env e with
      | none => false
      | some aty => match ftypeBeqC pt aty with | false => false | true => checkArgTypesC ctx env prest erest
end

private def bindVariantPayloadC (env : List (StrC × FTypeC)) :
    List StrC → List (StrC × FTypeC) → Option (List (StrC × FTypeC))
  | [], [] => some env
  | [], _ :: _ => none
  | _ :: _, [] => none
  | b :: bs, (_, ty) :: ps =>
    match lookupPairC env b with
    | some _ => none
    | none => bindVariantPayloadC ((b, ty) :: env) bs ps

mutual
  private def checkStmtC (ctx : CheckCtxC) (env : List (StrC × FTypeC)) :
      StmtC → Option (List (StrC × FTypeC) × Bool)
    | .sLet v e =>
      match lookupPairC env v with
      | some _ => none
      | none => match checkExprC ctx env e with | none => none | some ty => some ((v, ty) :: env, false)
    | .sSet v e =>
      match lookupPairC env v with
      | none => none
      | some exp =>
        match checkExprC ctx env e with
        | none => none
        | some act => match ftypeBeqC exp act with | false => none | true => some (env, false)
    | .sSay e =>
      match checkExprC ctx env e with | none => none | some _ => some (env, false)
    | .sReturn e =>
      match checkExprC ctx env e with
      | none => none
      | some act => match ftypeBeqC ctx.retType act with | false => none | true => some (env, true)
    | .sIf c tb eb =>
      match checkExprC ctx env c with
      | none => none
      | some cty =>
        match ftypeBeqC .tBool cty with
        | false => none
        | true =>
          match checkStmtsC ctx env tb with
          | none => none
          | some (_, rt) =>
            match checkStmtsC ctx env eb with
            | none => none
            | some (_, re) => some (env, rt && re)
    | .sWhile c b =>
      match checkExprC ctx env c with
      | none => none
      | some cty =>
        match ftypeBeqC .tBool cty with
        | false => none
        | true =>
          match checkStmtsC ctx env b with
          | none => none
          | some _ => some (env, false)
    | .sCheck sc arms =>
      match checkExprC ctx env sc with
      | none => none
      | some sty =>
        match sty with
        | .tChoice cn =>
          match lookupChoiceC ctx.choices cn with
          | none => none
          | some cdef =>
            let anames := arms.map Prod.fst
            match checkUniqueChars anames [] && checkAllCovChars anames (cdef.variants.map VariantDefC.name) with
            | false => none
            | true =>
              match checkCheckArmsC ctx env cdef arms with
              | none => none
              | some ar => some (env, ar)
        | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tList _ => none | .tRecord _ => none

  private def checkStmtsC (ctx : CheckCtxC) (env : List (StrC × FTypeC)) :
      List StmtC → Option (List (StrC × FTypeC) × Bool)
    | [] => some (env, false)
    | s :: rest =>
      match checkStmtC ctx env s with
      | none => none
      | some (env', r1) =>
        match checkStmtsC ctx env' rest with
        | none => none
        | some (env'', r2) => some (env'', r1 || r2)

  private def checkCheckArmsC (ctx : CheckCtxC) (env : List (StrC × FTypeC)) (cdef : ChoiceDefC) :
      List (StrC × List StrC × List StmtC) → Option Bool
    | [] => some true
    | (vn, bs, bd) :: rest =>
      match lookupVariantC cdef.variants vn with
      | none => none
      | some vdef =>
        match checkUniqueChars bs [] with
        | false => none
        | true =>
          match bindVariantPayloadC env bs vdef.payload with
          | none => none
          | some env' =>
            match checkStmtsC ctx env' bd with
            | none => none
            | some (_, r1) =>
              match checkCheckArmsC ctx env cdef rest with
              | none => none
              | some r2 => some (r1 && r2)
end

private def checkFnDefC (recs : List RecordDefC) (chs : List ChoiceDefC) (sigs : List FnSigC) (f : FnDefC) : Bool :=
  match checkStmtsC ⟨recs, chs, sigs, f.retType⟩ f.params f.body with
  | none => false
  | some (_, didRet) => didRet

mutual
  private theorem checkExprC_sound (ctx : CheckCtxC) (env : List (StrC × FTypeC)) :
      ∀ e ty, checkExprC ctx env e = some ty →
        checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr e) = Except.ok (toFType ty)
    | .eCount _, ty, h => by cases h; rfl
    | .ePart _, ty, h => by cases h; rfl
    | .eRatio _, ty, h => by cases h; rfl
    | .eEmptyOne, ty, h => by cases h; rfl
    | .eBool _, ty, h => by cases h; rfl
    | .eText _, ty, h => by cases h; rfl
    | .eEmptyList _, ty, h => by cases h; rfl
    | .eReadLine, ty, h => by cases h; rfl
    | .eReadSource, ty, h => by cases h; rfl
    | .eVar n, ty, h => by
      change lookupPairC env n = some ty at h
      change (match lookupVarType (toTypedPairs env) (String.ofList n) with | some t => Except.ok t | none => _) = _
      rw [lookupVarType_map, h]; rfl
    | .eUn op a, ty, h => by
      change (match checkExprC ctx env a with | none => none | some t => checkUnOpC op t) = some ty at h
      cases ha : checkExprC ctx env a with
      | none => rw [ha] at h; cases h
      | some t =>
        rw [ha] at h; dsimp only at h
        change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr a) with | Except.error e => Except.error e | Except.ok x => checkUnOp op x) = _
        rw [checkExprC_sound ctx env a t ha]; dsimp only
        exact checkUnOpC_sound op t ty h
    | .eBin op l r, ty, h => by
      change (match checkExprC ctx env l with | none => none | some lt => match checkExprC ctx env r with | none => none | some rt => checkBinOpC op lt rt) = some ty at h
      cases hl : checkExprC ctx env l with
      | none => rw [hl] at h; cases h
      | some lt =>
        rw [hl] at h; dsimp only at h
        cases hr : checkExprC ctx env r with
        | none => rw [hr] at h; cases h
        | some rt =>
          rw [hr] at h; dsimp only at h
          change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr l) with | Except.error e => Except.error e | Except.ok a => match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr r) with | Except.error e => Except.error e | Except.ok b => checkBinOp op a b) = _
          rw [checkExprC_sound ctx env l lt hl, checkExprC_sound ctx env r rt hr]; dsimp only
          exact checkBinOpC_sound op lt rt ty h
    | .eListSet xs pos v, ty, h => by
      change (match checkExprC ctx env xs with | none => none | some xsty => match xsty with | .tList inner => (match checkExprC ctx env pos with | none => none | some pty => match ftypeBeqC .tCount pty with | false => none | true => match checkExprC ctx env v with | none => none | some vty => match ftypeBeqC inner vty with | false => none | true => some (.tList inner)) | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tRecord _ => none | .tChoice _ => none) = some ty at h
      cases hxs : checkExprC ctx env xs with
      | none => rw [hxs] at h; cases h
      | some xsty =>
        rw [hxs] at h; dsimp only at h
        cases xsty with
        | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
        | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
        | tList inner =>
          dsimp only at h
          cases hp : checkExprC ctx env pos with
          | none => rw [hp] at h; cases h
          | some pty =>
            rw [hp] at h; dsimp only at h
            cases hbp : ftypeBeqC .tCount pty with
            | false => rw [hbp] at h; cases h
            | true =>
              rw [hbp] at h; dsimp only at h
              cases hv : checkExprC ctx env v with
              | none => rw [hv] at h; cases h
              | some vty =>
                rw [hv] at h; dsimp only at h
                cases hbv : ftypeBeqC inner vty with
                | false => rw [hbv] at h; cases h
                | true =>
                  rw [hbv] at h; cases h
                  change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr xs) with | Except.error e => Except.error e | Except.ok x => match x with | FType.tList i => (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr pos) with | Except.error e => Except.error e | Except.ok pt => match expectTy "list_set index" FType.tCount pt with | Except.error e => Except.error e | Except.ok () => match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr v) with | Except.error e => Except.error e | Except.ok vt => match expectTy "list_set value" i vt with | Except.error e => Except.error e | Except.ok () => Except.ok (FType.tList i)) | FType.tCount => _ | FType.tPart => _ | FType.tRatio => _ | FType.tScalar => _ | FType.tBool => _ | FType.tText => _ | FType.tRecord _ => _ | FType.tChoice _ => _) = _
                  rw [checkExprC_sound ctx env xs (.tList inner) hxs]; dsimp only [toFType]
                  rw [checkExprC_sound ctx env pos pty hp]; dsimp only
                  rw [expectTy_c _ pty hbp]; dsimp only
                  rw [checkExprC_sound ctx env v vty hv]; dsimp only
                  rw [expectTy_of_ftypeBeqC _ inner vty hbv]; all_goals rfl
    | .eTextSlice t s l, ty, h => by
      change (match checkExprC ctx env t with | none => none | some tty => match ftypeBeqC .tText tty with | false => none | true => match checkExprC ctx env s with | none => none | some sty => match ftypeBeqC .tCount sty with | false => none | true => match checkExprC ctx env l with | none => none | some lty => match ftypeBeqC .tCount lty with | false => none | true => some .tText) = some ty at h
      cases ht : checkExprC ctx env t with
      | none => rw [ht] at h; cases h
      | some tty =>
        rw [ht] at h; dsimp only at h
        cases hbt : ftypeBeqC .tText tty with
        | false => rw [hbt] at h; cases h
        | true =>
          rw [hbt] at h; dsimp only at h
          cases hs : checkExprC ctx env s with
          | none => rw [hs] at h; cases h
          | some sty =>
            rw [hs] at h; dsimp only at h
            cases hbs : ftypeBeqC .tCount sty with
            | false => rw [hbs] at h; cases h
            | true =>
              rw [hbs] at h; dsimp only at h
              cases hl : checkExprC ctx env l with
              | none => rw [hl] at h; cases h
              | some lty =>
                rw [hl] at h; dsimp only at h
                cases hbl : ftypeBeqC .tCount lty with
                | false => rw [hbl] at h; cases h
                | true =>
                  rw [hbl] at h; cases h
                  change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr t) with | Except.error e => Except.error e | Except.ok tt => match expectTy "text_slice" FType.tText tt with | Except.error e => Except.error e | Except.ok () => match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr s) with | Except.error e => Except.error e | Except.ok st => match expectTy "text_slice start" FType.tCount st with | Except.error e => Except.error e | Except.ok () => match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr l) with | Except.error e => Except.error e | Except.ok lt => match expectTy "text_slice length" FType.tCount lt with | Except.error e => Except.error e | Except.ok () => Except.ok FType.tText) = _
                  rw [checkExprC_sound ctx env t tty ht]; dsimp only
                  rw [expectTy_t _ tty hbt]; dsimp only
                  rw [checkExprC_sound ctx env s sty hs]; dsimp only
                  rw [expectTy_c _ sty hbs]; dsimp only
                  rw [checkExprC_sound ctx env l lty hl]; dsimp only
                  rw [expectTy_c _ lty hbl]; rfl
    | .eRecord rn fs, ty, h => by
      change (match lookupRecordC ctx.records rn with | none => none | some rdef => match checkRecordFieldArgsC ctx env rdef.fields fs with | false => none | true => some (.tRecord rn)) = some ty at h
      cases hlk : lookupRecordC ctx.records rn with
      | none => rw [hlk] at h; cases h
      | some rdef =>
        rw [hlk] at h; dsimp only at h
        cases hfs : checkRecordFieldArgsC ctx env rdef.fields fs with
        | false => rw [hfs] at h; cases h
        | true =>
          rw [hfs] at h; cases h
          change (match lookupRecord (ctx.records.map toRecordDef) (String.ofList rn) with | none => _ | some rd => match checkRecordFieldArgs (toCheckCtx ctx) (toTypedPairs env) (String.ofList rn) rd.fields (toFieldExprs fs) with | Except.error e => Except.error e | Except.ok () => Except.ok (FType.tRecord (String.ofList rn))) = _
          rw [lookupRecord_map, hlk]; dsimp only [Option.map, toRecordDef]
          rw [checkRecordFieldArgsC_sound ctx env (String.ofList rn) rdef.fields fs hfs]; all_goals rfl
    | .eField target fn, ty, h => by
      change (match checkExprC ctx env target with | none => none | some tty => match tty with | .tRecord rn => (match lookupRecordC ctx.records rn with | none => none | some rdef => lookupPairC rdef.fields fn) | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tList _ => none | .tChoice _ => none) = some ty at h
      cases ht : checkExprC ctx env target with
      | none => rw [ht] at h; cases h
      | some tty =>
        rw [ht] at h; dsimp only at h
        cases tty with
        | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
        | tBool => cases h | tText => cases h | tList _ => cases h | tChoice _ => cases h
        | tRecord rn =>
          dsimp only at h
          cases hlk : lookupRecordC ctx.records rn with
          | none => rw [hlk] at h; cases h
          | some rdef =>
            rw [hlk] at h; dsimp only at h
            change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr target) with | Except.error e => Except.error e | Except.ok x => match x with | FType.tRecord r => (match lookupRecord (ctx.records.map toRecordDef) r with | none => _ | some rd => match lookupFieldType rd.fields (String.ofList fn) with | some ft => Except.ok ft | none => _) | FType.tCount => _ | FType.tPart => _ | FType.tRatio => _ | FType.tScalar => _ | FType.tBool => _ | FType.tText => _ | FType.tList _ => _ | FType.tChoice _ => _) = _
            rw [checkExprC_sound ctx env target (.tRecord rn) ht]; dsimp only [toFType]
            rw [lookupRecord_map, hlk]; dsimp only [Option.map, toRecordDef]
            rw [lookupFieldType_map, h]; all_goals rfl
    | .eChoice cn vn args, ty, h => by
      change (match lookupChoiceC ctx.choices cn with | none => none | some cdef => match lookupVariantC cdef.variants vn with | none => none | some vdef => match checkArgTypesC ctx env vdef.payload args with | false => none | true => some (.tChoice cn)) = some ty at h
      cases hc : lookupChoiceC ctx.choices cn with
      | none => rw [hc] at h; cases h
      | some cdef =>
        rw [hc] at h; dsimp only at h
        cases hv : lookupVariantC cdef.variants vn with
        | none => rw [hv] at h; cases h
        | some vdef =>
          rw [hv] at h; dsimp only at h
          cases ha : checkArgTypesC ctx env vdef.payload args with
          | false => rw [ha] at h; cases h
          | true =>
            rw [ha] at h; cases h
            change (match lookupChoice (ctx.choices.map toChoiceDef) (String.ofList cn) with | none => _ | some cd => match lookupVariant cd.variants (String.ofList vn) with | none => _ | some vd => match checkArgTypes (toCheckCtx ctx) (toTypedPairs env) (strApp (String.ofList cn) (strApp "." (String.ofList vn))) vd.payload (toExprList args) with | Except.error e => Except.error e | Except.ok () => Except.ok (FType.tChoice (String.ofList cn))) = _
            rw [lookupChoice_map, hc]; dsimp only [Option.map, toChoiceDef]
            rw [lookupVariant_map, hv]; dsimp only [Option.map, toVariantDef]
            rw [checkArgTypesC_sound ctx env _ vdef.payload args ha]; all_goals rfl
    | .eCall fn args, ty, h => by
      change (match lookupFnSigC ctx.fnSigs fn with | none => none | some sig => match checkArgTypesC ctx env sig.params args with | false => none | true => some sig.retType) = some ty at h
      cases hf : lookupFnSigC ctx.fnSigs fn with
      | none => rw [hf] at h; cases h
      | some sig =>
        rw [hf] at h; dsimp only at h
        cases ha : checkArgTypesC ctx env sig.params args with
        | false => rw [ha] at h; cases h
        | true =>
          rw [ha] at h; cases h
          change (match lookupFnSig (ctx.fnSigs.map toFnSig) (String.ofList fn) with | none => _ | some s => match checkArgTypes (toCheckCtx ctx) (toTypedPairs env) (String.ofList fn) s.params (toExprList args) with | Except.error e => Except.error e | Except.ok () => Except.ok s.retType) = _
          rw [lookupFnSig_map, hf]; dsimp only [Option.map, toFnSig]
          rw [checkArgTypesC_sound ctx env (String.ofList fn) sig.params args ha]; all_goals rfl

  private theorem checkRecordFieldArgsC_sound (ctx : CheckCtxC) (env : List (StrC × FTypeC)) (rname : String) :
      ∀ exp args, checkRecordFieldArgsC ctx env exp args = true →
        checkRecordFieldArgs (toCheckCtx ctx) (toTypedPairs env) rname (toTypedPairs exp) (toFieldExprs args) = Except.ok ()
    | [], [], _ => rfl
    | [], _ :: _, h => by cases h
    | _ :: _, [], h => by cases h
    | (fn1, ft1) :: rrest, (fn2, fe2) :: arest, h => by
      change (match listCharBeq fn1 fn2 with | false => false | true => match checkExprC ctx env fe2 with | none => false | some aty => match ftypeBeqC ft1 aty with | false => false | true => checkRecordFieldArgsC ctx env rrest arest) = true at h
      cases hfn : listCharBeq fn1 fn2 with
      | false => rw [hfn] at h; cases h
      | true =>
        rw [hfn] at h; dsimp only at h
        cases he : checkExprC ctx env fe2 with
        | none => rw [he] at h; cases h
        | some aty =>
          rw [he] at h; dsimp only at h
          cases hbt : ftypeBeqC ft1 aty with
          | false => rw [hbt] at h; cases h
          | true =>
            rw [hbt] at h; dsimp only at h
            change (if strEq (String.ofList fn1) (String.ofList fn2) = true then match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr fe2) with | Except.error e => Except.error e | Except.ok a => match expectTy (strApp rname (strApp "." (String.ofList fn1))) (toFType ft1) a with | Except.error e => Except.error e | Except.ok () => checkRecordFieldArgs (toCheckCtx ctx) (toTypedPairs env) rname (toTypedPairs rrest) (toFieldExprs arest) else _) = _
            rw [strEq_ofList_eq, hfn]
            change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr fe2) with | Except.error e => Except.error e | Except.ok a => match expectTy (strApp rname (strApp "." (String.ofList fn1))) (toFType ft1) a with | Except.error e => Except.error e | Except.ok () => checkRecordFieldArgs (toCheckCtx ctx) (toTypedPairs env) rname (toTypedPairs rrest) (toFieldExprs arest)) = _
            rw [checkExprC_sound ctx env fe2 aty he]; dsimp only
            rw [expectTy_of_ftypeBeqC _ ft1 aty hbt]; dsimp only
            exact checkRecordFieldArgsC_sound ctx env rname rrest arest h

  private theorem checkArgTypesC_sound (ctx : CheckCtxC) (env : List (StrC × FTypeC)) (lbl : String) :
      ∀ exp args, checkArgTypesC ctx env exp args = true →
        checkArgTypes (toCheckCtx ctx) (toTypedPairs env) lbl (toTypedPairs exp) (toExprList args) = Except.ok ()
    | [], [], _ => rfl
    | [], _ :: _, h => by cases h
    | _ :: _, [], h => by cases h
    | (pn, pt) :: prest, e :: erest, h => by
      change (match checkExprC ctx env e with | none => false | some aty => match ftypeBeqC pt aty with | false => false | true => checkArgTypesC ctx env prest erest) = true at h
      cases he : checkExprC ctx env e with
      | none => rw [he] at h; cases h
      | some aty =>
        rw [he] at h; dsimp only at h
        cases hbt : ftypeBeqC pt aty with
        | false => rw [hbt] at h; cases h
        | true =>
          rw [hbt] at h; dsimp only at h
          change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr e) with | Except.error err => Except.error err | Except.ok a => match expectTy (strApp lbl (strApp " arg " (String.ofList pn))) (toFType pt) a with | Except.error err => Except.error err | Except.ok () => checkArgTypes (toCheckCtx ctx) (toTypedPairs env) lbl (toTypedPairs prest) (toExprList erest)) = _
          rw [checkExprC_sound ctx env e aty he]; dsimp only
          rw [expectTy_of_ftypeBeqC _ pt aty hbt]; dsimp only
          exact checkArgTypesC_sound ctx env lbl prest erest h
end

private theorem bindVariantPayloadC_sound : ∀ env bs ps env',
    bindVariantPayloadC env bs ps = some env' →
    bindVariantPayload (toTypedPairs env) (bs.map String.ofList) (toTypedPairs ps) = Except.ok (toTypedPairs env')
  | env, [], [], env', h => by cases h; rfl
  | _, [], _ :: _, _, h => by cases h
  | _, _ :: _, [], _, h => by cases h
  | env, b :: bs, (_, ty) :: ps, env', h => by
    change (match lookupPairC env b with | some _ => none | none => bindVariantPayloadC ((b, ty) :: env) bs ps) = some env' at h
    cases hlk : lookupPairC env b with
    | some _ => rw [hlk] at h; cases h
    | none =>
      rw [hlk] at h; dsimp only at h
      change (match lookupVarType (toTypedPairs env) (String.ofList b) with | some _ => _ | none => bindVariantPayload ((String.ofList b, toFType ty) :: toTypedPairs env) (bs.map String.ofList) (toTypedPairs ps)) = _
      rw [lookupVarType_map, hlk]; dsimp only [Option.map]
      exact bindVariantPayloadC_sound ((b, ty) :: env) bs ps env' h

mutual
  private theorem checkStmtC_sound (ctx : CheckCtxC) (env : List (StrC × FTypeC)) :
      ∀ s env' r, checkStmtC ctx env s = some (env', r) →
        checkStmt (toCheckCtx ctx) (toTypedPairs env) (toStmt s) = Except.ok (toTypedPairs env', r)
    | .sLet v e, env', r, h => by
      change (match lookupPairC env v with | some _ => none | none => match checkExprC ctx env e with | none => none | some ty => some ((v, ty) :: env, false)) = some (env', r) at h
      cases hlk : lookupPairC env v with
      | some _ => rw [hlk] at h; cases h
      | none =>
        rw [hlk] at h; dsimp only at h
        cases he : checkExprC ctx env e with
        | none => rw [he] at h; cases h
        | some ty =>
          rw [he] at h; cases h
          change (match lookupVarType (toTypedPairs env) (String.ofList v) with | some _ => _ | none => match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr e) with | Except.error err => Except.error err | Except.ok t => Except.ok ((String.ofList v, t) :: toTypedPairs env, false)) = _
          rw [lookupVarType_map, hlk]
          rw [checkExprC_sound ctx env e ty he]; all_goals rfl
    | .sSet v e, env', r, h => by
      change (match lookupPairC env v with | none => none | some exp => match checkExprC ctx env e with | none => none | some act => match ftypeBeqC exp act with | false => none | true => some (env, false)) = some (env', r) at h
      cases hlk : lookupPairC env v with
      | none => rw [hlk] at h; cases h
      | some exp =>
        rw [hlk] at h; dsimp only at h
        cases he : checkExprC ctx env e with
        | none => rw [he] at h; cases h
        | some act =>
          rw [he] at h; dsimp only at h
          cases hbt : ftypeBeqC exp act with
          | false => rw [hbt] at h; cases h
          | true =>
            rw [hbt] at h; cases h
            change (match lookupVarType (toTypedPairs env) (String.ofList v) with | none => _ | some e0 => match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr e) with | Except.error err => Except.error err | Except.ok a0 => match expectTy (strApp "Set " (String.ofList v)) e0 a0 with | Except.error err => Except.error err | Except.ok () => Except.ok (toTypedPairs env, false)) = _
            rw [lookupVarType_map, hlk]; dsimp only [Option.map]
            rw [checkExprC_sound ctx env e act he]; dsimp only
            rw [expectTy_of_ftypeBeqC _ exp act hbt]; all_goals rfl
    | .sSay e, env', r, h => by
      change (match checkExprC ctx env e with | none => none | some _ => some (env, false)) = some (env', r) at h
      cases he : checkExprC ctx env e with
      | none => rw [he] at h; cases h
      | some ty =>
        rw [he] at h; cases h
        change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr e) with | Except.error err => Except.error err | Except.ok _ => Except.ok (toTypedPairs env, false)) = _
        rw [checkExprC_sound ctx env e ty he]; all_goals rfl
    | .sReturn e, env', r, h => by
      change (match checkExprC ctx env e with | none => none | some act => match ftypeBeqC ctx.retType act with | false => none | true => some (env, true)) = some (env', r) at h
      cases he : checkExprC ctx env e with
      | none => rw [he] at h; cases h
      | some act =>
        rw [he] at h; dsimp only at h
        cases hbt : ftypeBeqC ctx.retType act with
        | false => rw [hbt] at h; cases h
        | true =>
          rw [hbt] at h; cases h
          change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr e) with | Except.error err => Except.error err | Except.ok a0 => match expectTy "Give back" (toFType ctx.retType) a0 with | Except.error err => Except.error err | Except.ok () => Except.ok (toTypedPairs env, true)) = _
          rw [checkExprC_sound ctx env e act he]; dsimp only
          rw [expectTy_of_ftypeBeqC _ ctx.retType act hbt]
    | .sIf c tb eb, env', r, h => by
      change (match checkExprC ctx env c with | none => none | some cty => match ftypeBeqC .tBool cty with | false => none | true => match checkStmtsC ctx env tb with | none => none | some (_, rt) => match checkStmtsC ctx env eb with | none => none | some (_, re) => some (env, rt && re)) = some (env', r) at h
      cases hc : checkExprC ctx env c with
      | none => rw [hc] at h; cases h
      | some cty =>
        rw [hc] at h; dsimp only at h
        cases hbc : ftypeBeqC .tBool cty with
        | false => rw [hbc] at h; cases h
        | true =>
          rw [hbc] at h; dsimp only at h
          cases ht : checkStmtsC ctx env tb with
          | none => rw [ht] at h; cases h
          | some p1 =>
            cases p1 with | mk e1 rt =>
              rw [ht] at h; dsimp only at h
              cases he : checkStmtsC ctx env eb with
              | none => rw [he] at h; cases h
              | some p2 =>
                cases p2 with | mk e2 re =>
                  rw [he] at h; cases h
                  change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr c) with | Except.error err => Except.error err | Except.ok ct => match expectTy "If condition" FType.tBool ct with | Except.error err => Except.error err | Except.ok () => match checkStmts (toCheckCtx ctx) (toTypedPairs env) (toStmts tb) with | Except.error err => Except.error err | Except.ok (_, r1) => match checkStmts (toCheckCtx ctx) (toTypedPairs env) (toStmts eb) with | Except.error err => Except.error err | Except.ok (_, r2) => Except.ok (toTypedPairs env, r1 && r2)) = _
                  rw [checkExprC_sound ctx env c cty hc]; dsimp only
                  rw [expectTy_b _ cty hbc]; dsimp only
                  rw [checkStmtsC_sound ctx env tb e1 rt ht]; dsimp only
                  rw [checkStmtsC_sound ctx env eb e2 re he]
    | .sWhile c b, env', r, h => by
      change (match checkExprC ctx env c with | none => none | some cty => match ftypeBeqC .tBool cty with | false => none | true => match checkStmtsC ctx env b with | none => none | some _ => some (env, false)) = some (env', r) at h
      cases hc : checkExprC ctx env c with
      | none => rw [hc] at h; cases h
      | some cty =>
        rw [hc] at h; dsimp only at h
        cases hbc : ftypeBeqC .tBool cty with
        | false => rw [hbc] at h; cases h
        | true =>
          rw [hbc] at h; dsimp only at h
          cases hb : checkStmtsC ctx env b with
          | none => rw [hb] at h; cases h
          | some p1 =>
            cases p1 with | mk e1 r1 =>
              rw [hb] at h; cases h
              change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr c) with | Except.error err => Except.error err | Except.ok ct => match expectTy "While condition" FType.tBool ct with | Except.error err => Except.error err | Except.ok () => match checkStmts (toCheckCtx ctx) (toTypedPairs env) (toStmts b) with | Except.error err => Except.error err | Except.ok _ => Except.ok (toTypedPairs env, false)) = _
              rw [checkExprC_sound ctx env c cty hc]; dsimp only
              rw [expectTy_b _ cty hbc]; dsimp only
              rw [checkStmtsC_sound ctx env b e1 r1 hb]
    | .sCheck sc arms, env', r, h => by
      change (match checkExprC ctx env sc with | none => none | some sty => match sty with | .tChoice cn => (match lookupChoiceC ctx.choices cn with | none => none | some cdef => match checkUniqueChars (arms.map Prod.fst) [] && checkAllCovChars (arms.map Prod.fst) (cdef.variants.map VariantDefC.name) with | false => none | true => match checkCheckArmsC ctx env cdef arms with | none => none | some ar => some (env, ar)) | .tCount => none | .tPart => none | .tRatio => none | .tScalar => none | .tBool => none | .tText => none | .tList _ => none | .tRecord _ => none) = some (env', r) at h
      cases hsc : checkExprC ctx env sc with
      | none => rw [hsc] at h; cases h
      | some sty =>
        rw [hsc] at h; dsimp only at h
        cases sty with
        | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
        | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h
        | tChoice cn =>
          dsimp only at h
          cases hc : lookupChoiceC ctx.choices cn with
          | none => rw [hc] at h; cases h
          | some cdef =>
            rw [hc] at h; dsimp only at h
            cases huc : (checkUniqueChars (arms.map Prod.fst) [] && checkAllCovChars (arms.map Prod.fst) (cdef.variants.map VariantDefC.name)) with
            | false => rw [huc] at h; cases h
            | true =>
              rw [huc] at h; dsimp only at h
              have hp := and_true_of_bool huc
              cases ha : checkCheckArmsC ctx env cdef arms with
              | none => rw [ha] at h; cases h
              | some ar =>
                rw [ha] at h; cases h
                change (match checkExpr (toCheckCtx ctx) (toTypedPairs env) (toExpr sc) with | Except.error err => Except.error err | Except.ok x => match x with | FType.tChoice c => (match lookupChoice (ctx.choices.map toChoiceDef) c with | none => _ | some cd => match checkUniqueNames "When arm" ((toCheckArms arms).map Prod.fst) [] with | Except.error err => Except.error err | Except.ok () => match checkAllVariantsCovered c ((toCheckArms arms).map Prod.fst) cd.variants with | Except.error err => Except.error err | Except.ok () => match checkCheckArms (toCheckCtx ctx) (toTypedPairs env) cd (toCheckArms arms) with | Except.error err => Except.error err | Except.ok a0 => Except.ok (toTypedPairs env, a0)) | FType.tCount => _ | FType.tPart => _ | FType.tRatio => _ | FType.tScalar => _ | FType.tBool => _ | FType.tText => _ | FType.tList _ => _ | FType.tRecord _ => _) = _
                rw [checkExprC_sound ctx env sc (.tChoice cn) hsc]; dsimp only [toFType]
                rw [lookupChoice_map, hc]; dsimp only [Option.map, toChoiceDef]
                rw [map_fst_toCheckArms]
                have hu' : checkUniqueNames "When arm" ((arms.map Prod.fst).map String.ofList) [] = Except.ok () :=
                  checkUniqueNames_ofList "When arm" (arms.map Prod.fst) [] hp.1
                rw [hu']; dsimp only
                have hcov := checkAllVariantsCovered_ofList (String.ofList cn) (arms.map Prod.fst) (cdef.variants.map toVariantDef) (cdef.variants.map VariantDefC.name) (map_name_toVariants cdef.variants) hp.2
                rw [hcov]; dsimp only
                have hca := checkCheckArmsC_sound ctx env cdef arms r ha
                unfold toChoiceDef at hca
                rw [hca]; all_goals rfl

  private theorem checkStmtsC_sound (ctx : CheckCtxC) (env : List (StrC × FTypeC)) :
      ∀ ss env' r, checkStmtsC ctx env ss = some (env', r) →
        checkStmts (toCheckCtx ctx) (toTypedPairs env) (toStmts ss) = Except.ok (toTypedPairs env', r)
    | [], env', r, h => by cases h; rfl
    | s :: rest, env', r, h => by
      change (match checkStmtC ctx env s with | none => none | some (e1, r1) => match checkStmtsC ctx e1 rest with | none => none | some (e2, r2) => some (e2, r1 || r2)) = some (env', r) at h
      cases hs : checkStmtC ctx env s with
      | none => rw [hs] at h; cases h
      | some p1 =>
        cases p1 with | mk e1 r1 =>
          rw [hs] at h; dsimp only at h
          cases hr : checkStmtsC ctx e1 rest with
          | none => rw [hr] at h; cases h
          | some p2 =>
            cases p2 with | mk e2 r2 =>
              rw [hr] at h; cases h
              change (match checkStmt (toCheckCtx ctx) (toTypedPairs env) (toStmt s) with | Except.error err => Except.error err | Except.ok (ea, ra) => match checkStmts (toCheckCtx ctx) ea (toStmts rest) with | Except.error err => Except.error err | Except.ok (eb, rb) => Except.ok (eb, ra || rb)) = _
              rw [checkStmtC_sound ctx env s e1 r1 hs]; dsimp only
              rw [checkStmtsC_sound ctx e1 rest env' r2 hr]; all_goals rfl

  private theorem checkCheckArmsC_sound (ctx : CheckCtxC) (env : List (StrC × FTypeC)) (cdef : ChoiceDefC) :
      ∀ arms r, checkCheckArmsC ctx env cdef arms = some r →
        checkCheckArms (toCheckCtx ctx) (toTypedPairs env) (toChoiceDef cdef) (toCheckArms arms) = Except.ok r
    | [], r, h => by cases h; rfl
    | (vn, bs, bd) :: rest, r, h => by
      change (match lookupVariantC cdef.variants vn with | none => none | some vdef => match checkUniqueChars bs [] with | false => none | true => match bindVariantPayloadC env bs vdef.payload with | none => none | some env' => match checkStmtsC ctx env' bd with | none => none | some (_, r1) => match checkCheckArmsC ctx env cdef rest with | none => none | some r2 => some (r1 && r2)) = some r at h
      cases hv : lookupVariantC cdef.variants vn with
      | none => rw [hv] at h; cases h
      | some vdef =>
        rw [hv] at h; dsimp only at h
        cases hu : checkUniqueChars bs [] with
        | false => rw [hu] at h; cases h
        | true =>
          rw [hu] at h; dsimp only at h
          cases hb : bindVariantPayloadC env bs vdef.payload with
          | none => rw [hb] at h; cases h
          | some env1 =>
            rw [hb] at h; dsimp only at h
            cases hbd : checkStmtsC ctx env1 bd with
            | none => rw [hbd] at h; cases h
            | some p1 =>
              cases p1 with | mk e2 r1 =>
                rw [hbd] at h; dsimp only at h
                cases hr : checkCheckArmsC ctx env cdef rest with
                | none => rw [hr] at h; cases h
                | some r2 =>
                  rw [hr] at h; cases h
                  change (match lookupVariant (cdef.variants.map toVariantDef) (String.ofList vn) with | none => _ | some vd => match checkUniqueNames "When binder" (bs.map String.ofList) [] with | Except.error err => Except.error err | Except.ok () => match bindVariantPayload (toTypedPairs env) (bs.map String.ofList) vd.payload with | Except.error err => Except.error err | Except.ok e1 => match checkStmts (toCheckCtx ctx) e1 (toStmts bd) with | Except.error err => Except.error err | Except.ok (_, ra) => match checkCheckArms (toCheckCtx ctx) (toTypedPairs env) (toChoiceDef cdef) (toCheckArms rest) with | Except.error err => Except.error err | Except.ok rb => Except.ok (ra && rb)) = _
                  rw [lookupVariant_map, hv]; dsimp only [Option.map, toVariantDef]
                  have hu' : checkUniqueNames "When binder" (bs.map String.ofList) [] = Except.ok () :=
                    checkUniqueNames_ofList "When binder" bs [] hu
                  rw [hu']; dsimp only
                  rw [bindVariantPayloadC_sound env bs vdef.payload env1 hb]; dsimp only
                  rw [checkStmtsC_sound ctx env1 bd e2 r1 hbd]; dsimp only
                  rw [checkCheckArmsC_sound ctx env cdef rest r2 hr]; all_goals rfl
end

private theorem checkFnDefC_sound (recs : List RecordDefC) (chs : List ChoiceDefC) (sigs : List FnSigC) (f : FnDefC)
    (h : checkFnDefC recs chs sigs f = true) :
    checkFnDef (recs.map toRecordDef) (chs.map toChoiceDef) (sigs.map toFnSig) (toFnDef f) = Except.ok () := by
  unfold checkFnDefC at h
  cases hs : checkStmtsC ⟨recs, chs, sigs, f.retType⟩ f.params f.body with
  | none => rw [hs] at h; cases h
  | some p =>
    cases p with | mk env1 didRet =>
      rw [hs] at h; dsimp only at h
      cases didRet with
      | false => cases h
      | true =>
        have hcs := checkStmtsC_sound ⟨recs, chs, sigs, f.retType⟩ f.params f.body env1 true hs
        unfold toCheckCtx at hcs
        unfold checkFnDef toFnDef; dsimp only
        rw [hcs]; rfl

/-! ### 3. Universal Bridge: `WellFormedProseProgram` -> `WellFormedVMProgram` (Zero Axioms) -/

private theorem or_true_elim {a b : Bool} (h : (a || b) = true) : a = true ∨ b = true := by
  cases a with
  | true => exact Or.inl rfl
  | false => exact Or.inr h

private theorem identCont_asciiNoSpace (c : Char) (h : isIdentContChar c = true) :
    IsAsciiChar c ∧ (c.val.toNat ≠ 32 ∧ c.val.toNat ≠ 10) := by
  unfold isIdentContChar isAlphaChar isDigitChar at h
  dsimp only at h
  have hge48 : 48 ≤ c.toNat ∧ c.toNat ≤ 122 := by
    cases or_true_elim h with
    | inl ha =>
      cases or_true_elim ha with
      | inl hlu =>
        cases or_true_elim hlu with
        | inl hu =>
          have hp := and_true_of_bool hu
          exact ⟨Nat.le_trans (by decide : 48 ≤ 65) (of_decide_eq_true hp.1),
                 Nat.le_trans (of_decide_eq_true hp.2) (by decide : 90 ≤ 122)⟩
        | inr hl =>
          have hp := and_true_of_bool hl
          exact ⟨Nat.le_trans (by decide : 48 ≤ 97) (of_decide_eq_true hp.1),
                 of_decide_eq_true hp.2⟩
      | inr h95 =>
        have heq : c.toNat = 95 := of_decide_eq_true h95
        rw [heq]; exact ⟨by decide, by decide⟩
    | inr hd =>
      have hp := and_true_of_bool hd
      exact ⟨of_decide_eq_true hp.1, Nat.le_trans (of_decide_eq_true hp.2) (by decide : 57 ≤ 122)⟩
  have h127 : c.val.toNat ≤ 127 := Nat.le_trans hge48.2 (by decide : 122 ≤ 127)
  have hne32 : c.val.toNat ≠ 32 := fun heq => by
    have hge : 48 ≤ c.val.toNat := hge48.1
    rw [heq] at hge; exact Nat.not_lt_of_ge hge (by decide : 32 < 48)
  have hne10 : c.val.toNat ≠ 10 := fun heq => by
    have hge : 48 ≤ c.val.toNat := hge48.1
    rw [heq] at hge; exact Nat.not_lt_of_ge hge (by decide : 10 < 48)
  exact ⟨h127, hne32, hne10⟩

private theorem alpha_asciiNoSpace (c : Char) (h : isAlphaChar c = true) :
    IsAsciiChar c ∧ (c.val.toNat ≠ 32 ∧ c.val.toNat ≠ 10) := by
  apply identCont_asciiNoSpace c
  unfold isIdentContChar; rw [h]; rfl

private theorem allAsciiNoSpace_of_identCont : ∀ cs, AllIdentContChars cs → AllAsciiNoSpace cs
  | [], _ => trivial
  | c :: cs, h =>
    let ha := identCont_asciiNoSpace c h.1
    ⟨ha.1, ha.2, allAsciiNoSpace_of_identCont cs h.2⟩

theorem isSafeWord_of_isUserIdent {s : String} (h : IsUserIdent s) : IsSafeWord s := by
  have hid : IsIdentChars (SFT.Host.Text.chars s) := h.1
  cases hcs : SFT.Host.Text.chars s with
  | nil => rw [hcs] at hid; exact False.elim hid
  | cons c rest =>
    rw [hcs] at hid
    refine ⟨c :: rest, (string_ofList_chars s).symm.trans (congrArg String.ofList hcs),
      (fun hn => by cases hn), ?_⟩
    have ha := alpha_asciiNoSpace c hid.1
    exact ⟨ha.1, ha.2, allAsciiNoSpace_of_identCont rest hid.2⟩

private theorem wellFormedInstrs_append : ∀ {a b : List Instr},
    WellFormedInstrs a → WellFormedInstrs b → WellFormedInstrs (a ++ b)
  | [], _, _, hb => hb
  | _ :: _, _, ha, hb => ⟨ha.1, wellFormedInstrs_append ha.2 hb⟩

private theorem allSafeWords_of_binders : ∀ {bs : List String},
    AllBindersWF bs → AllSafeWords bs
  | [], _ => trivial
  | _ :: _, h => ⟨isSafeWord_of_isUserIdent h.1, allSafeWords_of_binders h.2⟩

private theorem allSafeWords_of_fieldDecls : ∀ {fs : List (String × FType)},
    AllFieldDeclsWF fs → AllSafeWords (fs.map Prod.fst)
  | [], _ => trivial
  | (_, _) :: _, h => ⟨isSafeWord_of_isUserIdent h.1, allSafeWords_of_fieldDecls h.2.2⟩

private theorem allSafeWords_of_recFieldExprs : ∀ {fs : List (String × Expr)},
    WellFormedRecordFields fs → AllSafeWords (fs.map Prod.fst)
  | [], _ => trivial
  | (_, _) :: _, h => ⟨isSafeWord_of_isUserIdent h.1, allSafeWords_of_recFieldExprs h.2.2⟩

private theorem map_fst_unresolveTypedPairs : ∀ (fs : List (String × FType)),
    (unresolveTypedPairs fs).map Prod.fst = fs.map Prod.fst
  | [] => rfl
  | (_, _) :: rest => congrArg (List.cons _) (map_fst_unresolveTypedPairs rest)

private theorem map_fst_unresolveRecordFields : ∀ (fs : List (String × Expr)),
    (unresolveRecordFields fs).map Prod.fst = fs.map Prod.fst
  | [] => rfl
  | (_, _) :: rest => congrArg (List.cons _) (map_fst_unresolveRecordFields rest)

mutual
  private theorem compileExpr_wfVM : ∀ (e : Expr),
      WellFormedExpr (unresolveExpr e) → WellFormedInstrs (compileExpr e)
    | .eCount _, _ => ⟨trivial, trivial⟩
    | .ePart _, _ => ⟨trivial, trivial⟩
    | .eRatio _, _ => ⟨trivial, trivial⟩
    | .eEmptyOne, _ => ⟨trivial, trivial⟩
    | .eBool _, _ => ⟨trivial, trivial⟩
    | .eText _, _ => ⟨trivial, trivial⟩
    | .eEmptyList _, _ => ⟨trivial, trivial⟩
    | .eVar _, h => ⟨isSafeWord_of_isUserIdent h, trivial⟩
    | .eUn _ a, h => wellFormedInstrs_append (compileExpr_wfVM a h) ⟨trivial, trivial⟩
    | .eBin _ l r, h =>
      wellFormedInstrs_append (wellFormedInstrs_append (compileExpr_wfVM l h.1) (compileExpr_wfVM r h.2)) ⟨trivial, trivial⟩
    | .eListSet xs p v, h =>
      wellFormedInstrs_append (wellFormedInstrs_append (wellFormedInstrs_append (compileExpr_wfVM xs h.1) (compileExpr_wfVM p h.2.1)) (compileExpr_wfVM v h.2.2)) ⟨trivial, trivial⟩
    | .eTextSlice t s l, h =>
      wellFormedInstrs_append (wellFormedInstrs_append (wellFormedInstrs_append (compileExpr_wfVM t h.1) (compileExpr_wfVM s h.2.1)) (compileExpr_wfVM l h.2.2)) ⟨trivial, trivial⟩
    | .eRecord _ fs, h => by
      refine wellFormedInstrs_append (compileFieldExprs_wfVM fs h.2.2) ?_
      refine ⟨⟨isSafeWord_of_isUserIdent h.1, ?_⟩, trivial⟩
      rw [← map_fst_unresolveRecordFields fs]
      exact allSafeWords_of_recFieldExprs h.2.2
    | .eField t _, h =>
      wellFormedInstrs_append (compileExpr_wfVM t h.2) ⟨isSafeWord_of_isUserIdent h.1, trivial⟩
    | .eChoice _ _ args, h =>
      wellFormedInstrs_append (compileExprList_wfVM args h.2.2)
        ⟨⟨isSafeWord_of_isUserIdent h.1, isSafeWord_of_isUserIdent h.2.1⟩, trivial⟩
    | .eCall _ args, h =>
      wellFormedInstrs_append (compileExprList_wfVM args h.2)
        ⟨isSafeWord_of_isUserIdent h.1, trivial⟩
    | .eReadLine, _ => ⟨trivial, trivial⟩
    | .eReadSource, _ => ⟨trivial, trivial⟩

  private theorem compileFieldExprs_wfVM : ∀ (fs : List (String × Expr)),
      WellFormedRecordFields (unresolveRecordFields fs) → WellFormedInstrs (compileFieldExprs fs)
    | [], _ => trivial
    | (_, e) :: rest, h =>
      wellFormedInstrs_append (compileExpr_wfVM e h.2.1) (compileFieldExprs_wfVM rest h.2.2)

  private theorem compileExprList_wfVM : ∀ (es : List Expr),
      WellFormedExprList (unresolveExprList es) → WellFormedInstrs (compileExprList es)
    | [], _ => trivial
    | e :: rest, h =>
      wellFormedInstrs_append (compileExpr_wfVM e h.1) (compileExprList_wfVM rest h.2)
end

mutual
  private theorem compileStmt_wfVM : ∀ (s : Stmt),
      WellFormedStmt (unresolveStmt s) → WellFormedInstrs (compileStmt s)
    | .sLet _ e, h =>
      wellFormedInstrs_append (compileExpr_wfVM e h.2) ⟨isSafeWord_of_isUserIdent h.1, trivial⟩
    | .sSet _ e, h =>
      wellFormedInstrs_append (compileExpr_wfVM e h.2) ⟨isSafeWord_of_isUserIdent h.1, trivial⟩
    | .sSay e, h =>
      wellFormedInstrs_append (compileExpr_wfVM e h) ⟨trivial, trivial⟩
    | .sReturn e, h =>
      wellFormedInstrs_append (compileExpr_wfVM e h) ⟨trivial, trivial⟩
    | .sIf c tb eb, h =>
      wellFormedInstrs_append (compileExpr_wfVM c h.1)
        ⟨⟨compileStmts_wfVM tb h.2.1, compileStmts_wfVM eb h.2.2⟩, trivial⟩
    | .sWhile c b, h =>
      ⟨⟨compileExpr_wfVM c h.1, compileStmts_wfVM b h.2⟩, trivial⟩
    | .sCheck sc arms, h =>
      wellFormedInstrs_append (compileExpr_wfVM sc h.1)
        ⟨compileCheckArms_wfVM arms h.2, trivial⟩

  private theorem compileStmts_wfVM : ∀ (ss : List Stmt),
      WellFormedStmts (unresolveStmts ss) → WellFormedInstrs (compileStmts ss)
    | [], _ => trivial
    | s :: rest, h =>
      wellFormedInstrs_append (compileStmt_wfVM s h.1) (compileStmts_wfVM rest h.2)

  private theorem compileCheckArms_wfVM : ∀ (arms : List (String × List String × List Stmt)),
      WellFormedCheckArms (unresolveCheckArms arms) → WellFormedArms (compileCheckArms arms)
    | [], _ => trivial
    | (_, _, body) :: rest, h =>
      ⟨isSafeWord_of_isUserIdent h.1, allSafeWords_of_binders h.2.1,
       compileStmts_wfVM body h.2.2.1, compileCheckArms_wfVM rest h.2.2.2⟩
end

private theorem compileFns_wfVM : ∀ (fs : List FnDef),
    AllFnsWF (fs.map unresolveFnDef) → WellFormedVMFns (fs.map compileFn)
  | [], _ => trivial
  | f :: rest, h => by
    refine ⟨⟨isSafeWord_of_isUserIdent h.1.1, ?_, compileStmts_wfVM f.body h.1.2.2.2⟩,
      compileFns_wfVM rest h.2⟩
    change AllSafeWords (f.params.map Prod.fst)
    rw [← map_fst_unresolveTypedPairs f.params]
    exact allSafeWords_of_fieldDecls h.1.2.1

/-- **Universal Bridge Theorem (Zero Axioms)**:
    Every FoldProse program whose unresolved AST is well-formed (`WellFormedProseProgram`)
    compiles to a `WellFormedVMProgram` accepted by the universal `.sftbc` single-string codec. -/
theorem wellFormedVMProgram_of_wellFormedProse (p : Program)
    (hwf : WellFormedProseProgram (unresolveProgram p)) :
    WellFormedVMProgram (compileProgram p) :=
  compileFns_wfVM p.functions hwf.2.2

private theorem resolveFnDefs_cons {recs : List RecordDef} {chs : List ChoiceDef}
    {f f' : FnDef} {fs fs' : List FnDef}
    (hf : resolveFnDef recs chs f = Except.ok f')
    (hfs : resolveFnDefs recs chs fs = Except.ok fs') :
    resolveFnDefs recs chs (f :: fs) = Except.ok (f' :: fs') := by
  change (match resolveFnDef recs chs f with
    | Except.error e => Except.error e
    | Except.ok f1 => match resolveFnDefs recs chs fs with | Except.error e => Except.error e | Except.ok r => Except.ok (f1 :: r)) = _
  rw [hf, hfs]

private theorem checkFnDefs_cons {recs : List RecordDef} {chs : List ChoiceDef}
    {sigs : List FnSig} {f : FnDef} {fs : List FnDef}
    (hf : checkFnDef recs chs sigs f = Except.ok ())
    (hfs : checkFnDefs recs chs sigs fs = Except.ok ()) :
    checkFnDefs recs chs sigs (f :: fs) = Except.ok () := by
  change (match checkFnDef recs chs sigs f with
    | Except.error e => Except.error e
    | Except.ok () => checkFnDefs recs chs sigs fs) = _
  rw [hf, hfs]

private theorem normalizeProgram_of_parts (p : Program) (recs' : List RecordDef) (chs' : List ChoiceDef) (fns' : List FnDef)
    (h1 : checkUniqueNames "record" (p.records.map RecordDef.name) [] = Except.ok ())
    (h2 : checkUniqueNames "choice" (p.choices.map ChoiceDef.name) [] = Except.ok ())
    (h3 : checkDisjointNames (p.records.map RecordDef.name) (p.choices.map ChoiceDef.name) = Except.ok ())
    (h4 : checkUniqueNames "function" (p.functions.map FnDef.name) [] = Except.ok ())
    (h5 : resolveRecordDefs p.records p.choices p.records = Except.ok recs')
    (h6 : resolveChoiceDefs recs' p.choices p.choices = Except.ok chs')
    (h7 : resolveFnDefs recs' chs' p.functions = Except.ok fns') :
    normalizeProgram p = Except.ok ⟨recs', chs', fns'⟩ := by
  unfold normalizeProgram; dsimp only
  rw [h1]; dsimp only; rw [h2]; dsimp only; rw [h3]; dsimp only; rw [h4]; dsimp only
  rw [h5]; dsimp only; rw [h6]; dsimp only; rw [h7]

private theorem checkProgram_of_parts (p p' : Program) (rt : FType)
    (hn : normalizeProgram p = Except.ok p')
    (hm : lookupFnSig (programFnSigs p') "main" = some ⟨"main", [], rt⟩)
    (hf : checkFnDefs p'.records p'.choices (programFnSigs p') p'.functions = Except.ok ()) :
    checkProgram p = Except.ok p' := by
  unfold checkProgram; rw [hn]; dsimp only; rw [hm]; dsimp only; rw [hf]

/-! ### 4. Compact `List Char` Atom Tables & Self-Hosted Compiler AST -/

private def idCs_0 : List Char := ['F','i','e','l','d','D','e','c','l']
private def idCs_1 : List Char := ['n','a','m','e']
private def idCs_2 : List Char := ['t','y']
private def idCs_3 : List Char := ['F','T','y','p','e']
private def idCs_4 : List Char := ['R','e','c','o','r','d','D','e','f']
private def idCs_5 : List Char := ['f','i','e','l','d','s']
private def idCs_6 : List Char := ['V','a','r','i','a','n','t','D','e','f']
private def idCs_7 : List Char := ['p','a','y','l','o','a','d']
private def idCs_8 : List Char := ['C','h','o','i','c','e','D','e','f']
private def idCs_9 : List Char := ['v','a','r','i','a','n','t','s']
private def idCs_10 : List Char := ['F','i','e','l','d','E','x','p','r']
private def idCs_11 : List Char := ['v','a','l']
private def idCs_12 : List Char := ['E','x','p','r']
private def idCs_13 : List Char := ['C','h','e','c','k','A','r','m']
private def idCs_14 : List Char := ['v','a','r','i','a','n','t']
private def idCs_15 : List Char := ['b','i','n','d','e','r','s']
private def idCs_16 : List Char := ['b','o','d','y']
private def idCs_17 : List Char := ['S','t','m','t']
private def idCs_18 : List Char := ['F','n','D','e','f']
private def idCs_19 : List Char := ['p','a','r','a','m','s']
private def idCs_20 : List Char := ['r','e','t','_','t','y']
private def idCs_21 : List Char := ['P','r','o','g']
private def idCs_22 : List Char := ['r','e','c','o','r','d','s']
private def idCs_23 : List Char := ['c','h','o','i','c','e','s']
private def idCs_24 : List Char := ['f','u','n','c','t','i','o','n','s']
private def idCs_25 : List Char := ['E','n','v','E','n','t','r','y']
private def idCs_26 : List Char := ['C','h','e','c','k','C','t','x']
private def idCs_27 : List Char := ['T','o','k']
private def idCs_28 : List Char := ['T','W','o','r','d']
private def idCs_29 : List Char := ['t','e','x','t']
private def idCs_30 : List Char := ['T','C','o','u','n','t']
private def idCs_31 : List Char := ['T','T','e','x','t']
private def idCs_32 : List Char := ['T','D','o','t']
private def idCs_33 : List Char := ['T','C','o','m','m','a']
private def idCs_34 : List Char := ['T','L','P','a','r','e','n']
private def idCs_35 : List Char := ['T','R','P','a','r','e','n']
private def idCs_36 : List Char := ['T','A','p','o','s','S']
private def idCs_37 : List Char := ['L','e','x','R','e','s']
private def idCs_38 : List Char := ['L','e','x','O','k']
private def idCs_39 : List Char := ['t','o','k','s']
private def idCs_40 : List Char := ['L','e','x','E','r','r']
private def idCs_41 : List Char := ['m','s','g']
private def idCs_42 : List Char := ['T','y','C','o','u','n','t']
private def idCs_43 : List Char := ['T','y','P','a','r','t']
private def idCs_44 : List Char := ['T','y','R','a','t','i','o']
private def idCs_45 : List Char := ['T','y','S','c','a','l','a','r']
private def idCs_46 : List Char := ['T','y','B','o','o','l']
private def idCs_47 : List Char := ['T','y','T','e','x','t']
private def idCs_48 : List Char := ['T','y','L','i','s','t']
private def idCs_49 : List Char := ['i','n','n','e','r']
private def idCs_50 : List Char := ['T','y','R','e','c','o','r','d']
private def idCs_51 : List Char := ['T','y','C','h','o','i','c','e']
private def idCs_52 : List Char := ['E','C','o','u','n','t']
private def idCs_53 : List Char := ['E','P','a','r','t']
private def idCs_54 : List Char := ['E','R','a','t','i','o']
private def idCs_55 : List Char := ['E','E','m','p','t','y','O','n','e']
private def idCs_56 : List Char := ['E','B','o','o','l']
private def idCs_57 : List Char := ['E','T','e','x','t']
private def idCs_58 : List Char := ['E','E','m','p','t','y','L','i','s','t']
private def idCs_59 : List Char := ['e','l','e','m','_','t','y']
private def idCs_60 : List Char := ['E','V','a','r']
private def idCs_61 : List Char := ['E','U','n']
private def idCs_62 : List Char := ['o','p']
private def idCs_63 : List Char := ['a','r','g']
private def idCs_64 : List Char := ['E','B','i','n']
private def idCs_65 : List Char := ['l','h','s']
private def idCs_66 : List Char := ['r','h','s']
private def idCs_67 : List Char := ['E','L','i','s','t','S','e','t']
private def idCs_68 : List Char := ['x','s']
private def idCs_69 : List Char := ['p','o','s']
private def idCs_70 : List Char := ['E','T','e','x','t','S','l','i','c','e']
private def idCs_71 : List Char := ['t','x','t']
private def idCs_72 : List Char := ['s','t','a','r','t','_','p','o','s']
private def idCs_73 : List Char := ['l','e','n']
private def idCs_74 : List Char := ['E','R','e','c','o','r','d']
private def idCs_75 : List Char := ['r','n','a','m','e']
private def idCs_76 : List Char := ['E','F','i','e','l','d']
private def idCs_77 : List Char := ['t','a','r','g','e','t']
private def idCs_78 : List Char := ['f','n','a','m','e']
private def idCs_79 : List Char := ['E','C','h','o','i','c','e']
private def idCs_80 : List Char := ['c','n','a','m','e']
private def idCs_81 : List Char := ['v','n','a','m','e']
private def idCs_82 : List Char := ['a','r','g','s']
private def idCs_83 : List Char := ['E','C','a','l','l']
private def idCs_84 : List Char := ['E','R','e','a','d','L','i','n','e']
private def idCs_85 : List Char := ['E','R','e','a','d','S','o','u','r','c','e']
private def idCs_86 : List Char := ['S','L','e','t']
private def idCs_87 : List Char := ['S','S','e','t']
private def idCs_88 : List Char := ['S','S','a','y']
private def idCs_89 : List Char := ['S','R','e','t','u','r','n']
private def idCs_90 : List Char := ['S','I','f']
private def idCs_91 : List Char := ['c','o','n','d']
private def idCs_92 : List Char := ['t','h','e','n','_','b']
private def idCs_93 : List Char := ['e','l','s','e','_','b']
private def idCs_94 : List Char := ['S','W','h','i','l','e']
private def idCs_95 : List Char := ['S','C','h','e','c','k']
private def idCs_96 : List Char := ['s','c','r','u','t']
private def idCs_97 : List Char := ['a','r','m','s']
private def idCs_98 : List Char := ['R','e','s','t','R','e','s']
private def idCs_99 : List Char := ['R','e','s','t','O','k']
private def idCs_100 : List Char := ['r','e','s','t']
private def idCs_101 : List Char := ['R','e','s','t','E','r','r']
private def idCs_102 : List Char := ['I','d','e','n','t','R','e','s']
private def idCs_103 : List Char := ['I','d','e','n','t','O','k']
private def idCs_104 : List Char := ['I','d','e','n','t','E','r','r']
private def idCs_105 : List Char := ['C','o','u','n','t','R','e','s']
private def idCs_106 : List Char := ['C','o','u','n','t','O','k']
private def idCs_107 : List Char := ['C','o','u','n','t','E','r','r']
private def idCs_108 : List Char := ['T','y','p','e','R','e','s']
private def idCs_109 : List Char := ['T','y','p','e','O','k']
private def idCs_110 : List Char := ['T','y','p','e','E','r','r']
private def idCs_111 : List Char := ['E','x','p','r','R','e','s']
private def idCs_112 : List Char := ['E','x','p','r','O','k']
private def idCs_113 : List Char := ['e','x','p','r']
private def idCs_114 : List Char := ['E','x','p','r','E','r','r']
private def idCs_115 : List Char := ['E','x','p','r','L','i','s','t','R','e','s']
private def idCs_116 : List Char := ['E','x','p','r','L','i','s','t','O','k']
private def idCs_117 : List Char := ['e','x','p','r','s']
private def idCs_118 : List Char := ['E','x','p','r','L','i','s','t','E','r','r']
private def idCs_119 : List Char := ['F','i','e','l','d','E','x','p','r','L','i','s','t','R','e','s']
private def idCs_120 : List Char := ['F','i','e','l','d','E','x','p','r','L','i','s','t','O','k']
private def idCs_121 : List Char := ['F','i','e','l','d','E','x','p','r','L','i','s','t','E','r','r']
private def idCs_122 : List Char := ['S','t','m','t','R','e','s']
private def idCs_123 : List Char := ['S','t','m','t','O','k']
private def idCs_124 : List Char := ['s','t','m','t']
private def idCs_125 : List Char := ['S','t','m','t','E','r','r']
private def idCs_126 : List Char := ['S','t','m','t','L','i','s','t','R','e','s']
private def idCs_127 : List Char := ['S','t','m','t','L','i','s','t','O','k']
private def idCs_128 : List Char := ['s','t','m','t','s']
private def idCs_129 : List Char := ['S','t','m','t','L','i','s','t','E','r','r']
private def idCs_130 : List Char := ['A','r','m','L','i','s','t','R','e','s']
private def idCs_131 : List Char := ['A','r','m','L','i','s','t','O','k']
private def idCs_132 : List Char := ['A','r','m','L','i','s','t','E','r','r']
private def idCs_133 : List Char := ['S','t','r','L','i','s','t','R','e','s']
private def idCs_134 : List Char := ['S','t','r','L','i','s','t','O','k']
private def idCs_135 : List Char := ['s','t','r','s']
private def idCs_136 : List Char := ['S','t','r','L','i','s','t','E','r','r']
private def idCs_137 : List Char := ['F','i','e','l','d','D','e','c','l','L','i','s','t','R','e','s']
private def idCs_138 : List Char := ['F','i','e','l','d','D','e','c','l','L','i','s','t','O','k']
private def idCs_139 : List Char := ['d','e','c','l','s']
private def idCs_140 : List Char := ['F','i','e','l','d','D','e','c','l','L','i','s','t','E','r','r']
private def idCs_141 : List Char := ['V','a','r','i','a','n','t','L','i','s','t','R','e','s']
private def idCs_142 : List Char := ['V','a','r','i','a','n','t','L','i','s','t','O','k']
private def idCs_143 : List Char := ['V','a','r','i','a','n','t','L','i','s','t','E','r','r']
private def idCs_144 : List Char := ['P','r','o','g','R','e','s']
private def idCs_145 : List Char := ['P','r','o','g','O','k']
private def idCs_146 : List Char := ['p','r','o','g']
private def idCs_147 : List Char := ['P','r','o','g','E','r','r']
private def idCs_148 : List Char := ['O','p','t','R','e','c','o','r','d']
private def idCs_149 : List Char := ['S','o','m','e','R','e','c','o','r','d']
private def idCs_150 : List Char := ['r','e','c']
private def idCs_151 : List Char := ['N','o','R','e','c','o','r','d']
private def idCs_152 : List Char := ['O','p','t','C','h','o','i','c','e']
private def idCs_153 : List Char := ['S','o','m','e','C','h','o','i','c','e']
private def idCs_154 : List Char := ['c','h']
private def idCs_155 : List Char := ['N','o','C','h','o','i','c','e']
private def idCs_156 : List Char := ['O','p','t','V','a','r','i','a','n','t']
private def idCs_157 : List Char := ['S','o','m','e','V','a','r','i','a','n','t']
private def idCs_158 : List Char := ['v','r']
private def idCs_159 : List Char := ['N','o','V','a','r','i','a','n','t']
private def idCs_160 : List Char := ['O','p','t','F','n']
private def idCs_161 : List Char := ['S','o','m','e','F','n']
private def idCs_162 : List Char := ['f','n']
private def idCs_163 : List Char := ['N','o','F','n']
private def idCs_164 : List Char := ['O','p','t','T','y','p','e']
private def idCs_165 : List Char := ['S','o','m','e','T','y','p','e']
private def idCs_166 : List Char := ['N','o','T','y','p','e']
private def idCs_167 : List Char := ['U','n','i','t','R','e','s']
private def idCs_168 : List Char := ['U','n','i','t','O','k']
private def idCs_169 : List Char := ['U','n','i','t','E','r','r']
private def idCs_170 : List Char := ['T','y','R','e','s']
private def idCs_171 : List Char := ['T','y','O','k']
private def idCs_172 : List Char := ['T','y','E','r','r']
private def idCs_173 : List Char := ['F','i','e','l','d','D','e','c','l','s','R','e','s']
private def idCs_174 : List Char := ['F','i','e','l','d','D','e','c','l','s','O','k']
private def idCs_175 : List Char := ['F','i','e','l','d','D','e','c','l','s','E','r','r']
private def idCs_176 : List Char := ['R','e','c','s','R','e','s']
private def idCs_177 : List Char := ['R','e','c','s','O','k']
private def idCs_178 : List Char := ['r','e','c','s']
private def idCs_179 : List Char := ['R','e','c','s','E','r','r']
private def idCs_180 : List Char := ['V','a','r','s','R','e','s']
private def idCs_181 : List Char := ['V','a','r','s','O','k']
private def idCs_182 : List Char := ['v','a','r','s']
private def idCs_183 : List Char := ['V','a','r','s','E','r','r']
private def idCs_184 : List Char := ['C','h','o','i','c','e','s','R','e','s']
private def idCs_185 : List Char := ['C','h','o','i','c','e','s','O','k']
private def idCs_186 : List Char := ['C','h','o','i','c','e','s','E','r','r']
private def idCs_187 : List Char := ['N','o','r','m','E','x','p','r','R','e','s']
private def idCs_188 : List Char := ['N','o','r','m','E','x','p','r','O','k']
private def idCs_189 : List Char := ['N','o','r','m','E','x','p','r','E','r','r']
private def idCs_190 : List Char := ['N','o','r','m','E','x','p','r','L','i','s','t','R','e','s']
private def idCs_191 : List Char := ['N','o','r','m','E','x','p','r','L','i','s','t','O','k']
private def idCs_192 : List Char := ['N','o','r','m','E','x','p','r','L','i','s','t','E','r','r']
private def idCs_193 : List Char := ['N','o','r','m','F','i','e','l','d','E','x','p','r','s','R','e','s']
private def idCs_194 : List Char := ['N','o','r','m','F','i','e','l','d','E','x','p','r','s','O','k']
private def idCs_195 : List Char := ['N','o','r','m','F','i','e','l','d','E','x','p','r','s','E','r','r']
private def idCs_196 : List Char := ['N','o','r','m','S','t','m','t','R','e','s']
private def idCs_197 : List Char := ['N','o','r','m','S','t','m','t','O','k']
private def idCs_198 : List Char := ['N','o','r','m','S','t','m','t','E','r','r']
private def idCs_199 : List Char := ['N','o','r','m','S','t','m','t','s','R','e','s']
private def idCs_200 : List Char := ['N','o','r','m','S','t','m','t','s','O','k']
private def idCs_201 : List Char := ['N','o','r','m','S','t','m','t','s','E','r','r']
private def idCs_202 : List Char := ['N','o','r','m','A','r','m','s','R','e','s']
private def idCs_203 : List Char := ['N','o','r','m','A','r','m','s','O','k']
private def idCs_204 : List Char := ['N','o','r','m','A','r','m','s','E','r','r']
private def idCs_205 : List Char := ['N','o','r','m','F','n','R','e','s']
private def idCs_206 : List Char := ['N','o','r','m','F','n','O','k']
private def idCs_207 : List Char := ['N','o','r','m','F','n','E','r','r']
private def idCs_208 : List Char := ['N','o','r','m','F','n','s','R','e','s']
private def idCs_209 : List Char := ['N','o','r','m','F','n','s','O','k']
private def idCs_210 : List Char := ['f','n','s']
private def idCs_211 : List Char := ['N','o','r','m','F','n','s','E','r','r']
private def idCs_212 : List Char := ['C','h','e','c','k','S','t','m','t','R','e','s']
private def idCs_213 : List Char := ['C','h','e','c','k','S','t','m','t','O','k']
private def idCs_214 : List Char := ['e','n','v']
private def idCs_215 : List Char := ['d','i','d','_','r','e','t']
private def idCs_216 : List Char := ['C','h','e','c','k','S','t','m','t','E','r','r']
private def idCs_217 : List Char := ['B','o','o','l','R','e','s']
private def idCs_218 : List Char := ['B','o','o','l','O','k']
private def idCs_219 : List Char := ['f','l','a','g']
private def idCs_220 : List Char := ['B','o','o','l','E','r','r']
private def idCs_221 : List Char := ['i','s','_','s','p','a','c','e','_','b','y','t','e']
private def idCs_222 : List Char := ['b']
private def idCs_223 : List Char := ['i','s','_','d','i','g','i','t','_','b','y','t','e']
private def idCs_224 : List Char := ['i','s','_','a','l','p','h','a','_','b','y','t','e']
private def idCs_225 : List Char := ['u','p','p','e','r']
private def idCs_226 : List Char := ['l','o','w','e','r']
private def idCs_227 : List Char := ['i','s','_','w','o','r','d','_','b','y','t','e']
private def idCs_228 : List Char := ['l','e','x','_','s','o','u','r','c','e']
private def idCs_229 : List Char := ['s','r','c']
private def idCs_230 : List Char := ['a','c','c']
private def idCs_231 : List Char := ['i','n','_','c','m','t']
private def idCs_232 : List Char := ['c','b']
private def idCs_233 : List Char := ['p','1']
private def idCs_234 : List Char := ['b','1']
private def idCs_235 : List Char := ['p','a','r','t','s']
private def idCs_236 : List Char := ['s','e','g','_','s','t','a','r','t']
private def idCs_237 : List Char := ['c','l','o','s','e','d']
private def idCs_238 : List Char := ['s','b']
private def idCs_239 : List Char := ['n','p']
private def idCs_240 : List Char := ['e','b']
private def idCs_241 : List Char := ['l','i','t','_','t','x','t']
private def idCs_242 : List Char := ['n','u','m','_','v','a','l']
private def idCs_243 : List Char := ['r','e','a','d','i','n','g','_','n','u','m']
private def idCs_244 : List Char := ['d','b']
private def idCs_245 : List Char := ['m','a','y','b','e','_','d','o','t']
private def idCs_246 : List Char := ['a','f','t','e','r','_','d','o','t']
private def idCs_247 : List Char := ['f','r','a','c','_','b']
private def idCs_248 : List Char := ['s','t','a','r','t','_','p']
private def idCs_249 : List Char := ['r','e','a','d','i','n','g','_','w']
private def idCs_250 : List Char := ['w','b']
private def idCs_251 : List Char := ['w','l','e','n']
private def idCs_252 : List Char := ['w','o','r','d','_','t','x','t']
private def idCs_253 : List Char := ['t','o','k','_','i','s','_','w','o','r','d']
private def idCs_254 : List Char := ['t','o','k']
private def idCs_255 : List Char := ['s']
private def idCs_256 : List Char := ['v']
private def idCs_257 : List Char := ['e','x','p','e','c','t','_','w','o','r','d']
private def idCs_258 : List Char := ['h','d']
private def idCs_259 : List Char := ['e','x','p','e','c','t','_','d','o','t']
private def idCs_260 : List Char := ['e','x','p','e','c','t','_','r','p','a','r','e','n']
private def idCs_261 : List Char := ['e','x','p','e','c','t','_','i','d','e','n','t']
private def idCs_262 : List Char := ['e','x','p','e','c','t','_','c','o','u','n','t']
private def idCs_263 : List Char := ['p','a','r','s','e','_','t','y','p','e']
private def idCs_264 : List Char := ['i','d','r']
private def idCs_265 : List Char := ['w']
private def idCs_266 : List Char := ['r','1']
private def idCs_267 : List Char := ['e','m']
private def idCs_268 : List Char := ['t','a','i','l','1']
private def idCs_269 : List Char := ['i','n','n','e','r','_','r']
private def idCs_270 : List Char := ['e','m','2']
private def idCs_271 : List Char := ['i','n','n','e','r','_','t','y']
private def idCs_272 : List Char := ['t','a','i','l','2']
private def idCs_273 : List Char := ['u','n','a','r','y','_','t','a','g','_','o','f']
private def idCs_274 : List Char := ['u','n','a','r','y','_','n','e','e','d','s','_','o','f']
private def idCs_275 : List Char := ['m','u','l','_','t','a','g','_','o','f']
private def idCs_276 : List Char := ['a','d','d','_','t','a','g','_','o','f']
private def idCs_277 : List Char := ['c','m','p','_','t','a','g','_','o','f']
private def idCs_278 : List Char := ['p','e','e','k','_','w','o','r','d']
private def idCs_279 : List Char := ['p','a','r','s','e','_','e','x','p','r']
private def idCs_280 : List Char := ['p','a','r','s','e','_','o','r']
private def idCs_281 : List Char := ['r','0']
private def idCs_282 : List Char := ['p','a','r','s','e','_','a','n','d']
private def idCs_283 : List Char := ['l','h','s','_','i','n','i','t']
private def idCs_284 : List Char := ['r','e','s','t','_','i','n','i','t']
private def idCs_285 : List Char := ['c','u','r']
private def idCs_286 : List Char := ['k','e','e','p']
private def idCs_287 : List Char := ['p','a','r','s','e','_','c','m','p']
private def idCs_288 : List Char := ['p','a','r','s','e','_','a','d','d']
private def idCs_289 : List Char := ['t','a','g']
private def idCs_290 : List Char := ['p','a','r','s','e','_','m','u','l']
private def idCs_291 : List Char := ['p','a','r','s','e','_','u','n','a','r','y']
private def idCs_292 : List Char := ['a','f','t','e','r','_','o','p']
private def idCs_293 : List Char := ['r','o','f']
private def idCs_294 : List Char := ['a','f','t','e','r','_','o','f']
private def idCs_295 : List Char := ['r','a','r','g']
private def idCs_296 : List Char := ['a','r','g','_','e']
private def idCs_297 : List Char := ['r','a','r','g','2']
private def idCs_298 : List Char := ['e','m','3']
private def idCs_299 : List Char := ['a','r','g','_','e','2']
private def idCs_300 : List Char := ['t','a','i','l','3']
private def idCs_301 : List Char := ['p','a','r','s','e','_','p','o','s','t','f','i','x']
private def idCs_302 : List Char := ['p','a','r','s','e','_','a','t','o','m']
private def idCs_303 : List Char := ['b','a','s','e','_','i','n','i','t']
private def idCs_304 : List Char := ['b','a','s','e']
private def idCs_305 : List Char := ['f','i','d']
private def idCs_306 : List Char := ['p','a','r','s','e','_','a','n','d','_','e','x','p','r','_','l','i','s','t']
private def idCs_307 : List Char := ['r','e']
private def idCs_308 : List Char := ['e','v']
private def idCs_309 : List Char := ['n','w']
private def idCs_310 : List Char := ['p','a','r','s','e','_','r','e','c','o','r','d','_','a','r','g','s']
private def idCs_311 : List Char := ['f','n','r']
private def idCs_312 : List Char := ['e','r']
private def idCs_313 : List Char := ['r','2']
private def idCs_314 : List Char := ['f','e']
private def idCs_315 : List Char := ['n','x','t']
private def idCs_316 : List Char := ['r','3']
private def idCs_317 : List Char := ['n','x','t','2']
private def idCs_318 : List Char := ['w','2']
private def idCs_319 : List Char := ['v','2']
private def idCs_320 : List Char := ['s','2']
private def idCs_321 : List Char := ['c']
private def idCs_322 : List Char := ['r','p']
private def idCs_323 : List Char := ['p','a','r','s','e','_','w','o','r','d','_','a','t','o','m']
private def idCs_324 : List Char := ['c','1','r']
private def idCs_325 : List Char := ['c','1']
private def idCs_326 : List Char := ['o','v']
private def idCs_327 : List Char := ['c','2','r']
private def idCs_328 : List Char := ['c','2']
private def idCs_329 : List Char := ['p','v','a','l']
private def idCs_330 : List Char := ['r','v','a','l']
private def idCs_331 : List Char := ['r','l']
private def idCs_332 : List Char := ['t','r']
private def idCs_333 : List Char := ['e','t','y']
private def idCs_334 : List Char := ['r','n']
private def idCs_335 : List Char := ['r','w']
private def idCs_336 : List Char := ['f','a','r']
private def idCs_337 : List Char := ['e','m','4']
private def idCs_338 : List Char := ['f','a','r','g','s']
private def idCs_339 : List Char := ['r','4']
private def idCs_340 : List Char := ['c','r']
private def idCs_341 : List Char := ['a','l','r']
private def idCs_342 : List Char := ['s','r']
private def idCs_343 : List Char := ['s','m','a','l','l','_','e']
private def idCs_344 : List Char := ['r','f']
private def idCs_345 : List Char := ['l','r']
private def idCs_346 : List Char := ['l','a','r','g','e','_','e']
private def idCs_347 : List Char := ['p','a','r','s','e','_','p','r','e','f','i','x','_','b','i','n']
private def idCs_348 : List Char := ['e','1','r']
private def idCs_349 : List Char := ['e','m','1']
private def idCs_350 : List Char := ['e','1']
private def idCs_351 : List Char := ['r','f','r']
private def idCs_352 : List Char := ['e','2','r']
private def idCs_353 : List Char := ['e','2']
private def idCs_354 : List Char := ['r','f','o','r']
private def idCs_355 : List Char := ['e','3','r']
private def idCs_356 : List Char := ['e','m','5']
private def idCs_357 : List Char := ['e','3']
private def idCs_358 : List Char := ['r','5']
private def idCs_359 : List Char := ['p','r']
private def idCs_360 : List Char := ['p','o','s','_','e']
private def idCs_361 : List Char := ['x','s','r']
private def idCs_362 : List Char := ['x','s','_','e']
private def idCs_363 : List Char := ['r','a','t']
private def idCs_364 : List Char := ['r','t','o']
private def idCs_365 : List Char := ['v','a','l','_','e']
private def idCs_366 : List Char := ['m','i','d','_','k','w']
private def idCs_367 : List Char := ['r','m','i','d']
private def idCs_368 : List Char := ['p','a','r','s','e','_','b','i','n','d','e','r','s']
private def idCs_369 : List Char := ['b','n','a','m','e']
private def idCs_370 : List Char := ['p','a','r','s','e','_','s','t','m','t','s']
private def idCs_371 : List Char := ['p','a','r','s','e','_','s','t','m','t']
private def idCs_372 : List Char := ['s','t']
private def idCs_373 : List Char := ['p','a','r','s','e','_','c','h','e','c','k','_','a','r','m','s']
private def idCs_374 : List Char := ['h','1']
private def idCs_375 : List Char := ['b','r']
private def idCs_376 : List Char := ['b','s']
private def idCs_377 : List Char := ['r','d','o','t']
private def idCs_378 : List Char := ['b','o','d','y','_','r']
private def idCs_379 : List Char := ['a','r','m','_','b','o','d','y']
private def idCs_380 : List Char := ['a','r','m']
private def idCs_381 : List Char := ['b','o','d','y','_','r','2']
private def idCs_382 : List Char := ['a','r','m','_','b','o','d','y','2']
private def idCs_383 : List Char := ['a','r','m','2']
private def idCs_384 : List Char := ['r','b','e']
private def idCs_385 : List Char := ['r','d']
private def idCs_386 : List Char := ['r','b']
private def idCs_387 : List Char := ['c','o','n','d','_','e']
private def idCs_388 : List Char := ['r','d','1']
private def idCs_389 : List Char := ['t','b','r']
private def idCs_390 : List Char := ['t','b']
private def idCs_391 : List Char := ['r','d','2']
private def idCs_392 : List Char := ['e','b','r']
private def idCs_393 : List Char := ['r','d','o','n','e']
private def idCs_394 : List Char := ['e','m','6']
private def idCs_395 : List Char := ['r','6']
private def idCs_396 : List Char := ['r','d','3']
private def idCs_397 : List Char := ['e','m','7']
private def idCs_398 : List Char := ['r','7']
private def idCs_399 : List Char := ['r','d','4']
private def idCs_400 : List Char := ['e','m','8']
private def idCs_401 : List Char := ['r','8']
private def idCs_402 : List Char := ['b','o','d','y','_','s']
private def idCs_403 : List Char := ['s','c','r','u','t','_','e']
private def idCs_404 : List Char := ['a','r']
private def idCs_405 : List Char := ['p','a','r','s','e','_','f','i','e','l','d','_','d','e','c','l','s']
private def idCs_406 : List Char := ['r','a','s']
private def idCs_407 : List Char := ['f','t','y']
private def idCs_408 : List Char := ['f','d']
private def idCs_409 : List Char := ['p','a','r','s','e','_','v','a','r','i','a','n','t','s']
private def idCs_410 : List Char := ['a','f','t','e','r','_','v']
private def idCs_411 : List Char := ['p','l','r']
private def idCs_412 : List Char := ['p','d','s']
private def idCs_413 : List Char := ['v','d','e','f']
private def idCs_414 : List Char := ['p','a','r','s','e','_','p','r','o','g','r','a','m']
private def idCs_415 : List Char := ['c','h','s']
private def idCs_416 : List Char := ['n','r']
private def idCs_417 : List Char := ['t','n','a','m','e']
private def idCs_418 : List Char := ['k','w']
private def idCs_419 : List Char := ['f','d','r']
private def idCs_420 : List Char := ['f','d','s']
private def idCs_421 : List Char := ['r','d','e','f']
private def idCs_422 : List Char := ['v','s','r']
private def idCs_423 : List Char := ['v','s']
private def idCs_424 : List Char := ['c','d','e','f']
private def idCs_425 : List Char := ['a','f','t','e','r','_','p']
private def idCs_426 : List Char := ['r','r','e','t']
private def idCs_427 : List Char := ['r','t','r']
private def idCs_428 : List Char := ['r','t','y']
private def idCs_429 : List Char := ['f','d','e','f']
private def idCs_430 : List Char := ['o','u','t','_','p','r','o','g']
private def idCs_431 : List Char := ['s','t','r','_','i','n','_','l','i','s','t']
private def idCs_432 : List Char := ['c','h','e','c','k','_','u','n','i','q','u','e','_','s','t','r','s']
private def idCs_433 : List Char := ['k','i','n','d']
private def idCs_434 : List Char := ['s','e','e','n']
private def idCs_435 : List Char := ['c','h','e','c','k','_','d','i','s','j','o','i','n','t','_','s','t','r','s']
private def idCs_436 : List Char := ['y','s']
private def idCs_437 : List Char := ['l','o','o','k','u','p','_','r','e','c','o','r','d']
private def idCs_438 : List Char := ['r']
private def idCs_439 : List Char := ['l','o','o','k','u','p','_','c','h','o','i','c','e']
private def idCs_440 : List Char := ['l','o','o','k','u','p','_','v','a','r','i','a','n','t']
private def idCs_441 : List Char := ['l','o','o','k','u','p','_','f','n']
private def idCs_442 : List Char := ['f']
private def idCs_443 : List Char := ['l','o','o','k','u','p','_','f','i','e','l','d','_','d','e','c','l']
private def idCs_444 : List Char := ['l','o','o','k','u','p','_','e','n','v']
private def idCs_445 : List Char := ['e','n','t']
private def idCs_446 : List Char := ['f','t','y','p','e','_','e','q']
private def idCs_447 : List Char := ['t','1']
private def idCs_448 : List Char := ['t','2']
private def idCs_449 : List Char := ['r','e','s','o','l','v','e','_','t','y','p','e']
private def idCs_450 : List Char := ['t']
private def idCs_451 : List Char := ['r','i']
private def idCs_452 : List Char := ['i','n','n','e','r','2']
private def idCs_453 : List Char := ['l','c']
private def idCs_454 : List Char := ['l','c','2']
private def idCs_455 : List Char := ['r','e','s','o','l','v','e','_','f','i','e','l','d','_','d','e','c','l','s']
private def idCs_456 : List Char := ['r','t']
private def idCs_457 : List Char := ['t','y','2']
private def idCs_458 : List Char := ['f','d','2']
private def idCs_459 : List Char := ['d','e','c','l','_','n','a','m','e','s']
private def idCs_460 : List Char := ['r','e','s','o','l','v','e','_','r','e','c','o','r','d','s']
private def idCs_461 : List Char := ['u','q']
private def idCs_462 : List Char := ['f','s','2']
private def idCs_463 : List Char := ['r','e','s','o','l','v','e','_','v','a','r','i','a','n','t','s']
private def idCs_464 : List Char := ['p','s','2']
private def idCs_465 : List Char := ['v','a','r','i','a','n','t','_','n','a','m','e','s']
private def idCs_466 : List Char := ['r','e','s','o','l','v','e','_','c','h','o','i','c','e','s']
private def idCs_467 : List Char := ['v','s','2']
private def idCs_468 : List Char := ['n','o','r','m','_','e','x','p','r','_','l','i','s','t']
private def idCs_469 : List Char := ['e','s']
private def idCs_470 : List Char := ['n','o','r','m','_','e','x','p','r']
private def idCs_471 : List Char := ['n','o','r','m','_','f','i','e','l','d','_','e','x','p','r','s']
private def idCs_472 : List Char := ['f','e','s']
private def idCs_473 : List Char := ['f','e','2']
private def idCs_474 : List Char := ['e']
private def idCs_475 : List Char := ['p']
private def idCs_476 : List Char := ['e','t','y','2']
private def idCs_477 : List Char := ['a','r','g','2']
private def idCs_478 : List Char := ['l']
private def idCs_479 : List Char := ['l','2']
private def idCs_480 : List Char := ['r','r']
private def idCs_481 : List Char := ['x','s','2']
private def idCs_482 : List Char := ['p','o','s','2']
private def idCs_483 : List Char := ['v','a','l','2']
private def idCs_484 : List Char := ['l','n']
private def idCs_485 : List Char := ['t','x','t','2']
private def idCs_486 : List Char := ['s','t','2']
private def idCs_487 : List Char := ['l','n','2']
private def idCs_488 : List Char := ['f','r']
private def idCs_489 : List Char := ['f','e','s','2']
private def idCs_490 : List Char := ['a','r','g','s','2']
private def idCs_491 : List Char := ['n','o','r','m','_','s','t','m','t','s']
private def idCs_492 : List Char := ['s','s']
private def idCs_493 : List Char := ['n','o','r','m','_','s','t','m','t']
private def idCs_494 : List Char := ['n','o','r','m','_','a','r','m','s']
private def idCs_495 : List Char := ['b','2']
private def idCs_496 : List Char := ['t','b','2']
private def idCs_497 : List Char := ['e','b','2']
private def idCs_498 : List Char := ['a','r','m','s','2']
private def idCs_499 : List Char := ['n','o','r','m','_','f','n','s']
private def idCs_500 : List Char := ['r','t','2']
private def idCs_501 : List Char := ['b','o','d','y','2']
private def idCs_502 : List Char := ['f','2']
private def idCs_503 : List Char := ['r','e','c','_','n','a','m','e','s']
private def idCs_504 : List Char := ['c','h','o','i','c','e','_','n','a','m','e','s']
private def idCs_505 : List Char := ['f','n','_','n','a','m','e','s']
private def idCs_506 : List Char := ['n','o','r','m','a','l','i','z','e','_','p','r','o','g','r','a','m']
private def idCs_507 : List Char := ['r','n','s']
private def idCs_508 : List Char := ['c','n','s']
private def idCs_509 : List Char := ['u','1']
private def idCs_510 : List Char := ['u','2']
private def idCs_511 : List Char := ['d','1']
private def idCs_512 : List Char := ['u','3']
private def idCs_513 : List Char := ['r','e','c','s','2']
private def idCs_514 : List Char := ['c','h','s','2']
private def idCs_515 : List Char := ['f','n','s','2']
private def idCs_516 : List Char := ['c','h','e','c','k','_','u','n','o','p']
private def idCs_517 : List Char := ['a','r','g','_','t','y']
private def idCs_518 : List Char := ['c','n']
private def idCs_519 : List Char := ['c','h','e','c','k','_','b','i','n','o','p']
private def idCs_520 : List Char := ['l','t']
private def idCs_521 : List Char := ['c','h','e','c','k','_','a','r','g','_','t','y','p','e','s']
private def idCs_522 : List Char := ['c','t','x']
private def idCs_523 : List Char := ['l','a','b','e','l']
private def idCs_524 : List Char := ['e','x','p','e','c','t','e','d']
private def idCs_525 : List Char := ['c','u','r','_','e']
private def idCs_526 : List Char := ['c','u','r','_','a']
private def idCs_527 : List Char := ['a','e']
private def idCs_528 : List Char := ['c','h','e','c','k','_','e','x','p','r']
private def idCs_529 : List Char := ['a','t','y']
private def idCs_530 : List Char := ['c','h','e','c','k','_','r','e','c','o','r','d','_','f','i','e','l','d','s']
private def idCs_531 : List Char := ['l','k']
private def idCs_532 : List Char := ['v','t','y']
private def idCs_533 : List Char := ['x','s','t','y']
private def idCs_534 : List Char := ['p','t','y']
private def idCs_535 : List Char := ['t','t','y']
private def idCs_536 : List Char := ['s','t','y']
private def idCs_537 : List Char := ['l','n','r']
private def idCs_538 : List Char := ['l','t','y']
private def idCs_539 : List Char := ['u','r']
private def idCs_540 : List Char := ['f','l','k']
private def idCs_541 : List Char := ['c','l','k']
private def idCs_542 : List Char := ['v','l','k']
private def idCs_543 : List Char := ['a','r','m','_','n','a','m','e','s']
private def idCs_544 : List Char := ['c','h','e','c','k','_','a','l','l','_','v','a','r','i','a','n','t','s','_','c','o','v','e','r','e','d']
private def idCs_545 : List Char := ['a','n','a','m','e','s']
private def idCs_546 : List Char := ['b','i','n','d','_','a','r','m','_','p','a','y','l','o','a','d']
private def idCs_547 : List Char := ['c','u','r','_','e','n','v']
private def idCs_548 : List Char := ['c','u','r','_','b']
private def idCs_549 : List Char := ['c','u','r','_','p']
private def idCs_550 : List Char := ['b','n']
private def idCs_551 : List Char := ['o','l','d','_','t']
private def idCs_552 : List Char := ['c','h','e','c','k','_','s','t','m','t','s']
private def idCs_553 : List Char := ['c','u','r','_','r','e','t']
private def idCs_554 : List Char := ['c','u','r','_','s','s']
private def idCs_555 : List Char := ['c','h','e','c','k','_','s','t','m','t']
private def idCs_556 : List Char := ['e','n','v','2']
private def idCs_557 : List Char := ['e','x','p','e','c','t','e','d','_','t','y']
private def idCs_558 : List Char := ['a','c','t','u','a','l','_','t','y']
private def idCs_559 : List Char := ['a','n','y','_','t','y']
private def idCs_560 : List Char := ['c','t','y']
private def idCs_561 : List Char := ['e','n','v','_','t']
private def idCs_562 : List Char := ['e','n','v','_','e']
private def idCs_563 : List Char := ['e','n','v','_','b']
private def idCs_564 : List Char := ['c','o','v']
private def idCs_565 : List Char := ['a','l','l','_','r','e','t']
private def idCs_566 : List Char := ['u','q','b']
private def idCs_567 : List Char := ['b','n','d']
private def idCs_568 : List Char := ['a','r','m','_','e','n','v']
private def idCs_569 : List Char := ['d','u','m','m','y','_','r']
private def idCs_570 : List Char := ['a','r','m','_','r','e','s']
private def idCs_571 : List Char := ['e','n','v','_','a','r','m']
private def idCs_572 : List Char := ['r','_','a','r','m']
private def idCs_573 : List Char := ['p','a','r','a','m','s','_','t','o','_','e','n','v']
private def idCs_574 : List Char := ['p','s']
private def idCs_575 : List Char := ['c','h','e','c','k','_','p','r','o','g','r','a','m']
private def idCs_576 : List Char := ['p','2']
private def idCs_577 : List Char := ['m','l','k']
private def idCs_578 : List Char := ['m','f','n']
private def idCs_579 : List Char := ['c','u','r','_','f']
private def idCs_580 : List Char := ['p','e','n','v']
private def idCs_581 : List Char := ['r','e','s']
private def idCs_582 : List Char := ['e','n','d','_','e','n','v']
private def idCs_583 : List Char := ['e','s','c','a','p','e','_','t','e','x','t']
private def idCs_584 : List Char := ['e','n','c','o','d','e','_','a','r','i','t','y','_','o','f','_','e','x','p','r','s']
private def idCs_585 : List Char := ['c','n','t']
private def idCs_586 : List Char := ['e','m','i','t','_','e','x','p','r']
private def idCs_587 : List Char := ['l','i','n','e']
private def idCs_588 : List Char := ['e','s','c']
private def idCs_589 : List Char := ['a','1']
private def idCs_590 : List Char := ['a','2']
private def idCs_591 : List Char := ['a','3']
private def idCs_592 : List Char := ['c','u','r','_','a','c','c']
private def idCs_593 : List Char := ['c','u','r','_','f','n']
private def idCs_594 : List Char := ['a','r','_','t','x','t']
private def idCs_595 : List Char := ['e','m','i','t','_','s','t','m','t','s']
private def idCs_596 : List Char := ['c','u','r','_','s']
private def idCs_597 : List Char := ['e','m','i','t','_','s','t','m','t']
private def idCs_598 : List Char := ['a','4']
private def idCs_599 : List Char := ['a','5']
private def idCs_600 : List Char := ['j','o','i','n','_','l','i','n','e','s','_','n','l']
private def idCs_601 : List Char := ['l','i','n','e','s']
private def idCs_602 : List Char := ['e','m','i','t','_','p','r','o','g','r','a','m','_','b','c']
private def idCs_603 : List Char := ['p','d']
private def idCs_604 : List Char := ['m','a','i','n']
private def idCs_605 : List Char := ['a','s','t']
private def idCs_606 : List Char := ['c','h','e','c','k','e','d','_','p','r','o','g']
private def idCs_607 : List Char := ['b','c']

private def txtCs_0 : List Char := ['e','x','p','e','c','t','e','d',' ','\'','s',' ','a','f','t','e','r',' ','a','p','o','s','t','r','o','p','h','e']
private def txtCs_1 : List Char := ['S','F','T',' ','f','o','r','b','i','d','s',' ','n','e','g','a','t','i','v','e',' ','n','u','m','e','r','i','c',' ','s','i','g','n',' ','\'','-','\'']
private def txtCs_2 : List Char := ['u','n','t','e','r','m','i','n','a','t','e','d',' ','s','t','r','i','n','g',' ','e','s','c','a','p','e']
private def txtCs_3 : List Char := ['u','n','s','u','p','p','o','r','t','e','d',' ','e','s','c','a','p','e',' ','s','e','q','u','e','n','c','e',' ','i','n',' ','s','t','r','i','n','g',' ','l','i','t','e','r','a','l']
private def txtCs_4 : List Char := ['u','n','t','e','r','m','i','n','a','t','e','d',' ','s','t','r','i','n','g',' ','l','i','t','e','r','a','l']
private def txtCs_5 : List Char := ['S','F','T',' ','f','o','r','b','i','d','s',' ','s','e','m','a','n','t','i','c',' ','z','e','r','o',' ','o','r',' ','l','e','a','d','i','n','g','-','z','e','r','o',' ','l','i','t','e','r','a','l']
private def txtCs_6 : List Char := ['S','F','T',' ','f','o','r','b','i','d','s',' ','f','l','o','a','t','i','n','g','-','p','o','i','n','t',' ','l','i','t','e','r','a','l','s']
private def txtCs_7 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','c','h','a','r','a','c','t','e','r',' ','i','n',' ','F','o','l','d','P','r','o','s','e',' ','s','o','u','r','c','e']
private def txtCs_8 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','o','f',' ','i','n','p','u','t',',',' ','e','x','p','e','c','t','e','d',' ']
private def txtCs_9 : List Char := ['e','x','p','e','c','t','e','d',' ','k','e','y','w','o','r','d',' ']
private def txtCs_10 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','o','f',' ','i','n','p','u','t',',',' ','e','x','p','e','c','t','e','d',' ','\'','.','\'']
private def txtCs_11 : List Char := ['e','x','p','e','c','t','e','d',' ','\'','.','\'',' ','a','t',' ','e','n','d',' ','o','f',' ','s','e','n','t','e','n','c','e',',',' ','g','o','t',' ']
private def txtCs_12 : List Char := ['e','x','p','e','c','t','e','d',' ','\'','.','\'',' ','a','t',' ','e','n','d',' ','o','f',' ','s','e','n','t','e','n','c','e']
private def txtCs_13 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','o','f',' ','i','n','p','u','t',',',' ','e','x','p','e','c','t','e','d',' ','\'',')','\'']
private def txtCs_14 : List Char := ['e','x','p','e','c','t','e','d',' ','\'',')','\'']
private def txtCs_15 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','o','f',' ','i','n','p','u','t',',',' ','e','x','p','e','c','t','e','d',' ','i','d','e','n','t','i','f','i','e','r']
private def txtCs_16 : List Char := ['e','x','p','e','c','t','e','d',' ','i','d','e','n','t','i','f','i','e','r',',',' ','g','o','t',' ','c','o','u','n','t']
private def txtCs_17 : List Char := ['e','x','p','e','c','t','e','d',' ','i','d','e','n','t','i','f','i','e','r',',',' ','g','o','t',' ','t','e','x','t']
private def txtCs_18 : List Char := ['e','x','p','e','c','t','e','d',' ','i','d','e','n','t','i','f','i','e','r',',',' ','g','o','t',' ','\'','.','\'']
private def txtCs_19 : List Char := ['e','x','p','e','c','t','e','d',' ','i','d','e','n','t','i','f','i','e','r',',',' ','g','o','t',' ','\'',',','\'']
private def txtCs_20 : List Char := ['e','x','p','e','c','t','e','d',' ','i','d','e','n','t','i','f','i','e','r',',',' ','g','o','t',' ','\'','(','\'']
private def txtCs_21 : List Char := ['e','x','p','e','c','t','e','d',' ','i','d','e','n','t','i','f','i','e','r',',',' ','g','o','t',' ','\'',')','\'']
private def txtCs_22 : List Char := ['e','x','p','e','c','t','e','d',' ','i','d','e','n','t','i','f','i','e','r',',',' ','g','o','t',' ','p','o','s','s','e','s','s','i','v','e']
private def txtCs_23 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','o','f',' ','i','n','p','u','t',',',' ','e','x','p','e','c','t','e','d',' ','p','o','s','i','t','i','v','e',' ','c','o','u','n','t']
private def txtCs_24 : List Char := ['e','x','p','e','c','t','e','d',' ','p','o','s','i','t','i','v','e',' ','c','o','u','n','t']
private def txtCs_25 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','o','f',' ','i','n','p','u','t',' ','w','h','i','l','e',' ','p','a','r','s','i','n','g',' ','t','y','p','e']
private def txtCs_26 : List Char := ['C','o','u','n','t']
private def txtCs_27 : List Char := ['P','a','r','t']
private def txtCs_28 : List Char := ['R','a','t','i','o']
private def txtCs_29 : List Char := ['S','c','a','l','a','r']
private def txtCs_30 : List Char := ['B','o','o','l']
private def txtCs_31 : List Char := ['T','e','x','t']
private def txtCs_32 : List Char := ['L','i','s','t']
private def txtCs_33 : List Char := ['o','f']
private def txtCs_34 : List Char := ['n','o','t']
private def txtCs_35 : List Char := ['N','O','T']
private def txtCs_36 : List Char := ['f','o','l','d']
private def txtCs_37 : List Char := ['F','L','D']
private def txtCs_38 : List Char := ['l','o','w','e','r','_','p','r','e','i','m','a','g','e']
private def txtCs_39 : List Char := ['L','P','R']
private def txtCs_40 : List Char := ['u','p','p','e','r','_','p','r','e','i','m','a','g','e']
private def txtCs_41 : List Char := ['U','P','R']
private def txtCs_42 : List Char := ['m','i','r','r','o','r']
private def txtCs_43 : List Char := ['M','I','R']
private def txtCs_44 : List Char := ['i','s','_','p','r','o','p','e','r']
private def txtCs_45 : List Char := ['P','R','P']
private def txtCs_46 : List Char := ['p','a','r','t','_','n','u','m']
private def txtCs_47 : List Char := ['P','N','M']
private def txtCs_48 : List Char := ['p','a','r','t','_','d','e','n']
private def txtCs_49 : List Char := ['P','D','N']
private def txtCs_50 : List Char := ['p','a','r','t','_','t','o','_','r','a','t','i','o']
private def txtCs_51 : List Char := ['P','T','R']
private def txtCs_52 : List Char := ['r','a','t','i','o','_','n','u','m']
private def txtCs_53 : List Char := ['R','N','M']
private def txtCs_54 : List Char := ['r','a','t','i','o','_','d','e','n']
private def txtCs_55 : List Char := ['R','D','N']
private def txtCs_56 : List Char := ['r','e','c','i','p','r','o','c','a','l']
private def txtCs_57 : List Char := ['R','C','P']
private def txtCs_58 : List Char := ['f','o','r','w','a','r','d']
private def txtCs_59 : List Char := ['F','W','D']
private def txtCs_60 : List Char := ['c','o','u','n','t','e','r']
private def txtCs_61 : List Char := ['C','T','R']
private def txtCs_62 : List Char := ['n','e','g','a','t','e']
private def txtCs_63 : List Char := ['N','E','G']
private def txtCs_64 : List Char := ['i','s','_','e','m','p','t','y','_','o','n','e']
private def txtCs_65 : List Char := ['I','E','O']
private def txtCs_66 : List Char := ['s','h','o','w']
private def txtCs_67 : List Char := ['S','H','W']
private def txtCs_68 : List Char := ['t','e','x','t','_','e','m','p','t','y']
private def txtCs_69 : List Char := ['T','E','M']
private def txtCs_70 : List Char := ['l','i','s','t','_','e','m','p','t','y']
private def txtCs_71 : List Char := ['L','E','M']
private def txtCs_72 : List Char := ['c','h','a','r','_','f','r','o','m','_','c','o','d','e']
private def txtCs_73 : List Char := ['C','F','C']
private def txtCs_74 : List Char := ['l','i','s','t','_','h','e','a','d']
private def txtCs_75 : List Char := ['L','H','D']
private def txtCs_76 : List Char := ['l','i','s','t','_','t','a','i','l']
private def txtCs_77 : List Char := ['L','T','L']
private def txtCs_78 : List Char := ['l','i','s','t','_','r','e','v','e','r','s','e']
private def txtCs_79 : List Char := ['L','R','V']
private def txtCs_80 : List Char := ['t','e','x','t','_','j','o','i','n']
private def txtCs_81 : List Char := ['T','J','N']
private def txtCs_82 : List Char := []
private def txtCs_83 : List Char := ['t','i','m','e','s']
private def txtCs_84 : List Char := ['M','U','L']
private def txtCs_85 : List Char := ['d','i','v','i','d','e','d','_','b','y']
private def txtCs_86 : List Char := ['D','I','V']
private def txtCs_87 : List Char := ['q','u','o','t','i','e','n','t','_','b','y']
private def txtCs_88 : List Char := ['Q','U','O']
private def txtCs_89 : List Char := ['h','e','l','d','_','r','e','m','a','i','n','d','e','r','_','b','y']
private def txtCs_90 : List Char := ['H','R','M']
private def txtCs_91 : List Char := ['p','l','u','s']
private def txtCs_92 : List Char := ['A','D','D']
private def txtCs_93 : List Char := ['m','i','n','u','s']
private def txtCs_94 : List Char := ['S','U','B']
private def txtCs_95 : List Char := ['j','o','i','n','e','d','_','w','i','t','h']
private def txtCs_96 : List Char := ['J','O','N']
private def txtCs_97 : List Char := ['e','q','u','a','l','s']
private def txtCs_98 : List Char := ['E','Q']
private def txtCs_99 : List Char := ['d','i','f','f','e','r','s','_','f','r','o','m']
private def txtCs_100 : List Char := ['N','E','Q']
private def txtCs_101 : List Char := ['i','s','_','b','e','l','o','w']
private def txtCs_102 : List Char := ['L','T']
private def txtCs_103 : List Char := ['i','s','_','a','b','o','v','e']
private def txtCs_104 : List Char := ['G','T']
private def txtCs_105 : List Char := ['i','s','_','a','t','_','m','o','s','t']
private def txtCs_106 : List Char := ['L','E']
private def txtCs_107 : List Char := ['i','s','_','a','t','_','l','e','a','s','t']
private def txtCs_108 : List Char := ['G','E']
private def txtCs_109 : List Char := ['i','s','_','m','u','l','t','i','p','l','e','_','o','f']
private def txtCs_110 : List Char := ['I','M','U']
private def txtCs_111 : List Char := ['o','r','_','e','l','s','e']
private def txtCs_112 : List Char := ['O','R']
private def txtCs_113 : List Char := ['a','n','d','_','a','l','s','o']
private def txtCs_114 : List Char := ['A','N','D']
private def txtCs_115 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','o','f',' ','i','n','p','u','t',' ','i','n',' ','e','x','p','r','e','s','s','i','o','n']
private def txtCs_116 : List Char := ['a','n','d']
private def txtCs_117 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','a','f','t','e','r',' ','\'',',','\'',' ','i','n',' ','r','e','c','o','r','d',' ','c','o','n','s','t','r','u','c','t','o','r']
private def txtCs_118 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','\'','.','\'',' ','a','f','t','e','r',' ','\'',',','\'']
private def txtCs_119 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','\'',',','\'',' ','a','f','t','e','r',' ','\'',',','\'']
private def txtCs_120 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','\'','(','\'',' ','a','f','t','e','r',' ','\'',',','\'']
private def txtCs_121 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','\'',')','\'',' ','a','f','t','e','r',' ','\'',',','\'']
private def txtCs_122 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','p','o','s','s','e','s','s','i','v','e',' ','a','f','t','e','r',' ','\'',',','\'']
private def txtCs_123 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','o','f',' ','i','n','p','u','t',' ','i','n',' ','a','t','o','m']
private def txtCs_124 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','\'','.','\'',' ','i','n',' ','a','t','o','m']
private def txtCs_125 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','\'',',','\'',' ','i','n',' ','a','t','o','m']
private def txtCs_126 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','\'',')','\'',' ','i','n',' ','a','t','o','m']
private def txtCs_127 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','p','o','s','s','e','s','s','i','v','e',' ','i','n',' ','a','t','o','m']
private def txtCs_128 : List Char := ['t','r','u','e']
private def txtCs_129 : List Char := ['f','a','l','s','e']
private def txtCs_130 : List Char := ['e','m','p','t','y','_','o','n','e']
private def txtCs_131 : List Char := ['r','e','a','d','_','l','i','n','e']
private def txtCs_132 : List Char := ['r','e','a','d','_','s','o','u','r','c','e']
private def txtCs_133 : List Char := ['p','a','r','t']
private def txtCs_134 : List Char := ['o','v','e','r']
private def txtCs_135 : List Char := ['a','n',' ','S','F','T',' ','p','a','r','t',' ','c','a','n','n','o','t',' ','e','x','c','e','e','d',' ','t','h','e',' ','O','n','e']
private def txtCs_136 : List Char := ['r','a','t','i','o']
private def txtCs_137 : List Char := ['e','m','p','t','y']
private def txtCs_138 : List Char := ['l','i','s','t']
private def txtCs_139 : List Char := ['a']
private def txtCs_140 : List Char := ['n','e','w']
private def txtCs_141 : List Char := ['w','i','t','h']
private def txtCs_142 : List Char := ['c','h','o','i','c','e']
private def txtCs_143 : List Char := ['c','a','l','l']
private def txtCs_144 : List Char := ['f','i','e','l','d']
private def txtCs_145 : List Char := ['t','a','k','e']
private def txtCs_146 : List Char := ['f','r','o','m']
private def txtCs_147 : List Char := ['T','A','K']
private def txtCs_148 : List Char := ['m','a','k','e','_','p','a','r','t']
private def txtCs_149 : List Char := ['M','K','P']
private def txtCs_150 : List Char := ['m','a','k','e','_','r','a','t','i','o']
private def txtCs_151 : List Char := ['M','K','R']
private def txtCs_152 : List Char := ['t','e','x','t','_','h','a','s']
private def txtCs_153 : List Char := ['T','H','S']
private def txtCs_154 : List Char := ['a','t']
private def txtCs_155 : List Char := ['c','h','a','r','_','c','o','d','e']
private def txtCs_156 : List Char := ['C','H','C']
private def txtCs_157 : List Char := ['t','e','x','t','_','s','l','i','c','e']
private def txtCs_158 : List Char := ['f','o','r']
private def txtCs_159 : List Char := ['l','i','s','t','_','h','a','s']
private def txtCs_160 : List Char := ['L','H','S']
private def txtCs_161 : List Char := ['i','t','e','m']
private def txtCs_162 : List Char := ['L','G','T']
private def txtCs_163 : List Char := ['l','i','s','t','_','p','u','s','h']
private def txtCs_164 : List Char := ['L','P','S']
private def txtCs_165 : List Char := ['l','i','s','t','_','p','r','e','p','e','n','d']
private def txtCs_166 : List Char := ['L','P','P']
private def txtCs_167 : List Char := ['l','i','s','t','_','s','e','t']
private def txtCs_168 : List Char := ['t','o']
private def txtCs_169 : List Char := ['D','o','n','e']
private def txtCs_170 : List Char := ['O','t','h','e','r','w','i','s','e']
private def txtCs_171 : List Char := ['W','h','e','n']
private def txtCs_172 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','i','n',' ','W','h','e','n',' ','a','r','m']
private def txtCs_173 : List Char := ['e','x','p','e','c','t','e','d',' ','\'','w','i','t','h','\'',' ','o','r',' ','\'','.','\'',' ','a','f','t','e','r',' ','W','h','e','n',' ','v','a','r','i','a','n','t']
private def txtCs_174 : List Char := ['e','x','p','e','c','t','e','d',' ','\'','w','i','t','h','\'',' ','o','r',' ','\'','.','\'',' ','i','n',' ','W','h','e','n',' ','a','r','m']
private def txtCs_175 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','o','f',' ','i','n','p','u','t',' ','i','n',' ','s','t','a','t','e','m','e','n','t']
private def txtCs_176 : List Char := ['L','e','t']
private def txtCs_177 : List Char := ['b','e']
private def txtCs_178 : List Char := ['S','e','t']
private def txtCs_179 : List Char := ['S','a','y']
private def txtCs_180 : List Char := ['G','i','v','e']
private def txtCs_181 : List Char := ['b','a','c','k']
private def txtCs_182 : List Char := ['I','f']
private def txtCs_183 : List Char := ['e','x','p','e','c','t','e','d',' ','O','t','h','e','r','w','i','s','e','.',' ','o','r',' ','D','o','n','e','.',' ','t','o',' ','c','l','o','s','e',' ','I','f']
private def txtCs_184 : List Char := ['W','h','i','l','e']
private def txtCs_185 : List Char := ['C','h','e','c','k']
private def txtCs_186 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','t','o','k','e','n',' ','a','t',' ','s','t','a','r','t',' ','o','f',' ','s','t','a','t','e','m','e','n','t',':',' ']
private def txtCs_187 : List Char := ['a','s']
private def txtCs_188 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','a','f','t','e','r',' ','\'',',','\'',' ','i','n',' ','f','i','e','l','d',' ','l','i','s','t']
private def txtCs_189 : List Char := ['o','r']
private def txtCs_190 : List Char := ['e','x','p','e','c','t','e','d',' ','f','i','e','l','d',' ','n','a','m','e',' ','a','f','t','e','r',' ','\'',',','\'']
private def txtCs_191 : List Char := ['u','n','e','x','p','e','c','t','e','d',' ','e','n','d',' ','a','f','t','e','r',' ','\'',',','\'',' ','i','n',' ','c','h','o','i','c','e']
private def txtCs_192 : List Char := ['e','x','p','e','c','t','e','d',' ','v','a','r','i','a','n','t',' ','a','f','t','e','r',' ','\'',',','\'']
private def txtCs_193 : List Char := ['A']
private def txtCs_194 : List Char := ['A','n']
private def txtCs_195 : List Char := ['h','a','s']
private def txtCs_196 : List Char := ['c','a','n']
private def txtCs_197 : List Char := ['e','x','p','e','c','t','e','d',' ','\'','h','a','s','\'',' ','o','r',' ','\'','c','a','n',' ','b','e','\'',' ','a','f','t','e','r',' ','A',' ']
private def txtCs_198 : List Char := ['T','o']
private def txtCs_199 : List Char := ['r','e','t','u','r','n','i','n','g']
private def txtCs_200 : List Char := ['e','x','p','e','c','t','e','d',' ','t','o','p','-','l','e','v','e','l',' ','A',' ','o','r',' ','T','o',',',' ','g','o','t',' ']
private def txtCs_201 : List Char := ['d','u','p','l','i','c','a','t','e',' ']
private def txtCs_202 : List Char := [' ','n','a','m','e',':',' ']
private def txtCs_203 : List Char := ['t','y','p','e',' ','n','a','m','e',' ','d','e','c','l','a','r','e','d',' ','a','s',' ','b','o','t','h',' ','R','e','c','o','r','d',' ','a','n','d',' ','C','h','o','i','c','e',':',' ']
private def txtCs_204 : List Char := ['u','n','k','n','o','w','n',' ','t','y','p','e',' ','n','a','m','e',':',' ']
private def txtCs_205 : List Char := ['u','n','k','n','o','w','n',' ','c','h','o','i','c','e',' ','t','y','p','e',':',' ']
private def txtCs_206 : List Char := ['p','a','y','l','o','a','d',' ','f','i','e','l','d']
private def txtCs_207 : List Char := ['v','a','r','i','a','n','t']
private def txtCs_208 : List Char := ['p','a','r','a','m','e','t','e','r']
private def txtCs_209 : List Char := ['r','e','c','o','r','d']
private def txtCs_210 : List Char := ['f','u','n','c','t','i','o','n']
private def txtCs_211 : List Char := ['n','o','t',' ','r','e','q','u','i','r','e','s',' ','B','o','o','l']
private def txtCs_212 : List Char := [' ','r','e','q','u','i','r','e','s',' ','P','a','r','t']
private def txtCs_213 : List Char := ['i','s','_','p','r','o','p','e','r',' ','r','e','q','u','i','r','e','s',' ','P','a','r','t']
private def txtCs_214 : List Char := ['p','a','r','t','_','n','u','m','/','p','a','r','t','_','d','e','n',' ','r','e','q','u','i','r','e','s',' ','P','a','r','t']
private def txtCs_215 : List Char := ['p','a','r','t','_','t','o','_','r','a','t','i','o',' ','r','e','q','u','i','r','e','s',' ','P','a','r','t']
private def txtCs_216 : List Char := ['r','a','t','i','o','_','n','u','m','/','r','a','t','i','o','_','d','e','n',' ','r','e','q','u','i','r','e','s',' ','R','a','t','i','o']
private def txtCs_217 : List Char := ['r','e','c','i','p','r','o','c','a','l',' ','r','e','q','u','i','r','e','s',' ','R','a','t','i','o']
private def txtCs_218 : List Char := ['f','o','r','w','a','r','d','/','c','o','u','n','t','e','r',' ','r','e','q','u','i','r','e','s',' ','R','a','t','i','o']
private def txtCs_219 : List Char := ['n','e','g','a','t','e',' ','r','e','q','u','i','r','e','s',' ','S','c','a','l','a','r']
private def txtCs_220 : List Char := ['i','s','_','e','m','p','t','y','_','o','n','e',' ','r','e','q','u','i','r','e','s',' ','S','c','a','l','a','r']
private def txtCs_221 : List Char := ['t','e','x','t','_','e','m','p','t','y',' ','r','e','q','u','i','r','e','s',' ','T','e','x','t']
private def txtCs_222 : List Char := ['c','h','a','r','_','f','r','o','m','_','c','o','d','e',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t']
private def txtCs_223 : List Char := ['t','e','x','t','_','j','o','i','n',' ','r','e','q','u','i','r','e','s',' ','L','i','s','t',' ','o','f',' ','T','e','x','t']
private def txtCs_224 : List Char := ['u','n','k','n','o','w','n',' ','u','n','a','r','y',' ','o','p',':',' ']
private def txtCs_225 : List Char := [' ','r','e','q','u','i','r','e','s',' ','L','i','s','t']
private def txtCs_226 : List Char := ['e','q','u','a','l','s','/','d','i','f','f','e','r','s','_','f','r','o','m',' ','o','p','e','r','a','n','d','s',' ','m','u','s','t',' ','h','a','v','e',' ','m','a','t','c','h','i','n','g',' ','t','y','p','e','s']
private def txtCs_227 : List Char := ['o','r','d','e','r',' ','c','o','m','p','a','r','i','s','o','n',' ','r','e','q','u','i','r','e','s',' ','m','a','t','c','h','i','n','g',' ','C','o','u','n','t',',',' ','P','a','r','t',',',' ','o','r',' ','R','a','t','i','o']
private def txtCs_228 : List Char := ['p','l','u','s',' ','r','e','q','u','i','r','e','s',' ','m','a','t','c','h','i','n','g',' ','C','o','u','n','t',',',' ','R','a','t','i','o',',',' ','o','r',' ','S','c','a','l','a','r']
private def txtCs_229 : List Char := ['m','i','n','u','s',' ','r','e','q','u','i','r','e','s',' ','m','a','t','c','h','i','n','g',' ','C','o','u','n','t',' ','o','r',' ','S','c','a','l','a','r']
private def txtCs_230 : List Char := ['t','i','m','e','s',' ','r','e','q','u','i','r','e','s',' ','m','a','t','c','h','i','n','g',' ','C','o','u','n','t',' ','o','r',' ','R','a','t','i','o']
private def txtCs_231 : List Char := ['d','i','v','i','d','e','d','_','b','y',' ','r','e','q','u','i','r','e','s',' ','R','a','t','i','o']
private def txtCs_232 : List Char := ['q','u','o','t','i','e','n','t','_','b','y','/','h','e','l','d','_','r','e','m','a','i','n','d','e','r','_','b','y',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t']
private def txtCs_233 : List Char := ['i','s','_','m','u','l','t','i','p','l','e','_','o','f',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t']
private def txtCs_234 : List Char := ['t','a','k','e',' ','r','e','q','u','i','r','e','s',' ','P','a','r','t']
private def txtCs_235 : List Char := ['m','a','k','e','_','p','a','r','t',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t']
private def txtCs_236 : List Char := ['m','a','k','e','_','r','a','t','i','o',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t']
private def txtCs_237 : List Char := ['a','n','d','_','a','l','s','o','/','o','r','_','e','l','s','e',' ','r','e','q','u','i','r','e','s',' ','B','o','o','l']
private def txtCs_238 : List Char := ['j','o','i','n','e','d','_','w','i','t','h',' ','r','e','q','u','i','r','e','s',' ','T','e','x','t']
private def txtCs_239 : List Char := ['t','e','x','t','_','h','a','s',' ','r','e','q','u','i','r','e','s',' ','T','e','x','t',' ','a','n','d',' ','C','o','u','n','t']
private def txtCs_240 : List Char := ['c','h','a','r','_','c','o','d','e',' ','r','e','q','u','i','r','e','s',' ','T','e','x','t',' ','a','n','d',' ','C','o','u','n','t']
private def txtCs_241 : List Char := ['l','i','s','t','_','h','a','s',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t',' ','i','n','d','e','x']
private def txtCs_242 : List Char := ['i','t','e','m',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t',' ','i','n','d','e','x']
private def txtCs_243 : List Char := ['l','i','s','t','_','p','u','s','h','/','l','i','s','t','_','p','r','e','p','e','n','d',' ','e','l','e','m','e','n','t',' ','t','y','p','e',' ','m','i','s','m','a','t','c','h']
private def txtCs_244 : List Char := ['u','n','k','n','o','w','n',' ','b','i','n','a','r','y',' ','o','p',':',' ']
private def txtCs_245 : List Char := ['a','r','g','u','m','e','n','t',' ','t','y','p','e',' ','m','i','s','m','a','t','c','h',' ','i','n',' ']
private def txtCs_246 : List Char := ['a','r','g','u','m','e','n','t',' ','c','o','u','n','t',' ','m','i','s','m','a','t','c','h',' ','i','n',' ']
private def txtCs_247 : List Char := ['r','e','c','o','r','d',' ']
private def txtCs_248 : List Char := [' ','e','x','p','e','c','t','e','d',' ','f','i','e','l','d',' ']
private def txtCs_249 : List Char := ['f','i','e','l','d',' ','t','y','p','e',' ','m','i','s','m','a','t','c','h',' ','i','n',' ','r','e','c','o','r','d',' ']
private def txtCs_250 : List Char := ['f','i','e','l','d',' ','c','o','u','n','t',' ','m','i','s','m','a','t','c','h',' ','i','n',' ','r','e','c','o','r','d',' ']
private def txtCs_251 : List Char := ['u','n','d','e','c','l','a','r','e','d',' ','v','a','r','i','a','b','l','e',':',' ']
private def txtCs_252 : List Char := ['l','i','s','t','_','s','e','t',' ','i','n','d','e','x',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t']
private def txtCs_253 : List Char := ['l','i','s','t','_','s','e','t',' ','v','a','l','u','e',' ','t','y','p','e',' ','m','i','s','m','a','t','c','h']
private def txtCs_254 : List Char := ['l','i','s','t','_','s','e','t',' ','r','e','q','u','i','r','e','s',' ','L','i','s','t']
private def txtCs_255 : List Char := ['t','e','x','t','_','s','l','i','c','e',' ','r','e','q','u','i','r','e','s',' ','T','e','x','t']
private def txtCs_256 : List Char := ['t','e','x','t','_','s','l','i','c','e',' ','s','t','a','r','t',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t']
private def txtCs_257 : List Char := ['t','e','x','t','_','s','l','i','c','e',' ','l','e','n','g','t','h',' ','r','e','q','u','i','r','e','s',' ','C','o','u','n','t']
private def txtCs_258 : List Char := ['u','n','k','n','o','w','n',' ','r','e','c','o','r','d',' ','t','y','p','e',':',' ']
private def txtCs_259 : List Char := [' ','h','a','s',' ','n','o',' ','f','i','e','l','d',' ']
private def txtCs_260 : List Char := ['f','i','e','l','d',' ','a','c','c','e','s','s',' ','r','e','q','u','i','r','e','s',' ','R','e','c','o','r','d']
private def txtCs_261 : List Char := ['c','h','o','i','c','e',' ']
private def txtCs_262 : List Char := [' ','h','a','s',' ','n','o',' ','v','a','r','i','a','n','t',' ']
private def txtCs_263 : List Char := ['u','n','k','n','o','w','n',' ','f','u','n','c','t','i','o','n',':',' ']
private def txtCs_264 : List Char := ['n','o','n','-','e','x','h','a','u','s','t','i','v','e',' ','C','h','e','c','k',' ','o','n',' ']
private def txtCs_265 : List Char := [':',' ','m','i','s','s','i','n','g',' ','v','a','r','i','a','n','t',' ']
private def txtCs_266 : List Char := ['b','i','n','d','e','r',' ','s','h','a','d','o','w','s',' ','e','x','i','s','t','i','n','g',' ','v','a','r','i','a','b','l','e',':',' ']
private def txtCs_267 : List Char := ['b','i','n','d','e','r',' ','c','o','u','n','t',' ','m','i','s','m','a','t','c','h',' ','i','n',' ','W','h','e','n',' ','a','r','m']
private def txtCs_268 : List Char := ['v','a','r','i','a','b','l','e',' ','a','l','r','e','a','d','y',' ','d','e','c','l','a','r','e','d',' ','i','n',' ','s','c','o','p','e',':',' ']
private def txtCs_269 : List Char := ['c','a','n','n','o','t',' ','S','e','t',' ','u','n','d','e','c','l','a','r','e','d',' ','v','a','r','i','a','b','l','e',':',' ']
private def txtCs_270 : List Char := ['S','e','t',' ','t','y','p','e',' ','m','i','s','m','a','t','c','h',' ','f','o','r',' ']
private def txtCs_271 : List Char := ['G','i','v','e',' ','b','a','c','k',' ','r','e','t','u','r','n',' ','t','y','p','e',' ','m','i','s','m','a','t','c','h']
private def txtCs_272 : List Char := ['I','f',' ','c','o','n','d','i','t','i','o','n',' ','r','e','q','u','i','r','e','s',' ','B','o','o','l']
private def txtCs_273 : List Char := ['W','h','i','l','e',' ','c','o','n','d','i','t','i','o','n',' ','r','e','q','u','i','r','e','s',' ','B','o','o','l']
private def txtCs_274 : List Char := ['W','h','e','n',' ','a','r','m']
private def txtCs_275 : List Char := ['u','n','k','n','o','w','n',' ','v','a','r','i','a','n','t',' ','i','n',' ','C','h','e','c','k',':',' ']
private def txtCs_276 : List Char := ['W','h','e','n',' ','b','i','n','d','e','r']
private def txtCs_277 : List Char := ['C','h','e','c','k',' ','r','e','q','u','i','r','e','s',' ','a',' ','C','h','o','i','c','e',' ','v','a','l','u','e']
private def txtCs_278 : List Char := ['m','a','i','n']
private def txtCs_279 : List Char := ['p','r','o','g','r','a','m',' ','m','u','s','t',' ','d','e','f','i','n','e',' ','a',' ','\'','m','a','i','n','\'',' ','f','u','n','c','t','i','o','n']
private def txtCs_280 : List Char := ['\'','m','a','i','n','\'',' ','f','u','n','c','t','i','o','n',' ','m','u','s','t',' ','t','a','k','e',' ','n','o',' ','p','a','r','a','m','e','t','e','r','s']
private def txtCs_281 : List Char := ['i','n',' ','f','u','n','c','t','i','o','n',' ']
private def txtCs_282 : List Char := [':',' ']
private def txtCs_283 : List Char := ['f','u','n','c','t','i','o','n',' ']
private def txtCs_284 : List Char := [' ','d','o','e','s',' ','n','o','t',' ','g','u','a','r','a','n','t','e','e',' ','a',' ','G','i','v','e',' ','b','a','c','k',' ','o','n',' ','a','l','l',' ','p','a','t','h','s']
private def txtCs_285 : List Char := ['"']
private def txtCs_286 : List Char := ['\\','n']
private def txtCs_287 : List Char := ['\\','t']
private def txtCs_288 : List Char := ['\\','r']
private def txtCs_289 : List Char := ['\\','"']
private def txtCs_290 : List Char := ['\\','\\']
private def txtCs_291 : List Char := ['E','M','P','T','Y']
private def txtCs_292 : List Char := ['N',' ']
private def txtCs_293 : List Char := ['P','C',' ']
private def txtCs_294 : List Char := ['P','P',' ']
private def txtCs_295 : List Char := [' ']
private def txtCs_296 : List Char := ['P','R',' ']
private def txtCs_297 : List Char := ['P','E']
private def txtCs_298 : List Char := ['P','B',' ','T']
private def txtCs_299 : List Char := ['P','B',' ','F']
private def txtCs_300 : List Char := ['P','T',' ']
private def txtCs_301 : List Char := ['P','L']
private def txtCs_302 : List Char := ['L','V',' ']
private def txtCs_303 : List Char := ['U','O',' ']
private def txtCs_304 : List Char := ['B','O',' ']
private def txtCs_305 : List Char := ['L','S']
private def txtCs_306 : List Char := ['T','S']
private def txtCs_307 : List Char := ['M','R',' ']
private def txtCs_308 : List Char := ['F',' ']
private def txtCs_309 : List Char := ['E','N','D']
private def txtCs_310 : List Char := ['G','F',' ']
private def txtCs_311 : List Char := ['M','C',' ']
private def txtCs_312 : List Char := ['C','L',' ']
private def txtCs_313 : List Char := ['R','L']
private def txtCs_314 : List Char := ['R','S']
private def txtCs_315 : List Char := ['L','T',' ']
private def txtCs_316 : List Char := ['S','T',' ']
private def txtCs_317 : List Char := ['S','Y']
private def txtCs_318 : List Char := ['R','T']
private def txtCs_319 : List Char := ['I','F']
private def txtCs_320 : List Char := ['E','L','S','E']
private def txtCs_321 : List Char := ['W','H']
private def txtCs_322 : List Char := ['D','O']
private def txtCs_323 : List Char := ['C','K']
private def txtCs_324 : List Char := ['A','R','M',' ']
private def txtCs_325 : List Char := ['B',' ']
private def txtCs_326 : List Char := ['\n']
private def txtCs_327 : List Char := ['S','F','T','B','C',' ','1']
private def txtCs_328 : List Char := ['F','N',' ']
private def txtCs_329 : List Char := ['P',' ']
private def txtCs_330 : List Char := ['H','A','L','T']
private def txtCs_331 : List Char := ['C','O','M','P','I','L','E',' ','E','R','R','O','R',':',' ']

private def recC_FieldDecl : RecordDefC := ⟨idCs_0, [(idCs_1, .tText), (idCs_2, (.tChoice idCs_3))]⟩
private def recC_RecordDef : RecordDefC := ⟨idCs_4, [(idCs_1, .tText), (idCs_5, (.tList (.tRecord idCs_0)))]⟩
private def recC_VariantDef : RecordDefC := ⟨idCs_6, [(idCs_1, .tText), (idCs_7, (.tList (.tRecord idCs_0)))]⟩
private def recC_ChoiceDef : RecordDefC := ⟨idCs_8, [(idCs_1, .tText), (idCs_9, (.tList (.tRecord idCs_6)))]⟩
private def recC_FieldExpr : RecordDefC := ⟨idCs_10, [(idCs_1, .tText), (idCs_11, (.tChoice idCs_12))]⟩
private def recC_CheckArm : RecordDefC := ⟨idCs_13, [(idCs_14, .tText), (idCs_15, (.tList .tText)), (idCs_16, (.tList (.tChoice idCs_17)))]⟩
private def recC_FnDef : RecordDefC := ⟨idCs_18, [(idCs_1, .tText), (idCs_19, (.tList (.tRecord idCs_0))), (idCs_20, (.tChoice idCs_3)), (idCs_16, (.tList (.tChoice idCs_17)))]⟩
private def recC_Prog : RecordDefC := ⟨idCs_21, [(idCs_22, (.tList (.tRecord idCs_4))), (idCs_23, (.tList (.tRecord idCs_8))), (idCs_24, (.tList (.tRecord idCs_18)))]⟩
private def recC_EnvEntry : RecordDefC := ⟨idCs_25, [(idCs_1, .tText), (idCs_2, (.tChoice idCs_3))]⟩
private def recC_CheckCtx : RecordDefC := ⟨idCs_26, [(idCs_22, (.tList (.tRecord idCs_4))), (idCs_23, (.tList (.tRecord idCs_8))), (idCs_24, (.tList (.tRecord idCs_18))), (idCs_20, (.tChoice idCs_3))]⟩
private def selfHostRecordsC : List RecordDefC := [recC_FieldDecl, recC_RecordDef, recC_VariantDef, recC_ChoiceDef, recC_FieldExpr, recC_CheckArm, recC_FnDef, recC_Prog, recC_EnvEntry, recC_CheckCtx]

private def chC_Tok : ChoiceDefC := ⟨idCs_27, [⟨idCs_28, [(idCs_29, .tText)]⟩, ⟨idCs_30, [(idCs_11, .tCount)]⟩, ⟨idCs_31, [(idCs_29, .tText)]⟩, ⟨idCs_32, []⟩, ⟨idCs_33, []⟩, ⟨idCs_34, []⟩, ⟨idCs_35, []⟩, ⟨idCs_36, []⟩]⟩
private def chC_LexRes : ChoiceDefC := ⟨idCs_37, [⟨idCs_38, [(idCs_39, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_40, [(idCs_41, .tText)]⟩]⟩
private def chC_FType : ChoiceDefC := ⟨idCs_3, [⟨idCs_42, []⟩, ⟨idCs_43, []⟩, ⟨idCs_44, []⟩, ⟨idCs_45, []⟩, ⟨idCs_46, []⟩, ⟨idCs_47, []⟩, ⟨idCs_48, [(idCs_49, (.tChoice idCs_3))]⟩, ⟨idCs_50, [(idCs_1, .tText)]⟩, ⟨idCs_51, [(idCs_1, .tText)]⟩]⟩
private def chC_Expr : ChoiceDefC := ⟨idCs_12, [⟨idCs_52, [(idCs_11, .tCount)]⟩, ⟨idCs_53, [(idCs_11, .tPart)]⟩, ⟨idCs_54, [(idCs_11, .tRatio)]⟩, ⟨idCs_55, []⟩, ⟨idCs_56, [(idCs_11, .tBool)]⟩, ⟨idCs_57, [(idCs_11, .tText)]⟩, ⟨idCs_58, [(idCs_59, (.tChoice idCs_3))]⟩, ⟨idCs_60, [(idCs_1, .tText)]⟩, ⟨idCs_61, [(idCs_62, .tText), (idCs_63, (.tChoice idCs_12))]⟩, ⟨idCs_64, [(idCs_62, .tText), (idCs_65, (.tChoice idCs_12)), (idCs_66, (.tChoice idCs_12))]⟩, ⟨idCs_67, [(idCs_68, (.tChoice idCs_12)), (idCs_69, (.tChoice idCs_12)), (idCs_11, (.tChoice idCs_12))]⟩, ⟨idCs_70, [(idCs_71, (.tChoice idCs_12)), (idCs_72, (.tChoice idCs_12)), (idCs_73, (.tChoice idCs_12))]⟩, ⟨idCs_74, [(idCs_75, .tText), (idCs_5, (.tList (.tRecord idCs_10)))]⟩, ⟨idCs_76, [(idCs_77, (.tChoice idCs_12)), (idCs_78, .tText)]⟩, ⟨idCs_79, [(idCs_80, .tText), (idCs_81, .tText), (idCs_82, (.tList (.tChoice idCs_12)))]⟩, ⟨idCs_83, [(idCs_78, .tText), (idCs_82, (.tList (.tChoice idCs_12)))]⟩, ⟨idCs_84, []⟩, ⟨idCs_85, []⟩]⟩
private def chC_Stmt : ChoiceDefC := ⟨idCs_17, [⟨idCs_86, [(idCs_1, .tText), (idCs_11, (.tChoice idCs_12))]⟩, ⟨idCs_87, [(idCs_1, .tText), (idCs_11, (.tChoice idCs_12))]⟩, ⟨idCs_88, [(idCs_11, (.tChoice idCs_12))]⟩, ⟨idCs_89, [(idCs_11, (.tChoice idCs_12))]⟩, ⟨idCs_90, [(idCs_91, (.tChoice idCs_12)), (idCs_92, (.tList (.tChoice idCs_17))), (idCs_93, (.tList (.tChoice idCs_17)))]⟩, ⟨idCs_94, [(idCs_91, (.tChoice idCs_12)), (idCs_16, (.tList (.tChoice idCs_17)))]⟩, ⟨idCs_95, [(idCs_96, (.tChoice idCs_12)), (idCs_97, (.tList (.tRecord idCs_13)))]⟩]⟩
private def chC_RestRes : ChoiceDefC := ⟨idCs_98, [⟨idCs_99, [(idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_101, [(idCs_41, .tText)]⟩]⟩
private def chC_IdentRes : ChoiceDefC := ⟨idCs_102, [⟨idCs_103, [(idCs_1, .tText), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_104, [(idCs_41, .tText)]⟩]⟩
private def chC_CountRes : ChoiceDefC := ⟨idCs_105, [⟨idCs_106, [(idCs_11, .tCount), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_107, [(idCs_41, .tText)]⟩]⟩
private def chC_TypeRes : ChoiceDefC := ⟨idCs_108, [⟨idCs_109, [(idCs_2, (.tChoice idCs_3)), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_110, [(idCs_41, .tText)]⟩]⟩
private def chC_ExprRes : ChoiceDefC := ⟨idCs_111, [⟨idCs_112, [(idCs_113, (.tChoice idCs_12)), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_114, [(idCs_41, .tText)]⟩]⟩
private def chC_ExprListRes : ChoiceDefC := ⟨idCs_115, [⟨idCs_116, [(idCs_117, (.tList (.tChoice idCs_12))), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_118, [(idCs_41, .tText)]⟩]⟩
private def chC_FieldExprListRes : ChoiceDefC := ⟨idCs_119, [⟨idCs_120, [(idCs_5, (.tList (.tRecord idCs_10))), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_121, [(idCs_41, .tText)]⟩]⟩
private def chC_StmtRes : ChoiceDefC := ⟨idCs_122, [⟨idCs_123, [(idCs_124, (.tChoice idCs_17)), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_125, [(idCs_41, .tText)]⟩]⟩
private def chC_StmtListRes : ChoiceDefC := ⟨idCs_126, [⟨idCs_127, [(idCs_128, (.tList (.tChoice idCs_17))), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_129, [(idCs_41, .tText)]⟩]⟩
private def chC_ArmListRes : ChoiceDefC := ⟨idCs_130, [⟨idCs_131, [(idCs_97, (.tList (.tRecord idCs_13))), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_132, [(idCs_41, .tText)]⟩]⟩
private def chC_StrListRes : ChoiceDefC := ⟨idCs_133, [⟨idCs_134, [(idCs_135, (.tList .tText)), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_136, [(idCs_41, .tText)]⟩]⟩
private def chC_FieldDeclListRes : ChoiceDefC := ⟨idCs_137, [⟨idCs_138, [(idCs_139, (.tList (.tRecord idCs_0))), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_140, [(idCs_41, .tText)]⟩]⟩
private def chC_VariantListRes : ChoiceDefC := ⟨idCs_141, [⟨idCs_142, [(idCs_9, (.tList (.tRecord idCs_6))), (idCs_100, (.tList (.tChoice idCs_27)))]⟩, ⟨idCs_143, [(idCs_41, .tText)]⟩]⟩
private def chC_ProgRes : ChoiceDefC := ⟨idCs_144, [⟨idCs_145, [(idCs_146, (.tRecord idCs_21))]⟩, ⟨idCs_147, [(idCs_41, .tText)]⟩]⟩
private def chC_OptRecord : ChoiceDefC := ⟨idCs_148, [⟨idCs_149, [(idCs_150, (.tRecord idCs_4))]⟩, ⟨idCs_151, []⟩]⟩
private def chC_OptChoice : ChoiceDefC := ⟨idCs_152, [⟨idCs_153, [(idCs_154, (.tRecord idCs_8))]⟩, ⟨idCs_155, []⟩]⟩
private def chC_OptVariant : ChoiceDefC := ⟨idCs_156, [⟨idCs_157, [(idCs_158, (.tRecord idCs_6))]⟩, ⟨idCs_159, []⟩]⟩
private def chC_OptFn : ChoiceDefC := ⟨idCs_160, [⟨idCs_161, [(idCs_162, (.tRecord idCs_18))]⟩, ⟨idCs_163, []⟩]⟩
private def chC_OptType : ChoiceDefC := ⟨idCs_164, [⟨idCs_165, [(idCs_2, (.tChoice idCs_3))]⟩, ⟨idCs_166, []⟩]⟩
private def chC_UnitRes : ChoiceDefC := ⟨idCs_167, [⟨idCs_168, []⟩, ⟨idCs_169, [(idCs_41, .tText)]⟩]⟩
private def chC_TyRes : ChoiceDefC := ⟨idCs_170, [⟨idCs_171, [(idCs_2, (.tChoice idCs_3))]⟩, ⟨idCs_172, [(idCs_41, .tText)]⟩]⟩
private def chC_FieldDeclsRes : ChoiceDefC := ⟨idCs_173, [⟨idCs_174, [(idCs_139, (.tList (.tRecord idCs_0)))]⟩, ⟨idCs_175, [(idCs_41, .tText)]⟩]⟩
private def chC_RecsRes : ChoiceDefC := ⟨idCs_176, [⟨idCs_177, [(idCs_178, (.tList (.tRecord idCs_4)))]⟩, ⟨idCs_179, [(idCs_41, .tText)]⟩]⟩
private def chC_VarsRes : ChoiceDefC := ⟨idCs_180, [⟨idCs_181, [(idCs_182, (.tList (.tRecord idCs_6)))]⟩, ⟨idCs_183, [(idCs_41, .tText)]⟩]⟩
private def chC_ChoicesRes : ChoiceDefC := ⟨idCs_184, [⟨idCs_185, [(idCs_23, (.tList (.tRecord idCs_8)))]⟩, ⟨idCs_186, [(idCs_41, .tText)]⟩]⟩
private def chC_NormExprRes : ChoiceDefC := ⟨idCs_187, [⟨idCs_188, [(idCs_113, (.tChoice idCs_12))]⟩, ⟨idCs_189, [(idCs_41, .tText)]⟩]⟩
private def chC_NormExprListRes : ChoiceDefC := ⟨idCs_190, [⟨idCs_191, [(idCs_117, (.tList (.tChoice idCs_12)))]⟩, ⟨idCs_192, [(idCs_41, .tText)]⟩]⟩
private def chC_NormFieldExprsRes : ChoiceDefC := ⟨idCs_193, [⟨idCs_194, [(idCs_5, (.tList (.tRecord idCs_10)))]⟩, ⟨idCs_195, [(idCs_41, .tText)]⟩]⟩
private def chC_NormStmtRes : ChoiceDefC := ⟨idCs_196, [⟨idCs_197, [(idCs_124, (.tChoice idCs_17))]⟩, ⟨idCs_198, [(idCs_41, .tText)]⟩]⟩
private def chC_NormStmtsRes : ChoiceDefC := ⟨idCs_199, [⟨idCs_200, [(idCs_128, (.tList (.tChoice idCs_17)))]⟩, ⟨idCs_201, [(idCs_41, .tText)]⟩]⟩
private def chC_NormArmsRes : ChoiceDefC := ⟨idCs_202, [⟨idCs_203, [(idCs_97, (.tList (.tRecord idCs_13)))]⟩, ⟨idCs_204, [(idCs_41, .tText)]⟩]⟩
private def chC_NormFnRes : ChoiceDefC := ⟨idCs_205, [⟨idCs_206, [(idCs_162, (.tRecord idCs_18))]⟩, ⟨idCs_207, [(idCs_41, .tText)]⟩]⟩
private def chC_NormFnsRes : ChoiceDefC := ⟨idCs_208, [⟨idCs_209, [(idCs_210, (.tList (.tRecord idCs_18)))]⟩, ⟨idCs_211, [(idCs_41, .tText)]⟩]⟩
private def chC_CheckStmtRes : ChoiceDefC := ⟨idCs_212, [⟨idCs_213, [(idCs_214, (.tList (.tRecord idCs_25))), (idCs_215, .tBool)]⟩, ⟨idCs_216, [(idCs_41, .tText)]⟩]⟩
private def chC_BoolRes : ChoiceDefC := ⟨idCs_217, [⟨idCs_218, [(idCs_219, .tBool)]⟩, ⟨idCs_220, [(idCs_41, .tText)]⟩]⟩
private def selfHostChoicesC : List ChoiceDefC := [chC_Tok, chC_LexRes, chC_FType, chC_Expr, chC_Stmt, chC_RestRes, chC_IdentRes, chC_CountRes, chC_TypeRes, chC_ExprRes, chC_ExprListRes, chC_FieldExprListRes, chC_StmtRes, chC_StmtListRes, chC_ArmListRes, chC_StrListRes, chC_FieldDeclListRes, chC_VariantListRes, chC_ProgRes, chC_OptRecord, chC_OptChoice, chC_OptVariant, chC_OptFn, chC_OptType, chC_UnitRes, chC_TyRes, chC_FieldDeclsRes, chC_RecsRes, chC_VarsRes, chC_ChoicesRes, chC_NormExprRes, chC_NormExprListRes, chC_NormFieldExprsRes, chC_NormStmtRes, chC_NormStmtsRes, chC_NormArmsRes, chC_NormFnRes, chC_NormFnsRes, chC_CheckStmtRes, chC_BoolRes]

private def fnC_is_space_byte : FnDefC :=
⟨idCs_221, [(idCs_222, .tCount)], .tBool,
  [
    .sReturn (.eBin .bOr (.eBin .bOr (.eBin .bOr (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 32))) (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 9)))) (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 10)))) (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 13))))
  ]⟩

private def fnC_is_digit_byte : FnDefC :=
⟨idCs_223, [(idCs_222, .tCount)], .tBool,
  [
    .sReturn (.eBin .bAnd (.eBin .bGe (.eVar idCs_222) (.eCount (mkC 48))) (.eBin .bLe (.eVar idCs_222) (.eCount (mkC 57))))
  ]⟩

private def fnC_is_alpha_byte : FnDefC :=
⟨idCs_224, [(idCs_222, .tCount)], .tBool,
  [
    .sLet idCs_225 (.eBin .bAnd (.eBin .bGe (.eVar idCs_222) (.eCount (mkC 65))) (.eBin .bLe (.eVar idCs_222) (.eCount (mkC 90)))),
    .sLet idCs_226 (.eBin .bAnd (.eBin .bGe (.eVar idCs_222) (.eCount (mkC 97))) (.eBin .bLe (.eVar idCs_222) (.eCount (mkC 122)))),
    .sReturn (.eBin .bOr (.eBin .bOr (.eVar idCs_225) (.eVar idCs_226)) (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 95))))
  ]⟩

private def fnC_is_word_byte : FnDefC :=
⟨idCs_227, [(idCs_222, .tCount)], .tBool,
  [
    .sReturn (.eBin .bOr (.eCall idCs_224 [(.eVar idCs_222)]) (.eCall idCs_223 [(.eVar idCs_222)]))
  ]⟩

private def fnC_lex_source : FnDefC :=
⟨idCs_228, [(idCs_229, .tText)], (.tChoice idCs_37),
  [
    .sLet idCs_69 (.eCount (mkC 1)),
    .sLet idCs_230 (.eEmptyList (.tChoice idCs_27)),
    .sWhile (.eBin .bTextHas (.eVar idCs_229) (.eVar idCs_69))
      [
        .sLet idCs_222 (.eBin .bCharCode (.eVar idCs_229) (.eVar idCs_69)),
        .sIf (.eCall idCs_221 [(.eVar idCs_222)])
          [
            .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
          ]
          [
            .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 35)))
              [
                .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1))),
                .sLet idCs_231 (.eBool true),
                .sWhile (.eBin .bAnd (.eVar idCs_231) (.eBin .bTextHas (.eVar idCs_229) (.eVar idCs_69)))
                  [
                    .sLet idCs_232 (.eBin .bCharCode (.eVar idCs_229) (.eVar idCs_69)),
                    .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1))),
                    .sIf (.eBin .bEq (.eVar idCs_232) (.eCount (mkC 10)))
                      [
                        .sSet idCs_231 (.eBool false)
                      ]
                      []
                  ]
              ]
              [
                .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 46)))
                  [
                    .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eChoice idCs_27 idCs_32 [])),
                    .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
                  ]
                  [
                    .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 44)))
                      [
                        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eChoice idCs_27 idCs_33 [])),
                        .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
                      ]
                      [
                        .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 40)))
                          [
                            .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eChoice idCs_27 idCs_34 [])),
                            .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
                          ]
                          [
                            .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 41)))
                              [
                                .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eChoice idCs_27 idCs_35 [])),
                                .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
                              ]
                              [
                                .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 39)))
                                  [
                                    .sLet idCs_233 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1))),
                                    .sIf (.eBin .bTextHas (.eVar idCs_229) (.eVar idCs_233))
                                      [
                                        .sLet idCs_234 (.eBin .bCharCode (.eVar idCs_229) (.eVar idCs_233)),
                                        .sIf (.eBin .bEq (.eVar idCs_234) (.eCount (mkC 115)))
                                          [
                                            .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eChoice idCs_27 idCs_36 [])),
                                            .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 2)))
                                          ]
                                          [
                                            .sReturn (.eChoice idCs_37 idCs_40 [(.eText txtCs_0)])
                                          ]
                                      ]
                                      [
                                        .sReturn (.eChoice idCs_37 idCs_40 [(.eText txtCs_0)])
                                      ]
                                  ]
                                  [
                                    .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 45)))
                                      [
                                        .sReturn (.eChoice idCs_37 idCs_40 [(.eText txtCs_1)])
                                      ]
                                      [
                                        .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 34)))
                                          [
                                            .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1))),
                                            .sLet idCs_235 (.eEmptyList .tText),
                                            .sLet idCs_236 (.eVar idCs_69),
                                            .sLet idCs_237 (.eBool false),
                                            .sWhile (.eBin .bAnd (.eUn .uNot (.eVar idCs_237)) (.eBin .bTextHas (.eVar idCs_229) (.eVar idCs_69)))
                                              [
                                                .sLet idCs_238 (.eBin .bCharCode (.eVar idCs_229) (.eVar idCs_69)),
                                                .sIf (.eBin .bEq (.eVar idCs_238) (.eCount (mkC 34)))
                                                  [
                                                    .sIf (.eBin .bGt (.eVar idCs_69) (.eVar idCs_236))
                                                      [
                                                        .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eTextSlice (.eVar idCs_229) (.eVar idCs_236) (.eBin .bSub (.eVar idCs_69) (.eVar idCs_236))))
                                                      ]
                                                      [],
                                                    .sSet idCs_237 (.eBool true),
                                                    .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
                                                  ]
                                                  [
                                                    .sIf (.eBin .bEq (.eVar idCs_238) (.eCount (mkC 92)))
                                                      [
                                                        .sIf (.eBin .bGt (.eVar idCs_69) (.eVar idCs_236))
                                                          [
                                                            .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eTextSlice (.eVar idCs_229) (.eVar idCs_236) (.eBin .bSub (.eVar idCs_69) (.eVar idCs_236))))
                                                          ]
                                                          [],
                                                        .sLet idCs_239 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1))),
                                                        .sIf (.eUn .uNot (.eBin .bTextHas (.eVar idCs_229) (.eVar idCs_239)))
                                                          [
                                                            .sReturn (.eChoice idCs_37 idCs_40 [(.eText txtCs_2)])
                                                          ]
                                                          [],
                                                        .sLet idCs_240 (.eBin .bCharCode (.eVar idCs_229) (.eVar idCs_239)),
                                                        .sIf (.eBin .bEq (.eVar idCs_240) (.eCount (mkC 110)))
                                                          [
                                                            .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eUn .uCharFromCode (.eCount (mkC 10))))
                                                          ]
                                                          [
                                                            .sIf (.eBin .bEq (.eVar idCs_240) (.eCount (mkC 116)))
                                                              [
                                                                .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eUn .uCharFromCode (.eCount (mkC 9))))
                                                              ]
                                                              [
                                                                .sIf (.eBin .bEq (.eVar idCs_240) (.eCount (mkC 34)))
                                                                  [
                                                                    .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eUn .uCharFromCode (.eCount (mkC 34))))
                                                                  ]
                                                                  [
                                                                    .sIf (.eBin .bEq (.eVar idCs_240) (.eCount (mkC 92)))
                                                                      [
                                                                        .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eUn .uCharFromCode (.eCount (mkC 92))))
                                                                      ]
                                                                      [
                                                                        .sReturn (.eChoice idCs_37 idCs_40 [(.eText txtCs_3)])
                                                                      ]
                                                                  ]
                                                              ]
                                                          ],
                                                        .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 2))),
                                                        .sSet idCs_236 (.eVar idCs_69)
                                                      ]
                                                      [
                                                        .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
                                                      ]
                                                  ]
                                              ],
                                            .sIf (.eUn .uNot (.eVar idCs_237))
                                              [
                                                .sReturn (.eChoice idCs_37 idCs_40 [(.eText txtCs_4)])
                                              ]
                                              [],
                                            .sLet idCs_241 (.eUn .uTextJoin (.eUn .uListReverse (.eVar idCs_235))),
                                            .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eChoice idCs_27 idCs_31 [(.eVar idCs_241)]))
                                          ]
                                          [
                                            .sIf (.eCall idCs_223 [(.eVar idCs_222)])
                                              [
                                                .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 48)))
                                                  [
                                                    .sReturn (.eChoice idCs_37 idCs_40 [(.eText txtCs_5)])
                                                  ]
                                                  [],
                                                .sLet idCs_242 (.eBin .bSub (.eVar idCs_222) (.eCount (mkC 48))),
                                                .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1))),
                                                .sLet idCs_243 (.eBool true),
                                                .sWhile (.eBin .bAnd (.eVar idCs_243) (.eBin .bTextHas (.eVar idCs_229) (.eVar idCs_69)))
                                                  [
                                                    .sLet idCs_244 (.eBin .bCharCode (.eVar idCs_229) (.eVar idCs_69)),
                                                    .sIf (.eCall idCs_223 [(.eVar idCs_244)])
                                                      [
                                                        .sIf (.eBin .bEq (.eVar idCs_244) (.eCount (mkC 48)))
                                                          [
                                                            .sSet idCs_242 (.eBin .bMul (.eVar idCs_242) (.eCount (mkC 10)))
                                                          ]
                                                          [
                                                            .sSet idCs_242 (.eBin .bAdd (.eBin .bMul (.eVar idCs_242) (.eCount (mkC 10))) (.eBin .bSub (.eVar idCs_244) (.eCount (mkC 48))))
                                                          ],
                                                        .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
                                                      ]
                                                      [
                                                        .sSet idCs_243 (.eBool false)
                                                      ]
                                                  ],
                                                .sIf (.eBin .bTextHas (.eVar idCs_229) (.eVar idCs_69))
                                                  [
                                                    .sLet idCs_245 (.eBin .bCharCode (.eVar idCs_229) (.eVar idCs_69)),
                                                    .sIf (.eBin .bEq (.eVar idCs_245) (.eCount (mkC 46)))
                                                      [
                                                        .sLet idCs_246 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1))),
                                                        .sIf (.eBin .bTextHas (.eVar idCs_229) (.eVar idCs_246))
                                                          [
                                                            .sLet idCs_247 (.eBin .bCharCode (.eVar idCs_229) (.eVar idCs_246)),
                                                            .sIf (.eCall idCs_223 [(.eVar idCs_247)])
                                                              [
                                                                .sReturn (.eChoice idCs_37 idCs_40 [(.eText txtCs_6)])
                                                              ]
                                                              []
                                                          ]
                                                          []
                                                      ]
                                                      []
                                                  ]
                                                  [],
                                                .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eChoice idCs_27 idCs_30 [(.eVar idCs_242)]))
                                              ]
                                              [
                                                .sIf (.eCall idCs_224 [(.eVar idCs_222)])
                                                  [
                                                    .sLet idCs_248 (.eVar idCs_69),
                                                    .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1))),
                                                    .sLet idCs_249 (.eBool true),
                                                    .sWhile (.eBin .bAnd (.eVar idCs_249) (.eBin .bTextHas (.eVar idCs_229) (.eVar idCs_69)))
                                                      [
                                                        .sLet idCs_250 (.eBin .bCharCode (.eVar idCs_229) (.eVar idCs_69)),
                                                        .sIf (.eCall idCs_227 [(.eVar idCs_250)])
                                                          [
                                                            .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
                                                          ]
                                                          [
                                                            .sSet idCs_249 (.eBool false)
                                                          ]
                                                      ],
                                                    .sLet idCs_251 (.eBin .bSub (.eVar idCs_69) (.eVar idCs_248)),
                                                    .sLet idCs_252 (.eTextSlice (.eVar idCs_229) (.eVar idCs_248) (.eVar idCs_251)),
                                                    .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eChoice idCs_27 idCs_28 [(.eVar idCs_252)]))
                                                  ]
                                                  [
                                                    .sReturn (.eChoice idCs_37 idCs_40 [(.eText txtCs_7)])
                                                  ]
                                              ]
                                          ]
                                      ]
                                  ]
                              ]
                          ]
                      ]
                  ]
              ]
          ]
      ],
    .sReturn (.eChoice idCs_37 idCs_38 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_tok_is_word : FnDefC :=
⟨idCs_253, [(idCs_254, (.tChoice idCs_27)), (idCs_77, .tText)], .tBool,
  [
    .sCheck (.eVar idCs_254) [
      (idCs_28, [idCs_255],
        [
          .sReturn (.eBin .bEq (.eVar idCs_255) (.eVar idCs_77))
        ]),
      (idCs_30, [idCs_256],
        [
          .sReturn (.eBool false)
        ]),
      (idCs_31, [idCs_255],
        [
          .sReturn (.eBool false)
        ]),
      (idCs_32, [],
        [
          .sReturn (.eBool false)
        ]),
      (idCs_33, [],
        [
          .sReturn (.eBool false)
        ]),
      (idCs_34, [],
        [
          .sReturn (.eBool false)
        ]),
      (idCs_35, [],
        [
          .sReturn (.eBool false)
        ]),
      (idCs_36, [],
        [
          .sReturn (.eBool false)
        ])
    ]
  ]⟩

private def fnC_expect_word : FnDefC :=
⟨idCs_257, [(idCs_77, .tText), (idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_98),
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eChoice idCs_98 idCs_101 [(.eBin .bJoin (.eText txtCs_8) (.eVar idCs_77))])
      ]
      [],
    .sLet idCs_258 (.eUn .uListHead (.eVar idCs_39)),
    .sIf (.eCall idCs_253 [(.eVar idCs_258), (.eVar idCs_77)])
      [
        .sReturn (.eChoice idCs_98 idCs_99 [(.eUn .uListTail (.eVar idCs_39))])
      ]
      [],
    .sReturn (.eChoice idCs_98 idCs_101 [(.eBin .bJoin (.eText txtCs_9) (.eVar idCs_77))])
  ]⟩

private def fnC_expect_dot : FnDefC :=
⟨idCs_259, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_98),
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_10)])
      ]
      [],
    .sLet idCs_258 (.eUn .uListHead (.eVar idCs_39)),
    .sCheck (.eVar idCs_258) [
      (idCs_32, [],
        [
          .sReturn (.eChoice idCs_98 idCs_99 [(.eUn .uListTail (.eVar idCs_39))])
        ]),
      (idCs_28, [idCs_255],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eBin .bJoin (.eText txtCs_11) (.eVar idCs_255))])
        ]),
      (idCs_30, [idCs_256],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_12)])
        ]),
      (idCs_31, [idCs_255],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_12)])
        ]),
      (idCs_33, [],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_12)])
        ]),
      (idCs_34, [],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_12)])
        ]),
      (idCs_35, [],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_12)])
        ]),
      (idCs_36, [],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_12)])
        ])
    ]
  ]⟩

private def fnC_expect_rparen : FnDefC :=
⟨idCs_260, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_98),
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_13)])
      ]
      [],
    .sLet idCs_258 (.eUn .uListHead (.eVar idCs_39)),
    .sCheck (.eVar idCs_258) [
      (idCs_35, [],
        [
          .sReturn (.eChoice idCs_98 idCs_99 [(.eUn .uListTail (.eVar idCs_39))])
        ]),
      (idCs_28, [idCs_255],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_14)])
        ]),
      (idCs_30, [idCs_256],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_14)])
        ]),
      (idCs_31, [idCs_255],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_14)])
        ]),
      (idCs_32, [],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_14)])
        ]),
      (idCs_33, [],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_14)])
        ]),
      (idCs_34, [],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_14)])
        ]),
      (idCs_36, [],
        [
          .sReturn (.eChoice idCs_98 idCs_101 [(.eText txtCs_14)])
        ])
    ]
  ]⟩

private def fnC_expect_ident : FnDefC :=
⟨idCs_261, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_102),
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eChoice idCs_102 idCs_104 [(.eText txtCs_15)])
      ]
      [],
    .sLet idCs_258 (.eUn .uListHead (.eVar idCs_39)),
    .sCheck (.eVar idCs_258) [
      (idCs_28, [idCs_255],
        [
          .sReturn (.eChoice idCs_102 idCs_103 [(.eVar idCs_255), (.eUn .uListTail (.eVar idCs_39))])
        ]),
      (idCs_30, [idCs_256],
        [
          .sReturn (.eChoice idCs_102 idCs_104 [(.eText txtCs_16)])
        ]),
      (idCs_31, [idCs_255],
        [
          .sReturn (.eChoice idCs_102 idCs_104 [(.eText txtCs_17)])
        ]),
      (idCs_32, [],
        [
          .sReturn (.eChoice idCs_102 idCs_104 [(.eText txtCs_18)])
        ]),
      (idCs_33, [],
        [
          .sReturn (.eChoice idCs_102 idCs_104 [(.eText txtCs_19)])
        ]),
      (idCs_34, [],
        [
          .sReturn (.eChoice idCs_102 idCs_104 [(.eText txtCs_20)])
        ]),
      (idCs_35, [],
        [
          .sReturn (.eChoice idCs_102 idCs_104 [(.eText txtCs_21)])
        ]),
      (idCs_36, [],
        [
          .sReturn (.eChoice idCs_102 idCs_104 [(.eText txtCs_22)])
        ])
    ]
  ]⟩

private def fnC_expect_count : FnDefC :=
⟨idCs_262, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_105),
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eChoice idCs_105 idCs_107 [(.eText txtCs_23)])
      ]
      [],
    .sLet idCs_258 (.eUn .uListHead (.eVar idCs_39)),
    .sCheck (.eVar idCs_258) [
      (idCs_30, [idCs_256],
        [
          .sReturn (.eChoice idCs_105 idCs_106 [(.eVar idCs_256), (.eUn .uListTail (.eVar idCs_39))])
        ]),
      (idCs_28, [idCs_255],
        [
          .sReturn (.eChoice idCs_105 idCs_107 [(.eText txtCs_24)])
        ]),
      (idCs_31, [idCs_255],
        [
          .sReturn (.eChoice idCs_105 idCs_107 [(.eText txtCs_24)])
        ]),
      (idCs_32, [],
        [
          .sReturn (.eChoice idCs_105 idCs_107 [(.eText txtCs_24)])
        ]),
      (idCs_33, [],
        [
          .sReturn (.eChoice idCs_105 idCs_107 [(.eText txtCs_24)])
        ]),
      (idCs_34, [],
        [
          .sReturn (.eChoice idCs_105 idCs_107 [(.eText txtCs_24)])
        ]),
      (idCs_35, [],
        [
          .sReturn (.eChoice idCs_105 idCs_107 [(.eText txtCs_24)])
        ]),
      (idCs_36, [],
        [
          .sReturn (.eChoice idCs_105 idCs_107 [(.eText txtCs_24)])
        ])
    ]
  ]⟩

private def fnC_parse_type : FnDefC :=
⟨idCs_263, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_108),
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eChoice idCs_108 idCs_110 [(.eText txtCs_25)])
      ]
      [],
    .sLet idCs_264 (.eCall idCs_261 [(.eVar idCs_39)]),
    .sCheck (.eVar idCs_264) [
      (idCs_104, [idCs_41],
        [
          .sReturn (.eChoice idCs_108 idCs_110 [(.eVar idCs_41)])
        ]),
      (idCs_103, [idCs_265, idCs_100],
        [
          .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_26))
            [
              .sReturn (.eChoice idCs_108 idCs_109 [(.eChoice idCs_3 idCs_42 []), (.eVar idCs_100)])
            ]
            [],
          .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_27))
            [
              .sReturn (.eChoice idCs_108 idCs_109 [(.eChoice idCs_3 idCs_43 []), (.eVar idCs_100)])
            ]
            [],
          .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_28))
            [
              .sReturn (.eChoice idCs_108 idCs_109 [(.eChoice idCs_3 idCs_44 []), (.eVar idCs_100)])
            ]
            [],
          .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_29))
            [
              .sReturn (.eChoice idCs_108 idCs_109 [(.eChoice idCs_3 idCs_45 []), (.eVar idCs_100)])
            ]
            [],
          .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_30))
            [
              .sReturn (.eChoice idCs_108 idCs_109 [(.eChoice idCs_3 idCs_46 []), (.eVar idCs_100)])
            ]
            [],
          .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_31))
            [
              .sReturn (.eChoice idCs_108 idCs_109 [(.eChoice idCs_3 idCs_47 []), (.eVar idCs_100)])
            ]
            [],
          .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_32))
            [
              .sLet idCs_266 (.eCall idCs_257 [(.eText txtCs_33), (.eVar idCs_100)]),
              .sCheck (.eVar idCs_266) [
                (idCs_101, [idCs_267],
                  [
                    .sReturn (.eChoice idCs_108 idCs_110 [(.eVar idCs_267)])
                  ]),
                (idCs_99, [idCs_268],
                  [
                    .sLet idCs_269 (.eCall idCs_263 [(.eVar idCs_268)]),
                    .sCheck (.eVar idCs_269) [
                      (idCs_110, [idCs_270],
                        [
                          .sReturn (.eChoice idCs_108 idCs_110 [(.eVar idCs_270)])
                        ]),
                      (idCs_109, [idCs_271, idCs_272],
                        [
                          .sReturn (.eChoice idCs_108 idCs_109 [(.eChoice idCs_3 idCs_48 [(.eVar idCs_271)]), (.eVar idCs_272)])
                        ])
                    ]
                  ])
              ]
            ]
            [],
          .sReturn (.eChoice idCs_108 idCs_109 [(.eChoice idCs_3 idCs_50 [(.eVar idCs_265)]), (.eVar idCs_100)])
        ])
    ]
  ]⟩

private def fnC_unary_tag_of : FnDefC :=
⟨idCs_273, [(idCs_265, .tText)], .tText,
  [
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_34))
      [
        .sReturn (.eText txtCs_35)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_36))
      [
        .sReturn (.eText txtCs_37)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_38))
      [
        .sReturn (.eText txtCs_39)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_40))
      [
        .sReturn (.eText txtCs_41)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_42))
      [
        .sReturn (.eText txtCs_43)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_44))
      [
        .sReturn (.eText txtCs_45)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_46))
      [
        .sReturn (.eText txtCs_47)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_48))
      [
        .sReturn (.eText txtCs_49)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_50))
      [
        .sReturn (.eText txtCs_51)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_52))
      [
        .sReturn (.eText txtCs_53)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_54))
      [
        .sReturn (.eText txtCs_55)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_56))
      [
        .sReturn (.eText txtCs_57)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_58))
      [
        .sReturn (.eText txtCs_59)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_60))
      [
        .sReturn (.eText txtCs_61)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_62))
      [
        .sReturn (.eText txtCs_63)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_64))
      [
        .sReturn (.eText txtCs_65)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_66))
      [
        .sReturn (.eText txtCs_67)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_68))
      [
        .sReturn (.eText txtCs_69)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_70))
      [
        .sReturn (.eText txtCs_71)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_72))
      [
        .sReturn (.eText txtCs_73)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_74))
      [
        .sReturn (.eText txtCs_75)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_76))
      [
        .sReturn (.eText txtCs_77)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_78))
      [
        .sReturn (.eText txtCs_79)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_80))
      [
        .sReturn (.eText txtCs_81)
      ]
      [],
    .sReturn (.eText txtCs_82)
  ]⟩

private def fnC_unary_needs_of : FnDefC :=
⟨idCs_274, [(idCs_265, .tText)], .tBool,
  [
    .sIf (.eBin .bOr (.eBin .bOr (.eBin .bOr (.eBin .bOr (.eBin .bEq (.eVar idCs_265) (.eText txtCs_34)) (.eBin .bEq (.eVar idCs_265) (.eText txtCs_58))) (.eBin .bEq (.eVar idCs_265) (.eText txtCs_60))) (.eBin .bEq (.eVar idCs_265) (.eText txtCs_66))) (.eBin .bEq (.eVar idCs_265) (.eText txtCs_72)))
      [
        .sReturn (.eBool false)
      ]
      [],
    .sReturn (.eBool true)
  ]⟩

private def fnC_mul_tag_of : FnDefC :=
⟨idCs_275, [(idCs_265, .tText)], .tText,
  [
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_83))
      [
        .sReturn (.eText txtCs_84)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_85))
      [
        .sReturn (.eText txtCs_86)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_87))
      [
        .sReturn (.eText txtCs_88)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_89))
      [
        .sReturn (.eText txtCs_90)
      ]
      [],
    .sReturn (.eText txtCs_82)
  ]⟩

private def fnC_add_tag_of : FnDefC :=
⟨idCs_276, [(idCs_265, .tText)], .tText,
  [
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_91))
      [
        .sReturn (.eText txtCs_92)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_93))
      [
        .sReturn (.eText txtCs_94)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_95))
      [
        .sReturn (.eText txtCs_96)
      ]
      [],
    .sReturn (.eText txtCs_82)
  ]⟩

private def fnC_cmp_tag_of : FnDefC :=
⟨idCs_277, [(idCs_265, .tText)], .tText,
  [
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_97))
      [
        .sReturn (.eText txtCs_98)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_99))
      [
        .sReturn (.eText txtCs_100)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_101))
      [
        .sReturn (.eText txtCs_102)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_103))
      [
        .sReturn (.eText txtCs_104)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_105))
      [
        .sReturn (.eText txtCs_106)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_107))
      [
        .sReturn (.eText txtCs_108)
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_109))
      [
        .sReturn (.eText txtCs_110)
      ]
      [],
    .sReturn (.eText txtCs_82)
  ]⟩

private def fnC_peek_word : FnDefC :=
⟨idCs_278, [(idCs_39, (.tList (.tChoice idCs_27)))], .tText,
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eText txtCs_82)
      ]
      [],
    .sLet idCs_258 (.eUn .uListHead (.eVar idCs_39)),
    .sCheck (.eVar idCs_258) [
      (idCs_28, [idCs_255],
        [
          .sReturn (.eVar idCs_255)
        ]),
      (idCs_30, [idCs_256],
        [
          .sReturn (.eText txtCs_82)
        ]),
      (idCs_31, [idCs_255],
        [
          .sReturn (.eText txtCs_82)
        ]),
      (idCs_32, [],
        [
          .sReturn (.eText txtCs_82)
        ]),
      (idCs_33, [],
        [
          .sReturn (.eText txtCs_82)
        ]),
      (idCs_34, [],
        [
          .sReturn (.eText txtCs_82)
        ]),
      (idCs_35, [],
        [
          .sReturn (.eText txtCs_82)
        ]),
      (idCs_36, [],
        [
          .sReturn (.eText txtCs_82)
        ])
    ]
  ]⟩

private def fnC_parse_expr : FnDefC :=
⟨idCs_279, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sReturn (.eCall idCs_280 [(.eVar idCs_39)])
  ]⟩

private def fnC_parse_or : FnDefC :=
⟨idCs_280, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sLet idCs_281 (.eCall idCs_282 [(.eVar idCs_39)]),
    .sCheck (.eVar idCs_281) [
      (idCs_114, [idCs_267],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
        ]),
      (idCs_112, [idCs_283, idCs_284],
        [
          .sLet idCs_65 (.eVar idCs_283),
          .sLet idCs_285 (.eVar idCs_284),
          .sLet idCs_286 (.eBool true),
          .sWhile (.eVar idCs_286)
            [
              .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_285)]),
              .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_111))
                [
                  .sLet idCs_266 (.eCall idCs_282 [(.eUn .uListTail (.eVar idCs_285))]),
                  .sCheck (.eVar idCs_266) [
                    (idCs_114, [idCs_270],
                      [
                        .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                      ]),
                    (idCs_112, [idCs_66, idCs_272],
                      [
                        .sSet idCs_65 (.eChoice idCs_12 idCs_64 [(.eText txtCs_112), (.eVar idCs_65), (.eVar idCs_66)]),
                        .sSet idCs_285 (.eVar idCs_272)
                      ])
                  ]
                ]
                [
                  .sSet idCs_286 (.eBool false)
                ]
            ],
          .sReturn (.eChoice idCs_111 idCs_112 [(.eVar idCs_65), (.eVar idCs_285)])
        ])
    ]
  ]⟩

private def fnC_parse_and : FnDefC :=
⟨idCs_282, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sLet idCs_281 (.eCall idCs_287 [(.eVar idCs_39)]),
    .sCheck (.eVar idCs_281) [
      (idCs_114, [idCs_267],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
        ]),
      (idCs_112, [idCs_283, idCs_284],
        [
          .sLet idCs_65 (.eVar idCs_283),
          .sLet idCs_285 (.eVar idCs_284),
          .sLet idCs_286 (.eBool true),
          .sWhile (.eVar idCs_286)
            [
              .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_285)]),
              .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_113))
                [
                  .sLet idCs_266 (.eCall idCs_287 [(.eUn .uListTail (.eVar idCs_285))]),
                  .sCheck (.eVar idCs_266) [
                    (idCs_114, [idCs_270],
                      [
                        .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                      ]),
                    (idCs_112, [idCs_66, idCs_272],
                      [
                        .sSet idCs_65 (.eChoice idCs_12 idCs_64 [(.eText txtCs_114), (.eVar idCs_65), (.eVar idCs_66)]),
                        .sSet idCs_285 (.eVar idCs_272)
                      ])
                  ]
                ]
                [
                  .sSet idCs_286 (.eBool false)
                ]
            ],
          .sReturn (.eChoice idCs_111 idCs_112 [(.eVar idCs_65), (.eVar idCs_285)])
        ])
    ]
  ]⟩

private def fnC_parse_cmp : FnDefC :=
⟨idCs_287, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sLet idCs_281 (.eCall idCs_288 [(.eVar idCs_39)]),
    .sCheck (.eVar idCs_281) [
      (idCs_114, [idCs_267],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
        ]),
      (idCs_112, [idCs_65, idCs_100],
        [
          .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_100)]),
          .sLet idCs_289 (.eCall idCs_277 [(.eVar idCs_265)]),
          .sIf (.eUn .uTextEmpty (.eVar idCs_289))
            [
              .sReturn (.eChoice idCs_111 idCs_112 [(.eVar idCs_65), (.eVar idCs_100)])
            ]
            [],
          .sLet idCs_266 (.eCall idCs_288 [(.eUn .uListTail (.eVar idCs_100))]),
          .sCheck (.eVar idCs_266) [
            (idCs_114, [idCs_270],
              [
                .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
              ]),
            (idCs_112, [idCs_66, idCs_272],
              [
                .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_64 [(.eVar idCs_289), (.eVar idCs_65), (.eVar idCs_66)]), (.eVar idCs_272)])
              ])
          ]
        ])
    ]
  ]⟩

private def fnC_parse_add : FnDefC :=
⟨idCs_288, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sLet idCs_281 (.eCall idCs_290 [(.eVar idCs_39)]),
    .sCheck (.eVar idCs_281) [
      (idCs_114, [idCs_267],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
        ]),
      (idCs_112, [idCs_283, idCs_284],
        [
          .sLet idCs_65 (.eVar idCs_283),
          .sLet idCs_285 (.eVar idCs_284),
          .sLet idCs_286 (.eBool true),
          .sWhile (.eVar idCs_286)
            [
              .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_285)]),
              .sLet idCs_289 (.eCall idCs_276 [(.eVar idCs_265)]),
              .sIf (.eUn .uNot (.eUn .uTextEmpty (.eVar idCs_289)))
                [
                  .sLet idCs_266 (.eCall idCs_290 [(.eUn .uListTail (.eVar idCs_285))]),
                  .sCheck (.eVar idCs_266) [
                    (idCs_114, [idCs_270],
                      [
                        .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                      ]),
                    (idCs_112, [idCs_66, idCs_272],
                      [
                        .sSet idCs_65 (.eChoice idCs_12 idCs_64 [(.eVar idCs_289), (.eVar idCs_65), (.eVar idCs_66)]),
                        .sSet idCs_285 (.eVar idCs_272)
                      ])
                  ]
                ]
                [
                  .sSet idCs_286 (.eBool false)
                ]
            ],
          .sReturn (.eChoice idCs_111 idCs_112 [(.eVar idCs_65), (.eVar idCs_285)])
        ])
    ]
  ]⟩

private def fnC_parse_mul : FnDefC :=
⟨idCs_290, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sLet idCs_281 (.eCall idCs_291 [(.eVar idCs_39)]),
    .sCheck (.eVar idCs_281) [
      (idCs_114, [idCs_267],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
        ]),
      (idCs_112, [idCs_283, idCs_284],
        [
          .sLet idCs_65 (.eVar idCs_283),
          .sLet idCs_285 (.eVar idCs_284),
          .sLet idCs_286 (.eBool true),
          .sWhile (.eVar idCs_286)
            [
              .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_285)]),
              .sLet idCs_289 (.eCall idCs_275 [(.eVar idCs_265)]),
              .sIf (.eUn .uNot (.eUn .uTextEmpty (.eVar idCs_289)))
                [
                  .sLet idCs_266 (.eCall idCs_291 [(.eUn .uListTail (.eVar idCs_285))]),
                  .sCheck (.eVar idCs_266) [
                    (idCs_114, [idCs_270],
                      [
                        .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                      ]),
                    (idCs_112, [idCs_66, idCs_272],
                      [
                        .sSet idCs_65 (.eChoice idCs_12 idCs_64 [(.eVar idCs_289), (.eVar idCs_65), (.eVar idCs_66)]),
                        .sSet idCs_285 (.eVar idCs_272)
                      ])
                  ]
                ]
                [
                  .sSet idCs_286 (.eBool false)
                ]
            ],
          .sReturn (.eChoice idCs_111 idCs_112 [(.eVar idCs_65), (.eVar idCs_285)])
        ])
    ]
  ]⟩

private def fnC_parse_unary : FnDefC :=
⟨idCs_291, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eChoice idCs_111 idCs_114 [(.eText txtCs_115)])
      ]
      [],
    .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_39)]),
    .sIf (.eUn .uNot (.eUn .uTextEmpty (.eVar idCs_265)))
      [
        .sLet idCs_289 (.eCall idCs_273 [(.eVar idCs_265)]),
        .sIf (.eUn .uNot (.eUn .uTextEmpty (.eVar idCs_289)))
          [
            .sLet idCs_292 (.eUn .uListTail (.eVar idCs_39)),
            .sIf (.eCall idCs_274 [(.eVar idCs_265)])
              [
                .sLet idCs_293 (.eCall idCs_257 [(.eText txtCs_33), (.eVar idCs_292)]),
                .sCheck (.eVar idCs_293) [
                  (idCs_101, [idCs_267],
                    [
                      .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
                    ]),
                  (idCs_99, [idCs_294],
                    [
                      .sLet idCs_295 (.eCall idCs_291 [(.eVar idCs_294)]),
                      .sCheck (.eVar idCs_295) [
                        (idCs_114, [idCs_270],
                          [
                            .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                          ]),
                        (idCs_112, [idCs_296, idCs_272],
                          [
                            .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_61 [(.eVar idCs_289), (.eVar idCs_296)]), (.eVar idCs_272)])
                          ])
                      ]
                    ])
                ]
              ]
              [
                .sLet idCs_297 (.eCall idCs_291 [(.eVar idCs_292)]),
                .sCheck (.eVar idCs_297) [
                  (idCs_114, [idCs_298],
                    [
                      .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                    ]),
                  (idCs_112, [idCs_299, idCs_300],
                    [
                      .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_61 [(.eVar idCs_289), (.eVar idCs_299)]), (.eVar idCs_300)])
                    ])
                ]
              ]
          ]
          []
      ]
      [],
    .sReturn (.eCall idCs_301 [(.eVar idCs_39)])
  ]⟩

private def fnC_parse_postfix : FnDefC :=
⟨idCs_301, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sLet idCs_281 (.eCall idCs_302 [(.eVar idCs_39)]),
    .sCheck (.eVar idCs_281) [
      (idCs_114, [idCs_267],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
        ]),
      (idCs_112, [idCs_303, idCs_284],
        [
          .sLet idCs_304 (.eVar idCs_303),
          .sLet idCs_285 (.eVar idCs_284),
          .sLet idCs_286 (.eBool true),
          .sWhile (.eBin .bAnd (.eVar idCs_286) (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285))))
            [
              .sLet idCs_258 (.eUn .uListHead (.eVar idCs_285)),
              .sCheck (.eVar idCs_258) [
                (idCs_36, [],
                  [
                    .sLet idCs_305 (.eCall idCs_261 [(.eUn .uListTail (.eVar idCs_285))]),
                    .sCheck (.eVar idCs_305) [
                      (idCs_104, [idCs_270],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                        ]),
                      (idCs_103, [idCs_78, idCs_272],
                        [
                          .sSet idCs_304 (.eChoice idCs_12 idCs_76 [(.eVar idCs_304), (.eVar idCs_78)]),
                          .sSet idCs_285 (.eVar idCs_272)
                        ])
                    ]
                  ]),
                (idCs_28, [idCs_255],
                  [
                    .sSet idCs_286 (.eBool false)
                  ]),
                (idCs_30, [idCs_256],
                  [
                    .sSet idCs_286 (.eBool false)
                  ]),
                (idCs_31, [idCs_255],
                  [
                    .sSet idCs_286 (.eBool false)
                  ]),
                (idCs_32, [],
                  [
                    .sSet idCs_286 (.eBool false)
                  ]),
                (idCs_33, [],
                  [
                    .sSet idCs_286 (.eBool false)
                  ]),
                (idCs_34, [],
                  [
                    .sSet idCs_286 (.eBool false)
                  ]),
                (idCs_35, [],
                  [
                    .sSet idCs_286 (.eBool false)
                  ])
              ]
            ],
          .sReturn (.eChoice idCs_111 idCs_112 [(.eVar idCs_304), (.eVar idCs_285)])
        ])
    ]
  ]⟩

private def fnC_parse_and_expr_list : FnDefC :=
⟨idCs_306, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_115),
  [
    .sLet idCs_230 (.eEmptyList (.tChoice idCs_12)),
    .sLet idCs_285 (.eVar idCs_39),
    .sLet idCs_286 (.eBool true),
    .sWhile (.eVar idCs_286)
      [
        .sLet idCs_307 (.eCall idCs_291 [(.eVar idCs_285)]),
        .sCheck (.eVar idCs_307) [
          (idCs_114, [idCs_267],
            [
              .sReturn (.eChoice idCs_115 idCs_118 [(.eVar idCs_267)])
            ]),
          (idCs_112, [idCs_308, idCs_100],
            [
              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_308)),
              .sLet idCs_309 (.eCall idCs_278 [(.eVar idCs_100)]),
              .sIf (.eBin .bEq (.eVar idCs_309) (.eText txtCs_116))
                [
                  .sSet idCs_285 (.eUn .uListTail (.eVar idCs_100))
                ]
                [
                  .sSet idCs_285 (.eVar idCs_100),
                  .sSet idCs_286 (.eBool false)
                ]
            ])
        ]
      ],
    .sReturn (.eChoice idCs_115 idCs_116 [(.eUn .uListReverse (.eVar idCs_230)), (.eVar idCs_285)])
  ]⟩

private def fnC_parse_record_args : FnDefC :=
⟨idCs_310, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_119),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_10)),
    .sLet idCs_285 (.eVar idCs_39),
    .sLet idCs_286 (.eBool true),
    .sWhile (.eVar idCs_286)
      [
        .sLet idCs_311 (.eCall idCs_261 [(.eVar idCs_285)]),
        .sCheck (.eVar idCs_311) [
          (idCs_104, [idCs_267],
            [
              .sReturn (.eChoice idCs_119 idCs_121 [(.eVar idCs_267)])
            ]),
          (idCs_103, [idCs_78, idCs_266],
            [
              .sLet idCs_312 (.eCall idCs_291 [(.eVar idCs_266)]),
              .sCheck (.eVar idCs_312) [
                (idCs_114, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_119 idCs_121 [(.eVar idCs_270)])
                  ]),
                (idCs_112, [idCs_308, idCs_313],
                  [
                    .sLet idCs_314 (.eRecord idCs_10 [(idCs_1, (.eVar idCs_78)), (idCs_11, (.eVar idCs_308))]),
                    .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_314)),
                    .sIf (.eUn .uListEmpty (.eVar idCs_313))
                      [
                        .sSet idCs_285 (.eVar idCs_313),
                        .sSet idCs_286 (.eBool false)
                      ]
                      [
                        .sLet idCs_315 (.eUn .uListHead (.eVar idCs_313)),
                        .sCheck (.eVar idCs_315) [
                          (idCs_33, [],
                            [
                              .sLet idCs_316 (.eUn .uListTail (.eVar idCs_313)),
                              .sIf (.eUn .uListEmpty (.eVar idCs_316))
                                [
                                  .sReturn (.eChoice idCs_119 idCs_121 [(.eText txtCs_117)])
                                ]
                                [],
                              .sLet idCs_317 (.eUn .uListHead (.eVar idCs_316)),
                              .sCheck (.eVar idCs_317) [
                                (idCs_28, [idCs_318],
                                  [
                                    .sIf (.eBin .bEq (.eVar idCs_318) (.eText txtCs_116))
                                      [
                                        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_316))
                                      ]
                                      [
                                        .sSet idCs_285 (.eVar idCs_316)
                                      ]
                                  ]),
                                (idCs_30, [idCs_319],
                                  [
                                    .sSet idCs_285 (.eVar idCs_316)
                                  ]),
                                (idCs_31, [idCs_320],
                                  [
                                    .sSet idCs_285 (.eVar idCs_316)
                                  ]),
                                (idCs_32, [],
                                  [
                                    .sReturn (.eChoice idCs_119 idCs_121 [(.eText txtCs_118)])
                                  ]),
                                (idCs_33, [],
                                  [
                                    .sReturn (.eChoice idCs_119 idCs_121 [(.eText txtCs_119)])
                                  ]),
                                (idCs_34, [],
                                  [
                                    .sReturn (.eChoice idCs_119 idCs_121 [(.eText txtCs_120)])
                                  ]),
                                (idCs_35, [],
                                  [
                                    .sReturn (.eChoice idCs_119 idCs_121 [(.eText txtCs_121)])
                                  ]),
                                (idCs_36, [],
                                  [
                                    .sReturn (.eChoice idCs_119 idCs_121 [(.eText txtCs_122)])
                                  ])
                              ]
                            ]),
                          (idCs_28, [idCs_255],
                            [
                              .sIf (.eBin .bEq (.eVar idCs_255) (.eText txtCs_116))
                                [
                                  .sSet idCs_285 (.eUn .uListTail (.eVar idCs_313))
                                ]
                                [
                                  .sSet idCs_285 (.eVar idCs_313),
                                  .sSet idCs_286 (.eBool false)
                                ]
                            ]),
                          (idCs_30, [idCs_256],
                            [
                              .sSet idCs_285 (.eVar idCs_313),
                              .sSet idCs_286 (.eBool false)
                            ]),
                          (idCs_31, [idCs_255],
                            [
                              .sSet idCs_285 (.eVar idCs_313),
                              .sSet idCs_286 (.eBool false)
                            ]),
                          (idCs_32, [],
                            [
                              .sSet idCs_285 (.eVar idCs_313),
                              .sSet idCs_286 (.eBool false)
                            ]),
                          (idCs_34, [],
                            [
                              .sSet idCs_285 (.eVar idCs_313),
                              .sSet idCs_286 (.eBool false)
                            ]),
                          (idCs_35, [],
                            [
                              .sSet idCs_285 (.eVar idCs_313),
                              .sSet idCs_286 (.eBool false)
                            ]),
                          (idCs_36, [],
                            [
                              .sSet idCs_285 (.eVar idCs_313),
                              .sSet idCs_286 (.eBool false)
                            ])
                        ]
                      ]
                  ])
              ]
            ])
        ]
      ],
    .sReturn (.eChoice idCs_119 idCs_120 [(.eUn .uListReverse (.eVar idCs_230)), (.eVar idCs_285)])
  ]⟩

private def fnC_parse_atom : FnDefC :=
⟨idCs_302, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eChoice idCs_111 idCs_114 [(.eText txtCs_123)])
      ]
      [],
    .sLet idCs_258 (.eUn .uListHead (.eVar idCs_39)),
    .sLet idCs_100 (.eUn .uListTail (.eVar idCs_39)),
    .sCheck (.eVar idCs_258) [
      (idCs_30, [idCs_321],
        [
          .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_52 [(.eVar idCs_321)]), (.eVar idCs_100)])
        ]),
      (idCs_31, [idCs_71],
        [
          .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_57 [(.eVar idCs_71)]), (.eVar idCs_100)])
        ]),
      (idCs_34, [],
        [
          .sLet idCs_269 (.eCall idCs_279 [(.eVar idCs_100)]),
          .sCheck (.eVar idCs_269) [
            (idCs_114, [idCs_267],
              [
                .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
              ]),
            (idCs_112, [idCs_308, idCs_266],
              [
                .sLet idCs_322 (.eCall idCs_260 [(.eVar idCs_266)]),
                .sCheck (.eVar idCs_322) [
                  (idCs_101, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                    ]),
                  (idCs_99, [idCs_313],
                    [
                      .sReturn (.eChoice idCs_111 idCs_112 [(.eVar idCs_308), (.eVar idCs_313)])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_28, [idCs_255],
        [
          .sReturn (.eCall idCs_323 [(.eVar idCs_255), (.eVar idCs_100)])
        ]),
      (idCs_32, [],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eText txtCs_124)])
        ]),
      (idCs_33, [],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eText txtCs_125)])
        ]),
      (idCs_35, [],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eText txtCs_126)])
        ]),
      (idCs_36, [],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eText txtCs_127)])
        ])
    ]
  ]⟩

private def fnC_parse_word_atom : FnDefC :=
⟨idCs_323, [(idCs_265, .tText), (idCs_100, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_128))
      [
        .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_56 [(.eBool true)]), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_129))
      [
        .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_56 [(.eBool false)]), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_130))
      [
        .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_55 []), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_131))
      [
        .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_84 []), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_132))
      [
        .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_85 []), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_133))
      [
        .sLet idCs_324 (.eCall idCs_262 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_324) [
          (idCs_107, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_106, [idCs_325, idCs_266],
            [
              .sLet idCs_326 (.eCall idCs_257 [(.eText txtCs_134), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_326) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_327 (.eCall idCs_262 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_327) [
                      (idCs_107, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                        ]),
                      (idCs_106, [idCs_328, idCs_316],
                        [
                          .sIf (.eBin .bGt (.eVar idCs_325) (.eVar idCs_328))
                            [
                              .sReturn (.eChoice idCs_111 idCs_114 [(.eText txtCs_135)])
                            ]
                            [],
                          .sLet idCs_329 (.eBin .bMakePart (.eVar idCs_325) (.eVar idCs_328)),
                          .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_53 [(.eVar idCs_329)]), (.eVar idCs_316)])
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_136))
      [
        .sLet idCs_324 (.eCall idCs_262 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_324) [
          (idCs_107, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_106, [idCs_325, idCs_266],
            [
              .sLet idCs_326 (.eCall idCs_257 [(.eText txtCs_134), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_326) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_327 (.eCall idCs_262 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_327) [
                      (idCs_107, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                        ]),
                      (idCs_106, [idCs_328, idCs_316],
                        [
                          .sLet idCs_330 (.eBin .bMakeRatio (.eVar idCs_325) (.eVar idCs_328)),
                          .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_54 [(.eVar idCs_330)]), (.eVar idCs_316)])
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_137))
      [
        .sLet idCs_331 (.eCall idCs_257 [(.eText txtCs_138), (.eVar idCs_100)]),
        .sCheck (.eVar idCs_331) [
          (idCs_101, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_99, [idCs_266],
            [
              .sLet idCs_293 (.eCall idCs_257 [(.eText txtCs_33), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_293) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_332 (.eCall idCs_263 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_332) [
                      (idCs_110, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                        ]),
                      (idCs_109, [idCs_333, idCs_316],
                        [
                          .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_58 [(.eVar idCs_333)]), (.eVar idCs_316)])
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_139))
      [
        .sLet idCs_334 (.eCall idCs_257 [(.eText txtCs_140), (.eVar idCs_100)]),
        .sCheck (.eVar idCs_334) [
          (idCs_101, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_99, [idCs_266],
            [
              .sLet idCs_264 (.eCall idCs_261 [(.eVar idCs_266)]),
              .sCheck (.eVar idCs_264) [
                (idCs_104, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                  ]),
                (idCs_103, [idCs_75, idCs_313],
                  [
                    .sLet idCs_335 (.eCall idCs_257 [(.eText txtCs_141), (.eVar idCs_313)]),
                    .sCheck (.eVar idCs_335) [
                      (idCs_101, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                        ]),
                      (idCs_99, [idCs_316],
                        [
                          .sLet idCs_336 (.eCall idCs_310 [(.eVar idCs_316)]),
                          .sCheck (.eVar idCs_336) [
                            (idCs_121, [idCs_337],
                              [
                                .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_337)])
                              ]),
                            (idCs_120, [idCs_338, idCs_339],
                              [
                                .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_74 [(.eVar idCs_75), (.eVar idCs_338)]), (.eVar idCs_339)])
                              ])
                          ]
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_142))
      [
        .sLet idCs_340 (.eCall idCs_261 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_340) [
          (idCs_104, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_103, [idCs_80, idCs_266],
            [
              .sLet idCs_158 (.eCall idCs_261 [(.eVar idCs_266)]),
              .sCheck (.eVar idCs_158) [
                (idCs_104, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                  ]),
                (idCs_103, [idCs_81, idCs_313],
                  [
                    .sLet idCs_309 (.eCall idCs_278 [(.eVar idCs_313)]),
                    .sIf (.eBin .bEq (.eVar idCs_309) (.eText txtCs_141))
                      [
                        .sLet idCs_341 (.eCall idCs_306 [(.eUn .uListTail (.eVar idCs_313))]),
                        .sCheck (.eVar idCs_341) [
                          (idCs_118, [idCs_298],
                            [
                              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                            ]),
                          (idCs_116, [idCs_82, idCs_316],
                            [
                              .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_79 [(.eVar idCs_80), (.eVar idCs_81), (.eVar idCs_82)]), (.eVar idCs_316)])
                            ])
                        ]
                      ]
                      [],
                    .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_79 [(.eVar idCs_80), (.eVar idCs_81), (.eEmptyList (.tChoice idCs_12))]), (.eVar idCs_313)])
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_143))
      [
        .sLet idCs_311 (.eCall idCs_261 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_311) [
          (idCs_104, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_103, [idCs_78, idCs_266],
            [
              .sLet idCs_309 (.eCall idCs_278 [(.eVar idCs_266)]),
              .sIf (.eBin .bEq (.eVar idCs_309) (.eText txtCs_141))
                [
                  .sLet idCs_341 (.eCall idCs_306 [(.eUn .uListTail (.eVar idCs_266))]),
                  .sCheck (.eVar idCs_341) [
                    (idCs_118, [idCs_270],
                      [
                        .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                      ]),
                    (idCs_116, [idCs_82, idCs_313],
                      [
                        .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_83 [(.eVar idCs_78), (.eVar idCs_82)]), (.eVar idCs_313)])
                      ])
                  ]
                ]
                [],
              .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_83 [(.eVar idCs_78), (.eEmptyList (.tChoice idCs_12))]), (.eVar idCs_266)])
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_144))
      [
        .sLet idCs_311 (.eCall idCs_261 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_311) [
          (idCs_104, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_103, [idCs_78, idCs_266],
            [
              .sLet idCs_293 (.eCall idCs_257 [(.eText txtCs_33), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_293) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_332 (.eCall idCs_291 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_332) [
                      (idCs_114, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                        ]),
                      (idCs_112, [idCs_77, idCs_316],
                        [
                          .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_76 [(.eVar idCs_77), (.eVar idCs_78)]), (.eVar idCs_316)])
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_145))
      [
        .sLet idCs_342 (.eCall idCs_291 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_342) [
          (idCs_114, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_112, [idCs_343, idCs_266],
            [
              .sLet idCs_344 (.eCall idCs_257 [(.eText txtCs_146), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_344) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_345 (.eCall idCs_291 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_345) [
                      (idCs_114, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                        ]),
                      (idCs_112, [idCs_346, idCs_316],
                        [
                          .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_64 [(.eText txtCs_147), (.eVar idCs_346), (.eVar idCs_343)]), (.eVar idCs_316)])
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_148))
      [
        .sReturn (.eCall idCs_347 [(.eText txtCs_149), (.eText txtCs_134), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_150))
      [
        .sReturn (.eCall idCs_347 [(.eText txtCs_151), (.eText txtCs_134), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_152))
      [
        .sReturn (.eCall idCs_347 [(.eText txtCs_153), (.eText txtCs_154), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_155))
      [
        .sLet idCs_293 (.eCall idCs_257 [(.eText txtCs_33), (.eVar idCs_100)]),
        .sCheck (.eVar idCs_293) [
          (idCs_101, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_99, [idCs_266],
            [
              .sReturn (.eCall idCs_347 [(.eText txtCs_156), (.eText txtCs_154), (.eVar idCs_266)])
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_157))
      [
        .sLet idCs_293 (.eCall idCs_257 [(.eText txtCs_33), (.eVar idCs_100)]),
        .sCheck (.eVar idCs_293) [
          (idCs_101, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_99, [idCs_281],
            [
              .sLet idCs_348 (.eCall idCs_291 [(.eVar idCs_281)]),
              .sCheck (.eVar idCs_348) [
                (idCs_114, [idCs_349],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_349)])
                  ]),
                (idCs_112, [idCs_350, idCs_266],
                  [
                    .sLet idCs_351 (.eCall idCs_257 [(.eText txtCs_146), (.eVar idCs_266)]),
                    .sCheck (.eVar idCs_351) [
                      (idCs_101, [idCs_270],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                        ]),
                      (idCs_99, [idCs_313],
                        [
                          .sLet idCs_352 (.eCall idCs_291 [(.eVar idCs_313)]),
                          .sCheck (.eVar idCs_352) [
                            (idCs_114, [idCs_298],
                              [
                                .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                              ]),
                            (idCs_112, [idCs_353, idCs_316],
                              [
                                .sLet idCs_354 (.eCall idCs_257 [(.eText txtCs_158), (.eVar idCs_316)]),
                                .sCheck (.eVar idCs_354) [
                                  (idCs_101, [idCs_337],
                                    [
                                      .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_337)])
                                    ]),
                                  (idCs_99, [idCs_339],
                                    [
                                      .sLet idCs_355 (.eCall idCs_291 [(.eVar idCs_339)]),
                                      .sCheck (.eVar idCs_355) [
                                        (idCs_114, [idCs_356],
                                          [
                                            .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_356)])
                                          ]),
                                        (idCs_112, [idCs_357, idCs_358],
                                          [
                                            .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_70 [(.eVar idCs_350), (.eVar idCs_353), (.eVar idCs_357)]), (.eVar idCs_358)])
                                          ])
                                      ]
                                    ])
                                ]
                              ])
                          ]
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_159))
      [
        .sReturn (.eCall idCs_347 [(.eText txtCs_160), (.eText txtCs_154), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_161))
      [
        .sLet idCs_359 (.eCall idCs_291 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_359) [
          (idCs_114, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_112, [idCs_360, idCs_266],
            [
              .sLet idCs_293 (.eCall idCs_257 [(.eText txtCs_33), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_293) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_361 (.eCall idCs_291 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_361) [
                      (idCs_114, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                        ]),
                      (idCs_112, [idCs_362, idCs_316],
                        [
                          .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_64 [(.eText txtCs_162), (.eVar idCs_362), (.eVar idCs_360)]), (.eVar idCs_316)])
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_163))
      [
        .sReturn (.eCall idCs_347 [(.eText txtCs_164), (.eText txtCs_141), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_165))
      [
        .sReturn (.eCall idCs_347 [(.eText txtCs_166), (.eText txtCs_141), (.eVar idCs_100)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_167))
      [
        .sLet idCs_361 (.eCall idCs_291 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_361) [
          (idCs_114, [idCs_267],
            [
              .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
            ]),
          (idCs_112, [idCs_362, idCs_266],
            [
              .sLet idCs_363 (.eCall idCs_257 [(.eText txtCs_154), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_363) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_359 (.eCall idCs_291 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_359) [
                      (idCs_114, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                        ]),
                      (idCs_112, [idCs_360, idCs_316],
                        [
                          .sLet idCs_364 (.eCall idCs_257 [(.eText txtCs_168), (.eVar idCs_316)]),
                          .sCheck (.eVar idCs_364) [
                            (idCs_101, [idCs_337],
                              [
                                .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_337)])
                              ]),
                            (idCs_99, [idCs_339],
                              [
                                .sLet idCs_158 (.eCall idCs_291 [(.eVar idCs_339)]),
                                .sCheck (.eVar idCs_158) [
                                  (idCs_114, [idCs_356],
                                    [
                                      .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_356)])
                                    ]),
                                  (idCs_112, [idCs_365, idCs_358],
                                    [
                                      .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_67 [(.eVar idCs_362), (.eVar idCs_360), (.eVar idCs_365)]), (.eVar idCs_358)])
                                    ])
                                ]
                              ])
                          ]
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_60 [(.eVar idCs_265)]), (.eVar idCs_100)])
  ]⟩

private def fnC_parse_prefix_bin : FnDefC :=
⟨idCs_347, [(idCs_289, .tText), (idCs_366, .tText), (idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_111),
  [
    .sLet idCs_348 (.eCall idCs_291 [(.eVar idCs_39)]),
    .sCheck (.eVar idCs_348) [
      (idCs_114, [idCs_267],
        [
          .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_267)])
        ]),
      (idCs_112, [idCs_350, idCs_266],
        [
          .sLet idCs_367 (.eCall idCs_257 [(.eVar idCs_366), (.eVar idCs_266)]),
          .sCheck (.eVar idCs_367) [
            (idCs_101, [idCs_270],
              [
                .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_270)])
              ]),
            (idCs_99, [idCs_313],
              [
                .sLet idCs_352 (.eCall idCs_291 [(.eVar idCs_313)]),
                .sCheck (.eVar idCs_352) [
                  (idCs_114, [idCs_298],
                    [
                      .sReturn (.eChoice idCs_111 idCs_114 [(.eVar idCs_298)])
                    ]),
                  (idCs_112, [idCs_353, idCs_316],
                    [
                      .sReturn (.eChoice idCs_111 idCs_112 [(.eChoice idCs_12 idCs_64 [(.eVar idCs_289), (.eVar idCs_350), (.eVar idCs_353)]), (.eVar idCs_316)])
                    ])
                ]
              ])
          ]
        ])
    ]
  ]⟩

private def fnC_parse_binders : FnDefC :=
⟨idCs_368, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_133),
  [
    .sLet idCs_230 (.eEmptyList .tText),
    .sLet idCs_285 (.eVar idCs_39),
    .sLet idCs_286 (.eBool true),
    .sWhile (.eVar idCs_286)
      [
        .sLet idCs_264 (.eCall idCs_261 [(.eVar idCs_285)]),
        .sCheck (.eVar idCs_264) [
          (idCs_104, [idCs_267],
            [
              .sReturn (.eChoice idCs_133 idCs_136 [(.eVar idCs_267)])
            ]),
          (idCs_103, [idCs_369, idCs_266],
            [
              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_369)),
              .sLet idCs_309 (.eCall idCs_278 [(.eVar idCs_266)]),
              .sIf (.eBin .bEq (.eVar idCs_309) (.eText txtCs_116))
                [
                  .sSet idCs_285 (.eUn .uListTail (.eVar idCs_266))
                ]
                [
                  .sSet idCs_285 (.eVar idCs_266),
                  .sSet idCs_286 (.eBool false)
                ]
            ])
        ]
      ],
    .sReturn (.eChoice idCs_133 idCs_134 [(.eUn .uListReverse (.eVar idCs_230)), (.eVar idCs_285)])
  ]⟩

private def fnC_parse_stmts : FnDefC :=
⟨idCs_370, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_126),
  [
    .sLet idCs_230 (.eEmptyList (.tChoice idCs_17)),
    .sLet idCs_285 (.eVar idCs_39),
    .sLet idCs_286 (.eBool true),
    .sWhile (.eBin .bAnd (.eVar idCs_286) (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285))))
      [
        .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_285)]),
        .sIf (.eBin .bOr (.eBin .bOr (.eBin .bEq (.eVar idCs_265) (.eText txtCs_169)) (.eBin .bEq (.eVar idCs_265) (.eText txtCs_170))) (.eBin .bEq (.eVar idCs_265) (.eText txtCs_171)))
          [
            .sSet idCs_286 (.eBool false)
          ]
          [
            .sLet idCs_342 (.eCall idCs_371 [(.eVar idCs_285)]),
            .sCheck (.eVar idCs_342) [
              (idCs_125, [idCs_267],
                [
                  .sReturn (.eChoice idCs_126 idCs_129 [(.eVar idCs_267)])
                ]),
              (idCs_123, [idCs_372, idCs_100],
                [
                  .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_372)),
                  .sSet idCs_285 (.eVar idCs_100)
                ])
            ]
          ]
      ],
    .sReturn (.eChoice idCs_126 idCs_127 [(.eUn .uListReverse (.eVar idCs_230)), (.eVar idCs_285)])
  ]⟩

private def fnC_parse_check_arms : FnDefC :=
⟨idCs_373, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_130),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_13)),
    .sLet idCs_285 (.eVar idCs_39),
    .sLet idCs_286 (.eBool true),
    .sWhile (.eVar idCs_286)
      [
        .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_285)]),
        .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_171))
          [
            .sLet idCs_158 (.eCall idCs_261 [(.eUn .uListTail (.eVar idCs_285))]),
            .sCheck (.eVar idCs_158) [
              (idCs_104, [idCs_267],
                [
                  .sReturn (.eChoice idCs_130 idCs_132 [(.eVar idCs_267)])
                ]),
              (idCs_103, [idCs_81, idCs_266],
                [
                  .sIf (.eUn .uListEmpty (.eVar idCs_266))
                    [
                      .sReturn (.eChoice idCs_130 idCs_132 [(.eText txtCs_172)])
                    ]
                    [],
                  .sLet idCs_374 (.eUn .uListHead (.eVar idCs_266)),
                  .sCheck (.eVar idCs_374) [
                    (idCs_28, [idCs_318],
                      [
                        .sIf (.eBin .bEq (.eVar idCs_318) (.eText txtCs_141))
                          [
                            .sLet idCs_375 (.eCall idCs_368 [(.eUn .uListTail (.eVar idCs_266))]),
                            .sCheck (.eVar idCs_375) [
                              (idCs_136, [idCs_270],
                                [
                                  .sReturn (.eChoice idCs_130 idCs_132 [(.eVar idCs_270)])
                                ]),
                              (idCs_134, [idCs_376, idCs_313],
                                [
                                  .sLet idCs_377 (.eCall idCs_259 [(.eVar idCs_313)]),
                                  .sCheck (.eVar idCs_377) [
                                    (idCs_101, [idCs_298],
                                      [
                                        .sReturn (.eChoice idCs_130 idCs_132 [(.eVar idCs_298)])
                                      ]),
                                    (idCs_99, [idCs_316],
                                      [
                                        .sLet idCs_378 (.eCall idCs_370 [(.eVar idCs_316)]),
                                        .sCheck (.eVar idCs_378) [
                                          (idCs_129, [idCs_337],
                                            [
                                              .sReturn (.eChoice idCs_130 idCs_132 [(.eVar idCs_337)])
                                            ]),
                                          (idCs_127, [idCs_379, idCs_339],
                                            [
                                              .sLet idCs_380 (.eRecord idCs_13 [(idCs_14, (.eVar idCs_81)), (idCs_15, (.eVar idCs_376)), (idCs_16, (.eVar idCs_379))]),
                                              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_380)),
                                              .sSet idCs_285 (.eVar idCs_339)
                                            ])
                                        ]
                                      ])
                                  ]
                                ])
                            ]
                          ]
                          [
                            .sReturn (.eChoice idCs_130 idCs_132 [(.eText txtCs_173)])
                          ]
                      ]),
                    (idCs_32, [],
                      [
                        .sLet idCs_381 (.eCall idCs_370 [(.eUn .uListTail (.eVar idCs_266))]),
                        .sCheck (.eVar idCs_381) [
                          (idCs_129, [idCs_337],
                            [
                              .sReturn (.eChoice idCs_130 idCs_132 [(.eVar idCs_337)])
                            ]),
                          (idCs_127, [idCs_382, idCs_339],
                            [
                              .sLet idCs_383 (.eRecord idCs_13 [(idCs_14, (.eVar idCs_81)), (idCs_15, (.eEmptyList .tText)), (idCs_16, (.eVar idCs_382))]),
                              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_383)),
                              .sSet idCs_285 (.eVar idCs_339)
                            ])
                        ]
                      ]),
                    (idCs_30, [idCs_256],
                      [
                        .sReturn (.eChoice idCs_130 idCs_132 [(.eText txtCs_174)])
                      ]),
                    (idCs_31, [idCs_255],
                      [
                        .sReturn (.eChoice idCs_130 idCs_132 [(.eText txtCs_174)])
                      ]),
                    (idCs_33, [],
                      [
                        .sReturn (.eChoice idCs_130 idCs_132 [(.eText txtCs_174)])
                      ]),
                    (idCs_34, [],
                      [
                        .sReturn (.eChoice idCs_130 idCs_132 [(.eText txtCs_174)])
                      ]),
                    (idCs_35, [],
                      [
                        .sReturn (.eChoice idCs_130 idCs_132 [(.eText txtCs_174)])
                      ]),
                    (idCs_36, [],
                      [
                        .sReturn (.eChoice idCs_130 idCs_132 [(.eText txtCs_174)])
                      ])
                  ]
                ])
            ]
          ]
          [
            .sSet idCs_286 (.eBool false)
          ]
      ],
    .sReturn (.eChoice idCs_130 idCs_131 [(.eUn .uListReverse (.eVar idCs_230)), (.eVar idCs_285)])
  ]⟩

private def fnC_parse_stmt : FnDefC :=
⟨idCs_371, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_122),
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_39))
      [
        .sReturn (.eChoice idCs_122 idCs_125 [(.eText txtCs_175)])
      ]
      [],
    .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_39)]),
    .sLet idCs_100 (.eUn .uListTail (.eVar idCs_39)),
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_176))
      [
        .sLet idCs_264 (.eCall idCs_261 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_264) [
          (idCs_104, [idCs_267],
            [
              .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_267)])
            ]),
          (idCs_103, [idCs_81, idCs_266],
            [
              .sLet idCs_384 (.eCall idCs_257 [(.eText txtCs_177), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_384) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_312 (.eCall idCs_279 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_312) [
                      (idCs_114, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_298)])
                        ]),
                      (idCs_112, [idCs_308, idCs_316],
                        [
                          .sLet idCs_385 (.eCall idCs_259 [(.eVar idCs_316)]),
                          .sCheck (.eVar idCs_385) [
                            (idCs_101, [idCs_337],
                              [
                                .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_337)])
                              ]),
                            (idCs_99, [idCs_339],
                              [
                                .sReturn (.eChoice idCs_122 idCs_123 [(.eChoice idCs_17 idCs_86 [(.eVar idCs_81), (.eVar idCs_308)]), (.eVar idCs_339)])
                              ])
                          ]
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_178))
      [
        .sLet idCs_264 (.eCall idCs_261 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_264) [
          (idCs_104, [idCs_267],
            [
              .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_267)])
            ]),
          (idCs_103, [idCs_81, idCs_266],
            [
              .sLet idCs_364 (.eCall idCs_257 [(.eText txtCs_168), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_364) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_312 (.eCall idCs_279 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_312) [
                      (idCs_114, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_298)])
                        ]),
                      (idCs_112, [idCs_308, idCs_316],
                        [
                          .sLet idCs_385 (.eCall idCs_259 [(.eVar idCs_316)]),
                          .sCheck (.eVar idCs_385) [
                            (idCs_101, [idCs_337],
                              [
                                .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_337)])
                              ]),
                            (idCs_99, [idCs_339],
                              [
                                .sReturn (.eChoice idCs_122 idCs_123 [(.eChoice idCs_17 idCs_87 [(.eVar idCs_81), (.eVar idCs_308)]), (.eVar idCs_339)])
                              ])
                          ]
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_179))
      [
        .sLet idCs_312 (.eCall idCs_279 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_312) [
          (idCs_114, [idCs_267],
            [
              .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_267)])
            ]),
          (idCs_112, [idCs_308, idCs_266],
            [
              .sLet idCs_385 (.eCall idCs_259 [(.eVar idCs_266)]),
              .sCheck (.eVar idCs_385) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sReturn (.eChoice idCs_122 idCs_123 [(.eChoice idCs_17 idCs_88 [(.eVar idCs_308)]), (.eVar idCs_313)])
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_180))
      [
        .sLet idCs_386 (.eCall idCs_257 [(.eText txtCs_181), (.eVar idCs_100)]),
        .sCheck (.eVar idCs_386) [
          (idCs_101, [idCs_267],
            [
              .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_267)])
            ]),
          (idCs_99, [idCs_266],
            [
              .sLet idCs_312 (.eCall idCs_279 [(.eVar idCs_266)]),
              .sCheck (.eVar idCs_312) [
                (idCs_114, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_270)])
                  ]),
                (idCs_112, [idCs_308, idCs_313],
                  [
                    .sLet idCs_385 (.eCall idCs_259 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_385) [
                      (idCs_101, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_298)])
                        ]),
                      (idCs_99, [idCs_316],
                        [
                          .sReturn (.eChoice idCs_122 idCs_123 [(.eChoice idCs_17 idCs_89 [(.eVar idCs_308)]), (.eVar idCs_316)])
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_182))
      [
        .sLet idCs_340 (.eCall idCs_279 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_340) [
          (idCs_114, [idCs_267],
            [
              .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_267)])
            ]),
          (idCs_112, [idCs_387, idCs_266],
            [
              .sLet idCs_388 (.eCall idCs_259 [(.eVar idCs_266)]),
              .sCheck (.eVar idCs_388) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_389 (.eCall idCs_370 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_389) [
                      (idCs_129, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_298)])
                        ]),
                      (idCs_127, [idCs_390, idCs_316],
                        [
                          .sLet idCs_309 (.eCall idCs_278 [(.eVar idCs_316)]),
                          .sIf (.eBin .bEq (.eVar idCs_309) (.eText txtCs_170))
                            [
                              .sLet idCs_391 (.eCall idCs_259 [(.eUn .uListTail (.eVar idCs_316))]),
                              .sCheck (.eVar idCs_391) [
                                (idCs_101, [idCs_337],
                                  [
                                    .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_337)])
                                  ]),
                                (idCs_99, [idCs_339],
                                  [
                                    .sLet idCs_392 (.eCall idCs_370 [(.eVar idCs_339)]),
                                    .sCheck (.eVar idCs_392) [
                                      (idCs_129, [idCs_356],
                                        [
                                          .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_356)])
                                        ]),
                                      (idCs_127, [idCs_240, idCs_358],
                                        [
                                          .sLet idCs_393 (.eCall idCs_257 [(.eText txtCs_169), (.eVar idCs_358)]),
                                          .sCheck (.eVar idCs_393) [
                                            (idCs_101, [idCs_394],
                                              [
                                                .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_394)])
                                              ]),
                                            (idCs_99, [idCs_395],
                                              [
                                                .sLet idCs_396 (.eCall idCs_259 [(.eVar idCs_395)]),
                                                .sCheck (.eVar idCs_396) [
                                                  (idCs_101, [idCs_397],
                                                    [
                                                      .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_397)])
                                                    ]),
                                                  (idCs_99, [idCs_398],
                                                    [
                                                      .sReturn (.eChoice idCs_122 idCs_123 [(.eChoice idCs_17 idCs_90 [(.eVar idCs_387), (.eVar idCs_390), (.eVar idCs_240)]), (.eVar idCs_398)])
                                                    ])
                                                ]
                                              ])
                                          ]
                                        ])
                                    ]
                                  ])
                              ]
                            ]
                            [],
                          .sIf (.eBin .bEq (.eVar idCs_309) (.eText txtCs_169))
                            [
                              .sLet idCs_399 (.eCall idCs_259 [(.eUn .uListTail (.eVar idCs_316))]),
                              .sCheck (.eVar idCs_399) [
                                (idCs_101, [idCs_400],
                                  [
                                    .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_400)])
                                  ]),
                                (idCs_99, [idCs_401],
                                  [
                                    .sReturn (.eChoice idCs_122 idCs_123 [(.eChoice idCs_17 idCs_90 [(.eVar idCs_387), (.eVar idCs_390), (.eEmptyList (.tChoice idCs_17))]), (.eVar idCs_401)])
                                  ])
                              ]
                            ]
                            [],
                          .sReturn (.eChoice idCs_122 idCs_125 [(.eText txtCs_183)])
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_184))
      [
        .sLet idCs_340 (.eCall idCs_279 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_340) [
          (idCs_114, [idCs_267],
            [
              .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_267)])
            ]),
          (idCs_112, [idCs_387, idCs_266],
            [
              .sLet idCs_388 (.eCall idCs_259 [(.eVar idCs_266)]),
              .sCheck (.eVar idCs_388) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_375 (.eCall idCs_370 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_375) [
                      (idCs_129, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_298)])
                        ]),
                      (idCs_127, [idCs_402, idCs_316],
                        [
                          .sLet idCs_393 (.eCall idCs_257 [(.eText txtCs_169), (.eVar idCs_316)]),
                          .sCheck (.eVar idCs_393) [
                            (idCs_101, [idCs_337],
                              [
                                .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_337)])
                              ]),
                            (idCs_99, [idCs_339],
                              [
                                .sLet idCs_391 (.eCall idCs_259 [(.eVar idCs_339)]),
                                .sCheck (.eVar idCs_391) [
                                  (idCs_101, [idCs_356],
                                    [
                                      .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_356)])
                                    ]),
                                  (idCs_99, [idCs_358],
                                    [
                                      .sReturn (.eChoice idCs_122 idCs_123 [(.eChoice idCs_17 idCs_94 [(.eVar idCs_387), (.eVar idCs_402)]), (.eVar idCs_358)])
                                    ])
                                ]
                              ])
                          ]
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_185))
      [
        .sLet idCs_342 (.eCall idCs_279 [(.eVar idCs_100)]),
        .sCheck (.eVar idCs_342) [
          (idCs_114, [idCs_267],
            [
              .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_267)])
            ]),
          (idCs_112, [idCs_403, idCs_266],
            [
              .sLet idCs_388 (.eCall idCs_259 [(.eVar idCs_266)]),
              .sCheck (.eVar idCs_388) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_404 (.eCall idCs_373 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_404) [
                      (idCs_132, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_298)])
                        ]),
                      (idCs_131, [idCs_97, idCs_316],
                        [
                          .sLet idCs_393 (.eCall idCs_257 [(.eText txtCs_169), (.eVar idCs_316)]),
                          .sCheck (.eVar idCs_393) [
                            (idCs_101, [idCs_337],
                              [
                                .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_337)])
                              ]),
                            (idCs_99, [idCs_339],
                              [
                                .sLet idCs_391 (.eCall idCs_259 [(.eVar idCs_339)]),
                                .sCheck (.eVar idCs_391) [
                                  (idCs_101, [idCs_356],
                                    [
                                      .sReturn (.eChoice idCs_122 idCs_125 [(.eVar idCs_356)])
                                    ]),
                                  (idCs_99, [idCs_358],
                                    [
                                      .sReturn (.eChoice idCs_122 idCs_123 [(.eChoice idCs_17 idCs_95 [(.eVar idCs_403), (.eVar idCs_97)]), (.eVar idCs_358)])
                                    ])
                                ]
                              ])
                          ]
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ]
      [],
    .sReturn (.eChoice idCs_122 idCs_125 [(.eBin .bJoin (.eText txtCs_186) (.eVar idCs_265))])
  ]⟩

private def fnC_parse_field_decls : FnDefC :=
⟨idCs_405, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_137),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_0)),
    .sLet idCs_285 (.eVar idCs_39),
    .sLet idCs_286 (.eBool true),
    .sWhile (.eVar idCs_286)
      [
        .sLet idCs_264 (.eCall idCs_261 [(.eVar idCs_285)]),
        .sCheck (.eVar idCs_264) [
          (idCs_104, [idCs_267],
            [
              .sReturn (.eChoice idCs_137 idCs_140 [(.eVar idCs_267)])
            ]),
          (idCs_103, [idCs_78, idCs_266],
            [
              .sLet idCs_406 (.eCall idCs_257 [(.eText txtCs_187), (.eVar idCs_266)]),
              .sCheck (.eVar idCs_406) [
                (idCs_101, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_137 idCs_140 [(.eVar idCs_270)])
                  ]),
                (idCs_99, [idCs_313],
                  [
                    .sLet idCs_332 (.eCall idCs_263 [(.eVar idCs_313)]),
                    .sCheck (.eVar idCs_332) [
                      (idCs_110, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_137 idCs_140 [(.eVar idCs_298)])
                        ]),
                      (idCs_109, [idCs_407, idCs_316],
                        [
                          .sLet idCs_408 (.eRecord idCs_0 [(idCs_1, (.eVar idCs_78)), (idCs_2, (.eVar idCs_407))]),
                          .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_408)),
                          .sIf (.eUn .uListEmpty (.eVar idCs_316))
                            [
                              .sSet idCs_285 (.eVar idCs_316),
                              .sSet idCs_286 (.eBool false)
                            ]
                            [
                              .sLet idCs_315 (.eUn .uListHead (.eVar idCs_316)),
                              .sCheck (.eVar idCs_315) [
                                (idCs_33, [],
                                  [
                                    .sLet idCs_339 (.eUn .uListTail (.eVar idCs_316)),
                                    .sIf (.eUn .uListEmpty (.eVar idCs_339))
                                      [
                                        .sReturn (.eChoice idCs_137 idCs_140 [(.eText txtCs_188)])
                                      ]
                                      [],
                                    .sLet idCs_317 (.eUn .uListHead (.eVar idCs_339)),
                                    .sCheck (.eVar idCs_317) [
                                      (idCs_28, [idCs_318],
                                        [
                                          .sIf (.eBin .bEq (.eVar idCs_318) (.eText txtCs_189))
                                            [
                                              .sSet idCs_285 (.eVar idCs_316),
                                              .sSet idCs_286 (.eBool false)
                                            ]
                                            [
                                              .sIf (.eBin .bEq (.eVar idCs_318) (.eText txtCs_116))
                                                [
                                                  .sSet idCs_285 (.eUn .uListTail (.eVar idCs_339))
                                                ]
                                                [
                                                  .sSet idCs_285 (.eVar idCs_339)
                                                ]
                                            ]
                                        ]),
                                      (idCs_30, [idCs_319],
                                        [
                                          .sReturn (.eChoice idCs_137 idCs_140 [(.eText txtCs_190)])
                                        ]),
                                      (idCs_31, [idCs_320],
                                        [
                                          .sReturn (.eChoice idCs_137 idCs_140 [(.eText txtCs_190)])
                                        ]),
                                      (idCs_32, [],
                                        [
                                          .sReturn (.eChoice idCs_137 idCs_140 [(.eText txtCs_190)])
                                        ]),
                                      (idCs_33, [],
                                        [
                                          .sReturn (.eChoice idCs_137 idCs_140 [(.eText txtCs_190)])
                                        ]),
                                      (idCs_34, [],
                                        [
                                          .sReturn (.eChoice idCs_137 idCs_140 [(.eText txtCs_190)])
                                        ]),
                                      (idCs_35, [],
                                        [
                                          .sReturn (.eChoice idCs_137 idCs_140 [(.eText txtCs_190)])
                                        ]),
                                      (idCs_36, [],
                                        [
                                          .sReturn (.eChoice idCs_137 idCs_140 [(.eText txtCs_190)])
                                        ])
                                    ]
                                  ]),
                                (idCs_28, [idCs_255],
                                  [
                                    .sIf (.eBin .bEq (.eVar idCs_255) (.eText txtCs_116))
                                      [
                                        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_316))
                                      ]
                                      [
                                        .sSet idCs_285 (.eVar idCs_316),
                                        .sSet idCs_286 (.eBool false)
                                      ]
                                  ]),
                                (idCs_30, [idCs_256],
                                  [
                                    .sSet idCs_285 (.eVar idCs_316),
                                    .sSet idCs_286 (.eBool false)
                                  ]),
                                (idCs_31, [idCs_255],
                                  [
                                    .sSet idCs_285 (.eVar idCs_316),
                                    .sSet idCs_286 (.eBool false)
                                  ]),
                                (idCs_32, [],
                                  [
                                    .sSet idCs_285 (.eVar idCs_316),
                                    .sSet idCs_286 (.eBool false)
                                  ]),
                                (idCs_34, [],
                                  [
                                    .sSet idCs_285 (.eVar idCs_316),
                                    .sSet idCs_286 (.eBool false)
                                  ]),
                                (idCs_35, [],
                                  [
                                    .sSet idCs_285 (.eVar idCs_316),
                                    .sSet idCs_286 (.eBool false)
                                  ]),
                                (idCs_36, [],
                                  [
                                    .sSet idCs_285 (.eVar idCs_316),
                                    .sSet idCs_286 (.eBool false)
                                  ])
                              ]
                            ]
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ],
    .sReturn (.eChoice idCs_137 idCs_138 [(.eUn .uListReverse (.eVar idCs_230)), (.eVar idCs_285)])
  ]⟩

private def fnC_parse_variants : FnDefC :=
⟨idCs_409, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_141),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_6)),
    .sLet idCs_285 (.eVar idCs_39),
    .sLet idCs_286 (.eBool true),
    .sWhile (.eVar idCs_286)
      [
        .sLet idCs_158 (.eCall idCs_261 [(.eVar idCs_285)]),
        .sCheck (.eVar idCs_158) [
          (idCs_104, [idCs_267],
            [
              .sReturn (.eChoice idCs_141 idCs_143 [(.eVar idCs_267)])
            ]),
          (idCs_103, [idCs_81, idCs_266],
            [
              .sLet idCs_7 (.eEmptyList (.tRecord idCs_0)),
              .sLet idCs_410 (.eVar idCs_266),
              .sLet idCs_309 (.eCall idCs_278 [(.eVar idCs_266)]),
              .sIf (.eBin .bEq (.eVar idCs_309) (.eText txtCs_141))
                [
                  .sLet idCs_411 (.eCall idCs_405 [(.eUn .uListTail (.eVar idCs_266))]),
                  .sCheck (.eVar idCs_411) [
                    (idCs_140, [idCs_270],
                      [
                        .sReturn (.eChoice idCs_141 idCs_143 [(.eVar idCs_270)])
                      ]),
                    (idCs_138, [idCs_412, idCs_313],
                      [
                        .sSet idCs_7 (.eVar idCs_412),
                        .sSet idCs_410 (.eVar idCs_313)
                      ])
                  ]
                ]
                [],
              .sLet idCs_413 (.eRecord idCs_6 [(idCs_1, (.eVar idCs_81)), (idCs_7, (.eVar idCs_7))]),
              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_413)),
              .sIf (.eUn .uListEmpty (.eVar idCs_410))
                [
                  .sSet idCs_285 (.eVar idCs_410),
                  .sSet idCs_286 (.eBool false)
                ]
                [
                  .sLet idCs_315 (.eUn .uListHead (.eVar idCs_410)),
                  .sCheck (.eVar idCs_315) [
                    (idCs_33, [],
                      [
                        .sLet idCs_316 (.eUn .uListTail (.eVar idCs_410)),
                        .sIf (.eUn .uListEmpty (.eVar idCs_316))
                          [
                            .sReturn (.eChoice idCs_141 idCs_143 [(.eText txtCs_191)])
                          ]
                          [],
                        .sLet idCs_317 (.eUn .uListHead (.eVar idCs_316)),
                        .sCheck (.eVar idCs_317) [
                          (idCs_28, [idCs_318],
                            [
                              .sIf (.eBin .bEq (.eVar idCs_318) (.eText txtCs_189))
                                [
                                  .sSet idCs_285 (.eUn .uListTail (.eVar idCs_316))
                                ]
                                [
                                  .sSet idCs_285 (.eVar idCs_316)
                                ]
                            ]),
                          (idCs_30, [idCs_319],
                            [
                              .sReturn (.eChoice idCs_141 idCs_143 [(.eText txtCs_192)])
                            ]),
                          (idCs_31, [idCs_320],
                            [
                              .sReturn (.eChoice idCs_141 idCs_143 [(.eText txtCs_192)])
                            ]),
                          (idCs_32, [],
                            [
                              .sReturn (.eChoice idCs_141 idCs_143 [(.eText txtCs_192)])
                            ]),
                          (idCs_33, [],
                            [
                              .sReturn (.eChoice idCs_141 idCs_143 [(.eText txtCs_192)])
                            ]),
                          (idCs_34, [],
                            [
                              .sReturn (.eChoice idCs_141 idCs_143 [(.eText txtCs_192)])
                            ]),
                          (idCs_35, [],
                            [
                              .sReturn (.eChoice idCs_141 idCs_143 [(.eText txtCs_192)])
                            ]),
                          (idCs_36, [],
                            [
                              .sReturn (.eChoice idCs_141 idCs_143 [(.eText txtCs_192)])
                            ])
                        ]
                      ]),
                    (idCs_28, [idCs_255],
                      [
                        .sIf (.eBin .bEq (.eVar idCs_255) (.eText txtCs_189))
                          [
                            .sSet idCs_285 (.eUn .uListTail (.eVar idCs_410))
                          ]
                          [
                            .sSet idCs_285 (.eVar idCs_410),
                            .sSet idCs_286 (.eBool false)
                          ]
                      ]),
                    (idCs_30, [idCs_256],
                      [
                        .sSet idCs_285 (.eVar idCs_410),
                        .sSet idCs_286 (.eBool false)
                      ]),
                    (idCs_31, [idCs_255],
                      [
                        .sSet idCs_285 (.eVar idCs_410),
                        .sSet idCs_286 (.eBool false)
                      ]),
                    (idCs_32, [],
                      [
                        .sSet idCs_285 (.eVar idCs_410),
                        .sSet idCs_286 (.eBool false)
                      ]),
                    (idCs_34, [],
                      [
                        .sSet idCs_285 (.eVar idCs_410),
                        .sSet idCs_286 (.eBool false)
                      ]),
                    (idCs_35, [],
                      [
                        .sSet idCs_285 (.eVar idCs_410),
                        .sSet idCs_286 (.eBool false)
                      ]),
                    (idCs_36, [],
                      [
                        .sSet idCs_285 (.eVar idCs_410),
                        .sSet idCs_286 (.eBool false)
                      ])
                  ]
                ]
            ])
        ]
      ],
    .sReturn (.eChoice idCs_141 idCs_142 [(.eUn .uListReverse (.eVar idCs_230)), (.eVar idCs_285)])
  ]⟩

private def fnC_parse_program : FnDefC :=
⟨idCs_414, [(idCs_39, (.tList (.tChoice idCs_27)))], (.tChoice idCs_144),
  [
    .sLet idCs_178 (.eEmptyList (.tRecord idCs_4)),
    .sLet idCs_415 (.eEmptyList (.tRecord idCs_8)),
    .sLet idCs_210 (.eEmptyList (.tRecord idCs_18)),
    .sLet idCs_285 (.eVar idCs_39),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_265 (.eCall idCs_278 [(.eVar idCs_285)]),
        .sIf (.eBin .bOr (.eBin .bEq (.eVar idCs_265) (.eText txtCs_193)) (.eBin .bEq (.eVar idCs_265) (.eText txtCs_194)))
          [
            .sLet idCs_416 (.eCall idCs_261 [(.eUn .uListTail (.eVar idCs_285))]),
            .sCheck (.eVar idCs_416) [
              (idCs_104, [idCs_267],
                [
                  .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_267)])
                ]),
              (idCs_103, [idCs_417, idCs_266],
                [
                  .sLet idCs_418 (.eCall idCs_278 [(.eVar idCs_266)]),
                  .sIf (.eBin .bEq (.eVar idCs_418) (.eText txtCs_195))
                    [
                      .sLet idCs_419 (.eCall idCs_405 [(.eUn .uListTail (.eVar idCs_266))]),
                      .sCheck (.eVar idCs_419) [
                        (idCs_140, [idCs_270],
                          [
                            .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_270)])
                          ]),
                        (idCs_138, [idCs_420, idCs_313],
                          [
                            .sLet idCs_385 (.eCall idCs_259 [(.eVar idCs_313)]),
                            .sCheck (.eVar idCs_385) [
                              (idCs_101, [idCs_298],
                                [
                                  .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_298)])
                                ]),
                              (idCs_99, [idCs_316],
                                [
                                  .sLet idCs_421 (.eRecord idCs_4 [(idCs_1, (.eVar idCs_417)), (idCs_5, (.eVar idCs_420))]),
                                  .sSet idCs_178 (.eBin .bListPrepend (.eVar idCs_178) (.eVar idCs_421)),
                                  .sSet idCs_285 (.eVar idCs_316)
                                ])
                            ]
                          ])
                      ]
                    ]
                    [
                      .sIf (.eBin .bEq (.eVar idCs_418) (.eText txtCs_196))
                        [
                          .sLet idCs_384 (.eCall idCs_257 [(.eText txtCs_177), (.eUn .uListTail (.eVar idCs_266))]),
                          .sCheck (.eVar idCs_384) [
                            (idCs_101, [idCs_337],
                              [
                                .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_337)])
                              ]),
                            (idCs_99, [idCs_313],
                              [
                                .sLet idCs_422 (.eCall idCs_409 [(.eVar idCs_313)]),
                                .sCheck (.eVar idCs_422) [
                                  (idCs_143, [idCs_356],
                                    [
                                      .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_356)])
                                    ]),
                                  (idCs_142, [idCs_423, idCs_316],
                                    [
                                      .sLet idCs_385 (.eCall idCs_259 [(.eVar idCs_316)]),
                                      .sCheck (.eVar idCs_385) [
                                        (idCs_101, [idCs_394],
                                          [
                                            .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_394)])
                                          ]),
                                        (idCs_99, [idCs_339],
                                          [
                                            .sLet idCs_424 (.eRecord idCs_8 [(idCs_1, (.eVar idCs_417)), (idCs_9, (.eVar idCs_423))]),
                                            .sSet idCs_415 (.eBin .bListPrepend (.eVar idCs_415) (.eVar idCs_424)),
                                            .sSet idCs_285 (.eVar idCs_339)
                                          ])
                                      ]
                                    ])
                                ]
                              ])
                          ]
                        ]
                        [
                          .sReturn (.eChoice idCs_144 idCs_147 [(.eBin .bJoin (.eText txtCs_197) (.eVar idCs_417))])
                        ]
                    ]
                ])
            ]
          ]
          [
            .sIf (.eBin .bEq (.eVar idCs_265) (.eText txtCs_198))
              [
                .sLet idCs_311 (.eCall idCs_261 [(.eUn .uListTail (.eVar idCs_285))]),
                .sCheck (.eVar idCs_311) [
                  (idCs_104, [idCs_267],
                    [
                      .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_267)])
                    ]),
                  (idCs_103, [idCs_78, idCs_266],
                    [
                      .sLet idCs_19 (.eEmptyList (.tRecord idCs_0)),
                      .sLet idCs_425 (.eVar idCs_266),
                      .sLet idCs_309 (.eCall idCs_278 [(.eVar idCs_266)]),
                      .sIf (.eBin .bEq (.eVar idCs_309) (.eText txtCs_141))
                        [
                          .sLet idCs_359 (.eCall idCs_405 [(.eUn .uListTail (.eVar idCs_266))]),
                          .sCheck (.eVar idCs_359) [
                            (idCs_140, [idCs_270],
                              [
                                .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_270)])
                              ]),
                            (idCs_138, [idCs_412, idCs_313],
                              [
                                .sSet idCs_19 (.eVar idCs_412),
                                .sSet idCs_425 (.eVar idCs_313)
                              ])
                          ]
                        ]
                        [],
                      .sLet idCs_426 (.eCall idCs_257 [(.eText txtCs_199), (.eVar idCs_425)]),
                      .sCheck (.eVar idCs_426) [
                        (idCs_101, [idCs_298],
                          [
                            .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_298)])
                          ]),
                        (idCs_99, [idCs_316],
                          [
                            .sLet idCs_427 (.eCall idCs_263 [(.eVar idCs_316)]),
                            .sCheck (.eVar idCs_427) [
                              (idCs_110, [idCs_337],
                                [
                                  .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_337)])
                                ]),
                              (idCs_109, [idCs_428, idCs_339],
                                [
                                  .sLet idCs_388 (.eCall idCs_259 [(.eVar idCs_339)]),
                                  .sCheck (.eVar idCs_388) [
                                    (idCs_101, [idCs_356],
                                      [
                                        .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_356)])
                                      ]),
                                    (idCs_99, [idCs_358],
                                      [
                                        .sLet idCs_375 (.eCall idCs_370 [(.eVar idCs_358)]),
                                        .sCheck (.eVar idCs_375) [
                                          (idCs_129, [idCs_394],
                                            [
                                              .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_394)])
                                            ]),
                                          (idCs_127, [idCs_402, idCs_395],
                                            [
                                              .sLet idCs_393 (.eCall idCs_257 [(.eText txtCs_169), (.eVar idCs_395)]),
                                              .sCheck (.eVar idCs_393) [
                                                (idCs_101, [idCs_397],
                                                  [
                                                    .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_397)])
                                                  ]),
                                                (idCs_99, [idCs_398],
                                                  [
                                                    .sLet idCs_391 (.eCall idCs_259 [(.eVar idCs_398)]),
                                                    .sCheck (.eVar idCs_391) [
                                                      (idCs_101, [idCs_400],
                                                        [
                                                          .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_400)])
                                                        ]),
                                                      (idCs_99, [idCs_401],
                                                        [
                                                          .sLet idCs_429 (.eRecord idCs_18 [(idCs_1, (.eVar idCs_78)), (idCs_19, (.eVar idCs_19)), (idCs_20, (.eVar idCs_428)), (idCs_16, (.eVar idCs_402))]),
                                                          .sSet idCs_210 (.eBin .bListPrepend (.eVar idCs_210) (.eVar idCs_429)),
                                                          .sSet idCs_285 (.eVar idCs_401)
                                                        ])
                                                    ]
                                                  ])
                                              ]
                                            ])
                                        ]
                                      ])
                                  ]
                                ])
                            ]
                          ])
                      ]
                    ])
                ]
              ]
              [
                .sReturn (.eChoice idCs_144 idCs_147 [(.eBin .bJoin (.eText txtCs_200) (.eVar idCs_265))])
              ]
          ]
      ],
    .sLet idCs_430 (.eRecord idCs_21 [(idCs_22, (.eUn .uListReverse (.eVar idCs_178))), (idCs_23, (.eUn .uListReverse (.eVar idCs_415))), (idCs_24, (.eUn .uListReverse (.eVar idCs_210)))]),
    .sReturn (.eChoice idCs_144 idCs_145 [(.eVar idCs_430)])
  ]⟩

private def fnC_str_in_list : FnDefC :=
⟨idCs_431, [(idCs_77, .tText), (idCs_68, (.tList .tText))], .tBool,
  [
    .sLet idCs_285 (.eVar idCs_68),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sIf (.eBin .bEq (.eUn .uListHead (.eVar idCs_285)) (.eVar idCs_77))
          [
            .sReturn (.eBool true)
          ]
          [],
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eBool false)
  ]⟩

private def fnC_check_unique_strs : FnDefC :=
⟨idCs_432, [(idCs_433, .tText), (idCs_68, (.tList .tText))], (.tChoice idCs_167),
  [
    .sLet idCs_434 (.eEmptyList .tText),
    .sLet idCs_285 (.eVar idCs_68),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_258 (.eUn .uListHead (.eVar idCs_285)),
        .sIf (.eCall idCs_431 [(.eVar idCs_258), (.eVar idCs_434)])
          [
            .sReturn (.eChoice idCs_167 idCs_169 [(.eBin .bJoin (.eText txtCs_201) (.eBin .bJoin (.eVar idCs_433) (.eBin .bJoin (.eText txtCs_202) (.eVar idCs_258))))])
          ]
          [],
        .sSet idCs_434 (.eBin .bListPrepend (.eVar idCs_434) (.eVar idCs_258)),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eChoice idCs_167 idCs_168 [])
  ]⟩

private def fnC_check_disjoint_strs : FnDefC :=
⟨idCs_435, [(idCs_68, (.tList .tText)), (idCs_436, (.tList .tText))], (.tChoice idCs_167),
  [
    .sLet idCs_285 (.eVar idCs_68),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_258 (.eUn .uListHead (.eVar idCs_285)),
        .sIf (.eCall idCs_431 [(.eVar idCs_258), (.eVar idCs_436)])
          [
            .sReturn (.eChoice idCs_167 idCs_169 [(.eBin .bJoin (.eText txtCs_203) (.eVar idCs_258))])
          ]
          [],
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eChoice idCs_167 idCs_168 [])
  ]⟩

private def fnC_lookup_record : FnDefC :=
⟨idCs_437, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_75, .tText)], (.tChoice idCs_148),
  [
    .sLet idCs_285 (.eVar idCs_178),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_438 (.eUn .uListHead (.eVar idCs_285)),
        .sIf (.eBin .bEq (.eField (.eVar idCs_438) idCs_1) (.eVar idCs_75))
          [
            .sReturn (.eChoice idCs_148 idCs_149 [(.eVar idCs_438)])
          ]
          [],
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eChoice idCs_148 idCs_151 [])
  ]⟩

private def fnC_lookup_choice : FnDefC :=
⟨idCs_439, [(idCs_415, (.tList (.tRecord idCs_8))), (idCs_80, .tText)], (.tChoice idCs_152),
  [
    .sLet idCs_285 (.eVar idCs_415),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_321 (.eUn .uListHead (.eVar idCs_285)),
        .sIf (.eBin .bEq (.eField (.eVar idCs_321) idCs_1) (.eVar idCs_80))
          [
            .sReturn (.eChoice idCs_152 idCs_153 [(.eVar idCs_321)])
          ]
          [],
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eChoice idCs_152 idCs_155 [])
  ]⟩

private def fnC_lookup_variant : FnDefC :=
⟨idCs_440, [(idCs_182, (.tList (.tRecord idCs_6))), (idCs_81, .tText)], (.tChoice idCs_156),
  [
    .sLet idCs_285 (.eVar idCs_182),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_256 (.eUn .uListHead (.eVar idCs_285)),
        .sIf (.eBin .bEq (.eField (.eVar idCs_256) idCs_1) (.eVar idCs_81))
          [
            .sReturn (.eChoice idCs_156 idCs_157 [(.eVar idCs_256)])
          ]
          [],
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eChoice idCs_156 idCs_159 [])
  ]⟩

private def fnC_lookup_fn : FnDefC :=
⟨idCs_441, [(idCs_210, (.tList (.tRecord idCs_18))), (idCs_78, .tText)], (.tChoice idCs_160),
  [
    .sLet idCs_285 (.eVar idCs_210),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_442 (.eUn .uListHead (.eVar idCs_285)),
        .sIf (.eBin .bEq (.eField (.eVar idCs_442) idCs_1) (.eVar idCs_78))
          [
            .sReturn (.eChoice idCs_160 idCs_161 [(.eVar idCs_442)])
          ]
          [],
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eChoice idCs_160 idCs_163 [])
  ]⟩

private def fnC_lookup_field_decl : FnDefC :=
⟨idCs_443, [(idCs_420, (.tList (.tRecord idCs_0))), (idCs_78, .tText)], (.tChoice idCs_164),
  [
    .sLet idCs_285 (.eVar idCs_420),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_408 (.eUn .uListHead (.eVar idCs_285)),
        .sIf (.eBin .bEq (.eField (.eVar idCs_408) idCs_1) (.eVar idCs_78))
          [
            .sReturn (.eChoice idCs_164 idCs_165 [(.eField (.eVar idCs_408) idCs_2)])
          ]
          [],
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eChoice idCs_164 idCs_166 [])
  ]⟩

private def fnC_lookup_env : FnDefC :=
⟨idCs_444, [(idCs_214, (.tList (.tRecord idCs_25))), (idCs_81, .tText)], (.tChoice idCs_164),
  [
    .sLet idCs_285 (.eVar idCs_214),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_445 (.eUn .uListHead (.eVar idCs_285)),
        .sIf (.eBin .bEq (.eField (.eVar idCs_445) idCs_1) (.eVar idCs_81))
          [
            .sReturn (.eChoice idCs_164 idCs_165 [(.eField (.eVar idCs_445) idCs_2)])
          ]
          [],
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eChoice idCs_164 idCs_166 [])
  ]⟩

private def fnC_ftype_eq : FnDefC :=
⟨idCs_446, [(idCs_447, (.tChoice idCs_3)), (idCs_448, (.tChoice idCs_3))], .tBool,
  [
    .sReturn (.eBin .bEq (.eVar idCs_447) (.eVar idCs_448))
  ]⟩

private def fnC_resolve_type : FnDefC :=
⟨idCs_449, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_450, (.tChoice idCs_3))], (.tChoice idCs_170),
  [
    .sCheck (.eVar idCs_450) [
      (idCs_42, [],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_42 [])])
        ]),
      (idCs_43, [],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_43 [])])
        ]),
      (idCs_44, [],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_44 [])])
        ]),
      (idCs_45, [],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_45 [])])
        ]),
      (idCs_46, [],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
        ]),
      (idCs_47, [],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_47 [])])
        ]),
      (idCs_48, [idCs_49],
        [
          .sLet idCs_451 (.eCall idCs_449 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_49)]),
          .sCheck (.eVar idCs_451) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_452],
              [
                .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_48 [(.eVar idCs_452)])])
              ])
          ]
        ]),
      (idCs_50, [idCs_75],
        [
          .sLet idCs_345 (.eCall idCs_437 [(.eVar idCs_178), (.eVar idCs_75)]),
          .sCheck (.eVar idCs_345) [
            (idCs_149, [idCs_438],
              [
                .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_50 [(.eVar idCs_75)])])
              ]),
            (idCs_151, [],
              [
                .sLet idCs_453 (.eCall idCs_439 [(.eVar idCs_415), (.eVar idCs_75)]),
                .sCheck (.eVar idCs_453) [
                  (idCs_153, [idCs_321],
                    [
                      .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_51 [(.eVar idCs_75)])])
                    ]),
                  (idCs_155, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_204) (.eVar idCs_75))])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_51, [idCs_80],
        [
          .sLet idCs_454 (.eCall idCs_439 [(.eVar idCs_415), (.eVar idCs_80)]),
          .sCheck (.eVar idCs_454) [
            (idCs_153, [idCs_321],
              [
                .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_51 [(.eVar idCs_80)])])
              ]),
            (idCs_155, [],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_205) (.eVar idCs_80))])
              ])
          ]
        ])
    ]
  ]⟩

private def fnC_resolve_field_decls : FnDefC :=
⟨idCs_455, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_420, (.tList (.tRecord idCs_0)))], (.tChoice idCs_173),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_0)),
    .sLet idCs_285 (.eVar idCs_420),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_408 (.eUn .uListHead (.eVar idCs_285)),
        .sLet idCs_456 (.eCall idCs_449 [(.eVar idCs_178), (.eVar idCs_415), (.eField (.eVar idCs_408) idCs_2)]),
        .sCheck (.eVar idCs_456) [
          (idCs_172, [idCs_267],
            [
              .sReturn (.eChoice idCs_173 idCs_175 [(.eVar idCs_267)])
            ]),
          (idCs_171, [idCs_457],
            [
              .sLet idCs_458 (.eRecord idCs_0 [(idCs_1, (.eField (.eVar idCs_408) idCs_1)), (idCs_2, (.eVar idCs_457))]),
              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_458)),
              .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
            ])
        ]
      ],
    .sReturn (.eChoice idCs_173 idCs_174 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_decl_names : FnDefC :=
⟨idCs_459, [(idCs_420, (.tList (.tRecord idCs_0)))], (.tList .tText),
  [
    .sLet idCs_230 (.eEmptyList .tText),
    .sLet idCs_285 (.eVar idCs_420),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eField (.eUn .uListHead (.eVar idCs_285)) idCs_1)),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eUn .uListReverse (.eVar idCs_230))
  ]⟩

private def fnC_resolve_records : FnDefC :=
⟨idCs_460, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8)))], (.tChoice idCs_176),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_4)),
    .sLet idCs_285 (.eVar idCs_178),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_438 (.eUn .uListHead (.eVar idCs_285)),
        .sLet idCs_461 (.eCall idCs_432 [(.eText txtCs_144), (.eCall idCs_459 [(.eField (.eVar idCs_438) idCs_5)])]),
        .sCheck (.eVar idCs_461) [
          (idCs_169, [idCs_267],
            [
              .sReturn (.eChoice idCs_176 idCs_179 [(.eVar idCs_267)])
            ]),
          (idCs_168, [],
            [
              .sLet idCs_419 (.eCall idCs_455 [(.eVar idCs_178), (.eVar idCs_415), (.eField (.eVar idCs_438) idCs_5)]),
              .sCheck (.eVar idCs_419) [
                (idCs_175, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_176 idCs_179 [(.eVar idCs_270)])
                  ]),
                (idCs_174, [idCs_462],
                  [
                    .sLet idCs_313 (.eRecord idCs_4 [(idCs_1, (.eField (.eVar idCs_438) idCs_1)), (idCs_5, (.eVar idCs_462))]),
                    .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_313)),
                    .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
                  ])
              ]
            ])
        ]
      ],
    .sReturn (.eChoice idCs_176 idCs_177 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_resolve_variants : FnDefC :=
⟨idCs_463, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_423, (.tList (.tRecord idCs_6)))], (.tChoice idCs_180),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_6)),
    .sLet idCs_285 (.eVar idCs_423),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_256 (.eUn .uListHead (.eVar idCs_285)),
        .sLet idCs_461 (.eCall idCs_432 [(.eText txtCs_206), (.eCall idCs_459 [(.eField (.eVar idCs_256) idCs_7)])]),
        .sCheck (.eVar idCs_461) [
          (idCs_169, [idCs_267],
            [
              .sReturn (.eChoice idCs_180 idCs_183 [(.eVar idCs_267)])
            ]),
          (idCs_168, [],
            [
              .sLet idCs_411 (.eCall idCs_455 [(.eVar idCs_178), (.eVar idCs_415), (.eField (.eVar idCs_256) idCs_7)]),
              .sCheck (.eVar idCs_411) [
                (idCs_175, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_180 idCs_183 [(.eVar idCs_270)])
                  ]),
                (idCs_174, [idCs_464],
                  [
                    .sLet idCs_319 (.eRecord idCs_6 [(idCs_1, (.eField (.eVar idCs_256) idCs_1)), (idCs_7, (.eVar idCs_464))]),
                    .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_319)),
                    .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
                  ])
              ]
            ])
        ]
      ],
    .sReturn (.eChoice idCs_180 idCs_181 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_variant_names : FnDefC :=
⟨idCs_465, [(idCs_423, (.tList (.tRecord idCs_6)))], (.tList .tText),
  [
    .sLet idCs_230 (.eEmptyList .tText),
    .sLet idCs_285 (.eVar idCs_423),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eField (.eUn .uListHead (.eVar idCs_285)) idCs_1)),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eUn .uListReverse (.eVar idCs_230))
  ]⟩

private def fnC_resolve_choices : FnDefC :=
⟨idCs_466, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8)))], (.tChoice idCs_184),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_8)),
    .sLet idCs_285 (.eVar idCs_415),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_321 (.eUn .uListHead (.eVar idCs_285)),
        .sLet idCs_461 (.eCall idCs_432 [(.eText txtCs_207), (.eCall idCs_465 [(.eField (.eVar idCs_321) idCs_9)])]),
        .sCheck (.eVar idCs_461) [
          (idCs_169, [idCs_267],
            [
              .sReturn (.eChoice idCs_184 idCs_186 [(.eVar idCs_267)])
            ]),
          (idCs_168, [],
            [
              .sLet idCs_158 (.eCall idCs_463 [(.eVar idCs_178), (.eVar idCs_415), (.eField (.eVar idCs_321) idCs_9)]),
              .sCheck (.eVar idCs_158) [
                (idCs_183, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_184 idCs_186 [(.eVar idCs_270)])
                  ]),
                (idCs_181, [idCs_467],
                  [
                    .sLet idCs_328 (.eRecord idCs_8 [(idCs_1, (.eField (.eVar idCs_321) idCs_1)), (idCs_9, (.eVar idCs_467))]),
                    .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_328)),
                    .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
                  ])
              ]
            ])
        ]
      ],
    .sReturn (.eChoice idCs_184 idCs_185 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_norm_expr_list : FnDefC :=
⟨idCs_468, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_469, (.tList (.tChoice idCs_12)))], (.tChoice idCs_190),
  [
    .sLet idCs_230 (.eEmptyList (.tChoice idCs_12)),
    .sLet idCs_285 (.eVar idCs_469),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_312 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eUn .uListHead (.eVar idCs_285))]),
        .sCheck (.eVar idCs_312) [
          (idCs_189, [idCs_267],
            [
              .sReturn (.eChoice idCs_190 idCs_192 [(.eVar idCs_267)])
            ]),
          (idCs_188, [idCs_353],
            [
              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_353)),
              .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
            ])
        ]
      ],
    .sReturn (.eChoice idCs_190 idCs_191 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_norm_field_exprs : FnDefC :=
⟨idCs_471, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_472, (.tList (.tRecord idCs_10)))], (.tChoice idCs_193),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_10)),
    .sLet idCs_285 (.eVar idCs_472),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_314 (.eUn .uListHead (.eVar idCs_285)),
        .sLet idCs_312 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eField (.eVar idCs_314) idCs_11)]),
        .sCheck (.eVar idCs_312) [
          (idCs_189, [idCs_267],
            [
              .sReturn (.eChoice idCs_193 idCs_195 [(.eVar idCs_267)])
            ]),
          (idCs_188, [idCs_353],
            [
              .sLet idCs_473 (.eRecord idCs_10 [(idCs_1, (.eField (.eVar idCs_314) idCs_1)), (idCs_11, (.eVar idCs_353))]),
              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_473)),
              .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
            ])
        ]
      ],
    .sReturn (.eChoice idCs_193 idCs_194 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_norm_expr : FnDefC :=
⟨idCs_470, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_474, (.tChoice idCs_12))], (.tChoice idCs_187),
  [
    .sCheck (.eVar idCs_474) [
      (idCs_52, [idCs_321],
        [
          .sReturn (.eChoice idCs_187 idCs_188 [(.eVar idCs_474)])
        ]),
      (idCs_53, [idCs_475],
        [
          .sReturn (.eChoice idCs_187 idCs_188 [(.eVar idCs_474)])
        ]),
      (idCs_54, [idCs_438],
        [
          .sReturn (.eChoice idCs_187 idCs_188 [(.eVar idCs_474)])
        ]),
      (idCs_55, [],
        [
          .sReturn (.eChoice idCs_187 idCs_188 [(.eVar idCs_474)])
        ]),
      (idCs_56, [idCs_222],
        [
          .sReturn (.eChoice idCs_187 idCs_188 [(.eVar idCs_474)])
        ]),
      (idCs_57, [idCs_255],
        [
          .sReturn (.eChoice idCs_187 idCs_188 [(.eVar idCs_474)])
        ]),
      (idCs_58, [idCs_333],
        [
          .sLet idCs_332 (.eCall idCs_449 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_333)]),
          .sCheck (.eVar idCs_332) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_476],
              [
                .sReturn (.eChoice idCs_187 idCs_188 [(.eChoice idCs_12 idCs_58 [(.eVar idCs_476)])])
              ])
          ]
        ]),
      (idCs_60, [idCs_256],
        [
          .sReturn (.eChoice idCs_187 idCs_188 [(.eVar idCs_474)])
        ]),
      (idCs_61, [idCs_62, idCs_63],
        [
          .sLet idCs_404 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_63)]),
          .sCheck (.eVar idCs_404) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_477],
              [
                .sReturn (.eChoice idCs_187 idCs_188 [(.eChoice idCs_12 idCs_61 [(.eVar idCs_62), (.eVar idCs_477)])])
              ])
          ]
        ]),
      (idCs_64, [idCs_62, idCs_478, idCs_438],
        [
          .sLet idCs_345 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_478)]),
          .sCheck (.eVar idCs_345) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_479],
              [
                .sLet idCs_480 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_438)]),
                .sCheck (.eVar idCs_480) [
                  (idCs_189, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_270)])
                    ]),
                  (idCs_188, [idCs_313],
                    [
                      .sReturn (.eChoice idCs_187 idCs_188 [(.eChoice idCs_12 idCs_64 [(.eVar idCs_62), (.eVar idCs_479), (.eVar idCs_313)])])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_67, [idCs_68, idCs_69, idCs_11],
        [
          .sLet idCs_266 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_68)]),
          .sCheck (.eVar idCs_266) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_481],
              [
                .sLet idCs_313 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_69)]),
                .sCheck (.eVar idCs_313) [
                  (idCs_189, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_270)])
                    ]),
                  (idCs_188, [idCs_482],
                    [
                      .sLet idCs_316 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_11)]),
                      .sCheck (.eVar idCs_316) [
                        (idCs_189, [idCs_298],
                          [
                            .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_298)])
                          ]),
                        (idCs_188, [idCs_483],
                          [
                            .sReturn (.eChoice idCs_187 idCs_188 [(.eChoice idCs_12 idCs_67 [(.eVar idCs_481), (.eVar idCs_482), (.eVar idCs_483)])])
                          ])
                      ]
                    ])
                ]
              ])
          ]
        ]),
      (idCs_70, [idCs_71, idCs_372, idCs_484],
        [
          .sLet idCs_266 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_71)]),
          .sCheck (.eVar idCs_266) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_485],
              [
                .sLet idCs_313 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_372)]),
                .sCheck (.eVar idCs_313) [
                  (idCs_189, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_270)])
                    ]),
                  (idCs_188, [idCs_486],
                    [
                      .sLet idCs_316 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_484)]),
                      .sCheck (.eVar idCs_316) [
                        (idCs_189, [idCs_298],
                          [
                            .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_298)])
                          ]),
                        (idCs_188, [idCs_487],
                          [
                            .sReturn (.eChoice idCs_187 idCs_188 [(.eChoice idCs_12 idCs_70 [(.eVar idCs_485), (.eVar idCs_486), (.eVar idCs_487)])])
                          ])
                      ]
                    ])
                ]
              ])
          ]
        ]),
      (idCs_74, [idCs_75, idCs_472],
        [
          .sLet idCs_488 (.eCall idCs_471 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_472)]),
          .sCheck (.eVar idCs_488) [
            (idCs_195, [idCs_267],
              [
                .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_267)])
              ]),
            (idCs_194, [idCs_489],
              [
                .sReturn (.eChoice idCs_187 idCs_188 [(.eChoice idCs_12 idCs_74 [(.eVar idCs_75), (.eVar idCs_489)])])
              ])
          ]
        ]),
      (idCs_76, [idCs_77, idCs_78],
        [
          .sLet idCs_332 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_77)]),
          .sCheck (.eVar idCs_332) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_448],
              [
                .sReturn (.eChoice idCs_187 idCs_188 [(.eChoice idCs_12 idCs_76 [(.eVar idCs_448), (.eVar idCs_78)])])
              ])
          ]
        ]),
      (idCs_79, [idCs_80, idCs_81, idCs_82],
        [
          .sLet idCs_404 (.eCall idCs_468 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_82)]),
          .sCheck (.eVar idCs_404) [
            (idCs_192, [idCs_267],
              [
                .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_267)])
              ]),
            (idCs_191, [idCs_490],
              [
                .sReturn (.eChoice idCs_187 idCs_188 [(.eChoice idCs_12 idCs_79 [(.eVar idCs_80), (.eVar idCs_81), (.eVar idCs_490)])])
              ])
          ]
        ]),
      (idCs_83, [idCs_78, idCs_82],
        [
          .sLet idCs_404 (.eCall idCs_468 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_82)]),
          .sCheck (.eVar idCs_404) [
            (idCs_192, [idCs_267],
              [
                .sReturn (.eChoice idCs_187 idCs_189 [(.eVar idCs_267)])
              ]),
            (idCs_191, [idCs_490],
              [
                .sReturn (.eChoice idCs_187 idCs_188 [(.eChoice idCs_12 idCs_83 [(.eVar idCs_78), (.eVar idCs_490)])])
              ])
          ]
        ]),
      (idCs_84, [],
        [
          .sReturn (.eChoice idCs_187 idCs_188 [(.eVar idCs_474)])
        ]),
      (idCs_85, [],
        [
          .sReturn (.eChoice idCs_187 idCs_188 [(.eVar idCs_474)])
        ])
    ]
  ]⟩

private def fnC_norm_stmts : FnDefC :=
⟨idCs_491, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_492, (.tList (.tChoice idCs_17)))], (.tChoice idCs_199),
  [
    .sLet idCs_230 (.eEmptyList (.tChoice idCs_17)),
    .sLet idCs_285 (.eVar idCs_492),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_342 (.eCall idCs_493 [(.eVar idCs_178), (.eVar idCs_415), (.eUn .uListHead (.eVar idCs_285))]),
        .sCheck (.eVar idCs_342) [
          (idCs_198, [idCs_267],
            [
              .sReturn (.eChoice idCs_199 idCs_201 [(.eVar idCs_267)])
            ]),
          (idCs_197, [idCs_320],
            [
              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_320)),
              .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
            ])
        ]
      ],
    .sReturn (.eChoice idCs_199 idCs_200 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_norm_arms : FnDefC :=
⟨idCs_494, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_97, (.tList (.tRecord idCs_13)))], (.tChoice idCs_202),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_13)),
    .sLet idCs_285 (.eVar idCs_97),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_380 (.eUn .uListHead (.eVar idCs_285)),
        .sLet idCs_375 (.eCall idCs_491 [(.eVar idCs_178), (.eVar idCs_415), (.eField (.eVar idCs_380) idCs_16)]),
        .sCheck (.eVar idCs_375) [
          (idCs_201, [idCs_267],
            [
              .sReturn (.eChoice idCs_202 idCs_204 [(.eVar idCs_267)])
            ]),
          (idCs_200, [idCs_495],
            [
              .sLet idCs_383 (.eRecord idCs_13 [(idCs_14, (.eField (.eVar idCs_380) idCs_14)), (idCs_15, (.eField (.eVar idCs_380) idCs_15)), (idCs_16, (.eVar idCs_495))]),
              .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_383)),
              .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
            ])
        ]
      ],
    .sReturn (.eChoice idCs_202 idCs_203 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_norm_stmt : FnDefC :=
⟨idCs_493, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_255, (.tChoice idCs_17))], (.tChoice idCs_196),
  [
    .sCheck (.eVar idCs_255) [
      (idCs_86, [idCs_81, idCs_308],
        [
          .sLet idCs_312 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_308)]),
          .sCheck (.eVar idCs_312) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_353],
              [
                .sReturn (.eChoice idCs_196 idCs_197 [(.eChoice idCs_17 idCs_86 [(.eVar idCs_81), (.eVar idCs_353)])])
              ])
          ]
        ]),
      (idCs_87, [idCs_81, idCs_308],
        [
          .sLet idCs_312 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_308)]),
          .sCheck (.eVar idCs_312) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_353],
              [
                .sReturn (.eChoice idCs_196 idCs_197 [(.eChoice idCs_17 idCs_87 [(.eVar idCs_81), (.eVar idCs_353)])])
              ])
          ]
        ]),
      (idCs_88, [idCs_308],
        [
          .sLet idCs_312 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_308)]),
          .sCheck (.eVar idCs_312) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_353],
              [
                .sReturn (.eChoice idCs_196 idCs_197 [(.eChoice idCs_17 idCs_88 [(.eVar idCs_353)])])
              ])
          ]
        ]),
      (idCs_89, [idCs_308],
        [
          .sLet idCs_312 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_308)]),
          .sCheck (.eVar idCs_312) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_353],
              [
                .sReturn (.eChoice idCs_196 idCs_197 [(.eChoice idCs_17 idCs_89 [(.eVar idCs_353)])])
              ])
          ]
        ]),
      (idCs_90, [idCs_91, idCs_390, idCs_240],
        [
          .sLet idCs_340 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_91)]),
          .sCheck (.eVar idCs_340) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_328],
              [
                .sLet idCs_389 (.eCall idCs_491 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_390)]),
                .sCheck (.eVar idCs_389) [
                  (idCs_201, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_270)])
                    ]),
                  (idCs_200, [idCs_496],
                    [
                      .sLet idCs_392 (.eCall idCs_491 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_240)]),
                      .sCheck (.eVar idCs_392) [
                        (idCs_201, [idCs_298],
                          [
                            .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_298)])
                          ]),
                        (idCs_200, [idCs_497],
                          [
                            .sReturn (.eChoice idCs_196 idCs_197 [(.eChoice idCs_17 idCs_90 [(.eVar idCs_328), (.eVar idCs_496), (.eVar idCs_497)])])
                          ])
                      ]
                    ])
                ]
              ])
          ]
        ]),
      (idCs_94, [idCs_91, idCs_16],
        [
          .sLet idCs_340 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_91)]),
          .sCheck (.eVar idCs_340) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_328],
              [
                .sLet idCs_375 (.eCall idCs_491 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_16)]),
                .sCheck (.eVar idCs_375) [
                  (idCs_201, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_270)])
                    ]),
                  (idCs_200, [idCs_495],
                    [
                      .sReturn (.eChoice idCs_196 idCs_197 [(.eChoice idCs_17 idCs_94 [(.eVar idCs_328), (.eVar idCs_495)])])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_95, [idCs_96, idCs_97],
        [
          .sLet idCs_342 (.eCall idCs_470 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_96)]),
          .sCheck (.eVar idCs_342) [
            (idCs_189, [idCs_267],
              [
                .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_267)])
              ]),
            (idCs_188, [idCs_320],
              [
                .sLet idCs_404 (.eCall idCs_494 [(.eVar idCs_178), (.eVar idCs_415), (.eVar idCs_97)]),
                .sCheck (.eVar idCs_404) [
                  (idCs_204, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_196 idCs_198 [(.eVar idCs_270)])
                    ]),
                  (idCs_203, [idCs_498],
                    [
                      .sReturn (.eChoice idCs_196 idCs_197 [(.eChoice idCs_17 idCs_95 [(.eVar idCs_320), (.eVar idCs_498)])])
                    ])
                ]
              ])
          ]
        ])
    ]
  ]⟩

private def fnC_norm_fns : FnDefC :=
⟨idCs_499, [(idCs_178, (.tList (.tRecord idCs_4))), (idCs_415, (.tList (.tRecord idCs_8))), (idCs_210, (.tList (.tRecord idCs_18)))], (.tChoice idCs_208),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_18)),
    .sLet idCs_285 (.eVar idCs_210),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_442 (.eUn .uListHead (.eVar idCs_285)),
        .sLet idCs_461 (.eCall idCs_432 [(.eText txtCs_208), (.eCall idCs_459 [(.eField (.eVar idCs_442) idCs_19)])]),
        .sCheck (.eVar idCs_461) [
          (idCs_169, [idCs_267],
            [
              .sReturn (.eChoice idCs_208 idCs_211 [(.eVar idCs_267)])
            ]),
          (idCs_168, [],
            [
              .sLet idCs_359 (.eCall idCs_455 [(.eVar idCs_178), (.eVar idCs_415), (.eField (.eVar idCs_442) idCs_19)]),
              .sCheck (.eVar idCs_359) [
                (idCs_175, [idCs_270],
                  [
                    .sReturn (.eChoice idCs_208 idCs_211 [(.eVar idCs_270)])
                  ]),
                (idCs_174, [idCs_464],
                  [
                    .sLet idCs_427 (.eCall idCs_449 [(.eVar idCs_178), (.eVar idCs_415), (.eField (.eVar idCs_442) idCs_20)]),
                    .sCheck (.eVar idCs_427) [
                      (idCs_172, [idCs_298],
                        [
                          .sReturn (.eChoice idCs_208 idCs_211 [(.eVar idCs_298)])
                        ]),
                      (idCs_171, [idCs_500],
                        [
                          .sLet idCs_375 (.eCall idCs_491 [(.eVar idCs_178), (.eVar idCs_415), (.eField (.eVar idCs_442) idCs_16)]),
                          .sCheck (.eVar idCs_375) [
                            (idCs_201, [idCs_337],
                              [
                                .sReturn (.eChoice idCs_208 idCs_211 [(.eVar idCs_337)])
                              ]),
                            (idCs_200, [idCs_501],
                              [
                                .sLet idCs_502 (.eRecord idCs_18 [(idCs_1, (.eField (.eVar idCs_442) idCs_1)), (idCs_19, (.eVar idCs_464)), (idCs_20, (.eVar idCs_500)), (idCs_16, (.eVar idCs_501))]),
                                .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_502)),
                                .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
                              ])
                          ]
                        ])
                    ]
                  ])
              ]
            ])
        ]
      ],
    .sReturn (.eChoice idCs_208 idCs_209 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_rec_names : FnDefC :=
⟨idCs_503, [(idCs_178, (.tList (.tRecord idCs_4)))], (.tList .tText),
  [
    .sLet idCs_230 (.eEmptyList .tText),
    .sLet idCs_285 (.eVar idCs_178),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eField (.eUn .uListHead (.eVar idCs_285)) idCs_1)),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eUn .uListReverse (.eVar idCs_230))
  ]⟩

private def fnC_choice_names : FnDefC :=
⟨idCs_504, [(idCs_415, (.tList (.tRecord idCs_8)))], (.tList .tText),
  [
    .sLet idCs_230 (.eEmptyList .tText),
    .sLet idCs_285 (.eVar idCs_415),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eField (.eUn .uListHead (.eVar idCs_285)) idCs_1)),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eUn .uListReverse (.eVar idCs_230))
  ]⟩

private def fnC_fn_names : FnDefC :=
⟨idCs_505, [(idCs_210, (.tList (.tRecord idCs_18)))], (.tList .tText),
  [
    .sLet idCs_230 (.eEmptyList .tText),
    .sLet idCs_285 (.eVar idCs_210),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eField (.eUn .uListHead (.eVar idCs_285)) idCs_1)),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eUn .uListReverse (.eVar idCs_230))
  ]⟩

private def fnC_normalize_program : FnDefC :=
⟨idCs_506, [(idCs_475, (.tRecord idCs_21))], (.tChoice idCs_144),
  [
    .sLet idCs_507 (.eCall idCs_503 [(.eField (.eVar idCs_475) idCs_22)]),
    .sLet idCs_508 (.eCall idCs_504 [(.eField (.eVar idCs_475) idCs_23)]),
    .sLet idCs_210 (.eCall idCs_505 [(.eField (.eVar idCs_475) idCs_24)]),
    .sLet idCs_509 (.eCall idCs_432 [(.eText txtCs_209), (.eVar idCs_507)]),
    .sCheck (.eVar idCs_509) [
      (idCs_169, [idCs_267],
        [
          .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_267)])
        ]),
      (idCs_168, [],
        [
          .sLet idCs_510 (.eCall idCs_432 [(.eText txtCs_142), (.eVar idCs_508)]),
          .sCheck (.eVar idCs_510) [
            (idCs_169, [idCs_270],
              [
                .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_270)])
              ]),
            (idCs_168, [],
              [
                .sLet idCs_511 (.eCall idCs_435 [(.eVar idCs_507), (.eVar idCs_508)]),
                .sCheck (.eVar idCs_511) [
                  (idCs_169, [idCs_298],
                    [
                      .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_298)])
                    ]),
                  (idCs_168, [],
                    [
                      .sLet idCs_512 (.eCall idCs_432 [(.eText txtCs_210), (.eVar idCs_210)]),
                      .sCheck (.eVar idCs_512) [
                        (idCs_169, [idCs_337],
                          [
                            .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_337)])
                          ]),
                        (idCs_168, [],
                          [
                            .sLet idCs_480 (.eCall idCs_460 [(.eField (.eVar idCs_475) idCs_22), (.eField (.eVar idCs_475) idCs_23)]),
                            .sCheck (.eVar idCs_480) [
                              (idCs_179, [idCs_356],
                                [
                                  .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_356)])
                                ]),
                              (idCs_177, [idCs_513],
                                [
                                  .sLet idCs_340 (.eCall idCs_466 [(.eVar idCs_513), (.eField (.eVar idCs_475) idCs_23)]),
                                  .sCheck (.eVar idCs_340) [
                                    (idCs_186, [idCs_394],
                                      [
                                        .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_394)])
                                      ]),
                                    (idCs_185, [idCs_514],
                                      [
                                        .sLet idCs_488 (.eCall idCs_499 [(.eVar idCs_513), (.eVar idCs_514), (.eField (.eVar idCs_475) idCs_24)]),
                                        .sCheck (.eVar idCs_488) [
                                          (idCs_211, [idCs_397],
                                            [
                                              .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_397)])
                                            ]),
                                          (idCs_209, [idCs_515],
                                            [
                                              .sReturn (.eChoice idCs_144 idCs_145 [(.eRecord idCs_21 [(idCs_22, (.eVar idCs_513)), (idCs_23, (.eVar idCs_514)), (idCs_24, (.eVar idCs_515))])])
                                            ])
                                        ]
                                      ])
                                  ]
                                ])
                            ]
                          ])
                      ]
                    ])
                ]
              ])
          ]
        ])
    ]
  ]⟩

private def fnC_check_unop : FnDefC :=
⟨idCs_516, [(idCs_62, .tText), (idCs_517, (.tChoice idCs_3))], (.tChoice idCs_170),
  [
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_67))
      [
        .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_47 [])])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_35))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_46 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_211)])
      ]
      [],
    .sIf (.eBin .bOr (.eBin .bOr (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_37)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_39))) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_41))) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_43)))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_43 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_43 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_212))])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_45))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_43 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_213)])
      ]
      [],
    .sIf (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_47)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_49)))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_43 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_42 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_214)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_51))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_43 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_44 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_215)])
      ]
      [],
    .sIf (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_53)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_55)))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_44 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_42 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_216)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_57))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_44 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_44 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_217)])
      ]
      [],
    .sIf (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_59)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_61)))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_44 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_45 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_218)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_63))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_45 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_45 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_219)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_65))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_45 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_220)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_69))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_47 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_221)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_73))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_42 []))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_47 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_222)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_81))
      [
        .sIf (.eBin .bEq (.eVar idCs_517) (.eChoice idCs_3 idCs_48 [(.eChoice idCs_3 idCs_47 [])]))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_47 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_223)])
      ]
      [],
    .sCheck (.eVar idCs_517) [
      (idCs_48, [idCs_49],
        [
          .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_71))
            [
              .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
            ]
            [],
          .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_75))
            [
              .sReturn (.eChoice idCs_170 idCs_171 [(.eVar idCs_49)])
            ]
            [],
          .sIf (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_77)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_79)))
            [
              .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_48 [(.eVar idCs_49)])])
            ]
            [],
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_224) (.eVar idCs_62))])
        ]),
      (idCs_42, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_43, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_44, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_45, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_46, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_47, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_50, [idCs_334],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_51, [idCs_518],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ])
    ]
  ]⟩

private def fnC_check_binop : FnDefC :=
⟨idCs_519, [(idCs_62, .tText), (idCs_520, (.tChoice idCs_3)), (idCs_456, (.tChoice idCs_3))], (.tChoice idCs_170),
  [
    .sIf (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_98)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_100)))
      [
        .sIf (.eBin .bEq (.eVar idCs_520) (.eVar idCs_456))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_226)])
      ]
      [],
    .sIf (.eBin .bOr (.eBin .bOr (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_102)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_104))) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_106))) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_108)))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eVar idCs_456)) (.eBin .bOr (.eBin .bOr (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_42 [])) (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_43 []))) (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_44 []))))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_227)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_92))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eVar idCs_456)) (.eBin .bOr (.eBin .bOr (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_42 [])) (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_44 []))) (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_45 []))))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eVar idCs_520)])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_228)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_94))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eVar idCs_456)) (.eBin .bOr (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_42 [])) (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_45 []))))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eVar idCs_520)])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_229)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_84))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eVar idCs_456)) (.eBin .bOr (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_42 [])) (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_44 []))))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eVar idCs_520)])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_230)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_86))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_44 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_44 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_44 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_231)])
      ]
      [],
    .sIf (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_88)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_90)))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_42 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_42 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_42 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_232)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_110))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_42 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_42 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_233)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_147))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_43 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_43 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_43 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_234)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_149))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_42 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_42 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_43 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_235)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_151))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_42 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_42 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_44 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_236)])
      ]
      [],
    .sIf (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_114)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_112)))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_46 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_46 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_237)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_96))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_47 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_47 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_47 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_238)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_153))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_47 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_42 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_239)])
      ]
      [],
    .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_156))
      [
        .sIf (.eBin .bAnd (.eBin .bEq (.eVar idCs_520) (.eChoice idCs_3 idCs_47 [])) (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_42 [])))
          [
            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_42 [])])
          ]
          [],
        .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_240)])
      ]
      [],
    .sCheck (.eVar idCs_520) [
      (idCs_48, [idCs_49],
        [
          .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_160))
            [
              .sIf (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_42 []))
                [
                  .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
                ]
                [],
              .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_241)])
            ]
            [],
          .sIf (.eBin .bEq (.eVar idCs_62) (.eText txtCs_162))
            [
              .sIf (.eBin .bEq (.eVar idCs_456) (.eChoice idCs_3 idCs_42 []))
                [
                  .sReturn (.eChoice idCs_170 idCs_171 [(.eVar idCs_49)])
                ]
                [],
              .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_242)])
            ]
            [],
          .sIf (.eBin .bOr (.eBin .bEq (.eVar idCs_62) (.eText txtCs_164)) (.eBin .bEq (.eVar idCs_62) (.eText txtCs_166)))
            [
              .sIf (.eBin .bEq (.eVar idCs_456) (.eVar idCs_49))
                [
                  .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_48 [(.eVar idCs_49)])])
                ]
                [],
              .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_243)])
            ]
            [],
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_244) (.eVar idCs_62))])
        ]),
      (idCs_42, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_43, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_44, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_45, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_46, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_47, [],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_50, [idCs_334],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ]),
      (idCs_51, [idCs_518],
        [
          .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eVar idCs_62) (.eText txtCs_225))])
        ])
    ]
  ]⟩

private def fnC_check_arg_types : FnDefC :=
⟨idCs_521, [(idCs_522, (.tRecord idCs_26)), (idCs_214, (.tList (.tRecord idCs_25))), (idCs_523, .tText), (idCs_524, (.tList (.tRecord idCs_0))), (idCs_82, (.tList (.tChoice idCs_12)))], (.tChoice idCs_167),
  [
    .sLet idCs_525 (.eVar idCs_524),
    .sLet idCs_526 (.eVar idCs_82),
    .sWhile (.eBin .bAnd (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_525))) (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_526))))
      [
        .sLet idCs_408 (.eUn .uListHead (.eVar idCs_525)),
        .sLet idCs_527 (.eUn .uListHead (.eVar idCs_526)),
        .sLet idCs_332 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_527)]),
        .sCheck (.eVar idCs_332) [
          (idCs_172, [idCs_267],
            [
              .sReturn (.eChoice idCs_167 idCs_169 [(.eVar idCs_267)])
            ]),
          (idCs_171, [idCs_529],
            [
              .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_529) (.eField (.eVar idCs_408) idCs_2)))
                [
                  .sReturn (.eChoice idCs_167 idCs_169 [(.eBin .bJoin (.eText txtCs_245) (.eVar idCs_523))])
                ]
                [],
              .sSet idCs_525 (.eUn .uListTail (.eVar idCs_525)),
              .sSet idCs_526 (.eUn .uListTail (.eVar idCs_526))
            ])
        ]
      ],
    .sIf (.eBin .bOr (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_525))) (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_526))))
      [
        .sReturn (.eChoice idCs_167 idCs_169 [(.eBin .bJoin (.eText txtCs_246) (.eVar idCs_523))])
      ]
      [],
    .sReturn (.eChoice idCs_167 idCs_168 [])
  ]⟩

private def fnC_check_record_fields : FnDefC :=
⟨idCs_530, [(idCs_522, (.tRecord idCs_26)), (idCs_214, (.tList (.tRecord idCs_25))), (idCs_75, .tText), (idCs_524, (.tList (.tRecord idCs_0))), (idCs_82, (.tList (.tRecord idCs_10)))], (.tChoice idCs_167),
  [
    .sLet idCs_525 (.eVar idCs_524),
    .sLet idCs_526 (.eVar idCs_82),
    .sWhile (.eBin .bAnd (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_525))) (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_526))))
      [
        .sLet idCs_408 (.eUn .uListHead (.eVar idCs_525)),
        .sLet idCs_314 (.eUn .uListHead (.eVar idCs_526)),
        .sIf (.eUn .uNot (.eBin .bEq (.eField (.eVar idCs_408) idCs_1) (.eField (.eVar idCs_314) idCs_1)))
          [
            .sReturn (.eChoice idCs_167 idCs_169 [(.eBin .bJoin (.eText txtCs_247) (.eBin .bJoin (.eVar idCs_75) (.eBin .bJoin (.eText txtCs_248) (.eField (.eVar idCs_408) idCs_1))))])
          ]
          [],
        .sLet idCs_332 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eField (.eVar idCs_314) idCs_11)]),
        .sCheck (.eVar idCs_332) [
          (idCs_172, [idCs_267],
            [
              .sReturn (.eChoice idCs_167 idCs_169 [(.eVar idCs_267)])
            ]),
          (idCs_171, [idCs_529],
            [
              .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_529) (.eField (.eVar idCs_408) idCs_2)))
                [
                  .sReturn (.eChoice idCs_167 idCs_169 [(.eBin .bJoin (.eText txtCs_249) (.eVar idCs_75))])
                ]
                [],
              .sSet idCs_525 (.eUn .uListTail (.eVar idCs_525)),
              .sSet idCs_526 (.eUn .uListTail (.eVar idCs_526))
            ])
        ]
      ],
    .sIf (.eBin .bOr (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_525))) (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_526))))
      [
        .sReturn (.eChoice idCs_167 idCs_169 [(.eBin .bJoin (.eText txtCs_250) (.eVar idCs_75))])
      ]
      [],
    .sReturn (.eChoice idCs_167 idCs_168 [])
  ]⟩

private def fnC_check_expr : FnDefC :=
⟨idCs_528, [(idCs_522, (.tRecord idCs_26)), (idCs_214, (.tList (.tRecord idCs_25))), (idCs_474, (.tChoice idCs_12))], (.tChoice idCs_170),
  [
    .sCheck (.eVar idCs_474) [
      (idCs_52, [idCs_321],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_42 [])])
        ]),
      (idCs_53, [idCs_475],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_43 [])])
        ]),
      (idCs_54, [idCs_438],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_44 [])])
        ]),
      (idCs_55, [],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_45 [])])
        ]),
      (idCs_56, [idCs_222],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_46 [])])
        ]),
      (idCs_57, [idCs_255],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_47 [])])
        ]),
      (idCs_58, [idCs_333],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_48 [(.eVar idCs_333)])])
        ]),
      (idCs_60, [idCs_81],
        [
          .sLet idCs_531 (.eCall idCs_444 [(.eVar idCs_214), (.eVar idCs_81)]),
          .sCheck (.eVar idCs_531) [
            (idCs_165, [idCs_532],
              [
                .sReturn (.eChoice idCs_170 idCs_171 [(.eVar idCs_532)])
              ]),
            (idCs_166, [],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_251) (.eVar idCs_81))])
              ])
          ]
        ]),
      (idCs_61, [idCs_62, idCs_63],
        [
          .sLet idCs_404 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_63)]),
          .sCheck (.eVar idCs_404) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_529],
              [
                .sReturn (.eCall idCs_516 [(.eVar idCs_62), (.eVar idCs_529)])
              ])
          ]
        ]),
      (idCs_64, [idCs_62, idCs_478, idCs_438],
        [
          .sLet idCs_345 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_478)]),
          .sCheck (.eVar idCs_345) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_520],
              [
                .sLet idCs_480 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_438)]),
                .sCheck (.eVar idCs_480) [
                  (idCs_172, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_270)])
                    ]),
                  (idCs_171, [idCs_456],
                    [
                      .sReturn (.eCall idCs_519 [(.eVar idCs_62), (.eVar idCs_520), (.eVar idCs_456)])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_67, [idCs_68, idCs_69, idCs_11],
        [
          .sLet idCs_361 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_68)]),
          .sCheck (.eVar idCs_361) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_533],
              [
                .sCheck (.eVar idCs_533) [
                  (idCs_48, [idCs_49],
                    [
                      .sLet idCs_359 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_69)]),
                      .sCheck (.eVar idCs_359) [
                        (idCs_172, [idCs_270],
                          [
                            .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_270)])
                          ]),
                        (idCs_171, [idCs_534],
                          [
                            .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_534) (.eChoice idCs_3 idCs_42 [])))
                              [
                                .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_252)])
                              ]
                              [],
                            .sLet idCs_158 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_11)]),
                            .sCheck (.eVar idCs_158) [
                              (idCs_172, [idCs_298],
                                [
                                  .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_298)])
                                ]),
                              (idCs_171, [idCs_532],
                                [
                                  .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_532) (.eVar idCs_49)))
                                    [
                                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_253)])
                                    ]
                                    [],
                                  .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_48 [(.eVar idCs_49)])])
                                ])
                            ]
                          ])
                      ]
                    ]),
                  (idCs_42, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_254)])
                    ]),
                  (idCs_43, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_254)])
                    ]),
                  (idCs_44, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_254)])
                    ]),
                  (idCs_45, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_254)])
                    ]),
                  (idCs_46, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_254)])
                    ]),
                  (idCs_47, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_254)])
                    ]),
                  (idCs_50, [idCs_334],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_254)])
                    ]),
                  (idCs_51, [idCs_518],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_254)])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_70, [idCs_71, idCs_372, idCs_484],
        [
          .sLet idCs_332 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_71)]),
          .sCheck (.eVar idCs_332) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_535],
              [
                .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_535) (.eChoice idCs_3 idCs_47 [])))
                  [
                    .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_255)])
                  ]
                  [],
                .sLet idCs_342 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_372)]),
                .sCheck (.eVar idCs_342) [
                  (idCs_172, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_270)])
                    ]),
                  (idCs_171, [idCs_536],
                    [
                      .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_536) (.eChoice idCs_3 idCs_42 [])))
                        [
                          .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_256)])
                        ]
                        [],
                      .sLet idCs_537 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_484)]),
                      .sCheck (.eVar idCs_537) [
                        (idCs_172, [idCs_298],
                          [
                            .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_298)])
                          ]),
                        (idCs_171, [idCs_538],
                          [
                            .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_538) (.eChoice idCs_3 idCs_42 [])))
                              [
                                .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_257)])
                              ]
                              [],
                            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_47 [])])
                          ])
                      ]
                    ])
                ]
              ])
          ]
        ]),
      (idCs_74, [idCs_75, idCs_338],
        [
          .sLet idCs_531 (.eCall idCs_437 [(.eField (.eVar idCs_522) idCs_22), (.eVar idCs_75)]),
          .sCheck (.eVar idCs_531) [
            (idCs_151, [],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_258) (.eVar idCs_75))])
              ]),
            (idCs_149, [idCs_421],
              [
                .sLet idCs_539 (.eCall idCs_530 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_75), (.eField (.eVar idCs_421) idCs_5), (.eVar idCs_338)]),
                .sCheck (.eVar idCs_539) [
                  (idCs_169, [idCs_267],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_267)])
                    ]),
                  (idCs_168, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_50 [(.eVar idCs_75)])])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_76, [idCs_77, idCs_78],
        [
          .sLet idCs_332 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_77)]),
          .sCheck (.eVar idCs_332) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_535],
              [
                .sCheck (.eVar idCs_535) [
                  (idCs_50, [idCs_75],
                    [
                      .sLet idCs_531 (.eCall idCs_437 [(.eField (.eVar idCs_522) idCs_22), (.eVar idCs_75)]),
                      .sCheck (.eVar idCs_531) [
                        (idCs_151, [],
                          [
                            .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_258) (.eVar idCs_75))])
                          ]),
                        (idCs_149, [idCs_421],
                          [
                            .sLet idCs_540 (.eCall idCs_443 [(.eField (.eVar idCs_421) idCs_5), (.eVar idCs_78)]),
                            .sCheck (.eVar idCs_540) [
                              (idCs_166, [],
                                [
                                  .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_247) (.eBin .bJoin (.eVar idCs_75) (.eBin .bJoin (.eText txtCs_259) (.eVar idCs_78))))])
                                ]),
                              (idCs_165, [idCs_407],
                                [
                                  .sReturn (.eChoice idCs_170 idCs_171 [(.eVar idCs_407)])
                                ])
                            ]
                          ])
                      ]
                    ]),
                  (idCs_42, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_260)])
                    ]),
                  (idCs_43, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_260)])
                    ]),
                  (idCs_44, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_260)])
                    ]),
                  (idCs_45, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_260)])
                    ]),
                  (idCs_46, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_260)])
                    ]),
                  (idCs_47, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_260)])
                    ]),
                  (idCs_48, [idCs_49],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_260)])
                    ]),
                  (idCs_51, [idCs_518],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eText txtCs_260)])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_79, [idCs_80, idCs_81, idCs_82],
        [
          .sLet idCs_541 (.eCall idCs_439 [(.eField (.eVar idCs_522) idCs_23), (.eVar idCs_80)]),
          .sCheck (.eVar idCs_541) [
            (idCs_155, [],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_205) (.eVar idCs_80))])
              ]),
            (idCs_153, [idCs_424],
              [
                .sLet idCs_542 (.eCall idCs_440 [(.eField (.eVar idCs_424) idCs_9), (.eVar idCs_81)]),
                .sCheck (.eVar idCs_542) [
                  (idCs_159, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_261) (.eBin .bJoin (.eVar idCs_80) (.eBin .bJoin (.eText txtCs_262) (.eVar idCs_81))))])
                    ]),
                  (idCs_157, [idCs_413],
                    [
                      .sLet idCs_539 (.eCall idCs_521 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_81), (.eField (.eVar idCs_413) idCs_7), (.eVar idCs_82)]),
                      .sCheck (.eVar idCs_539) [
                        (idCs_169, [idCs_267],
                          [
                            .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_267)])
                          ]),
                        (idCs_168, [],
                          [
                            .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_51 [(.eVar idCs_80)])])
                          ])
                      ]
                    ])
                ]
              ])
          ]
        ]),
      (idCs_83, [idCs_78, idCs_82],
        [
          .sLet idCs_540 (.eCall idCs_441 [(.eField (.eVar idCs_522) idCs_24), (.eVar idCs_78)]),
          .sCheck (.eVar idCs_540) [
            (idCs_163, [],
              [
                .sReturn (.eChoice idCs_170 idCs_172 [(.eBin .bJoin (.eText txtCs_263) (.eVar idCs_78))])
              ]),
            (idCs_161, [idCs_429],
              [
                .sLet idCs_539 (.eCall idCs_521 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_78), (.eField (.eVar idCs_429) idCs_19), (.eVar idCs_82)]),
                .sCheck (.eVar idCs_539) [
                  (idCs_169, [idCs_267],
                    [
                      .sReturn (.eChoice idCs_170 idCs_172 [(.eVar idCs_267)])
                    ]),
                  (idCs_168, [],
                    [
                      .sReturn (.eChoice idCs_170 idCs_171 [(.eField (.eVar idCs_429) idCs_20)])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_84, [],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_47 [])])
        ]),
      (idCs_85, [],
        [
          .sReturn (.eChoice idCs_170 idCs_171 [(.eChoice idCs_3 idCs_47 [])])
        ])
    ]
  ]⟩

private def fnC_arm_names : FnDefC :=
⟨idCs_543, [(idCs_97, (.tList (.tRecord idCs_13)))], (.tList .tText),
  [
    .sLet idCs_230 (.eEmptyList .tText),
    .sLet idCs_285 (.eVar idCs_97),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eField (.eUn .uListHead (.eVar idCs_285)) idCs_14)),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eUn .uListReverse (.eVar idCs_230))
  ]⟩

private def fnC_check_all_variants_covered : FnDefC :=
⟨idCs_544, [(idCs_80, .tText), (idCs_545, (.tList .tText)), (idCs_423, (.tList (.tRecord idCs_6)))], (.tChoice idCs_167),
  [
    .sLet idCs_285 (.eVar idCs_423),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_256 (.eUn .uListHead (.eVar idCs_285)),
        .sIf (.eUn .uNot (.eCall idCs_431 [(.eField (.eVar idCs_256) idCs_1), (.eVar idCs_545)]))
          [
            .sReturn (.eChoice idCs_167 idCs_169 [(.eBin .bJoin (.eText txtCs_264) (.eBin .bJoin (.eVar idCs_80) (.eBin .bJoin (.eText txtCs_265) (.eField (.eVar idCs_256) idCs_1))))])
          ]
          [],
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eChoice idCs_167 idCs_168 [])
  ]⟩

private def fnC_bind_arm_payload : FnDefC :=
⟨idCs_546, [(idCs_214, (.tList (.tRecord idCs_25))), (idCs_15, (.tList .tText)), (idCs_7, (.tList (.tRecord idCs_0)))], (.tChoice idCs_212),
  [
    .sLet idCs_547 (.eVar idCs_214),
    .sLet idCs_548 (.eVar idCs_15),
    .sLet idCs_549 (.eVar idCs_7),
    .sWhile (.eBin .bAnd (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_548))) (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_549))))
      [
        .sLet idCs_550 (.eUn .uListHead (.eVar idCs_548)),
        .sLet idCs_408 (.eUn .uListHead (.eVar idCs_549)),
        .sLet idCs_531 (.eCall idCs_444 [(.eVar idCs_547), (.eVar idCs_550)]),
        .sCheck (.eVar idCs_531) [
          (idCs_165, [idCs_551],
            [
              .sReturn (.eChoice idCs_212 idCs_216 [(.eBin .bJoin (.eText txtCs_266) (.eVar idCs_550))])
            ]),
          (idCs_166, [],
            [
              .sLet idCs_445 (.eRecord idCs_25 [(idCs_1, (.eVar idCs_550)), (idCs_2, (.eField (.eVar idCs_408) idCs_2))]),
              .sSet idCs_547 (.eBin .bListPrepend (.eVar idCs_547) (.eVar idCs_445)),
              .sSet idCs_548 (.eUn .uListTail (.eVar idCs_548)),
              .sSet idCs_549 (.eUn .uListTail (.eVar idCs_549))
            ])
        ]
      ],
    .sIf (.eBin .bOr (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_548))) (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_549))))
      [
        .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_267)])
      ]
      [],
    .sReturn (.eChoice idCs_212 idCs_213 [(.eVar idCs_547), (.eBool false)])
  ]⟩

private def fnC_check_stmts : FnDefC :=
⟨idCs_552, [(idCs_522, (.tRecord idCs_26)), (idCs_214, (.tList (.tRecord idCs_25))), (idCs_492, (.tList (.tChoice idCs_17)))], (.tChoice idCs_212),
  [
    .sLet idCs_547 (.eVar idCs_214),
    .sLet idCs_553 (.eBool false),
    .sLet idCs_554 (.eVar idCs_492),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_554)))
      [
        .sLet idCs_342 (.eCall idCs_555 [(.eVar idCs_522), (.eVar idCs_547), (.eUn .uListHead (.eVar idCs_554))]),
        .sCheck (.eVar idCs_342) [
          (idCs_216, [idCs_267],
            [
              .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_267)])
            ]),
          (idCs_213, [idCs_556, idCs_266],
            [
              .sSet idCs_547 (.eVar idCs_556),
              .sIf (.eVar idCs_266)
                [
                  .sSet idCs_553 (.eBool true)
                ]
                [],
              .sSet idCs_554 (.eUn .uListTail (.eVar idCs_554))
            ])
        ]
      ],
    .sReturn (.eChoice idCs_212 idCs_213 [(.eVar idCs_547), (.eVar idCs_553)])
  ]⟩

private def fnC_check_stmt : FnDefC :=
⟨idCs_555, [(idCs_522, (.tRecord idCs_26)), (idCs_214, (.tList (.tRecord idCs_25))), (idCs_255, (.tChoice idCs_17))], (.tChoice idCs_212),
  [
    .sCheck (.eVar idCs_255) [
      (idCs_86, [idCs_81, idCs_308],
        [
          .sLet idCs_531 (.eCall idCs_444 [(.eVar idCs_214), (.eVar idCs_81)]),
          .sCheck (.eVar idCs_531) [
            (idCs_165, [idCs_551],
              [
                .sReturn (.eChoice idCs_212 idCs_216 [(.eBin .bJoin (.eText txtCs_268) (.eVar idCs_81))])
              ]),
            (idCs_166, [],
              [
                .sLet idCs_312 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_308)]),
                .sCheck (.eVar idCs_312) [
                  (idCs_172, [idCs_267],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_267)])
                    ]),
                  (idCs_171, [idCs_2],
                    [
                      .sLet idCs_445 (.eRecord idCs_25 [(idCs_1, (.eVar idCs_81)), (idCs_2, (.eVar idCs_2))]),
                      .sReturn (.eChoice idCs_212 idCs_213 [(.eBin .bListPrepend (.eVar idCs_214) (.eVar idCs_445)), (.eBool false)])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_87, [idCs_81, idCs_308],
        [
          .sLet idCs_531 (.eCall idCs_444 [(.eVar idCs_214), (.eVar idCs_81)]),
          .sCheck (.eVar idCs_531) [
            (idCs_166, [],
              [
                .sReturn (.eChoice idCs_212 idCs_216 [(.eBin .bJoin (.eText txtCs_269) (.eVar idCs_81))])
              ]),
            (idCs_165, [idCs_557],
              [
                .sLet idCs_312 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_308)]),
                .sCheck (.eVar idCs_312) [
                  (idCs_172, [idCs_267],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_267)])
                    ]),
                  (idCs_171, [idCs_558],
                    [
                      .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_557) (.eVar idCs_558)))
                        [
                          .sReturn (.eChoice idCs_212 idCs_216 [(.eBin .bJoin (.eText txtCs_270) (.eVar idCs_81))])
                        ]
                        [],
                      .sReturn (.eChoice idCs_212 idCs_213 [(.eVar idCs_214), (.eBool false)])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_88, [idCs_308],
        [
          .sLet idCs_312 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_308)]),
          .sCheck (.eVar idCs_312) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_559],
              [
                .sReturn (.eChoice idCs_212 idCs_213 [(.eVar idCs_214), (.eBool false)])
              ])
          ]
        ]),
      (idCs_89, [idCs_308],
        [
          .sLet idCs_312 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_308)]),
          .sCheck (.eVar idCs_312) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_558],
              [
                .sIf (.eUn .uNot (.eBin .bEq (.eField (.eVar idCs_522) idCs_20) (.eVar idCs_558)))
                  [
                    .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_271)])
                  ]
                  [],
                .sReturn (.eChoice idCs_212 idCs_213 [(.eVar idCs_214), (.eBool true)])
              ])
          ]
        ]),
      (idCs_90, [idCs_91, idCs_390, idCs_240],
        [
          .sLet idCs_340 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_91)]),
          .sCheck (.eVar idCs_340) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_560],
              [
                .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_560) (.eChoice idCs_3 idCs_46 [])))
                  [
                    .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_272)])
                  ]
                  [],
                .sLet idCs_389 (.eCall idCs_552 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_390)]),
                .sCheck (.eVar idCs_389) [
                  (idCs_216, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_270)])
                    ]),
                  (idCs_213, [idCs_561, idCs_456],
                    [
                      .sLet idCs_392 (.eCall idCs_552 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_240)]),
                      .sCheck (.eVar idCs_392) [
                        (idCs_216, [idCs_298],
                          [
                            .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_298)])
                          ]),
                        (idCs_213, [idCs_562, idCs_307],
                          [
                            .sReturn (.eChoice idCs_212 idCs_213 [(.eVar idCs_214), (.eBin .bAnd (.eVar idCs_456) (.eVar idCs_307))])
                          ])
                      ]
                    ])
                ]
              ])
          ]
        ]),
      (idCs_94, [idCs_91, idCs_16],
        [
          .sLet idCs_340 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_91)]),
          .sCheck (.eVar idCs_340) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_560],
              [
                .sIf (.eUn .uNot (.eBin .bEq (.eVar idCs_560) (.eChoice idCs_3 idCs_46 [])))
                  [
                    .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_273)])
                  ]
                  [],
                .sLet idCs_375 (.eCall idCs_552 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_16)]),
                .sCheck (.eVar idCs_375) [
                  (idCs_216, [idCs_270],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_270)])
                    ]),
                  (idCs_213, [idCs_563, idCs_386],
                    [
                      .sReturn (.eChoice idCs_212 idCs_213 [(.eVar idCs_214), (.eBool false)])
                    ])
                ]
              ])
          ]
        ]),
      (idCs_95, [idCs_96, idCs_97],
        [
          .sLet idCs_342 (.eCall idCs_528 [(.eVar idCs_522), (.eVar idCs_214), (.eVar idCs_96)]),
          .sCheck (.eVar idCs_342) [
            (idCs_172, [idCs_267],
              [
                .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_267)])
              ]),
            (idCs_171, [idCs_536],
              [
                .sCheck (.eVar idCs_536) [
                  (idCs_51, [idCs_80],
                    [
                      .sLet idCs_541 (.eCall idCs_439 [(.eField (.eVar idCs_522) idCs_23), (.eVar idCs_80)]),
                      .sCheck (.eVar idCs_541) [
                        (idCs_155, [],
                          [
                            .sReturn (.eChoice idCs_212 idCs_216 [(.eBin .bJoin (.eText txtCs_205) (.eVar idCs_80))])
                          ]),
                        (idCs_153, [idCs_424],
                          [
                            .sLet idCs_545 (.eCall idCs_543 [(.eVar idCs_97)]),
                            .sLet idCs_461 (.eCall idCs_432 [(.eText txtCs_274), (.eVar idCs_545)]),
                            .sCheck (.eVar idCs_461) [
                              (idCs_169, [idCs_270],
                                [
                                  .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_270)])
                                ]),
                              (idCs_168, [],
                                [
                                  .sLet idCs_564 (.eCall idCs_544 [(.eVar idCs_80), (.eVar idCs_545), (.eField (.eVar idCs_424) idCs_9)]),
                                  .sCheck (.eVar idCs_564) [
                                    (idCs_169, [idCs_298],
                                      [
                                        .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_298)])
                                      ]),
                                    (idCs_168, [],
                                      [
                                        .sLet idCs_565 (.eBool true),
                                        .sLet idCs_526 (.eVar idCs_97),
                                        .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_526)))
                                          [
                                            .sLet idCs_380 (.eUn .uListHead (.eVar idCs_526)),
                                            .sLet idCs_542 (.eCall idCs_440 [(.eField (.eVar idCs_424) idCs_9), (.eField (.eVar idCs_380) idCs_14)]),
                                            .sCheck (.eVar idCs_542) [
                                              (idCs_159, [],
                                                [
                                                  .sReturn (.eChoice idCs_212 idCs_216 [(.eBin .bJoin (.eText txtCs_275) (.eField (.eVar idCs_380) idCs_14))])
                                                ]),
                                              (idCs_157, [idCs_413],
                                                [
                                                  .sLet idCs_566 (.eCall idCs_432 [(.eText txtCs_276), (.eField (.eVar idCs_380) idCs_15)]),
                                                  .sCheck (.eVar idCs_566) [
                                                    (idCs_169, [idCs_337],
                                                      [
                                                        .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_337)])
                                                      ]),
                                                    (idCs_168, [],
                                                      [
                                                        .sLet idCs_567 (.eCall idCs_546 [(.eVar idCs_214), (.eField (.eVar idCs_380) idCs_15), (.eField (.eVar idCs_413) idCs_7)]),
                                                        .sCheck (.eVar idCs_567) [
                                                          (idCs_216, [idCs_356],
                                                            [
                                                              .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_356)])
                                                            ]),
                                                          (idCs_213, [idCs_568, idCs_569],
                                                            [
                                                              .sLet idCs_570 (.eCall idCs_552 [(.eVar idCs_522), (.eVar idCs_568), (.eField (.eVar idCs_380) idCs_16)]),
                                                              .sCheck (.eVar idCs_570) [
                                                                (idCs_216, [idCs_394],
                                                                  [
                                                                    .sReturn (.eChoice idCs_212 idCs_216 [(.eVar idCs_394)])
                                                                  ]),
                                                                (idCs_213, [idCs_571, idCs_572],
                                                                  [
                                                                    .sIf (.eUn .uNot (.eVar idCs_572))
                                                                      [
                                                                        .sSet idCs_565 (.eBool false)
                                                                      ]
                                                                      [],
                                                                    .sSet idCs_526 (.eUn .uListTail (.eVar idCs_526))
                                                                  ])
                                                              ]
                                                            ])
                                                        ]
                                                      ])
                                                  ]
                                                ])
                                            ]
                                          ],
                                        .sReturn (.eChoice idCs_212 idCs_213 [(.eVar idCs_214), (.eVar idCs_565)])
                                      ])
                                  ]
                                ])
                            ]
                          ])
                      ]
                    ]),
                  (idCs_42, [],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_277)])
                    ]),
                  (idCs_43, [],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_277)])
                    ]),
                  (idCs_44, [],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_277)])
                    ]),
                  (idCs_45, [],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_277)])
                    ]),
                  (idCs_46, [],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_277)])
                    ]),
                  (idCs_47, [],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_277)])
                    ]),
                  (idCs_48, [idCs_49],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_277)])
                    ]),
                  (idCs_50, [idCs_334],
                    [
                      .sReturn (.eChoice idCs_212 idCs_216 [(.eText txtCs_277)])
                    ])
                ]
              ])
          ]
        ])
    ]
  ]⟩

private def fnC_params_to_env : FnDefC :=
⟨idCs_573, [(idCs_574, (.tList (.tRecord idCs_0)))], (.tList (.tRecord idCs_25)),
  [
    .sLet idCs_230 (.eEmptyList (.tRecord idCs_25)),
    .sLet idCs_285 (.eVar idCs_574),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sLet idCs_408 (.eUn .uListHead (.eVar idCs_285)),
        .sLet idCs_445 (.eRecord idCs_25 [(idCs_1, (.eField (.eVar idCs_408) idCs_1)), (idCs_2, (.eField (.eVar idCs_408) idCs_2))]),
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_445)),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eUn .uListReverse (.eVar idCs_230))
  ]⟩

private def fnC_check_program : FnDefC :=
⟨idCs_575, [(idCs_475, (.tRecord idCs_21))], (.tChoice idCs_144),
  [
    .sLet idCs_416 (.eCall idCs_506 [(.eVar idCs_475)]),
    .sCheck (.eVar idCs_416) [
      (idCs_147, [idCs_267],
        [
          .sReturn (.eChoice idCs_144 idCs_147 [(.eVar idCs_267)])
        ]),
      (idCs_145, [idCs_576],
        [
          .sLet idCs_577 (.eCall idCs_441 [(.eField (.eVar idCs_576) idCs_24), (.eText txtCs_278)]),
          .sCheck (.eVar idCs_577) [
            (idCs_163, [],
              [
                .sReturn (.eChoice idCs_144 idCs_147 [(.eText txtCs_279)])
              ]),
            (idCs_161, [idCs_578],
              [
                .sIf (.eUn .uNot (.eUn .uListEmpty (.eField (.eVar idCs_578) idCs_19)))
                  [
                    .sReturn (.eChoice idCs_144 idCs_147 [(.eText txtCs_280)])
                  ]
                  [],
                .sLet idCs_579 (.eField (.eVar idCs_576) idCs_24),
                .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_579)))
                  [
                    .sLet idCs_162 (.eUn .uListHead (.eVar idCs_579)),
                    .sLet idCs_522 (.eRecord idCs_26 [(idCs_22, (.eField (.eVar idCs_576) idCs_22)), (idCs_23, (.eField (.eVar idCs_576) idCs_23)), (idCs_24, (.eField (.eVar idCs_576) idCs_24)), (idCs_20, (.eField (.eVar idCs_162) idCs_20))]),
                    .sLet idCs_580 (.eCall idCs_573 [(.eField (.eVar idCs_162) idCs_19)]),
                    .sLet idCs_581 (.eCall idCs_552 [(.eVar idCs_522), (.eVar idCs_580), (.eField (.eVar idCs_162) idCs_16)]),
                    .sCheck (.eVar idCs_581) [
                      (idCs_216, [idCs_270],
                        [
                          .sReturn (.eChoice idCs_144 idCs_147 [(.eBin .bJoin (.eText txtCs_281) (.eBin .bJoin (.eField (.eVar idCs_162) idCs_1) (.eBin .bJoin (.eText txtCs_282) (.eVar idCs_270))))])
                        ]),
                      (idCs_213, [idCs_582, idCs_215],
                        [
                          .sIf (.eUn .uNot (.eVar idCs_215))
                            [
                              .sReturn (.eChoice idCs_144 idCs_147 [(.eBin .bJoin (.eText txtCs_283) (.eBin .bJoin (.eField (.eVar idCs_162) idCs_1) (.eText txtCs_284)))])
                            ]
                            [],
                          .sSet idCs_579 (.eUn .uListTail (.eVar idCs_579))
                        ])
                    ]
                  ],
                .sReturn (.eChoice idCs_144 idCs_145 [(.eVar idCs_576)])
              ])
          ]
        ])
    ]
  ]⟩

private def fnC_escape_text : FnDefC :=
⟨idCs_583, [(idCs_255, .tText)], .tText,
  [
    .sLet idCs_235 (.eEmptyList .tText),
    .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eText txtCs_285)),
    .sLet idCs_69 (.eCount (mkC 1)),
    .sLet idCs_236 (.eCount (mkC 1)),
    .sWhile (.eBin .bTextHas (.eVar idCs_255) (.eVar idCs_69))
      [
        .sLet idCs_222 (.eBin .bCharCode (.eVar idCs_255) (.eVar idCs_69)),
        .sIf (.eBin .bOr (.eBin .bOr (.eBin .bOr (.eBin .bOr (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 10))) (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 9)))) (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 13)))) (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 34)))) (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 92))))
          [
            .sIf (.eBin .bGt (.eVar idCs_69) (.eVar idCs_236))
              [
                .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eTextSlice (.eVar idCs_255) (.eVar idCs_236) (.eBin .bSub (.eVar idCs_69) (.eVar idCs_236))))
              ]
              [],
            .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 10)))
              [
                .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eText txtCs_286))
              ]
              [
                .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 9)))
                  [
                    .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eText txtCs_287))
                  ]
                  [
                    .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 13)))
                      [
                        .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eText txtCs_288))
                      ]
                      [
                        .sIf (.eBin .bEq (.eVar idCs_222) (.eCount (mkC 34)))
                          [
                            .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eText txtCs_289))
                          ]
                          [
                            .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eText txtCs_290))
                          ]
                      ]
                  ]
              ],
            .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1))),
            .sSet idCs_236 (.eVar idCs_69)
          ]
          [
            .sSet idCs_69 (.eBin .bAdd (.eVar idCs_69) (.eCount (mkC 1)))
          ]
      ],
    .sIf (.eBin .bGt (.eVar idCs_69) (.eVar idCs_236))
      [
        .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eTextSlice (.eVar idCs_255) (.eVar idCs_236) (.eBin .bSub (.eVar idCs_69) (.eVar idCs_236))))
      ]
      [],
    .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eText txtCs_285)),
    .sReturn (.eUn .uTextJoin (.eUn .uListReverse (.eVar idCs_235)))
  ]⟩

private def fnC_encode_arity_of_exprs : FnDefC :=
⟨idCs_584, [(idCs_82, (.tList (.tChoice idCs_12)))], .tText,
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_82))
      [
        .sReturn (.eText txtCs_291)
      ]
      [],
    .sLet idCs_585 (.eCount (mkC 1)),
    .sLet idCs_285 (.eUn .uListTail (.eVar idCs_82)),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sSet idCs_585 (.eBin .bAdd (.eVar idCs_585) (.eCount (mkC 1))),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eBin .bJoin (.eText txtCs_292) (.eUn .uShow (.eVar idCs_585)))
  ]⟩

private def fnC_emit_expr : FnDefC :=
⟨idCs_586, [(idCs_474, (.tChoice idCs_12)), (idCs_230, (.tList .tText))], (.tList .tText),
  [
    .sCheck (.eVar idCs_474) [
      (idCs_52, [idCs_321],
        [
          .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eBin .bJoin (.eText txtCs_293) (.eUn .uShow (.eVar idCs_321))))
        ]),
      (idCs_53, [idCs_475],
        [
          .sLet idCs_587 (.eBin .bJoin (.eText txtCs_294) (.eBin .bJoin (.eUn .uShow (.eUn .uPartNum (.eVar idCs_475))) (.eBin .bJoin (.eText txtCs_295) (.eUn .uShow (.eUn .uPartDen (.eVar idCs_475)))))),
          .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_587))
        ]),
      (idCs_54, [idCs_438],
        [
          .sLet idCs_587 (.eBin .bJoin (.eText txtCs_296) (.eBin .bJoin (.eUn .uShow (.eUn .uRatioNum (.eVar idCs_438))) (.eBin .bJoin (.eText txtCs_295) (.eUn .uShow (.eUn .uRatioDen (.eVar idCs_438)))))),
          .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eVar idCs_587))
        ]),
      (idCs_55, [],
        [
          .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_297))
        ]),
      (idCs_56, [idCs_222],
        [
          .sIf (.eVar idCs_222)
            [
              .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_298))
            ]
            [
              .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_299))
            ]
        ]),
      (idCs_57, [idCs_255],
        [
          .sLet idCs_588 (.eCall idCs_583 [(.eVar idCs_255)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eBin .bJoin (.eText txtCs_300) (.eVar idCs_588)))
        ]),
      (idCs_58, [idCs_333],
        [
          .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_301))
        ]),
      (idCs_60, [idCs_81],
        [
          .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eBin .bJoin (.eText txtCs_302) (.eVar idCs_81)))
        ]),
      (idCs_61, [idCs_62, idCs_63],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_63), (.eVar idCs_230)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_589) (.eBin .bJoin (.eText txtCs_303) (.eVar idCs_62)))
        ]),
      (idCs_64, [idCs_62, idCs_478, idCs_438],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_478), (.eVar idCs_230)]),
          .sLet idCs_590 (.eCall idCs_586 [(.eVar idCs_438), (.eVar idCs_589)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_590) (.eBin .bJoin (.eText txtCs_304) (.eVar idCs_62)))
        ]),
      (idCs_67, [idCs_68, idCs_69, idCs_11],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_68), (.eVar idCs_230)]),
          .sLet idCs_590 (.eCall idCs_586 [(.eVar idCs_69), (.eVar idCs_589)]),
          .sLet idCs_591 (.eCall idCs_586 [(.eVar idCs_11), (.eVar idCs_590)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_591) (.eText txtCs_305))
        ]),
      (idCs_70, [idCs_71, idCs_372, idCs_484],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_71), (.eVar idCs_230)]),
          .sLet idCs_590 (.eCall idCs_586 [(.eVar idCs_372), (.eVar idCs_589)]),
          .sLet idCs_591 (.eCall idCs_586 [(.eVar idCs_484), (.eVar idCs_590)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_591) (.eText txtCs_306))
        ]),
      (idCs_74, [idCs_75, idCs_338],
        [
          .sLet idCs_592 (.eVar idCs_230),
          .sLet idCs_579 (.eVar idCs_338),
          .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_579)))
            [
              .sLet idCs_314 (.eUn .uListHead (.eVar idCs_579)),
              .sSet idCs_592 (.eCall idCs_586 [(.eField (.eVar idCs_314) idCs_11), (.eVar idCs_592)]),
              .sSet idCs_579 (.eUn .uListTail (.eVar idCs_579))
            ],
          .sSet idCs_592 (.eBin .bListPrepend (.eVar idCs_592) (.eBin .bJoin (.eText txtCs_307) (.eVar idCs_75))),
          .sLet idCs_593 (.eVar idCs_338),
          .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_593)))
            [
              .sLet idCs_473 (.eUn .uListHead (.eVar idCs_593)),
              .sSet idCs_592 (.eBin .bListPrepend (.eVar idCs_592) (.eBin .bJoin (.eText txtCs_308) (.eField (.eVar idCs_473) idCs_1))),
              .sSet idCs_593 (.eUn .uListTail (.eVar idCs_593))
            ],
          .sReturn (.eBin .bListPrepend (.eVar idCs_592) (.eText txtCs_309))
        ]),
      (idCs_76, [idCs_77, idCs_78],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_77), (.eVar idCs_230)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_589) (.eBin .bJoin (.eText txtCs_310) (.eVar idCs_78)))
        ]),
      (idCs_79, [idCs_80, idCs_81, idCs_82],
        [
          .sLet idCs_592 (.eVar idCs_230),
          .sLet idCs_526 (.eVar idCs_82),
          .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_526)))
            [
              .sSet idCs_592 (.eCall idCs_586 [(.eUn .uListHead (.eVar idCs_526)), (.eVar idCs_592)]),
              .sSet idCs_526 (.eUn .uListTail (.eVar idCs_526))
            ],
          .sLet idCs_594 (.eCall idCs_584 [(.eVar idCs_82)]),
          .sLet idCs_587 (.eBin .bJoin (.eText txtCs_311) (.eBin .bJoin (.eVar idCs_80) (.eBin .bJoin (.eText txtCs_295) (.eBin .bJoin (.eVar idCs_81) (.eBin .bJoin (.eText txtCs_295) (.eVar idCs_594)))))),
          .sReturn (.eBin .bListPrepend (.eVar idCs_592) (.eVar idCs_587))
        ]),
      (idCs_83, [idCs_78, idCs_82],
        [
          .sLet idCs_592 (.eVar idCs_230),
          .sLet idCs_526 (.eVar idCs_82),
          .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_526)))
            [
              .sSet idCs_592 (.eCall idCs_586 [(.eUn .uListHead (.eVar idCs_526)), (.eVar idCs_592)]),
              .sSet idCs_526 (.eUn .uListTail (.eVar idCs_526))
            ],
          .sLet idCs_594 (.eCall idCs_584 [(.eVar idCs_82)]),
          .sLet idCs_587 (.eBin .bJoin (.eText txtCs_312) (.eBin .bJoin (.eVar idCs_78) (.eBin .bJoin (.eText txtCs_295) (.eVar idCs_594)))),
          .sReturn (.eBin .bListPrepend (.eVar idCs_592) (.eVar idCs_587))
        ]),
      (idCs_84, [],
        [
          .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_313))
        ]),
      (idCs_85, [],
        [
          .sReturn (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_314))
        ])
    ]
  ]⟩

private def fnC_emit_stmts : FnDefC :=
⟨idCs_595, [(idCs_492, (.tList (.tChoice idCs_17))), (idCs_230, (.tList .tText))], (.tList .tText),
  [
    .sLet idCs_592 (.eVar idCs_230),
    .sLet idCs_596 (.eVar idCs_492),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_596)))
      [
        .sSet idCs_592 (.eCall idCs_597 [(.eUn .uListHead (.eVar idCs_596)), (.eVar idCs_592)]),
        .sSet idCs_596 (.eUn .uListTail (.eVar idCs_596))
      ],
    .sReturn (.eVar idCs_592)
  ]⟩

private def fnC_emit_stmt : FnDefC :=
⟨idCs_597, [(idCs_255, (.tChoice idCs_17)), (idCs_230, (.tList .tText))], (.tList .tText),
  [
    .sCheck (.eVar idCs_255) [
      (idCs_86, [idCs_81, idCs_308],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_308), (.eVar idCs_230)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_589) (.eBin .bJoin (.eText txtCs_315) (.eVar idCs_81)))
        ]),
      (idCs_87, [idCs_81, idCs_308],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_308), (.eVar idCs_230)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_589) (.eBin .bJoin (.eText txtCs_316) (.eVar idCs_81)))
        ]),
      (idCs_88, [idCs_308],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_308), (.eVar idCs_230)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_589) (.eText txtCs_317))
        ]),
      (idCs_89, [idCs_308],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_308), (.eVar idCs_230)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_589) (.eText txtCs_318))
        ]),
      (idCs_90, [idCs_91, idCs_390, idCs_240],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_91), (.eVar idCs_230)]),
          .sLet idCs_590 (.eBin .bListPrepend (.eVar idCs_589) (.eText txtCs_319)),
          .sLet idCs_591 (.eCall idCs_595 [(.eVar idCs_390), (.eVar idCs_590)]),
          .sLet idCs_598 (.eBin .bListPrepend (.eVar idCs_591) (.eText txtCs_320)),
          .sLet idCs_599 (.eCall idCs_595 [(.eVar idCs_240), (.eVar idCs_598)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_599) (.eText txtCs_309))
        ]),
      (idCs_94, [idCs_91, idCs_16],
        [
          .sLet idCs_589 (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_321)),
          .sLet idCs_590 (.eCall idCs_586 [(.eVar idCs_91), (.eVar idCs_589)]),
          .sLet idCs_591 (.eBin .bListPrepend (.eVar idCs_590) (.eText txtCs_322)),
          .sLet idCs_598 (.eCall idCs_595 [(.eVar idCs_16), (.eVar idCs_591)]),
          .sReturn (.eBin .bListPrepend (.eVar idCs_598) (.eText txtCs_309))
        ]),
      (idCs_95, [idCs_96, idCs_97],
        [
          .sLet idCs_589 (.eCall idCs_586 [(.eVar idCs_96), (.eVar idCs_230)]),
          .sLet idCs_592 (.eBin .bListPrepend (.eVar idCs_589) (.eText txtCs_323)),
          .sLet idCs_526 (.eVar idCs_97),
          .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_526)))
            [
              .sLet idCs_380 (.eUn .uListHead (.eVar idCs_526)),
              .sSet idCs_592 (.eBin .bListPrepend (.eVar idCs_592) (.eBin .bJoin (.eText txtCs_324) (.eField (.eVar idCs_380) idCs_14))),
              .sLet idCs_548 (.eField (.eVar idCs_380) idCs_15),
              .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_548)))
                [
                  .sSet idCs_592 (.eBin .bListPrepend (.eVar idCs_592) (.eBin .bJoin (.eText txtCs_325) (.eUn .uListHead (.eVar idCs_548)))),
                  .sSet idCs_548 (.eUn .uListTail (.eVar idCs_548))
                ],
              .sSet idCs_592 (.eBin .bListPrepend (.eVar idCs_592) (.eText txtCs_322)),
              .sSet idCs_592 (.eCall idCs_595 [(.eField (.eVar idCs_380) idCs_16), (.eVar idCs_592)]),
              .sSet idCs_592 (.eBin .bListPrepend (.eVar idCs_592) (.eText txtCs_309)),
              .sSet idCs_526 (.eUn .uListTail (.eVar idCs_526))
            ],
          .sReturn (.eBin .bListPrepend (.eVar idCs_592) (.eText txtCs_309))
        ])
    ]
  ]⟩

private def fnC_join_lines_nl : FnDefC :=
⟨idCs_600, [(idCs_601, (.tList .tText))], .tText,
  [
    .sIf (.eUn .uListEmpty (.eVar idCs_601))
      [
        .sReturn (.eText txtCs_82)
      ]
      [],
    .sLet idCs_235 (.eEmptyList .tText),
    .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eUn .uListHead (.eVar idCs_601))),
    .sLet idCs_285 (.eUn .uListTail (.eVar idCs_601)),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_285)))
      [
        .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eText txtCs_326)),
        .sSet idCs_235 (.eBin .bListPrepend (.eVar idCs_235) (.eUn .uListHead (.eVar idCs_285))),
        .sSet idCs_285 (.eUn .uListTail (.eVar idCs_285))
      ],
    .sReturn (.eUn .uTextJoin (.eUn .uListReverse (.eVar idCs_235)))
  ]⟩

private def fnC_emit_program_bc : FnDefC :=
⟨idCs_602, [(idCs_475, (.tRecord idCs_21))], .tText,
  [
    .sLet idCs_230 (.eEmptyList .tText),
    .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_327)),
    .sLet idCs_579 (.eField (.eVar idCs_475) idCs_24),
    .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_579)))
      [
        .sLet idCs_162 (.eUn .uListHead (.eVar idCs_579)),
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eBin .bJoin (.eText txtCs_328) (.eField (.eVar idCs_162) idCs_1))),
        .sLet idCs_549 (.eField (.eVar idCs_162) idCs_19),
        .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar idCs_549)))
          [
            .sLet idCs_603 (.eUn .uListHead (.eVar idCs_549)),
            .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eBin .bJoin (.eText txtCs_329) (.eField (.eVar idCs_603) idCs_1))),
            .sSet idCs_549 (.eUn .uListTail (.eVar idCs_549))
          ],
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_322)),
        .sSet idCs_230 (.eCall idCs_595 [(.eField (.eVar idCs_162) idCs_16), (.eVar idCs_230)]),
        .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_309)),
        .sSet idCs_579 (.eUn .uListTail (.eVar idCs_579))
      ],
    .sSet idCs_230 (.eBin .bListPrepend (.eVar idCs_230) (.eText txtCs_330)),
    .sReturn (.eCall idCs_600 [(.eUn .uListReverse (.eVar idCs_230))])
  ]⟩

private def fnC_main : FnDefC :=
⟨idCs_604, [], .tCount,
  [
    .sLet idCs_229 .eReadSource,
    .sLet idCs_345 (.eCall idCs_228 [(.eVar idCs_229)]),
    .sCheck (.eVar idCs_345) [
      (idCs_40, [idCs_267],
        [
          .sSay (.eBin .bJoin (.eText txtCs_331) (.eVar idCs_267)),
          .sReturn (.eCount (mkC 2))
        ]),
      (idCs_38, [idCs_39],
        [
          .sLet idCs_359 (.eCall idCs_414 [(.eVar idCs_39)]),
          .sCheck (.eVar idCs_359) [
            (idCs_147, [idCs_270],
              [
                .sSay (.eBin .bJoin (.eText txtCs_331) (.eVar idCs_270)),
                .sReturn (.eCount (mkC 2))
              ]),
            (idCs_145, [idCs_605],
              [
                .sLet idCs_340 (.eCall idCs_575 [(.eVar idCs_605)]),
                .sCheck (.eVar idCs_340) [
                  (idCs_147, [idCs_298],
                    [
                      .sSay (.eBin .bJoin (.eText txtCs_331) (.eVar idCs_298)),
                      .sReturn (.eCount (mkC 2))
                    ]),
                  (idCs_145, [idCs_606],
                    [
                      .sLet idCs_607 (.eCall idCs_602 [(.eVar idCs_606)]),
                      .sSay (.eVar idCs_607),
                      .sReturn (.eCount (mkC 1))
                    ])
                ]
              ])
          ]
        ])
    ]
  ]⟩

private def selfHostFnsC : List FnDefC := [fnC_is_space_byte, fnC_is_digit_byte, fnC_is_alpha_byte, fnC_is_word_byte, fnC_lex_source, fnC_tok_is_word, fnC_expect_word, fnC_expect_dot, fnC_expect_rparen, fnC_expect_ident, fnC_expect_count, fnC_parse_type, fnC_unary_tag_of, fnC_unary_needs_of, fnC_mul_tag_of, fnC_add_tag_of, fnC_cmp_tag_of, fnC_peek_word, fnC_parse_expr, fnC_parse_or, fnC_parse_and, fnC_parse_cmp, fnC_parse_add, fnC_parse_mul, fnC_parse_unary, fnC_parse_postfix, fnC_parse_and_expr_list, fnC_parse_record_args, fnC_parse_atom, fnC_parse_word_atom, fnC_parse_prefix_bin, fnC_parse_binders, fnC_parse_stmts, fnC_parse_check_arms, fnC_parse_stmt, fnC_parse_field_decls, fnC_parse_variants, fnC_parse_program, fnC_str_in_list, fnC_check_unique_strs, fnC_check_disjoint_strs, fnC_lookup_record, fnC_lookup_choice, fnC_lookup_variant, fnC_lookup_fn, fnC_lookup_field_decl, fnC_lookup_env, fnC_ftype_eq, fnC_resolve_type, fnC_resolve_field_decls, fnC_decl_names, fnC_resolve_records, fnC_resolve_variants, fnC_variant_names, fnC_resolve_choices, fnC_norm_expr_list, fnC_norm_field_exprs, fnC_norm_expr, fnC_norm_stmts, fnC_norm_arms, fnC_norm_stmt, fnC_norm_fns, fnC_rec_names, fnC_choice_names, fnC_fn_names, fnC_normalize_program, fnC_check_unop, fnC_check_binop, fnC_check_arg_types, fnC_check_record_fields, fnC_check_expr, fnC_arm_names, fnC_check_all_variants_covered, fnC_bind_arm_payload, fnC_check_stmts, fnC_check_stmt, fnC_params_to_env, fnC_check_program, fnC_escape_text, fnC_encode_arity_of_exprs, fnC_emit_expr, fnC_emit_stmts, fnC_emit_stmt, fnC_join_lines_nl, fnC_emit_program_bc, fnC_main]
private def selfHostSigsC : List FnSigC := selfHostFnsC.map fun f => ⟨f.name, f.params, f.retType⟩
private def selfHostProgC : ProgC := ⟨selfHostRecordsC, selfHostChoicesC, selfHostFnsC⟩

def rec_FieldDecl : RecordDef := toRecordDef recC_FieldDecl
def rec_RecordDef : RecordDef := toRecordDef recC_RecordDef
def rec_VariantDef : RecordDef := toRecordDef recC_VariantDef
def rec_ChoiceDef : RecordDef := toRecordDef recC_ChoiceDef
def rec_FieldExpr : RecordDef := toRecordDef recC_FieldExpr
def rec_CheckArm : RecordDef := toRecordDef recC_CheckArm
def rec_FnDef : RecordDef := toRecordDef recC_FnDef
def rec_Prog : RecordDef := toRecordDef recC_Prog
def rec_EnvEntry : RecordDef := toRecordDef recC_EnvEntry
def rec_CheckCtx : RecordDef := toRecordDef recC_CheckCtx
def selfHostRecords : List RecordDef := selfHostRecordsC.map toRecordDef
def ch_Tok : ChoiceDef := toChoiceDef chC_Tok
def ch_LexRes : ChoiceDef := toChoiceDef chC_LexRes
def ch_FType : ChoiceDef := toChoiceDef chC_FType
def ch_Expr : ChoiceDef := toChoiceDef chC_Expr
def ch_Stmt : ChoiceDef := toChoiceDef chC_Stmt
def ch_RestRes : ChoiceDef := toChoiceDef chC_RestRes
def ch_IdentRes : ChoiceDef := toChoiceDef chC_IdentRes
def ch_CountRes : ChoiceDef := toChoiceDef chC_CountRes
def ch_TypeRes : ChoiceDef := toChoiceDef chC_TypeRes
def ch_ExprRes : ChoiceDef := toChoiceDef chC_ExprRes
def ch_ExprListRes : ChoiceDef := toChoiceDef chC_ExprListRes
def ch_FieldExprListRes : ChoiceDef := toChoiceDef chC_FieldExprListRes
def ch_StmtRes : ChoiceDef := toChoiceDef chC_StmtRes
def ch_StmtListRes : ChoiceDef := toChoiceDef chC_StmtListRes
def ch_ArmListRes : ChoiceDef := toChoiceDef chC_ArmListRes
def ch_StrListRes : ChoiceDef := toChoiceDef chC_StrListRes
def ch_FieldDeclListRes : ChoiceDef := toChoiceDef chC_FieldDeclListRes
def ch_VariantListRes : ChoiceDef := toChoiceDef chC_VariantListRes
def ch_ProgRes : ChoiceDef := toChoiceDef chC_ProgRes
def ch_OptRecord : ChoiceDef := toChoiceDef chC_OptRecord
def ch_OptChoice : ChoiceDef := toChoiceDef chC_OptChoice
def ch_OptVariant : ChoiceDef := toChoiceDef chC_OptVariant
def ch_OptFn : ChoiceDef := toChoiceDef chC_OptFn
def ch_OptType : ChoiceDef := toChoiceDef chC_OptType
def ch_UnitRes : ChoiceDef := toChoiceDef chC_UnitRes
def ch_TyRes : ChoiceDef := toChoiceDef chC_TyRes
def ch_FieldDeclsRes : ChoiceDef := toChoiceDef chC_FieldDeclsRes
def ch_RecsRes : ChoiceDef := toChoiceDef chC_RecsRes
def ch_VarsRes : ChoiceDef := toChoiceDef chC_VarsRes
def ch_ChoicesRes : ChoiceDef := toChoiceDef chC_ChoicesRes
def ch_NormExprRes : ChoiceDef := toChoiceDef chC_NormExprRes
def ch_NormExprListRes : ChoiceDef := toChoiceDef chC_NormExprListRes
def ch_NormFieldExprsRes : ChoiceDef := toChoiceDef chC_NormFieldExprsRes
def ch_NormStmtRes : ChoiceDef := toChoiceDef chC_NormStmtRes
def ch_NormStmtsRes : ChoiceDef := toChoiceDef chC_NormStmtsRes
def ch_NormArmsRes : ChoiceDef := toChoiceDef chC_NormArmsRes
def ch_NormFnRes : ChoiceDef := toChoiceDef chC_NormFnRes
def ch_NormFnsRes : ChoiceDef := toChoiceDef chC_NormFnsRes
def ch_CheckStmtRes : ChoiceDef := toChoiceDef chC_CheckStmtRes
def ch_BoolRes : ChoiceDef := toChoiceDef chC_BoolRes
def selfHostChoices : List ChoiceDef := selfHostChoicesC.map toChoiceDef
def fn_is_space_byte : FnDef := toFnDef fnC_is_space_byte
def fn_is_digit_byte : FnDef := toFnDef fnC_is_digit_byte
def fn_is_alpha_byte : FnDef := toFnDef fnC_is_alpha_byte
def fn_is_word_byte : FnDef := toFnDef fnC_is_word_byte
def fn_lex_source : FnDef := toFnDef fnC_lex_source
def fn_tok_is_word : FnDef := toFnDef fnC_tok_is_word
def fn_expect_word : FnDef := toFnDef fnC_expect_word
def fn_expect_dot : FnDef := toFnDef fnC_expect_dot
def fn_expect_rparen : FnDef := toFnDef fnC_expect_rparen
def fn_expect_ident : FnDef := toFnDef fnC_expect_ident
def fn_expect_count : FnDef := toFnDef fnC_expect_count
def fn_parse_type : FnDef := toFnDef fnC_parse_type
def fn_unary_tag_of : FnDef := toFnDef fnC_unary_tag_of
def fn_unary_needs_of : FnDef := toFnDef fnC_unary_needs_of
def fn_mul_tag_of : FnDef := toFnDef fnC_mul_tag_of
def fn_add_tag_of : FnDef := toFnDef fnC_add_tag_of
def fn_cmp_tag_of : FnDef := toFnDef fnC_cmp_tag_of
def fn_peek_word : FnDef := toFnDef fnC_peek_word
def fn_parse_expr : FnDef := toFnDef fnC_parse_expr
def fn_parse_or : FnDef := toFnDef fnC_parse_or
def fn_parse_and : FnDef := toFnDef fnC_parse_and
def fn_parse_cmp : FnDef := toFnDef fnC_parse_cmp
def fn_parse_add : FnDef := toFnDef fnC_parse_add
def fn_parse_mul : FnDef := toFnDef fnC_parse_mul
def fn_parse_unary : FnDef := toFnDef fnC_parse_unary
def fn_parse_postfix : FnDef := toFnDef fnC_parse_postfix
def fn_parse_and_expr_list : FnDef := toFnDef fnC_parse_and_expr_list
def fn_parse_record_args : FnDef := toFnDef fnC_parse_record_args
def fn_parse_atom : FnDef := toFnDef fnC_parse_atom
def fn_parse_word_atom : FnDef := toFnDef fnC_parse_word_atom
def fn_parse_prefix_bin : FnDef := toFnDef fnC_parse_prefix_bin
def fn_parse_binders : FnDef := toFnDef fnC_parse_binders
def fn_parse_stmts : FnDef := toFnDef fnC_parse_stmts
def fn_parse_check_arms : FnDef := toFnDef fnC_parse_check_arms
def fn_parse_stmt : FnDef := toFnDef fnC_parse_stmt
def fn_parse_field_decls : FnDef := toFnDef fnC_parse_field_decls
def fn_parse_variants : FnDef := toFnDef fnC_parse_variants
def fn_parse_program : FnDef := toFnDef fnC_parse_program
def fn_str_in_list : FnDef := toFnDef fnC_str_in_list
def fn_check_unique_strs : FnDef := toFnDef fnC_check_unique_strs
def fn_check_disjoint_strs : FnDef := toFnDef fnC_check_disjoint_strs
def fn_lookup_record : FnDef := toFnDef fnC_lookup_record
def fn_lookup_choice : FnDef := toFnDef fnC_lookup_choice
def fn_lookup_variant : FnDef := toFnDef fnC_lookup_variant
def fn_lookup_fn : FnDef := toFnDef fnC_lookup_fn
def fn_lookup_field_decl : FnDef := toFnDef fnC_lookup_field_decl
def fn_lookup_env : FnDef := toFnDef fnC_lookup_env
def fn_ftype_eq : FnDef := toFnDef fnC_ftype_eq
def fn_resolve_type : FnDef := toFnDef fnC_resolve_type
def fn_resolve_field_decls : FnDef := toFnDef fnC_resolve_field_decls
def fn_decl_names : FnDef := toFnDef fnC_decl_names
def fn_resolve_records : FnDef := toFnDef fnC_resolve_records
def fn_resolve_variants : FnDef := toFnDef fnC_resolve_variants
def fn_variant_names : FnDef := toFnDef fnC_variant_names
def fn_resolve_choices : FnDef := toFnDef fnC_resolve_choices
def fn_norm_expr_list : FnDef := toFnDef fnC_norm_expr_list
def fn_norm_field_exprs : FnDef := toFnDef fnC_norm_field_exprs
def fn_norm_expr : FnDef := toFnDef fnC_norm_expr
def fn_norm_stmts : FnDef := toFnDef fnC_norm_stmts
def fn_norm_arms : FnDef := toFnDef fnC_norm_arms
def fn_norm_stmt : FnDef := toFnDef fnC_norm_stmt
def fn_norm_fns : FnDef := toFnDef fnC_norm_fns
def fn_rec_names : FnDef := toFnDef fnC_rec_names
def fn_choice_names : FnDef := toFnDef fnC_choice_names
def fn_fn_names : FnDef := toFnDef fnC_fn_names
def fn_normalize_program : FnDef := toFnDef fnC_normalize_program
def fn_check_unop : FnDef := toFnDef fnC_check_unop
def fn_check_binop : FnDef := toFnDef fnC_check_binop
def fn_check_arg_types : FnDef := toFnDef fnC_check_arg_types
def fn_check_record_fields : FnDef := toFnDef fnC_check_record_fields
def fn_check_expr : FnDef := toFnDef fnC_check_expr
def fn_arm_names : FnDef := toFnDef fnC_arm_names
def fn_check_all_variants_covered : FnDef := toFnDef fnC_check_all_variants_covered
def fn_bind_arm_payload : FnDef := toFnDef fnC_bind_arm_payload
def fn_check_stmts : FnDef := toFnDef fnC_check_stmts
def fn_check_stmt : FnDef := toFnDef fnC_check_stmt
def fn_params_to_env : FnDef := toFnDef fnC_params_to_env
def fn_check_program : FnDef := toFnDef fnC_check_program
def fn_escape_text : FnDef := toFnDef fnC_escape_text
def fn_encode_arity_of_exprs : FnDef := toFnDef fnC_encode_arity_of_exprs
def fn_emit_expr : FnDef := toFnDef fnC_emit_expr
def fn_emit_stmts : FnDef := toFnDef fnC_emit_stmts
def fn_emit_stmt : FnDef := toFnDef fnC_emit_stmt
def fn_join_lines_nl : FnDef := toFnDef fnC_join_lines_nl
def fn_emit_program_bc : FnDef := toFnDef fnC_emit_program_bc
def fn_main : FnDef := toFnDef fnC_main
def selfHostFns : List FnDef := selfHostFnsC.map toFnDef
def selfHostCompilerNorm : Program := toProg selfHostProgC
def selfHostCompiler : Program := unresolveProgram selfHostCompilerNorm
def selfHostSource : String := emitProgram selfHostCompiler
def selfHostSigs : List FnSig := programFnSigs selfHostCompilerNorm

/-! ### 5. Fast O(1) Public Function-Table Lookups (`lkFn_<name>`) -/

private def shRecNames : List (List Char) := [idCs_0, idCs_4, idCs_6, idCs_8, idCs_10, idCs_13, idCs_18, idCs_21, idCs_25, idCs_26]
private def shChNames : List (List Char) := [idCs_27, idCs_37, idCs_3, idCs_12, idCs_17, idCs_98, idCs_102, idCs_105, idCs_108, idCs_111, idCs_115, idCs_119, idCs_122, idCs_126, idCs_130, idCs_133, idCs_137, idCs_141, idCs_144, idCs_148, idCs_152, idCs_156, idCs_160, idCs_164, idCs_167, idCs_170, idCs_173, idCs_176, idCs_180, idCs_184, idCs_187, idCs_190, idCs_193, idCs_196, idCs_199, idCs_202, idCs_205, idCs_208, idCs_212, idCs_217]
private def shFnNames : List (List Char) := [idCs_221, idCs_223, idCs_224, idCs_227, idCs_228, idCs_253, idCs_257, idCs_259, idCs_260, idCs_261, idCs_262, idCs_263, idCs_273, idCs_274, idCs_275, idCs_276, idCs_277, idCs_278, idCs_279, idCs_280, idCs_282, idCs_287, idCs_288, idCs_290, idCs_291, idCs_301, idCs_306, idCs_310, idCs_302, idCs_323, idCs_347, idCs_368, idCs_370, idCs_373, idCs_371, idCs_405, idCs_409, idCs_414, idCs_431, idCs_432, idCs_435, idCs_437, idCs_439, idCs_440, idCs_441, idCs_443, idCs_444, idCs_446, idCs_449, idCs_455, idCs_459, idCs_460, idCs_463, idCs_465, idCs_466, idCs_468, idCs_471, idCs_470, idCs_491, idCs_494, idCs_493, idCs_499, idCs_503, idCs_504, idCs_505, idCs_506, idCs_516, idCs_519, idCs_521, idCs_530, idCs_528, idCs_543, idCs_544, idCs_546, idCs_552, idCs_555, idCs_573, idCs_575, idCs_583, idCs_584, idCs_586, idCs_595, idCs_597, idCs_600, idCs_602, idCs_604]
private theorem shFns_names : selfHostFns.map FnDef.name = shFnNames.map String.ofList := rfl

theorem lkFn_is_space_byte : lookupFn selfHostFns "is_space_byte" = some fn_is_space_byte := (lookupFn_ofList selfHostFns shFnNames idCs_221 shFns_names).trans rfl
theorem lkFn_is_digit_byte : lookupFn selfHostFns "is_digit_byte" = some fn_is_digit_byte := (lookupFn_ofList selfHostFns shFnNames idCs_223 shFns_names).trans rfl
theorem lkFn_is_alpha_byte : lookupFn selfHostFns "is_alpha_byte" = some fn_is_alpha_byte := (lookupFn_ofList selfHostFns shFnNames idCs_224 shFns_names).trans rfl
theorem lkFn_is_word_byte : lookupFn selfHostFns "is_word_byte" = some fn_is_word_byte := (lookupFn_ofList selfHostFns shFnNames idCs_227 shFns_names).trans rfl
theorem lkFn_lex_source : lookupFn selfHostFns "lex_source" = some fn_lex_source := (lookupFn_ofList selfHostFns shFnNames idCs_228 shFns_names).trans rfl
theorem lkFn_tok_is_word : lookupFn selfHostFns "tok_is_word" = some fn_tok_is_word := (lookupFn_ofList selfHostFns shFnNames idCs_253 shFns_names).trans rfl
theorem lkFn_expect_word : lookupFn selfHostFns "expect_word" = some fn_expect_word := (lookupFn_ofList selfHostFns shFnNames idCs_257 shFns_names).trans rfl
theorem lkFn_expect_dot : lookupFn selfHostFns "expect_dot" = some fn_expect_dot := (lookupFn_ofList selfHostFns shFnNames idCs_259 shFns_names).trans rfl
theorem lkFn_expect_rparen : lookupFn selfHostFns "expect_rparen" = some fn_expect_rparen := (lookupFn_ofList selfHostFns shFnNames idCs_260 shFns_names).trans rfl
theorem lkFn_expect_ident : lookupFn selfHostFns "expect_ident" = some fn_expect_ident := (lookupFn_ofList selfHostFns shFnNames idCs_261 shFns_names).trans rfl
theorem lkFn_expect_count : lookupFn selfHostFns "expect_count" = some fn_expect_count := (lookupFn_ofList selfHostFns shFnNames idCs_262 shFns_names).trans rfl
theorem lkFn_parse_type : lookupFn selfHostFns "parse_type" = some fn_parse_type := (lookupFn_ofList selfHostFns shFnNames idCs_263 shFns_names).trans rfl
theorem lkFn_unary_tag_of : lookupFn selfHostFns "unary_tag_of" = some fn_unary_tag_of := (lookupFn_ofList selfHostFns shFnNames idCs_273 shFns_names).trans rfl
theorem lkFn_unary_needs_of : lookupFn selfHostFns "unary_needs_of" = some fn_unary_needs_of := (lookupFn_ofList selfHostFns shFnNames idCs_274 shFns_names).trans rfl
theorem lkFn_mul_tag_of : lookupFn selfHostFns "mul_tag_of" = some fn_mul_tag_of := (lookupFn_ofList selfHostFns shFnNames idCs_275 shFns_names).trans rfl
theorem lkFn_add_tag_of : lookupFn selfHostFns "add_tag_of" = some fn_add_tag_of := (lookupFn_ofList selfHostFns shFnNames idCs_276 shFns_names).trans rfl
theorem lkFn_cmp_tag_of : lookupFn selfHostFns "cmp_tag_of" = some fn_cmp_tag_of := (lookupFn_ofList selfHostFns shFnNames idCs_277 shFns_names).trans rfl
theorem lkFn_peek_word : lookupFn selfHostFns "peek_word" = some fn_peek_word := (lookupFn_ofList selfHostFns shFnNames idCs_278 shFns_names).trans rfl
theorem lkFn_parse_expr : lookupFn selfHostFns "parse_expr" = some fn_parse_expr := (lookupFn_ofList selfHostFns shFnNames idCs_279 shFns_names).trans rfl
theorem lkFn_parse_or : lookupFn selfHostFns "parse_or" = some fn_parse_or := (lookupFn_ofList selfHostFns shFnNames idCs_280 shFns_names).trans rfl
theorem lkFn_parse_and : lookupFn selfHostFns "parse_and" = some fn_parse_and := (lookupFn_ofList selfHostFns shFnNames idCs_282 shFns_names).trans rfl
theorem lkFn_parse_cmp : lookupFn selfHostFns "parse_cmp" = some fn_parse_cmp := (lookupFn_ofList selfHostFns shFnNames idCs_287 shFns_names).trans rfl
theorem lkFn_parse_add : lookupFn selfHostFns "parse_add" = some fn_parse_add := (lookupFn_ofList selfHostFns shFnNames idCs_288 shFns_names).trans rfl
theorem lkFn_parse_mul : lookupFn selfHostFns "parse_mul" = some fn_parse_mul := (lookupFn_ofList selfHostFns shFnNames idCs_290 shFns_names).trans rfl
theorem lkFn_parse_unary : lookupFn selfHostFns "parse_unary" = some fn_parse_unary := (lookupFn_ofList selfHostFns shFnNames idCs_291 shFns_names).trans rfl
theorem lkFn_parse_postfix : lookupFn selfHostFns "parse_postfix" = some fn_parse_postfix := (lookupFn_ofList selfHostFns shFnNames idCs_301 shFns_names).trans rfl
theorem lkFn_parse_and_expr_list : lookupFn selfHostFns "parse_and_expr_list" = some fn_parse_and_expr_list := (lookupFn_ofList selfHostFns shFnNames idCs_306 shFns_names).trans rfl
theorem lkFn_parse_record_args : lookupFn selfHostFns "parse_record_args" = some fn_parse_record_args := (lookupFn_ofList selfHostFns shFnNames idCs_310 shFns_names).trans rfl
theorem lkFn_parse_atom : lookupFn selfHostFns "parse_atom" = some fn_parse_atom := (lookupFn_ofList selfHostFns shFnNames idCs_302 shFns_names).trans rfl
theorem lkFn_parse_word_atom : lookupFn selfHostFns "parse_word_atom" = some fn_parse_word_atom := (lookupFn_ofList selfHostFns shFnNames idCs_323 shFns_names).trans rfl
theorem lkFn_parse_prefix_bin : lookupFn selfHostFns "parse_prefix_bin" = some fn_parse_prefix_bin := (lookupFn_ofList selfHostFns shFnNames idCs_347 shFns_names).trans rfl
theorem lkFn_parse_binders : lookupFn selfHostFns "parse_binders" = some fn_parse_binders := (lookupFn_ofList selfHostFns shFnNames idCs_368 shFns_names).trans rfl
theorem lkFn_parse_stmts : lookupFn selfHostFns "parse_stmts" = some fn_parse_stmts := (lookupFn_ofList selfHostFns shFnNames idCs_370 shFns_names).trans rfl
theorem lkFn_parse_check_arms : lookupFn selfHostFns "parse_check_arms" = some fn_parse_check_arms := (lookupFn_ofList selfHostFns shFnNames idCs_373 shFns_names).trans rfl
theorem lkFn_parse_stmt : lookupFn selfHostFns "parse_stmt" = some fn_parse_stmt := (lookupFn_ofList selfHostFns shFnNames idCs_371 shFns_names).trans rfl
theorem lkFn_parse_field_decls : lookupFn selfHostFns "parse_field_decls" = some fn_parse_field_decls := (lookupFn_ofList selfHostFns shFnNames idCs_405 shFns_names).trans rfl
theorem lkFn_parse_variants : lookupFn selfHostFns "parse_variants" = some fn_parse_variants := (lookupFn_ofList selfHostFns shFnNames idCs_409 shFns_names).trans rfl
theorem lkFn_parse_program : lookupFn selfHostFns "parse_program" = some fn_parse_program := (lookupFn_ofList selfHostFns shFnNames idCs_414 shFns_names).trans rfl
theorem lkFn_str_in_list : lookupFn selfHostFns "str_in_list" = some fn_str_in_list := (lookupFn_ofList selfHostFns shFnNames idCs_431 shFns_names).trans rfl
theorem lkFn_check_unique_strs : lookupFn selfHostFns "check_unique_strs" = some fn_check_unique_strs := (lookupFn_ofList selfHostFns shFnNames idCs_432 shFns_names).trans rfl
theorem lkFn_check_disjoint_strs : lookupFn selfHostFns "check_disjoint_strs" = some fn_check_disjoint_strs := (lookupFn_ofList selfHostFns shFnNames idCs_435 shFns_names).trans rfl
theorem lkFn_lookup_record : lookupFn selfHostFns "lookup_record" = some fn_lookup_record := (lookupFn_ofList selfHostFns shFnNames idCs_437 shFns_names).trans rfl
theorem lkFn_lookup_choice : lookupFn selfHostFns "lookup_choice" = some fn_lookup_choice := (lookupFn_ofList selfHostFns shFnNames idCs_439 shFns_names).trans rfl
theorem lkFn_lookup_variant : lookupFn selfHostFns "lookup_variant" = some fn_lookup_variant := (lookupFn_ofList selfHostFns shFnNames idCs_440 shFns_names).trans rfl
theorem lkFn_lookup_fn : lookupFn selfHostFns "lookup_fn" = some fn_lookup_fn := (lookupFn_ofList selfHostFns shFnNames idCs_441 shFns_names).trans rfl
theorem lkFn_lookup_field_decl : lookupFn selfHostFns "lookup_field_decl" = some fn_lookup_field_decl := (lookupFn_ofList selfHostFns shFnNames idCs_443 shFns_names).trans rfl
theorem lkFn_lookup_env : lookupFn selfHostFns "lookup_env" = some fn_lookup_env := (lookupFn_ofList selfHostFns shFnNames idCs_444 shFns_names).trans rfl
theorem lkFn_ftype_eq : lookupFn selfHostFns "ftype_eq" = some fn_ftype_eq := (lookupFn_ofList selfHostFns shFnNames idCs_446 shFns_names).trans rfl
theorem lkFn_resolve_type : lookupFn selfHostFns "resolve_type" = some fn_resolve_type := (lookupFn_ofList selfHostFns shFnNames idCs_449 shFns_names).trans rfl
theorem lkFn_resolve_field_decls : lookupFn selfHostFns "resolve_field_decls" = some fn_resolve_field_decls := (lookupFn_ofList selfHostFns shFnNames idCs_455 shFns_names).trans rfl
theorem lkFn_decl_names : lookupFn selfHostFns "decl_names" = some fn_decl_names := (lookupFn_ofList selfHostFns shFnNames idCs_459 shFns_names).trans rfl
theorem lkFn_resolve_records : lookupFn selfHostFns "resolve_records" = some fn_resolve_records := (lookupFn_ofList selfHostFns shFnNames idCs_460 shFns_names).trans rfl
theorem lkFn_resolve_variants : lookupFn selfHostFns "resolve_variants" = some fn_resolve_variants := (lookupFn_ofList selfHostFns shFnNames idCs_463 shFns_names).trans rfl
theorem lkFn_variant_names : lookupFn selfHostFns "variant_names" = some fn_variant_names := (lookupFn_ofList selfHostFns shFnNames idCs_465 shFns_names).trans rfl
theorem lkFn_resolve_choices : lookupFn selfHostFns "resolve_choices" = some fn_resolve_choices := (lookupFn_ofList selfHostFns shFnNames idCs_466 shFns_names).trans rfl
theorem lkFn_norm_expr_list : lookupFn selfHostFns "norm_expr_list" = some fn_norm_expr_list := (lookupFn_ofList selfHostFns shFnNames idCs_468 shFns_names).trans rfl
theorem lkFn_norm_field_exprs : lookupFn selfHostFns "norm_field_exprs" = some fn_norm_field_exprs := (lookupFn_ofList selfHostFns shFnNames idCs_471 shFns_names).trans rfl
theorem lkFn_norm_expr : lookupFn selfHostFns "norm_expr" = some fn_norm_expr := (lookupFn_ofList selfHostFns shFnNames idCs_470 shFns_names).trans rfl
theorem lkFn_norm_stmts : lookupFn selfHostFns "norm_stmts" = some fn_norm_stmts := (lookupFn_ofList selfHostFns shFnNames idCs_491 shFns_names).trans rfl
theorem lkFn_norm_arms : lookupFn selfHostFns "norm_arms" = some fn_norm_arms := (lookupFn_ofList selfHostFns shFnNames idCs_494 shFns_names).trans rfl
theorem lkFn_norm_stmt : lookupFn selfHostFns "norm_stmt" = some fn_norm_stmt := (lookupFn_ofList selfHostFns shFnNames idCs_493 shFns_names).trans rfl
theorem lkFn_norm_fns : lookupFn selfHostFns "norm_fns" = some fn_norm_fns := (lookupFn_ofList selfHostFns shFnNames idCs_499 shFns_names).trans rfl
theorem lkFn_rec_names : lookupFn selfHostFns "rec_names" = some fn_rec_names := (lookupFn_ofList selfHostFns shFnNames idCs_503 shFns_names).trans rfl
theorem lkFn_choice_names : lookupFn selfHostFns "choice_names" = some fn_choice_names := (lookupFn_ofList selfHostFns shFnNames idCs_504 shFns_names).trans rfl
theorem lkFn_fn_names : lookupFn selfHostFns "fn_names" = some fn_fn_names := (lookupFn_ofList selfHostFns shFnNames idCs_505 shFns_names).trans rfl
theorem lkFn_normalize_program : lookupFn selfHostFns "normalize_program" = some fn_normalize_program := (lookupFn_ofList selfHostFns shFnNames idCs_506 shFns_names).trans rfl
theorem lkFn_check_unop : lookupFn selfHostFns "check_unop" = some fn_check_unop := (lookupFn_ofList selfHostFns shFnNames idCs_516 shFns_names).trans rfl
theorem lkFn_check_binop : lookupFn selfHostFns "check_binop" = some fn_check_binop := (lookupFn_ofList selfHostFns shFnNames idCs_519 shFns_names).trans rfl
theorem lkFn_check_arg_types : lookupFn selfHostFns "check_arg_types" = some fn_check_arg_types := (lookupFn_ofList selfHostFns shFnNames idCs_521 shFns_names).trans rfl
theorem lkFn_check_record_fields : lookupFn selfHostFns "check_record_fields" = some fn_check_record_fields := (lookupFn_ofList selfHostFns shFnNames idCs_530 shFns_names).trans rfl
theorem lkFn_check_expr : lookupFn selfHostFns "check_expr" = some fn_check_expr := (lookupFn_ofList selfHostFns shFnNames idCs_528 shFns_names).trans rfl
theorem lkFn_arm_names : lookupFn selfHostFns "arm_names" = some fn_arm_names := (lookupFn_ofList selfHostFns shFnNames idCs_543 shFns_names).trans rfl
theorem lkFn_check_all_variants_covered : lookupFn selfHostFns "check_all_variants_covered" = some fn_check_all_variants_covered := (lookupFn_ofList selfHostFns shFnNames idCs_544 shFns_names).trans rfl
theorem lkFn_bind_arm_payload : lookupFn selfHostFns "bind_arm_payload" = some fn_bind_arm_payload := (lookupFn_ofList selfHostFns shFnNames idCs_546 shFns_names).trans rfl
theorem lkFn_check_stmts : lookupFn selfHostFns "check_stmts" = some fn_check_stmts := (lookupFn_ofList selfHostFns shFnNames idCs_552 shFns_names).trans rfl
theorem lkFn_check_stmt : lookupFn selfHostFns "check_stmt" = some fn_check_stmt := (lookupFn_ofList selfHostFns shFnNames idCs_555 shFns_names).trans rfl
theorem lkFn_params_to_env : lookupFn selfHostFns "params_to_env" = some fn_params_to_env := (lookupFn_ofList selfHostFns shFnNames idCs_573 shFns_names).trans rfl
theorem lkFn_check_program : lookupFn selfHostFns "check_program" = some fn_check_program := (lookupFn_ofList selfHostFns shFnNames idCs_575 shFns_names).trans rfl
theorem lkFn_escape_text : lookupFn selfHostFns "escape_text" = some fn_escape_text := (lookupFn_ofList selfHostFns shFnNames idCs_583 shFns_names).trans rfl
theorem lkFn_encode_arity_of_exprs : lookupFn selfHostFns "encode_arity_of_exprs" = some fn_encode_arity_of_exprs := (lookupFn_ofList selfHostFns shFnNames idCs_584 shFns_names).trans rfl
theorem lkFn_emit_expr : lookupFn selfHostFns "emit_expr" = some fn_emit_expr := (lookupFn_ofList selfHostFns shFnNames idCs_586 shFns_names).trans rfl
theorem lkFn_emit_stmts : lookupFn selfHostFns "emit_stmts" = some fn_emit_stmts := (lookupFn_ofList selfHostFns shFnNames idCs_595 shFns_names).trans rfl
theorem lkFn_emit_stmt : lookupFn selfHostFns "emit_stmt" = some fn_emit_stmt := (lookupFn_ofList selfHostFns shFnNames idCs_597 shFns_names).trans rfl
theorem lkFn_join_lines_nl : lookupFn selfHostFns "join_lines_nl" = some fn_join_lines_nl := (lookupFn_ofList selfHostFns shFnNames idCs_600 shFns_names).trans rfl
theorem lkFn_emit_program_bc : lookupFn selfHostFns "emit_program_bc" = some fn_emit_program_bc := (lookupFn_ofList selfHostFns shFnNames idCs_602 shFns_names).trans rfl
theorem lkFn_main : lookupFn selfHostFns "main" = some fn_main := (lookupFn_ofList selfHostFns shFnNames idCs_604 shFns_names).trans rfl

/-! ### 6. Zero-Axiom Reflective Kernel Proofs for All Records, Choices & 86 Functions -/

private theorem selfHostRecords_wf : AllRecordsWF (selfHostRecords.map unresolveRecordDef) := wfRecordsC_sound selfHostRecordsC rfl
private theorem selfHostChoices_wf : AllChoicesWF (selfHostChoices.map unresolveChoiceDef) := wfChoicesC_sound selfHostChoicesC rfl

private theorem selfHost_res_recs : resolveRecordDefs (selfHostRecords.map unresolveRecordDef) (selfHostChoices.map unresolveChoiceDef) (selfHostRecords.map unresolveRecordDef) = .ok selfHostRecords := by
  unfold selfHostRecords selfHostChoices
  rw [← map_toRecordDef_unresolve, ← map_toChoiceDef_unresolve]
  exact resolveRecordDefsC_sound (selfHostRecordsC.map unresolveRecordDefC) (selfHostChoicesC.map unresolveChoiceDefC) (selfHostRecordsC.map unresolveRecordDefC) selfHostRecordsC rfl

private theorem selfHost_res_chs : resolveChoiceDefs selfHostRecords (selfHostChoices.map unresolveChoiceDef) (selfHostChoices.map unresolveChoiceDef) = .ok selfHostChoices := by
  unfold selfHostRecords selfHostChoices
  rw [← map_toChoiceDef_unresolve]
  exact resolveChoiceDefsC_sound selfHostRecordsC (selfHostChoicesC.map unresolveChoiceDefC) (selfHostChoicesC.map unresolveChoiceDefC) selfHostChoicesC rfl

private theorem shSigs_eq_map : selfHostSigs = selfHostSigsC.map toFnSig := rfl

private theorem fn_is_space_byte_wf : WellFormedFnDef (unresolveFnDef fn_is_space_byte) := wfFnDefC_sound fnC_is_space_byte rfl
private theorem fn_is_space_byte_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_is_space_byte) = .ok fn_is_space_byte := by
  unfold fn_is_space_byte selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_is_space_byte) fnC_is_space_byte rfl
private theorem fn_is_space_byte_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_is_space_byte = .ok () := by
  unfold fn_is_space_byte selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_is_space_byte rfl
private theorem fn_is_digit_byte_wf : WellFormedFnDef (unresolveFnDef fn_is_digit_byte) := wfFnDefC_sound fnC_is_digit_byte rfl
private theorem fn_is_digit_byte_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_is_digit_byte) = .ok fn_is_digit_byte := by
  unfold fn_is_digit_byte selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_is_digit_byte) fnC_is_digit_byte rfl
private theorem fn_is_digit_byte_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_is_digit_byte = .ok () := by
  unfold fn_is_digit_byte selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_is_digit_byte rfl
private theorem fn_is_alpha_byte_wf : WellFormedFnDef (unresolveFnDef fn_is_alpha_byte) := wfFnDefC_sound fnC_is_alpha_byte rfl
private theorem fn_is_alpha_byte_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_is_alpha_byte) = .ok fn_is_alpha_byte := by
  unfold fn_is_alpha_byte selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_is_alpha_byte) fnC_is_alpha_byte rfl
private theorem fn_is_alpha_byte_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_is_alpha_byte = .ok () := by
  unfold fn_is_alpha_byte selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_is_alpha_byte rfl
private theorem fn_is_word_byte_wf : WellFormedFnDef (unresolveFnDef fn_is_word_byte) := wfFnDefC_sound fnC_is_word_byte rfl
private theorem fn_is_word_byte_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_is_word_byte) = .ok fn_is_word_byte := by
  unfold fn_is_word_byte selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_is_word_byte) fnC_is_word_byte rfl
private theorem fn_is_word_byte_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_is_word_byte = .ok () := by
  unfold fn_is_word_byte selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_is_word_byte rfl
private theorem fn_lex_source_wf : WellFormedFnDef (unresolveFnDef fn_lex_source) := wfFnDefC_sound fnC_lex_source rfl
private theorem fn_lex_source_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_lex_source) = .ok fn_lex_source := by
  unfold fn_lex_source selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_lex_source) fnC_lex_source rfl
private theorem fn_lex_source_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_lex_source = .ok () := by
  unfold fn_lex_source selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_lex_source rfl
private theorem fn_tok_is_word_wf : WellFormedFnDef (unresolveFnDef fn_tok_is_word) := wfFnDefC_sound fnC_tok_is_word rfl
private theorem fn_tok_is_word_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_tok_is_word) = .ok fn_tok_is_word := by
  unfold fn_tok_is_word selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_tok_is_word) fnC_tok_is_word rfl
private theorem fn_tok_is_word_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_tok_is_word = .ok () := by
  unfold fn_tok_is_word selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_tok_is_word rfl
private theorem fn_expect_word_wf : WellFormedFnDef (unresolveFnDef fn_expect_word) := wfFnDefC_sound fnC_expect_word rfl
private theorem fn_expect_word_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_expect_word) = .ok fn_expect_word := by
  unfold fn_expect_word selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_expect_word) fnC_expect_word rfl
private theorem fn_expect_word_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_expect_word = .ok () := by
  unfold fn_expect_word selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_expect_word rfl
private theorem fn_expect_dot_wf : WellFormedFnDef (unresolveFnDef fn_expect_dot) := wfFnDefC_sound fnC_expect_dot rfl
private theorem fn_expect_dot_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_expect_dot) = .ok fn_expect_dot := by
  unfold fn_expect_dot selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_expect_dot) fnC_expect_dot rfl
private theorem fn_expect_dot_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_expect_dot = .ok () := by
  unfold fn_expect_dot selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_expect_dot rfl
private theorem fn_expect_rparen_wf : WellFormedFnDef (unresolveFnDef fn_expect_rparen) := wfFnDefC_sound fnC_expect_rparen rfl
private theorem fn_expect_rparen_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_expect_rparen) = .ok fn_expect_rparen := by
  unfold fn_expect_rparen selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_expect_rparen) fnC_expect_rparen rfl
private theorem fn_expect_rparen_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_expect_rparen = .ok () := by
  unfold fn_expect_rparen selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_expect_rparen rfl
private theorem fn_expect_ident_wf : WellFormedFnDef (unresolveFnDef fn_expect_ident) := wfFnDefC_sound fnC_expect_ident rfl
private theorem fn_expect_ident_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_expect_ident) = .ok fn_expect_ident := by
  unfold fn_expect_ident selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_expect_ident) fnC_expect_ident rfl
private theorem fn_expect_ident_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_expect_ident = .ok () := by
  unfold fn_expect_ident selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_expect_ident rfl
private theorem fn_expect_count_wf : WellFormedFnDef (unresolveFnDef fn_expect_count) := wfFnDefC_sound fnC_expect_count rfl
private theorem fn_expect_count_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_expect_count) = .ok fn_expect_count := by
  unfold fn_expect_count selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_expect_count) fnC_expect_count rfl
private theorem fn_expect_count_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_expect_count = .ok () := by
  unfold fn_expect_count selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_expect_count rfl
private theorem fn_parse_type_wf : WellFormedFnDef (unresolveFnDef fn_parse_type) := wfFnDefC_sound fnC_parse_type rfl
private theorem fn_parse_type_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_type) = .ok fn_parse_type := by
  unfold fn_parse_type selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_type) fnC_parse_type rfl
private theorem fn_parse_type_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_type = .ok () := by
  unfold fn_parse_type selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_type rfl
private theorem fn_unary_tag_of_wf : WellFormedFnDef (unresolveFnDef fn_unary_tag_of) := wfFnDefC_sound fnC_unary_tag_of rfl
private theorem fn_unary_tag_of_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_unary_tag_of) = .ok fn_unary_tag_of := by
  unfold fn_unary_tag_of selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_unary_tag_of) fnC_unary_tag_of rfl
private theorem fn_unary_tag_of_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_unary_tag_of = .ok () := by
  unfold fn_unary_tag_of selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_unary_tag_of rfl
private theorem fn_unary_needs_of_wf : WellFormedFnDef (unresolveFnDef fn_unary_needs_of) := wfFnDefC_sound fnC_unary_needs_of rfl
private theorem fn_unary_needs_of_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_unary_needs_of) = .ok fn_unary_needs_of := by
  unfold fn_unary_needs_of selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_unary_needs_of) fnC_unary_needs_of rfl
private theorem fn_unary_needs_of_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_unary_needs_of = .ok () := by
  unfold fn_unary_needs_of selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_unary_needs_of rfl
private theorem fn_mul_tag_of_wf : WellFormedFnDef (unresolveFnDef fn_mul_tag_of) := wfFnDefC_sound fnC_mul_tag_of rfl
private theorem fn_mul_tag_of_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_mul_tag_of) = .ok fn_mul_tag_of := by
  unfold fn_mul_tag_of selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_mul_tag_of) fnC_mul_tag_of rfl
private theorem fn_mul_tag_of_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_mul_tag_of = .ok () := by
  unfold fn_mul_tag_of selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_mul_tag_of rfl
private theorem fn_add_tag_of_wf : WellFormedFnDef (unresolveFnDef fn_add_tag_of) := wfFnDefC_sound fnC_add_tag_of rfl
private theorem fn_add_tag_of_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_add_tag_of) = .ok fn_add_tag_of := by
  unfold fn_add_tag_of selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_add_tag_of) fnC_add_tag_of rfl
private theorem fn_add_tag_of_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_add_tag_of = .ok () := by
  unfold fn_add_tag_of selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_add_tag_of rfl
private theorem fn_cmp_tag_of_wf : WellFormedFnDef (unresolveFnDef fn_cmp_tag_of) := wfFnDefC_sound fnC_cmp_tag_of rfl
private theorem fn_cmp_tag_of_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_cmp_tag_of) = .ok fn_cmp_tag_of := by
  unfold fn_cmp_tag_of selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_cmp_tag_of) fnC_cmp_tag_of rfl
private theorem fn_cmp_tag_of_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_cmp_tag_of = .ok () := by
  unfold fn_cmp_tag_of selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_cmp_tag_of rfl
private theorem fn_peek_word_wf : WellFormedFnDef (unresolveFnDef fn_peek_word) := wfFnDefC_sound fnC_peek_word rfl
private theorem fn_peek_word_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_peek_word) = .ok fn_peek_word := by
  unfold fn_peek_word selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_peek_word) fnC_peek_word rfl
private theorem fn_peek_word_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_peek_word = .ok () := by
  unfold fn_peek_word selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_peek_word rfl
private theorem fn_parse_expr_wf : WellFormedFnDef (unresolveFnDef fn_parse_expr) := wfFnDefC_sound fnC_parse_expr rfl
private theorem fn_parse_expr_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_expr) = .ok fn_parse_expr := by
  unfold fn_parse_expr selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_expr) fnC_parse_expr rfl
private theorem fn_parse_expr_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_expr = .ok () := by
  unfold fn_parse_expr selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_expr rfl
private theorem fn_parse_or_wf : WellFormedFnDef (unresolveFnDef fn_parse_or) := wfFnDefC_sound fnC_parse_or rfl
private theorem fn_parse_or_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_or) = .ok fn_parse_or := by
  unfold fn_parse_or selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_or) fnC_parse_or rfl
private theorem fn_parse_or_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_or = .ok () := by
  unfold fn_parse_or selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_or rfl
private theorem fn_parse_and_wf : WellFormedFnDef (unresolveFnDef fn_parse_and) := wfFnDefC_sound fnC_parse_and rfl
private theorem fn_parse_and_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_and) = .ok fn_parse_and := by
  unfold fn_parse_and selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_and) fnC_parse_and rfl
private theorem fn_parse_and_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_and = .ok () := by
  unfold fn_parse_and selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_and rfl
private theorem fn_parse_cmp_wf : WellFormedFnDef (unresolveFnDef fn_parse_cmp) := wfFnDefC_sound fnC_parse_cmp rfl
private theorem fn_parse_cmp_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_cmp) = .ok fn_parse_cmp := by
  unfold fn_parse_cmp selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_cmp) fnC_parse_cmp rfl
private theorem fn_parse_cmp_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_cmp = .ok () := by
  unfold fn_parse_cmp selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_cmp rfl
private theorem fn_parse_add_wf : WellFormedFnDef (unresolveFnDef fn_parse_add) := wfFnDefC_sound fnC_parse_add rfl
private theorem fn_parse_add_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_add) = .ok fn_parse_add := by
  unfold fn_parse_add selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_add) fnC_parse_add rfl
private theorem fn_parse_add_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_add = .ok () := by
  unfold fn_parse_add selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_add rfl
private theorem fn_parse_mul_wf : WellFormedFnDef (unresolveFnDef fn_parse_mul) := wfFnDefC_sound fnC_parse_mul rfl
private theorem fn_parse_mul_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_mul) = .ok fn_parse_mul := by
  unfold fn_parse_mul selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_mul) fnC_parse_mul rfl
private theorem fn_parse_mul_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_mul = .ok () := by
  unfold fn_parse_mul selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_mul rfl
private theorem fn_parse_unary_wf : WellFormedFnDef (unresolveFnDef fn_parse_unary) := wfFnDefC_sound fnC_parse_unary rfl
private theorem fn_parse_unary_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_unary) = .ok fn_parse_unary := by
  unfold fn_parse_unary selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_unary) fnC_parse_unary rfl
private theorem fn_parse_unary_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_unary = .ok () := by
  unfold fn_parse_unary selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_unary rfl
private theorem fn_parse_postfix_wf : WellFormedFnDef (unresolveFnDef fn_parse_postfix) := wfFnDefC_sound fnC_parse_postfix rfl
private theorem fn_parse_postfix_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_postfix) = .ok fn_parse_postfix := by
  unfold fn_parse_postfix selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_postfix) fnC_parse_postfix rfl
private theorem fn_parse_postfix_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_postfix = .ok () := by
  unfold fn_parse_postfix selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_postfix rfl
private theorem fn_parse_and_expr_list_wf : WellFormedFnDef (unresolveFnDef fn_parse_and_expr_list) := wfFnDefC_sound fnC_parse_and_expr_list rfl
private theorem fn_parse_and_expr_list_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_and_expr_list) = .ok fn_parse_and_expr_list := by
  unfold fn_parse_and_expr_list selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_and_expr_list) fnC_parse_and_expr_list rfl
private theorem fn_parse_and_expr_list_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_and_expr_list = .ok () := by
  unfold fn_parse_and_expr_list selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_and_expr_list rfl
private theorem fn_parse_record_args_wf : WellFormedFnDef (unresolveFnDef fn_parse_record_args) := wfFnDefC_sound fnC_parse_record_args rfl
private theorem fn_parse_record_args_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_record_args) = .ok fn_parse_record_args := by
  unfold fn_parse_record_args selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_record_args) fnC_parse_record_args rfl
private theorem fn_parse_record_args_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_record_args = .ok () := by
  unfold fn_parse_record_args selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_record_args rfl
private theorem fn_parse_atom_wf : WellFormedFnDef (unresolveFnDef fn_parse_atom) := wfFnDefC_sound fnC_parse_atom rfl
private theorem fn_parse_atom_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_atom) = .ok fn_parse_atom := by
  unfold fn_parse_atom selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_atom) fnC_parse_atom rfl
private theorem fn_parse_atom_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_atom = .ok () := by
  unfold fn_parse_atom selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_atom rfl
private theorem fn_parse_word_atom_wf : WellFormedFnDef (unresolveFnDef fn_parse_word_atom) := wfFnDefC_sound fnC_parse_word_atom rfl
private theorem fn_parse_word_atom_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_word_atom) = .ok fn_parse_word_atom := by
  unfold fn_parse_word_atom selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_word_atom) fnC_parse_word_atom rfl
private theorem fn_parse_word_atom_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_word_atom = .ok () := by
  unfold fn_parse_word_atom selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_word_atom rfl
private theorem fn_parse_prefix_bin_wf : WellFormedFnDef (unresolveFnDef fn_parse_prefix_bin) := wfFnDefC_sound fnC_parse_prefix_bin rfl
private theorem fn_parse_prefix_bin_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_prefix_bin) = .ok fn_parse_prefix_bin := by
  unfold fn_parse_prefix_bin selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_prefix_bin) fnC_parse_prefix_bin rfl
private theorem fn_parse_prefix_bin_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_prefix_bin = .ok () := by
  unfold fn_parse_prefix_bin selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_prefix_bin rfl
private theorem fn_parse_binders_wf : WellFormedFnDef (unresolveFnDef fn_parse_binders) := wfFnDefC_sound fnC_parse_binders rfl
private theorem fn_parse_binders_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_binders) = .ok fn_parse_binders := by
  unfold fn_parse_binders selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_binders) fnC_parse_binders rfl
private theorem fn_parse_binders_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_binders = .ok () := by
  unfold fn_parse_binders selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_binders rfl
private theorem fn_parse_stmts_wf : WellFormedFnDef (unresolveFnDef fn_parse_stmts) := wfFnDefC_sound fnC_parse_stmts rfl
private theorem fn_parse_stmts_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_stmts) = .ok fn_parse_stmts := by
  unfold fn_parse_stmts selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_stmts) fnC_parse_stmts rfl
private theorem fn_parse_stmts_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_stmts = .ok () := by
  unfold fn_parse_stmts selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_stmts rfl
private theorem fn_parse_check_arms_wf : WellFormedFnDef (unresolveFnDef fn_parse_check_arms) := wfFnDefC_sound fnC_parse_check_arms rfl
private theorem fn_parse_check_arms_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_check_arms) = .ok fn_parse_check_arms := by
  unfold fn_parse_check_arms selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_check_arms) fnC_parse_check_arms rfl
private theorem fn_parse_check_arms_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_check_arms = .ok () := by
  unfold fn_parse_check_arms selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_check_arms rfl
private theorem fn_parse_stmt_wf : WellFormedFnDef (unresolveFnDef fn_parse_stmt) := wfFnDefC_sound fnC_parse_stmt rfl
private theorem fn_parse_stmt_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_stmt) = .ok fn_parse_stmt := by
  unfold fn_parse_stmt selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_stmt) fnC_parse_stmt rfl
private theorem fn_parse_stmt_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_stmt = .ok () := by
  unfold fn_parse_stmt selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_stmt rfl
private theorem fn_parse_field_decls_wf : WellFormedFnDef (unresolveFnDef fn_parse_field_decls) := wfFnDefC_sound fnC_parse_field_decls rfl
private theorem fn_parse_field_decls_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_field_decls) = .ok fn_parse_field_decls := by
  unfold fn_parse_field_decls selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_field_decls) fnC_parse_field_decls rfl
private theorem fn_parse_field_decls_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_field_decls = .ok () := by
  unfold fn_parse_field_decls selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_field_decls rfl
private theorem fn_parse_variants_wf : WellFormedFnDef (unresolveFnDef fn_parse_variants) := wfFnDefC_sound fnC_parse_variants rfl
private theorem fn_parse_variants_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_variants) = .ok fn_parse_variants := by
  unfold fn_parse_variants selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_variants) fnC_parse_variants rfl
private theorem fn_parse_variants_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_variants = .ok () := by
  unfold fn_parse_variants selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_variants rfl
private theorem fn_parse_program_wf : WellFormedFnDef (unresolveFnDef fn_parse_program) := wfFnDefC_sound fnC_parse_program rfl
private theorem fn_parse_program_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_parse_program) = .ok fn_parse_program := by
  unfold fn_parse_program selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_parse_program) fnC_parse_program rfl
private theorem fn_parse_program_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_parse_program = .ok () := by
  unfold fn_parse_program selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_parse_program rfl
private theorem fn_str_in_list_wf : WellFormedFnDef (unresolveFnDef fn_str_in_list) := wfFnDefC_sound fnC_str_in_list rfl
private theorem fn_str_in_list_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_str_in_list) = .ok fn_str_in_list := by
  unfold fn_str_in_list selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_str_in_list) fnC_str_in_list rfl
private theorem fn_str_in_list_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_str_in_list = .ok () := by
  unfold fn_str_in_list selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_str_in_list rfl
private theorem fn_check_unique_strs_wf : WellFormedFnDef (unresolveFnDef fn_check_unique_strs) := wfFnDefC_sound fnC_check_unique_strs rfl
private theorem fn_check_unique_strs_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_unique_strs) = .ok fn_check_unique_strs := by
  unfold fn_check_unique_strs selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_unique_strs) fnC_check_unique_strs rfl
private theorem fn_check_unique_strs_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_unique_strs = .ok () := by
  unfold fn_check_unique_strs selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_unique_strs rfl
private theorem fn_check_disjoint_strs_wf : WellFormedFnDef (unresolveFnDef fn_check_disjoint_strs) := wfFnDefC_sound fnC_check_disjoint_strs rfl
private theorem fn_check_disjoint_strs_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_disjoint_strs) = .ok fn_check_disjoint_strs := by
  unfold fn_check_disjoint_strs selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_disjoint_strs) fnC_check_disjoint_strs rfl
private theorem fn_check_disjoint_strs_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_disjoint_strs = .ok () := by
  unfold fn_check_disjoint_strs selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_disjoint_strs rfl
private theorem fn_lookup_record_wf : WellFormedFnDef (unresolveFnDef fn_lookup_record) := wfFnDefC_sound fnC_lookup_record rfl
private theorem fn_lookup_record_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_lookup_record) = .ok fn_lookup_record := by
  unfold fn_lookup_record selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_lookup_record) fnC_lookup_record rfl
private theorem fn_lookup_record_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_lookup_record = .ok () := by
  unfold fn_lookup_record selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_lookup_record rfl
private theorem fn_lookup_choice_wf : WellFormedFnDef (unresolveFnDef fn_lookup_choice) := wfFnDefC_sound fnC_lookup_choice rfl
private theorem fn_lookup_choice_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_lookup_choice) = .ok fn_lookup_choice := by
  unfold fn_lookup_choice selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_lookup_choice) fnC_lookup_choice rfl
private theorem fn_lookup_choice_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_lookup_choice = .ok () := by
  unfold fn_lookup_choice selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_lookup_choice rfl
private theorem fn_lookup_variant_wf : WellFormedFnDef (unresolveFnDef fn_lookup_variant) := wfFnDefC_sound fnC_lookup_variant rfl
private theorem fn_lookup_variant_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_lookup_variant) = .ok fn_lookup_variant := by
  unfold fn_lookup_variant selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_lookup_variant) fnC_lookup_variant rfl
private theorem fn_lookup_variant_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_lookup_variant = .ok () := by
  unfold fn_lookup_variant selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_lookup_variant rfl
private theorem fn_lookup_fn_wf : WellFormedFnDef (unresolveFnDef fn_lookup_fn) := wfFnDefC_sound fnC_lookup_fn rfl
private theorem fn_lookup_fn_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_lookup_fn) = .ok fn_lookup_fn := by
  unfold fn_lookup_fn selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_lookup_fn) fnC_lookup_fn rfl
private theorem fn_lookup_fn_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_lookup_fn = .ok () := by
  unfold fn_lookup_fn selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_lookup_fn rfl
private theorem fn_lookup_field_decl_wf : WellFormedFnDef (unresolveFnDef fn_lookup_field_decl) := wfFnDefC_sound fnC_lookup_field_decl rfl
private theorem fn_lookup_field_decl_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_lookup_field_decl) = .ok fn_lookup_field_decl := by
  unfold fn_lookup_field_decl selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_lookup_field_decl) fnC_lookup_field_decl rfl
private theorem fn_lookup_field_decl_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_lookup_field_decl = .ok () := by
  unfold fn_lookup_field_decl selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_lookup_field_decl rfl
private theorem fn_lookup_env_wf : WellFormedFnDef (unresolveFnDef fn_lookup_env) := wfFnDefC_sound fnC_lookup_env rfl
private theorem fn_lookup_env_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_lookup_env) = .ok fn_lookup_env := by
  unfold fn_lookup_env selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_lookup_env) fnC_lookup_env rfl
private theorem fn_lookup_env_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_lookup_env = .ok () := by
  unfold fn_lookup_env selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_lookup_env rfl
private theorem fn_ftype_eq_wf : WellFormedFnDef (unresolveFnDef fn_ftype_eq) := wfFnDefC_sound fnC_ftype_eq rfl
private theorem fn_ftype_eq_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_ftype_eq) = .ok fn_ftype_eq := by
  unfold fn_ftype_eq selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_ftype_eq) fnC_ftype_eq rfl
private theorem fn_ftype_eq_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_ftype_eq = .ok () := by
  unfold fn_ftype_eq selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_ftype_eq rfl
private theorem fn_resolve_type_wf : WellFormedFnDef (unresolveFnDef fn_resolve_type) := wfFnDefC_sound fnC_resolve_type rfl
private theorem fn_resolve_type_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_resolve_type) = .ok fn_resolve_type := by
  unfold fn_resolve_type selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_resolve_type) fnC_resolve_type rfl
private theorem fn_resolve_type_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_resolve_type = .ok () := by
  unfold fn_resolve_type selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_resolve_type rfl
private theorem fn_resolve_field_decls_wf : WellFormedFnDef (unresolveFnDef fn_resolve_field_decls) := wfFnDefC_sound fnC_resolve_field_decls rfl
private theorem fn_resolve_field_decls_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_resolve_field_decls) = .ok fn_resolve_field_decls := by
  unfold fn_resolve_field_decls selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_resolve_field_decls) fnC_resolve_field_decls rfl
private theorem fn_resolve_field_decls_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_resolve_field_decls = .ok () := by
  unfold fn_resolve_field_decls selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_resolve_field_decls rfl
private theorem fn_decl_names_wf : WellFormedFnDef (unresolveFnDef fn_decl_names) := wfFnDefC_sound fnC_decl_names rfl
private theorem fn_decl_names_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_decl_names) = .ok fn_decl_names := by
  unfold fn_decl_names selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_decl_names) fnC_decl_names rfl
private theorem fn_decl_names_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_decl_names = .ok () := by
  unfold fn_decl_names selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_decl_names rfl
private theorem fn_resolve_records_wf : WellFormedFnDef (unresolveFnDef fn_resolve_records) := wfFnDefC_sound fnC_resolve_records rfl
private theorem fn_resolve_records_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_resolve_records) = .ok fn_resolve_records := by
  unfold fn_resolve_records selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_resolve_records) fnC_resolve_records rfl
private theorem fn_resolve_records_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_resolve_records = .ok () := by
  unfold fn_resolve_records selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_resolve_records rfl
private theorem fn_resolve_variants_wf : WellFormedFnDef (unresolveFnDef fn_resolve_variants) := wfFnDefC_sound fnC_resolve_variants rfl
private theorem fn_resolve_variants_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_resolve_variants) = .ok fn_resolve_variants := by
  unfold fn_resolve_variants selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_resolve_variants) fnC_resolve_variants rfl
private theorem fn_resolve_variants_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_resolve_variants = .ok () := by
  unfold fn_resolve_variants selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_resolve_variants rfl
private theorem fn_variant_names_wf : WellFormedFnDef (unresolveFnDef fn_variant_names) := wfFnDefC_sound fnC_variant_names rfl
private theorem fn_variant_names_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_variant_names) = .ok fn_variant_names := by
  unfold fn_variant_names selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_variant_names) fnC_variant_names rfl
private theorem fn_variant_names_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_variant_names = .ok () := by
  unfold fn_variant_names selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_variant_names rfl
private theorem fn_resolve_choices_wf : WellFormedFnDef (unresolveFnDef fn_resolve_choices) := wfFnDefC_sound fnC_resolve_choices rfl
private theorem fn_resolve_choices_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_resolve_choices) = .ok fn_resolve_choices := by
  unfold fn_resolve_choices selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_resolve_choices) fnC_resolve_choices rfl
private theorem fn_resolve_choices_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_resolve_choices = .ok () := by
  unfold fn_resolve_choices selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_resolve_choices rfl
private theorem fn_norm_expr_list_wf : WellFormedFnDef (unresolveFnDef fn_norm_expr_list) := wfFnDefC_sound fnC_norm_expr_list rfl
private theorem fn_norm_expr_list_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_norm_expr_list) = .ok fn_norm_expr_list := by
  unfold fn_norm_expr_list selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_norm_expr_list) fnC_norm_expr_list rfl
private theorem fn_norm_expr_list_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_norm_expr_list = .ok () := by
  unfold fn_norm_expr_list selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_norm_expr_list rfl
private theorem fn_norm_field_exprs_wf : WellFormedFnDef (unresolveFnDef fn_norm_field_exprs) := wfFnDefC_sound fnC_norm_field_exprs rfl
private theorem fn_norm_field_exprs_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_norm_field_exprs) = .ok fn_norm_field_exprs := by
  unfold fn_norm_field_exprs selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_norm_field_exprs) fnC_norm_field_exprs rfl
private theorem fn_norm_field_exprs_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_norm_field_exprs = .ok () := by
  unfold fn_norm_field_exprs selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_norm_field_exprs rfl
private theorem fn_norm_expr_wf : WellFormedFnDef (unresolveFnDef fn_norm_expr) := wfFnDefC_sound fnC_norm_expr rfl
private theorem fn_norm_expr_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_norm_expr) = .ok fn_norm_expr := by
  unfold fn_norm_expr selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_norm_expr) fnC_norm_expr rfl
private theorem fn_norm_expr_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_norm_expr = .ok () := by
  unfold fn_norm_expr selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_norm_expr rfl
private theorem fn_norm_stmts_wf : WellFormedFnDef (unresolveFnDef fn_norm_stmts) := wfFnDefC_sound fnC_norm_stmts rfl
private theorem fn_norm_stmts_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_norm_stmts) = .ok fn_norm_stmts := by
  unfold fn_norm_stmts selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_norm_stmts) fnC_norm_stmts rfl
private theorem fn_norm_stmts_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_norm_stmts = .ok () := by
  unfold fn_norm_stmts selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_norm_stmts rfl
private theorem fn_norm_arms_wf : WellFormedFnDef (unresolveFnDef fn_norm_arms) := wfFnDefC_sound fnC_norm_arms rfl
private theorem fn_norm_arms_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_norm_arms) = .ok fn_norm_arms := by
  unfold fn_norm_arms selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_norm_arms) fnC_norm_arms rfl
private theorem fn_norm_arms_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_norm_arms = .ok () := by
  unfold fn_norm_arms selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_norm_arms rfl
private theorem fn_norm_stmt_wf : WellFormedFnDef (unresolveFnDef fn_norm_stmt) := wfFnDefC_sound fnC_norm_stmt rfl
private theorem fn_norm_stmt_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_norm_stmt) = .ok fn_norm_stmt := by
  unfold fn_norm_stmt selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_norm_stmt) fnC_norm_stmt rfl
private theorem fn_norm_stmt_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_norm_stmt = .ok () := by
  unfold fn_norm_stmt selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_norm_stmt rfl
private theorem fn_norm_fns_wf : WellFormedFnDef (unresolveFnDef fn_norm_fns) := wfFnDefC_sound fnC_norm_fns rfl
private theorem fn_norm_fns_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_norm_fns) = .ok fn_norm_fns := by
  unfold fn_norm_fns selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_norm_fns) fnC_norm_fns rfl
private theorem fn_norm_fns_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_norm_fns = .ok () := by
  unfold fn_norm_fns selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_norm_fns rfl
private theorem fn_rec_names_wf : WellFormedFnDef (unresolveFnDef fn_rec_names) := wfFnDefC_sound fnC_rec_names rfl
private theorem fn_rec_names_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_rec_names) = .ok fn_rec_names := by
  unfold fn_rec_names selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_rec_names) fnC_rec_names rfl
private theorem fn_rec_names_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_rec_names = .ok () := by
  unfold fn_rec_names selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_rec_names rfl
private theorem fn_choice_names_wf : WellFormedFnDef (unresolveFnDef fn_choice_names) := wfFnDefC_sound fnC_choice_names rfl
private theorem fn_choice_names_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_choice_names) = .ok fn_choice_names := by
  unfold fn_choice_names selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_choice_names) fnC_choice_names rfl
private theorem fn_choice_names_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_choice_names = .ok () := by
  unfold fn_choice_names selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_choice_names rfl
private theorem fn_fn_names_wf : WellFormedFnDef (unresolveFnDef fn_fn_names) := wfFnDefC_sound fnC_fn_names rfl
private theorem fn_fn_names_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_fn_names) = .ok fn_fn_names := by
  unfold fn_fn_names selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_fn_names) fnC_fn_names rfl
private theorem fn_fn_names_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_fn_names = .ok () := by
  unfold fn_fn_names selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_fn_names rfl
private theorem fn_normalize_program_wf : WellFormedFnDef (unresolveFnDef fn_normalize_program) := wfFnDefC_sound fnC_normalize_program rfl
private theorem fn_normalize_program_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_normalize_program) = .ok fn_normalize_program := by
  unfold fn_normalize_program selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_normalize_program) fnC_normalize_program rfl
private theorem fn_normalize_program_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_normalize_program = .ok () := by
  unfold fn_normalize_program selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_normalize_program rfl
private theorem fn_check_unop_wf : WellFormedFnDef (unresolveFnDef fn_check_unop) := wfFnDefC_sound fnC_check_unop rfl
private theorem fn_check_unop_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_unop) = .ok fn_check_unop := by
  unfold fn_check_unop selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_unop) fnC_check_unop rfl
private theorem fn_check_unop_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_unop = .ok () := by
  unfold fn_check_unop selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_unop rfl
private theorem fn_check_binop_wf : WellFormedFnDef (unresolveFnDef fn_check_binop) := wfFnDefC_sound fnC_check_binop rfl
private theorem fn_check_binop_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_binop) = .ok fn_check_binop := by
  unfold fn_check_binop selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_binop) fnC_check_binop rfl
private theorem fn_check_binop_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_binop = .ok () := by
  unfold fn_check_binop selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_binop rfl
private theorem fn_check_arg_types_wf : WellFormedFnDef (unresolveFnDef fn_check_arg_types) := wfFnDefC_sound fnC_check_arg_types rfl
private theorem fn_check_arg_types_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_arg_types) = .ok fn_check_arg_types := by
  unfold fn_check_arg_types selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_arg_types) fnC_check_arg_types rfl
private theorem fn_check_arg_types_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_arg_types = .ok () := by
  unfold fn_check_arg_types selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_arg_types rfl
private theorem fn_check_record_fields_wf : WellFormedFnDef (unresolveFnDef fn_check_record_fields) := wfFnDefC_sound fnC_check_record_fields rfl
private theorem fn_check_record_fields_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_record_fields) = .ok fn_check_record_fields := by
  unfold fn_check_record_fields selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_record_fields) fnC_check_record_fields rfl
private theorem fn_check_record_fields_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_record_fields = .ok () := by
  unfold fn_check_record_fields selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_record_fields rfl
private theorem fn_check_expr_wf : WellFormedFnDef (unresolveFnDef fn_check_expr) := wfFnDefC_sound fnC_check_expr rfl
private theorem fn_check_expr_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_expr) = .ok fn_check_expr := by
  unfold fn_check_expr selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_expr) fnC_check_expr rfl
private theorem fn_check_expr_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_expr = .ok () := by
  unfold fn_check_expr selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_expr rfl
private theorem fn_arm_names_wf : WellFormedFnDef (unresolveFnDef fn_arm_names) := wfFnDefC_sound fnC_arm_names rfl
private theorem fn_arm_names_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_arm_names) = .ok fn_arm_names := by
  unfold fn_arm_names selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_arm_names) fnC_arm_names rfl
private theorem fn_arm_names_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_arm_names = .ok () := by
  unfold fn_arm_names selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_arm_names rfl
private theorem fn_check_all_variants_covered_wf : WellFormedFnDef (unresolveFnDef fn_check_all_variants_covered) := wfFnDefC_sound fnC_check_all_variants_covered rfl
private theorem fn_check_all_variants_covered_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_all_variants_covered) = .ok fn_check_all_variants_covered := by
  unfold fn_check_all_variants_covered selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_all_variants_covered) fnC_check_all_variants_covered rfl
private theorem fn_check_all_variants_covered_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_all_variants_covered = .ok () := by
  unfold fn_check_all_variants_covered selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_all_variants_covered rfl
private theorem fn_bind_arm_payload_wf : WellFormedFnDef (unresolveFnDef fn_bind_arm_payload) := wfFnDefC_sound fnC_bind_arm_payload rfl
private theorem fn_bind_arm_payload_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_bind_arm_payload) = .ok fn_bind_arm_payload := by
  unfold fn_bind_arm_payload selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_bind_arm_payload) fnC_bind_arm_payload rfl
private theorem fn_bind_arm_payload_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_bind_arm_payload = .ok () := by
  unfold fn_bind_arm_payload selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_bind_arm_payload rfl
private theorem fn_check_stmts_wf : WellFormedFnDef (unresolveFnDef fn_check_stmts) := wfFnDefC_sound fnC_check_stmts rfl
private theorem fn_check_stmts_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_stmts) = .ok fn_check_stmts := by
  unfold fn_check_stmts selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_stmts) fnC_check_stmts rfl
private theorem fn_check_stmts_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_stmts = .ok () := by
  unfold fn_check_stmts selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_stmts rfl
private theorem fn_check_stmt_wf : WellFormedFnDef (unresolveFnDef fn_check_stmt) := wfFnDefC_sound fnC_check_stmt rfl
private theorem fn_check_stmt_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_stmt) = .ok fn_check_stmt := by
  unfold fn_check_stmt selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_stmt) fnC_check_stmt rfl
private theorem fn_check_stmt_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_stmt = .ok () := by
  unfold fn_check_stmt selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_stmt rfl
private theorem fn_params_to_env_wf : WellFormedFnDef (unresolveFnDef fn_params_to_env) := wfFnDefC_sound fnC_params_to_env rfl
private theorem fn_params_to_env_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_params_to_env) = .ok fn_params_to_env := by
  unfold fn_params_to_env selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_params_to_env) fnC_params_to_env rfl
private theorem fn_params_to_env_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_params_to_env = .ok () := by
  unfold fn_params_to_env selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_params_to_env rfl
private theorem fn_check_program_wf : WellFormedFnDef (unresolveFnDef fn_check_program) := wfFnDefC_sound fnC_check_program rfl
private theorem fn_check_program_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_check_program) = .ok fn_check_program := by
  unfold fn_check_program selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_check_program) fnC_check_program rfl
private theorem fn_check_program_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_check_program = .ok () := by
  unfold fn_check_program selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_check_program rfl
private theorem fn_escape_text_wf : WellFormedFnDef (unresolveFnDef fn_escape_text) := wfFnDefC_sound fnC_escape_text rfl
private theorem fn_escape_text_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_escape_text) = .ok fn_escape_text := by
  unfold fn_escape_text selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_escape_text) fnC_escape_text rfl
private theorem fn_escape_text_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_escape_text = .ok () := by
  unfold fn_escape_text selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_escape_text rfl
private theorem fn_encode_arity_of_exprs_wf : WellFormedFnDef (unresolveFnDef fn_encode_arity_of_exprs) := wfFnDefC_sound fnC_encode_arity_of_exprs rfl
private theorem fn_encode_arity_of_exprs_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_encode_arity_of_exprs) = .ok fn_encode_arity_of_exprs := by
  unfold fn_encode_arity_of_exprs selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_encode_arity_of_exprs) fnC_encode_arity_of_exprs rfl
private theorem fn_encode_arity_of_exprs_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_encode_arity_of_exprs = .ok () := by
  unfold fn_encode_arity_of_exprs selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_encode_arity_of_exprs rfl
private theorem fn_emit_expr_wf : WellFormedFnDef (unresolveFnDef fn_emit_expr) := wfFnDefC_sound fnC_emit_expr rfl
private theorem fn_emit_expr_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_emit_expr) = .ok fn_emit_expr := by
  unfold fn_emit_expr selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_emit_expr) fnC_emit_expr rfl
private theorem fn_emit_expr_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_emit_expr = .ok () := by
  unfold fn_emit_expr selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_emit_expr rfl
private theorem fn_emit_stmts_wf : WellFormedFnDef (unresolveFnDef fn_emit_stmts) := wfFnDefC_sound fnC_emit_stmts rfl
private theorem fn_emit_stmts_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_emit_stmts) = .ok fn_emit_stmts := by
  unfold fn_emit_stmts selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_emit_stmts) fnC_emit_stmts rfl
private theorem fn_emit_stmts_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_emit_stmts = .ok () := by
  unfold fn_emit_stmts selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_emit_stmts rfl
private theorem fn_emit_stmt_wf : WellFormedFnDef (unresolveFnDef fn_emit_stmt) := wfFnDefC_sound fnC_emit_stmt rfl
private theorem fn_emit_stmt_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_emit_stmt) = .ok fn_emit_stmt := by
  unfold fn_emit_stmt selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_emit_stmt) fnC_emit_stmt rfl
private theorem fn_emit_stmt_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_emit_stmt = .ok () := by
  unfold fn_emit_stmt selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_emit_stmt rfl
private theorem fn_join_lines_nl_wf : WellFormedFnDef (unresolveFnDef fn_join_lines_nl) := wfFnDefC_sound fnC_join_lines_nl rfl
private theorem fn_join_lines_nl_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_join_lines_nl) = .ok fn_join_lines_nl := by
  unfold fn_join_lines_nl selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_join_lines_nl) fnC_join_lines_nl rfl
private theorem fn_join_lines_nl_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_join_lines_nl = .ok () := by
  unfold fn_join_lines_nl selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_join_lines_nl rfl
private theorem fn_emit_program_bc_wf : WellFormedFnDef (unresolveFnDef fn_emit_program_bc) := wfFnDefC_sound fnC_emit_program_bc rfl
private theorem fn_emit_program_bc_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_emit_program_bc) = .ok fn_emit_program_bc := by
  unfold fn_emit_program_bc selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_emit_program_bc) fnC_emit_program_bc rfl
private theorem fn_emit_program_bc_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_emit_program_bc = .ok () := by
  unfold fn_emit_program_bc selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_emit_program_bc rfl
private theorem fn_main_wf : WellFormedFnDef (unresolveFnDef fn_main) := wfFnDefC_sound fnC_main rfl
private theorem fn_main_res : resolveFnDef selfHostRecords selfHostChoices (unresolveFnDef fn_main) = .ok fn_main := by
  unfold fn_main selfHostRecords selfHostChoices; rw [← toFnDef_unresolve]; exact resolveFnDefC_sound selfHostRecordsC selfHostChoicesC (unresolveFnDefC fnC_main) fnC_main rfl
private theorem fn_main_chk : checkFnDef selfHostRecords selfHostChoices selfHostSigs fn_main = .ok () := by
  unfold fn_main selfHostRecords selfHostChoices; rw [shSigs_eq_map]; exact checkFnDefC_sound selfHostRecordsC selfHostChoicesC selfHostSigsC fnC_main rfl

theorem selfHostFns_wf : AllFnsWF (selfHostFns.map unresolveFnDef) := by
  unfold selfHostFns selfHostFnsC
  refine ⟨fn_is_space_byte_wf, ?_⟩
  refine ⟨fn_is_digit_byte_wf, ?_⟩
  refine ⟨fn_is_alpha_byte_wf, ?_⟩
  refine ⟨fn_is_word_byte_wf, ?_⟩
  refine ⟨fn_lex_source_wf, ?_⟩
  refine ⟨fn_tok_is_word_wf, ?_⟩
  refine ⟨fn_expect_word_wf, ?_⟩
  refine ⟨fn_expect_dot_wf, ?_⟩
  refine ⟨fn_expect_rparen_wf, ?_⟩
  refine ⟨fn_expect_ident_wf, ?_⟩
  refine ⟨fn_expect_count_wf, ?_⟩
  refine ⟨fn_parse_type_wf, ?_⟩
  refine ⟨fn_unary_tag_of_wf, ?_⟩
  refine ⟨fn_unary_needs_of_wf, ?_⟩
  refine ⟨fn_mul_tag_of_wf, ?_⟩
  refine ⟨fn_add_tag_of_wf, ?_⟩
  refine ⟨fn_cmp_tag_of_wf, ?_⟩
  refine ⟨fn_peek_word_wf, ?_⟩
  refine ⟨fn_parse_expr_wf, ?_⟩
  refine ⟨fn_parse_or_wf, ?_⟩
  refine ⟨fn_parse_and_wf, ?_⟩
  refine ⟨fn_parse_cmp_wf, ?_⟩
  refine ⟨fn_parse_add_wf, ?_⟩
  refine ⟨fn_parse_mul_wf, ?_⟩
  refine ⟨fn_parse_unary_wf, ?_⟩
  refine ⟨fn_parse_postfix_wf, ?_⟩
  refine ⟨fn_parse_and_expr_list_wf, ?_⟩
  refine ⟨fn_parse_record_args_wf, ?_⟩
  refine ⟨fn_parse_atom_wf, ?_⟩
  refine ⟨fn_parse_word_atom_wf, ?_⟩
  refine ⟨fn_parse_prefix_bin_wf, ?_⟩
  refine ⟨fn_parse_binders_wf, ?_⟩
  refine ⟨fn_parse_stmts_wf, ?_⟩
  refine ⟨fn_parse_check_arms_wf, ?_⟩
  refine ⟨fn_parse_stmt_wf, ?_⟩
  refine ⟨fn_parse_field_decls_wf, ?_⟩
  refine ⟨fn_parse_variants_wf, ?_⟩
  refine ⟨fn_parse_program_wf, ?_⟩
  refine ⟨fn_str_in_list_wf, ?_⟩
  refine ⟨fn_check_unique_strs_wf, ?_⟩
  refine ⟨fn_check_disjoint_strs_wf, ?_⟩
  refine ⟨fn_lookup_record_wf, ?_⟩
  refine ⟨fn_lookup_choice_wf, ?_⟩
  refine ⟨fn_lookup_variant_wf, ?_⟩
  refine ⟨fn_lookup_fn_wf, ?_⟩
  refine ⟨fn_lookup_field_decl_wf, ?_⟩
  refine ⟨fn_lookup_env_wf, ?_⟩
  refine ⟨fn_ftype_eq_wf, ?_⟩
  refine ⟨fn_resolve_type_wf, ?_⟩
  refine ⟨fn_resolve_field_decls_wf, ?_⟩
  refine ⟨fn_decl_names_wf, ?_⟩
  refine ⟨fn_resolve_records_wf, ?_⟩
  refine ⟨fn_resolve_variants_wf, ?_⟩
  refine ⟨fn_variant_names_wf, ?_⟩
  refine ⟨fn_resolve_choices_wf, ?_⟩
  refine ⟨fn_norm_expr_list_wf, ?_⟩
  refine ⟨fn_norm_field_exprs_wf, ?_⟩
  refine ⟨fn_norm_expr_wf, ?_⟩
  refine ⟨fn_norm_stmts_wf, ?_⟩
  refine ⟨fn_norm_arms_wf, ?_⟩
  refine ⟨fn_norm_stmt_wf, ?_⟩
  refine ⟨fn_norm_fns_wf, ?_⟩
  refine ⟨fn_rec_names_wf, ?_⟩
  refine ⟨fn_choice_names_wf, ?_⟩
  refine ⟨fn_fn_names_wf, ?_⟩
  refine ⟨fn_normalize_program_wf, ?_⟩
  refine ⟨fn_check_unop_wf, ?_⟩
  refine ⟨fn_check_binop_wf, ?_⟩
  refine ⟨fn_check_arg_types_wf, ?_⟩
  refine ⟨fn_check_record_fields_wf, ?_⟩
  refine ⟨fn_check_expr_wf, ?_⟩
  refine ⟨fn_arm_names_wf, ?_⟩
  refine ⟨fn_check_all_variants_covered_wf, ?_⟩
  refine ⟨fn_bind_arm_payload_wf, ?_⟩
  refine ⟨fn_check_stmts_wf, ?_⟩
  refine ⟨fn_check_stmt_wf, ?_⟩
  refine ⟨fn_params_to_env_wf, ?_⟩
  refine ⟨fn_check_program_wf, ?_⟩
  refine ⟨fn_escape_text_wf, ?_⟩
  refine ⟨fn_encode_arity_of_exprs_wf, ?_⟩
  refine ⟨fn_emit_expr_wf, ?_⟩
  refine ⟨fn_emit_stmts_wf, ?_⟩
  refine ⟨fn_emit_stmt_wf, ?_⟩
  refine ⟨fn_join_lines_nl_wf, ?_⟩
  refine ⟨fn_emit_program_bc_wf, ?_⟩
  refine ⟨fn_main_wf, ?_⟩
  exact trivial

theorem selfHostCompiler_wfProse : WellFormedProseProgram selfHostCompiler :=
  ⟨selfHostRecords_wf, selfHostChoices_wf, selfHostFns_wf⟩

theorem selfHostFns_resolve :
    resolveFnDefs selfHostRecords selfHostChoices (selfHostFns.map unresolveFnDef) = .ok selfHostFns := by
  unfold selfHostFns selfHostFnsC
  refine resolveFnDefs_cons fn_is_space_byte_res ?_
  refine resolveFnDefs_cons fn_is_digit_byte_res ?_
  refine resolveFnDefs_cons fn_is_alpha_byte_res ?_
  refine resolveFnDefs_cons fn_is_word_byte_res ?_
  refine resolveFnDefs_cons fn_lex_source_res ?_
  refine resolveFnDefs_cons fn_tok_is_word_res ?_
  refine resolveFnDefs_cons fn_expect_word_res ?_
  refine resolveFnDefs_cons fn_expect_dot_res ?_
  refine resolveFnDefs_cons fn_expect_rparen_res ?_
  refine resolveFnDefs_cons fn_expect_ident_res ?_
  refine resolveFnDefs_cons fn_expect_count_res ?_
  refine resolveFnDefs_cons fn_parse_type_res ?_
  refine resolveFnDefs_cons fn_unary_tag_of_res ?_
  refine resolveFnDefs_cons fn_unary_needs_of_res ?_
  refine resolveFnDefs_cons fn_mul_tag_of_res ?_
  refine resolveFnDefs_cons fn_add_tag_of_res ?_
  refine resolveFnDefs_cons fn_cmp_tag_of_res ?_
  refine resolveFnDefs_cons fn_peek_word_res ?_
  refine resolveFnDefs_cons fn_parse_expr_res ?_
  refine resolveFnDefs_cons fn_parse_or_res ?_
  refine resolveFnDefs_cons fn_parse_and_res ?_
  refine resolveFnDefs_cons fn_parse_cmp_res ?_
  refine resolveFnDefs_cons fn_parse_add_res ?_
  refine resolveFnDefs_cons fn_parse_mul_res ?_
  refine resolveFnDefs_cons fn_parse_unary_res ?_
  refine resolveFnDefs_cons fn_parse_postfix_res ?_
  refine resolveFnDefs_cons fn_parse_and_expr_list_res ?_
  refine resolveFnDefs_cons fn_parse_record_args_res ?_
  refine resolveFnDefs_cons fn_parse_atom_res ?_
  refine resolveFnDefs_cons fn_parse_word_atom_res ?_
  refine resolveFnDefs_cons fn_parse_prefix_bin_res ?_
  refine resolveFnDefs_cons fn_parse_binders_res ?_
  refine resolveFnDefs_cons fn_parse_stmts_res ?_
  refine resolveFnDefs_cons fn_parse_check_arms_res ?_
  refine resolveFnDefs_cons fn_parse_stmt_res ?_
  refine resolveFnDefs_cons fn_parse_field_decls_res ?_
  refine resolveFnDefs_cons fn_parse_variants_res ?_
  refine resolveFnDefs_cons fn_parse_program_res ?_
  refine resolveFnDefs_cons fn_str_in_list_res ?_
  refine resolveFnDefs_cons fn_check_unique_strs_res ?_
  refine resolveFnDefs_cons fn_check_disjoint_strs_res ?_
  refine resolveFnDefs_cons fn_lookup_record_res ?_
  refine resolveFnDefs_cons fn_lookup_choice_res ?_
  refine resolveFnDefs_cons fn_lookup_variant_res ?_
  refine resolveFnDefs_cons fn_lookup_fn_res ?_
  refine resolveFnDefs_cons fn_lookup_field_decl_res ?_
  refine resolveFnDefs_cons fn_lookup_env_res ?_
  refine resolveFnDefs_cons fn_ftype_eq_res ?_
  refine resolveFnDefs_cons fn_resolve_type_res ?_
  refine resolveFnDefs_cons fn_resolve_field_decls_res ?_
  refine resolveFnDefs_cons fn_decl_names_res ?_
  refine resolveFnDefs_cons fn_resolve_records_res ?_
  refine resolveFnDefs_cons fn_resolve_variants_res ?_
  refine resolveFnDefs_cons fn_variant_names_res ?_
  refine resolveFnDefs_cons fn_resolve_choices_res ?_
  refine resolveFnDefs_cons fn_norm_expr_list_res ?_
  refine resolveFnDefs_cons fn_norm_field_exprs_res ?_
  refine resolveFnDefs_cons fn_norm_expr_res ?_
  refine resolveFnDefs_cons fn_norm_stmts_res ?_
  refine resolveFnDefs_cons fn_norm_arms_res ?_
  refine resolveFnDefs_cons fn_norm_stmt_res ?_
  refine resolveFnDefs_cons fn_norm_fns_res ?_
  refine resolveFnDefs_cons fn_rec_names_res ?_
  refine resolveFnDefs_cons fn_choice_names_res ?_
  refine resolveFnDefs_cons fn_fn_names_res ?_
  refine resolveFnDefs_cons fn_normalize_program_res ?_
  refine resolveFnDefs_cons fn_check_unop_res ?_
  refine resolveFnDefs_cons fn_check_binop_res ?_
  refine resolveFnDefs_cons fn_check_arg_types_res ?_
  refine resolveFnDefs_cons fn_check_record_fields_res ?_
  refine resolveFnDefs_cons fn_check_expr_res ?_
  refine resolveFnDefs_cons fn_arm_names_res ?_
  refine resolveFnDefs_cons fn_check_all_variants_covered_res ?_
  refine resolveFnDefs_cons fn_bind_arm_payload_res ?_
  refine resolveFnDefs_cons fn_check_stmts_res ?_
  refine resolveFnDefs_cons fn_check_stmt_res ?_
  refine resolveFnDefs_cons fn_params_to_env_res ?_
  refine resolveFnDefs_cons fn_check_program_res ?_
  refine resolveFnDefs_cons fn_escape_text_res ?_
  refine resolveFnDefs_cons fn_encode_arity_of_exprs_res ?_
  refine resolveFnDefs_cons fn_emit_expr_res ?_
  refine resolveFnDefs_cons fn_emit_stmts_res ?_
  refine resolveFnDefs_cons fn_emit_stmt_res ?_
  refine resolveFnDefs_cons fn_join_lines_nl_res ?_
  refine resolveFnDefs_cons fn_emit_program_bc_res ?_
  refine resolveFnDefs_cons fn_main_res ?_
  rfl

theorem selfHostFns_check :
    checkFnDefs selfHostRecords selfHostChoices selfHostSigs selfHostFns = .ok () := by
  unfold selfHostFns selfHostFnsC
  refine checkFnDefs_cons fn_is_space_byte_chk ?_
  refine checkFnDefs_cons fn_is_digit_byte_chk ?_
  refine checkFnDefs_cons fn_is_alpha_byte_chk ?_
  refine checkFnDefs_cons fn_is_word_byte_chk ?_
  refine checkFnDefs_cons fn_lex_source_chk ?_
  refine checkFnDefs_cons fn_tok_is_word_chk ?_
  refine checkFnDefs_cons fn_expect_word_chk ?_
  refine checkFnDefs_cons fn_expect_dot_chk ?_
  refine checkFnDefs_cons fn_expect_rparen_chk ?_
  refine checkFnDefs_cons fn_expect_ident_chk ?_
  refine checkFnDefs_cons fn_expect_count_chk ?_
  refine checkFnDefs_cons fn_parse_type_chk ?_
  refine checkFnDefs_cons fn_unary_tag_of_chk ?_
  refine checkFnDefs_cons fn_unary_needs_of_chk ?_
  refine checkFnDefs_cons fn_mul_tag_of_chk ?_
  refine checkFnDefs_cons fn_add_tag_of_chk ?_
  refine checkFnDefs_cons fn_cmp_tag_of_chk ?_
  refine checkFnDefs_cons fn_peek_word_chk ?_
  refine checkFnDefs_cons fn_parse_expr_chk ?_
  refine checkFnDefs_cons fn_parse_or_chk ?_
  refine checkFnDefs_cons fn_parse_and_chk ?_
  refine checkFnDefs_cons fn_parse_cmp_chk ?_
  refine checkFnDefs_cons fn_parse_add_chk ?_
  refine checkFnDefs_cons fn_parse_mul_chk ?_
  refine checkFnDefs_cons fn_parse_unary_chk ?_
  refine checkFnDefs_cons fn_parse_postfix_chk ?_
  refine checkFnDefs_cons fn_parse_and_expr_list_chk ?_
  refine checkFnDefs_cons fn_parse_record_args_chk ?_
  refine checkFnDefs_cons fn_parse_atom_chk ?_
  refine checkFnDefs_cons fn_parse_word_atom_chk ?_
  refine checkFnDefs_cons fn_parse_prefix_bin_chk ?_
  refine checkFnDefs_cons fn_parse_binders_chk ?_
  refine checkFnDefs_cons fn_parse_stmts_chk ?_
  refine checkFnDefs_cons fn_parse_check_arms_chk ?_
  refine checkFnDefs_cons fn_parse_stmt_chk ?_
  refine checkFnDefs_cons fn_parse_field_decls_chk ?_
  refine checkFnDefs_cons fn_parse_variants_chk ?_
  refine checkFnDefs_cons fn_parse_program_chk ?_
  refine checkFnDefs_cons fn_str_in_list_chk ?_
  refine checkFnDefs_cons fn_check_unique_strs_chk ?_
  refine checkFnDefs_cons fn_check_disjoint_strs_chk ?_
  refine checkFnDefs_cons fn_lookup_record_chk ?_
  refine checkFnDefs_cons fn_lookup_choice_chk ?_
  refine checkFnDefs_cons fn_lookup_variant_chk ?_
  refine checkFnDefs_cons fn_lookup_fn_chk ?_
  refine checkFnDefs_cons fn_lookup_field_decl_chk ?_
  refine checkFnDefs_cons fn_lookup_env_chk ?_
  refine checkFnDefs_cons fn_ftype_eq_chk ?_
  refine checkFnDefs_cons fn_resolve_type_chk ?_
  refine checkFnDefs_cons fn_resolve_field_decls_chk ?_
  refine checkFnDefs_cons fn_decl_names_chk ?_
  refine checkFnDefs_cons fn_resolve_records_chk ?_
  refine checkFnDefs_cons fn_resolve_variants_chk ?_
  refine checkFnDefs_cons fn_variant_names_chk ?_
  refine checkFnDefs_cons fn_resolve_choices_chk ?_
  refine checkFnDefs_cons fn_norm_expr_list_chk ?_
  refine checkFnDefs_cons fn_norm_field_exprs_chk ?_
  refine checkFnDefs_cons fn_norm_expr_chk ?_
  refine checkFnDefs_cons fn_norm_stmts_chk ?_
  refine checkFnDefs_cons fn_norm_arms_chk ?_
  refine checkFnDefs_cons fn_norm_stmt_chk ?_
  refine checkFnDefs_cons fn_norm_fns_chk ?_
  refine checkFnDefs_cons fn_rec_names_chk ?_
  refine checkFnDefs_cons fn_choice_names_chk ?_
  refine checkFnDefs_cons fn_fn_names_chk ?_
  refine checkFnDefs_cons fn_normalize_program_chk ?_
  refine checkFnDefs_cons fn_check_unop_chk ?_
  refine checkFnDefs_cons fn_check_binop_chk ?_
  refine checkFnDefs_cons fn_check_arg_types_chk ?_
  refine checkFnDefs_cons fn_check_record_fields_chk ?_
  refine checkFnDefs_cons fn_check_expr_chk ?_
  refine checkFnDefs_cons fn_arm_names_chk ?_
  refine checkFnDefs_cons fn_check_all_variants_covered_chk ?_
  refine checkFnDefs_cons fn_bind_arm_payload_chk ?_
  refine checkFnDefs_cons fn_check_stmts_chk ?_
  refine checkFnDefs_cons fn_check_stmt_chk ?_
  refine checkFnDefs_cons fn_params_to_env_chk ?_
  refine checkFnDefs_cons fn_check_program_chk ?_
  refine checkFnDefs_cons fn_escape_text_chk ?_
  refine checkFnDefs_cons fn_encode_arity_of_exprs_chk ?_
  refine checkFnDefs_cons fn_emit_expr_chk ?_
  refine checkFnDefs_cons fn_emit_stmts_chk ?_
  refine checkFnDefs_cons fn_emit_stmt_chk ?_
  refine checkFnDefs_cons fn_join_lines_nl_chk ?_
  refine checkFnDefs_cons fn_emit_program_bc_chk ?_
  refine checkFnDefs_cons fn_main_chk ?_
  rfl

private theorem selfHost_uniq_rec : checkUniqueNames "record" ((selfHostRecords.map unresolveRecordDef).map RecordDef.name) [] = .ok () := checkUniqueNames_ofList "record" shRecNames [] rfl
private theorem selfHost_uniq_ch : checkUniqueNames "choice" ((selfHostChoices.map unresolveChoiceDef).map ChoiceDef.name) [] = .ok () := checkUniqueNames_ofList "choice" shChNames [] rfl
private theorem selfHost_disj_rc : checkDisjointNames ((selfHostRecords.map unresolveRecordDef).map RecordDef.name) ((selfHostChoices.map unresolveChoiceDef).map ChoiceDef.name) = .ok () := checkDisjointNames_ofList shRecNames shChNames rfl
private theorem selfHost_uniq_fn : checkUniqueNames "function" ((selfHostFns.map unresolveFnDef).map FnDef.name) [] = .ok () := checkUniqueNames_ofList "function" shFnNames [] rfl
private theorem selfHost_main_sig : lookupFnSig selfHostSigs "main" = some ⟨"main", [], .tCount⟩ := by
  rw [shSigs_eq_map]; exact (lookupFnSig_map selfHostSigsC idCs_604).trans rfl

theorem selfHostCompiler_normalize : normalizeProgram selfHostCompiler = .ok selfHostCompilerNorm :=
  normalizeProgram_of_parts selfHostCompiler selfHostRecords selfHostChoices selfHostFns
    selfHost_uniq_rec selfHost_uniq_ch selfHost_disj_rc selfHost_uniq_fn
    selfHost_res_recs selfHost_res_chs selfHostFns_resolve

theorem selfHostCompiler_checks : checkProgram selfHostCompiler = .ok selfHostCompilerNorm :=
  checkProgram_of_parts selfHostCompiler selfHostCompilerNorm .tCount
    selfHostCompiler_normalize selfHost_main_sig selfHostFns_check

theorem selfHostCompiler_wfVM : WellFormedVMProgram (compileProgram selfHostCompilerNorm) :=
  wellFormedVMProgram_of_wellFormedProse selfHostCompilerNorm selfHostCompiler_wfProse

/-- Canonical Fluid Prose self-hosting source parses and type-checks identically to `selfHostCompilerNorm`. -/
theorem selfHostSource_parse_check :
    (match parseSource selfHostSource with
     | .error e => Except.error e
     | .ok ast => checkProgram ast) = .ok selfHostCompilerNorm := by
  unfold selfHostSource
  rw [parseSource_emitProgram_universal selfHostCompiler selfHostCompiler_wfProse]
  exact selfHostCompiler_checks

end SFT.Applications.FoldProse.SelfHostCompiler
