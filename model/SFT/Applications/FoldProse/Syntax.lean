import SFT.Applications.FoldProse.Types

/-!
# FoldProse Layer 3: Unambiguous Fluid Prose AST

Every AST constructor corresponds directly to a canonical plain-English Fluid Prose
form with zero colons, zero indentation sensitivity, and explicit `Done.` closures.
All structures and inductives suppress auto-generated `injEq` (`propext`) via
`set_option genInjectivity false`.
-/

namespace SFT.Applications.FoldProse.Syntax

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types

set_option genInjectivity false in
inductive UnOp where
  | uNot
  | uFold
  | uLowerPreimage
  | uUpperPreimage
  | uMirror
  | uIsProper
  | uPartNum
  | uPartDen
  | uPartToRatio
  | uRatioNum
  | uRatioDen
  | uReciprocal
  | uForward
  | uCounter
  | uNegate
  | uIsEmptyOne
  | uShow
  | uTextEmpty
  | uListEmpty
  | uCharFromCode
  | uListHead
  | uListTail
  | uListReverse
  | uTextJoin

set_option genInjectivity false in
inductive BinOp where
  | bAdd
  | bSub
  | bMul
  | bDiv
  | bQuo
  | bHeldRem
  | bIsMultiple
  | bTake
  | bMakePart
  | bMakeRatio
  | bEq
  | bNeq
  | bLt
  | bGt
  | bLe
  | bGe
  | bAnd
  | bOr
  | bJoin
  | bTextHas
  | bCharCode
  | bListHas
  | bListGet
  | bListPush
  | bListPrepend

set_option genInjectivity false in
inductive Expr where
  | eCount : Count → Expr
  | ePart : Part → Expr
  | eRatio : PositiveFraction → Expr
  | eEmptyOne : Expr
  | eBool : Bool → Expr
  | eText : String → Expr
  | eEmptyList : FType → Expr
  | eVar : String → Expr
  | eUn : UnOp → Expr → Expr
  | eBin : BinOp → Expr → Expr → Expr
  | eListSet : Expr → Expr → Expr → Expr
  | eTextSlice : Expr → Expr → Expr → Expr
  | eRecord : String → List (String × Expr) → Expr
  | eField : Expr → String → Expr
  | eChoice : String → String → List Expr → Expr
  | eCall : String → List Expr → Expr
  | eReadLine : Expr
  | eReadSource : Expr

set_option genInjectivity false in
inductive Stmt where
  | sLet : String → Expr → Stmt
  | sSet : String → Expr → Stmt
  | sSay : Expr → Stmt
  | sReturn : Expr → Stmt
  | sIf : Expr → List Stmt → List Stmt → Stmt
  | sWhile : Expr → List Stmt → Stmt
  | sCheck : Expr → List (String × List String × List Stmt) → Stmt

set_option genInjectivity false in
structure FnDef where
  name : String
  params : List (String × FType)
  retType : FType
  body : List Stmt

theorem FnDef.mk.inj {n1 n2 : String} {p1 p2 : List (String × FType)} {r1 r2 : FType} {b1 b2 : List Stmt}
    (h : FnDef.mk n1 p1 r1 b1 = FnDef.mk n2 p2 r2 b2) : n1 = n2 ∧ p1 = p2 ∧ r1 = r2 ∧ b1 = b2 := by
  cases h; exact ⟨rfl, rfl, rfl, rfl⟩

set_option genInjectivity false in
structure Program where
  records : List RecordDef
  choices : List ChoiceDef
  functions : List FnDef

theorem Program.mk.inj {r1 r2 : List RecordDef} {c1 c2 : List ChoiceDef} {f1 f2 : List FnDef}
    (h : Program.mk r1 c1 f1 = Program.mk r2 c2 f2) : r1 = r2 ∧ c1 = c2 ∧ f1 = f2 := by
  cases h; exact ⟨rfl, rfl, rfl⟩

def fnSigOf (f : FnDef) : FnSig := ⟨f.name, f.params, f.retType⟩

def programFnSigs (p : Program) : List FnSig := p.functions.map fnSigOf

def lookupFn : List FnDef → String → Option FnDef
  | [], _ => none
  | f :: fs, name => if strEq f.name name then some f else lookupFn fs name

end SFT.Applications.FoldProse.Syntax
