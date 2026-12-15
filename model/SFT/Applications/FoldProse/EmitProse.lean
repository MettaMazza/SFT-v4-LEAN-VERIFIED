import SFT.Applications.FoldProse.Parser

/-!
# FoldProse Layer 6: Canonical Fluid Prose Pretty-Printer & Round-Trip Verification

Emits any `Program` AST back into canonical plain-English Fluid Prose (zero colons,
zero indentation required, explicit `Done.` closures) and proves exact zero-axiom
round-trip recovery on canonical declarations, records, choices, and SFT derivations.
-/

namespace SFT.Applications.FoldProse.EmitProse

open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Lexer
open SFT.Applications.FoldProse.Parser

def escapeChars : List Char → List Char
  | [] => []
  | c :: cs =>
    let n := c.toNat
    if n == 10 then Char.ofNat 92 :: Char.ofNat 110 :: escapeChars cs
    else if n == 9 then Char.ofNat 92 :: Char.ofNat 116 :: escapeChars cs
    else if n == 34 then Char.ofNat 92 :: Char.ofNat 34 :: escapeChars cs
    else if n == 92 then Char.ofNat 92 :: Char.ofNat 92 :: escapeChars cs
    else c :: escapeChars cs

def emitTextLit (s : String) : String :=
  strApp "\"" (strApp (String.ofList (escapeChars (SFT.Host.Text.chars s))) "\"")

def emitUnOp : UnOp → String
  | .uNot => "not "
  | .uFold => "fold of "
  | .uLowerPreimage => "lower_preimage of "
  | .uUpperPreimage => "upper_preimage of "
  | .uMirror => "mirror of "
  | .uIsProper => "is_proper of "
  | .uPartNum => "part_num of "
  | .uPartDen => "part_den of "
  | .uPartToRatio => "part_to_ratio of "
  | .uRatioNum => "ratio_num of "
  | .uRatioDen => "ratio_den of "
  | .uReciprocal => "reciprocal of "
  | .uForward => "forward "
  | .uCounter => "counter "
  | .uNegate => "negate of "
  | .uIsEmptyOne => "is_empty_one of "
  | .uShow => "show "
  | .uTextEmpty => "text_empty of "
  | .uListEmpty => "list_empty of "
  | .uCharFromCode => "char_from_code "
  | .uListHead => "list_head of "
  | .uListTail => "list_tail of "
  | .uListReverse => "list_reverse of "
  | .uTextJoin => "text_join of "

def emitBinOp : BinOp → String
  | .bAdd => " plus "
  | .bSub => " minus "
  | .bMul => " times "
  | .bDiv => " divided_by "
  | .bQuo => " quotient_by "
  | .bHeldRem => " held_remainder_by "
  | .bIsMultiple => " is_multiple_of "
  | .bTake => " take "
  | .bMakePart => " make_part "
  | .bMakeRatio => " make_ratio "
  | .bEq => " equals "
  | .bNeq => " differs_from "
  | .bLt => " is_below "
  | .bGt => " is_above "
  | .bLe => " is_at_most "
  | .bGe => " is_at_least "
  | .bAnd => " and_also "
  | .bOr => " or_else "
  | .bJoin => " joined_with "
  | .bTextHas => " text_has "
  | .bCharCode => " char_code "
  | .bListHas => " list_has "
  | .bListGet => " item "
  | .bListPush => " list_push "
  | .bListPrepend => " list_prepend "

def wrapAtom (s : String) : String := strApp "(" (strApp s ")")

mutual
  def emitExpr : Expr → String
    | .eCount c => natToText c.val
    | .ePart p => strApp "part " (strApp (natToText p.numerator) (strApp " over " (natToText p.denominator)))
    | .eRatio r => strApp "ratio " (strApp (natToText r.numerator) (strApp " over " (natToText r.denominator)))
    | .eEmptyOne => "empty_one"
    | .eBool true => "true"
    | .eBool false => "false"
    | .eText s => emitTextLit s
    | .eEmptyList ty => strApp "empty list of " (ftypeToProse ty)
    | .eVar name => name
    | .eUn op arg => strApp (emitUnOp op) (wrapAtom (emitExpr arg))
    | .eBin op l r =>
      match op with
      | .bTake => strApp "take " (strApp (wrapAtom (emitExpr r)) (strApp " from " (wrapAtom (emitExpr l))))
      | .bMakePart => strApp "make_part " (strApp (wrapAtom (emitExpr l)) (strApp " over " (wrapAtom (emitExpr r))))
      | .bMakeRatio => strApp "make_ratio " (strApp (wrapAtom (emitExpr l)) (strApp " over " (wrapAtom (emitExpr r))))
      | .bTextHas => strApp "text_has " (strApp (wrapAtom (emitExpr l)) (strApp " at " (wrapAtom (emitExpr r))))
      | .bCharCode => strApp "char_code of " (strApp (wrapAtom (emitExpr l)) (strApp " at " (wrapAtom (emitExpr r))))
      | .bListHas => strApp "list_has " (strApp (wrapAtom (emitExpr l)) (strApp " at " (wrapAtom (emitExpr r))))
      | .bListGet => strApp "item " (strApp (wrapAtom (emitExpr r)) (strApp " of " (wrapAtom (emitExpr l))))
      | .bListPush => strApp "list_push " (strApp (wrapAtom (emitExpr l)) (strApp " with " (wrapAtom (emitExpr r))))
      | .bListPrepend => strApp "list_prepend " (strApp (wrapAtom (emitExpr l)) (strApp " with " (wrapAtom (emitExpr r))))
      | .bAdd => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " plus " (wrapAtom (emitExpr r))))
      | .bSub => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " minus " (wrapAtom (emitExpr r))))
      | .bMul => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " times " (wrapAtom (emitExpr r))))
      | .bDiv => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " divided_by " (wrapAtom (emitExpr r))))
      | .bQuo => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " quotient_by " (wrapAtom (emitExpr r))))
      | .bHeldRem => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " held_remainder_by " (wrapAtom (emitExpr r))))
      | .bIsMultiple => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " is_multiple_of " (wrapAtom (emitExpr r))))
      | .bEq => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " equals " (wrapAtom (emitExpr r))))
      | .bNeq => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " differs_from " (wrapAtom (emitExpr r))))
      | .bLt => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " is_below " (wrapAtom (emitExpr r))))
      | .bGt => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " is_above " (wrapAtom (emitExpr r))))
      | .bLe => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " is_at_most " (wrapAtom (emitExpr r))))
      | .bGe => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " is_at_least " (wrapAtom (emitExpr r))))
      | .bAnd => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " and_also " (wrapAtom (emitExpr r))))
      | .bOr => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " or_else " (wrapAtom (emitExpr r))))
      | .bJoin => wrapAtom (strApp (wrapAtom (emitExpr l)) (strApp " joined_with " (wrapAtom (emitExpr r))))
    | .eListSet xs pos v =>
      strApp "list_set " (strApp (wrapAtom (emitExpr xs))
        (strApp " at " (strApp (wrapAtom (emitExpr pos)) (strApp " to " (wrapAtom (emitExpr v))))))
    | .eTextSlice txt start len =>
      strApp "text_slice of " (strApp (wrapAtom (emitExpr txt))
        (strApp " from " (strApp (wrapAtom (emitExpr start)) (strApp " for " (wrapAtom (emitExpr len))))))
    | .eRecord rname fields =>
      strApp "a new " (strApp rname (strApp " with " (joinTexts ", " (emitRecordFields fields))))
    | .eField target fname =>
      strApp "field " (strApp fname (strApp " of " (wrapAtom (emitExpr target))))
    | .eChoice cname vname args =>
      match args with
      | [] => strApp "choice " (strApp cname (strApp " " vname))
      | _ :: _ => strApp "choice " (strApp cname (strApp " " (strApp vname (strApp " with " (joinTexts " and " (emitExprArgs args))))))
    | .eCall fname args =>
      match args with
      | [] => strApp "call " fname
      | _ :: _ => strApp "call " (strApp fname (strApp " with " (joinTexts " and " (emitExprArgs args))))
    | .eReadLine => "read_line"
    | .eReadSource => "read_source"

  def emitRecordFields : List (String × Expr) → List String
    | [] => []
    | (k, v) :: rest => strApp k (strApp " " (wrapAtom (emitExpr v))) :: emitRecordFields rest

  def emitExprArgs : List Expr → List String
    | [] => []
    | e :: rest => wrapAtom (emitExpr e) :: emitExprArgs rest
end

mutual
  def emitStmt : Stmt → String
    | .sLet v e => strApp "Let " (strApp v (strApp " be " (strApp (emitExpr e) ".")))
    | .sSet v e => strApp "Set " (strApp v (strApp " to " (strApp (emitExpr e) ".")))
    | .sSay e => strApp "Say " (strApp (emitExpr e) ".")
    | .sReturn e => strApp "Give back " (strApp (emitExpr e) ".")
    | .sIf cond tb eb =>
      let head := strApp "If " (strApp (emitExpr cond) (strApp ".\n" (emitStmts tb)))
      match eb with
      | [] => strApp head "Done."
      | _ :: _ => strApp head (strApp "Otherwise.\n" (strApp (emitStmts eb) "Done."))
    | .sWhile cond body =>
      strApp "While " (strApp (emitExpr cond) (strApp ".\n" (strApp (emitStmts body) "Done.")))
    | .sCheck scrut arms =>
      strApp "Check " (strApp (emitExpr scrut) (strApp ".\n" (strApp (emitCheckArms arms) "Done.")))

  def emitStmts : List Stmt → String
    | [] => ""
    | s :: rest => strApp (emitStmt s) (strApp "\n" (emitStmts rest))

  def emitCheckArms : List (String × List String × List Stmt) → String
    | [] => ""
    | (vname, binders, body) :: rest =>
      let hdr :=
        match binders with
        | [] => strApp "When " (strApp vname ".\n")
        | _ :: _ => strApp "When " (strApp vname (strApp " with " (strApp (joinTexts " and " binders) ".\n")))
      strApp hdr (strApp (emitStmts body) (emitCheckArms rest))
end

def emitFieldDecl (p : String × FType) : String :=
  strApp p.1 (strApp " as " (ftypeToProse p.2))

def emitRecordDef (r : RecordDef) : String :=
  strApp "A " (strApp r.name (strApp " has " (strApp (joinTexts ", " (r.fields.map emitFieldDecl)) ".")))

def emitVariantDef (v : VariantDef) : String :=
  match v.payload with
  | [] => v.name
  | _ :: _ => strApp v.name (strApp " with " (joinTexts " and " (v.payload.map emitFieldDecl)))

def emitChoiceDef (c : ChoiceDef) : String :=
  strApp "A " (strApp c.name (strApp " can be " (strApp (joinTexts ", or " (c.variants.map emitVariantDef)) ".")))

def emitFnDef (f : FnDef) : String :=
  let hdr :=
    match f.params with
    | [] => strApp "To " (strApp f.name (strApp " returning " (strApp (ftypeToProse f.retType) ".\n")))
    | _ :: _ =>
      strApp "To " (strApp f.name (strApp " with "
        (strApp (joinTexts " and " (f.params.map emitFieldDecl))
          (strApp " returning " (strApp (ftypeToProse f.retType) ".\n")))))
  strApp hdr (strApp (emitStmts f.body) "Done.")

def emitProgram (p : Program) : String :=
  let parts := p.records.map emitRecordDef ++ p.choices.map emitChoiceDef ++ p.functions.map emitFnDef
  joinTexts "\n\n" parts

/-! ### Zero-Axiom Canonical Round-Trip Witnesses -/

def sampleHelloAst : Program :=
  ⟨[], [], [⟨"main", [], .tCount, [
    .sSay (.eText "Hello, FoldProse!"),
    .sReturn (.eCount countOne)
  ]⟩]⟩

theorem sampleHelloRoundTrip :
    parseSource (emitProgram sampleHelloAst) = .ok sampleHelloAst := rfl

def sampleFoldAst : Program :=
  ⟨[⟨"State", [("pos", .tPart), ("steps", .tCount)]⟩],
   [⟨"Step", [⟨"GoLower", []⟩, ⟨"GoUpper", []⟩]⟩],
   [⟨"advance", [("s", .tRecord "State"), ("m", .tRecord "Step")], .tPart, [
     .sCheck (.eVar "m") [
       ("GoLower", [], [.sReturn (.eUn .uLowerPreimage (.eField (.eVar "s") "pos"))]),
       ("GoUpper", [], [.sReturn (.eUn .uUpperPreimage (.eField (.eVar "s") "pos"))])
     ]
   ]⟩]⟩

set_option maxRecDepth 20000 in
theorem sampleFoldRoundTrip :
    parseSource (emitProgram sampleFoldAst) = .ok sampleFoldAst := rfl

end SFT.Applications.FoldProse.EmitProse
