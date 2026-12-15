import SFT.Applications.FoldProse.EmitProse

/-!
# FoldProse Layer 7: SFT-Native Type Checker & Exhaustiveness Verifier

Zero-axiom constructive static verifier for FoldProse programs:
- Resolves nominal `Record` vs `Choice` type annotations across mutually recursive schemas.
- Rejects duplicate declarations, undeclared variables, type mismatches, non-exhaustive
  or duplicate `Check` arms, missing return paths, and missing `main` entrypoints.
- Enforces SFT numeric discipline: `Count` (strictly positive), `Part` (`(0,1]`),
  `Ratio` (exact positive fraction), `Scalar` (oriented positive + `empty_one`), zero floats.
-/

namespace SFT.Applications.FoldProse.Checker

open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Parser

/-! ### 1. Duplicate & Name-Uniqueness Helpers -/

def listContainsStr (s : String) : List String → Bool
  | [] => false
  | x :: xs => if strEq x s then true else listContainsStr s xs

def checkUniqueNames (kind : String) : List String → List String → Except String Unit
  | [], _ => .ok ()
  | n :: rest, seen =>
    if listContainsStr n seen then
      .error (strApp "duplicate " (strApp kind (strApp " name: " n)))
    else
      checkUniqueNames kind rest (n :: seen)

def checkDisjointNames : List String → List String → Except String Unit
  | [], _ => .ok ()
  | n :: rest, other =>
    if listContainsStr n other then
      .error (strApp "type name declared as both Record and Choice: " n)
    else
      checkDisjointNames rest other

def lookupVarType : List (String × FType) → String → Option FType
  | [], _ => none
  | (k, t) :: rest, name => if strEq k name then some t else lookupVarType rest name

/-! ### 2. Nominal Type Resolution (Record vs Choice) -/

def resolveType (recs : List RecordDef) (choices : List ChoiceDef) : FType → Except String FType
  | .tCount => .ok .tCount
  | .tPart => .ok .tPart
  | .tRatio => .ok .tRatio
  | .tScalar => .ok .tScalar
  | .tBool => .ok .tBool
  | .tText => .ok .tText
  | .tList inner =>
    match resolveType recs choices inner with
    | .error e => .error e
    | .ok inner' => .ok (.tList inner')
  | .tRecord name =>
    match lookupRecord recs name with
    | some _ => .ok (.tRecord name)
    | none =>
      match lookupChoice choices name with
      | some _ => .ok (.tChoice name)
      | none => .error (strApp "unknown type name: " name)
  | .tChoice name =>
    match lookupChoice choices name with
    | some _ => .ok (.tChoice name)
    | none => .error (strApp "unknown choice type: " name)

def resolveTypedPairs (recs : List RecordDef) (choices : List ChoiceDef) :
    List (String × FType) → Except String (List (String × FType))
  | [] => .ok []
  | (n, t) :: rest =>
    match resolveType recs choices t with
    | .error e => .error e
    | .ok t' =>
      match resolveTypedPairs recs choices rest with
      | .error e => .error e
      | .ok rest' => .ok ((n, t') :: rest')

def resolveRecordDef (recs : List RecordDef) (choices : List ChoiceDef) (r : RecordDef) :
    Except String RecordDef :=
  match checkUniqueNames "field" (r.fields.map Prod.fst) [] with
  | .error e => .error e
  | .ok () =>
    match resolveTypedPairs recs choices r.fields with
    | .error e => .error e
    | .ok fs' => .ok ⟨r.name, fs'⟩

def resolveRecordDefs (recs : List RecordDef) (choices : List ChoiceDef) :
    List RecordDef → Except String (List RecordDef)
  | [] => .ok []
  | r :: rs =>
    match resolveRecordDef recs choices r with
    | .error e => .error e
    | .ok r' =>
      match resolveRecordDefs recs choices rs with
      | .error e => .error e
      | .ok rs' => .ok (r' :: rs')

def resolveVariantDef (recs : List RecordDef) (choices : List ChoiceDef) (v : VariantDef) :
    Except String VariantDef :=
  match checkUniqueNames "payload field" (v.payload.map Prod.fst) [] with
  | .error e => .error e
  | .ok () =>
    match resolveTypedPairs recs choices v.payload with
    | .error e => .error e
    | .ok ps' => .ok ⟨v.name, ps'⟩

def resolveVariantDefs (recs : List RecordDef) (choices : List ChoiceDef) :
    List VariantDef → Except String (List VariantDef)
  | [] => .ok []
  | v :: vs =>
    match resolveVariantDef recs choices v with
    | .error e => .error e
    | .ok v' =>
      match resolveVariantDefs recs choices vs with
      | .error e => .error e
      | .ok vs' => .ok (v' :: vs')

def resolveChoiceDef (recs : List RecordDef) (choices : List ChoiceDef) (c : ChoiceDef) :
    Except String ChoiceDef :=
  match checkUniqueNames "variant" (c.variants.map VariantDef.name) [] with
  | .error e => .error e
  | .ok () =>
    match resolveVariantDefs recs choices c.variants with
    | .error e => .error e
    | .ok vs' => .ok ⟨c.name, vs'⟩

def resolveChoiceDefs (recs : List RecordDef) (choices : List ChoiceDef) :
    List ChoiceDef → Except String (List ChoiceDef)
  | [] => .ok []
  | c :: cs =>
    match resolveChoiceDef recs choices c with
    | .error e => .error e
    | .ok c' =>
      match resolveChoiceDefs recs choices cs with
      | .error e => .error e
      | .ok cs' => .ok (c' :: cs')

mutual
  def resolveExpr (recs : List RecordDef) (choices : List ChoiceDef) : Expr → Except String Expr
    | .eCount c => .ok (.eCount c)
    | .ePart p => .ok (.ePart p)
    | .eRatio r => .ok (.eRatio r)
    | .eEmptyOne => .ok .eEmptyOne
    | .eBool b => .ok (.eBool b)
    | .eText s => .ok (.eText s)
    | .eEmptyList ty =>
      match resolveType recs choices ty with
      | .error e => .error e
      | .ok ty' => .ok (.eEmptyList ty')
    | .eVar n => .ok (.eVar n)
    | .eUn op a =>
      match resolveExpr recs choices a with
      | .error e => .error e
      | .ok a' => .ok (.eUn op a')
    | .eBin op l r =>
      match resolveExpr recs choices l with
      | .error e => .error e
      | .ok l' =>
        match resolveExpr recs choices r with
        | .error e => .error e
        | .ok r' => .ok (.eBin op l' r')
    | .eListSet xs pos v =>
      match resolveExpr recs choices xs with
      | .error e => .error e
      | .ok xs' =>
        match resolveExpr recs choices pos with
        | .error e => .error e
        | .ok pos' =>
          match resolveExpr recs choices v with
          | .error e => .error e
          | .ok v' => .ok (.eListSet xs' pos' v')
    | .eTextSlice txt st ln =>
      match resolveExpr recs choices txt with
      | .error e => .error e
      | .ok txt' =>
        match resolveExpr recs choices st with
        | .error e => .error e
        | .ok st' =>
          match resolveExpr recs choices ln with
          | .error e => .error e
          | .ok ln' => .ok (.eTextSlice txt' st' ln')
    | .eRecord rname fargs =>
      match resolveFieldExprs recs choices fargs with
      | .error e => .error e
      | .ok fargs' => .ok (.eRecord rname fargs')
    | .eField target fname =>
      match resolveExpr recs choices target with
      | .error e => .error e
      | .ok t' => .ok (.eField t' fname)
    | .eChoice cname vname args =>
      match resolveExprList recs choices args with
      | .error e => .error e
      | .ok args' => .ok (.eChoice cname vname args')
    | .eCall fname args =>
      match resolveExprList recs choices args with
      | .error e => .error e
      | .ok args' => .ok (.eCall fname args')
    | .eReadLine => .ok .eReadLine
    | .eReadSource => .ok .eReadSource

  def resolveFieldExprs (recs : List RecordDef) (choices : List ChoiceDef) :
      List (String × Expr) → Except String (List (String × Expr))
    | [] => .ok []
    | (k, e) :: rest =>
      match resolveExpr recs choices e with
      | .error err => .error err
      | .ok e' =>
        match resolveFieldExprs recs choices rest with
        | .error err => .error err
        | .ok rest' => .ok ((k, e') :: rest')

  def resolveExprList (recs : List RecordDef) (choices : List ChoiceDef) :
      List Expr → Except String (List Expr)
    | [] => .ok []
    | e :: rest =>
      match resolveExpr recs choices e with
      | .error err => .error err
      | .ok e' =>
        match resolveExprList recs choices rest with
        | .error err => .error err
        | .ok rest' => .ok (e' :: rest')
end

mutual
  def resolveStmt (recs : List RecordDef) (choices : List ChoiceDef) : Stmt → Except String Stmt
    | .sLet v e =>
      match resolveExpr recs choices e with
      | .error err => .error err
      | .ok e' => .ok (.sLet v e')
    | .sSet v e =>
      match resolveExpr recs choices e with
      | .error err => .error err
      | .ok e' => .ok (.sSet v e')
    | .sSay e =>
      match resolveExpr recs choices e with
      | .error err => .error err
      | .ok e' => .ok (.sSay e')
    | .sReturn e =>
      match resolveExpr recs choices e with
      | .error err => .error err
      | .ok e' => .ok (.sReturn e')
    | .sIf c tb eb =>
      match resolveExpr recs choices c with
      | .error err => .error err
      | .ok c' =>
        match resolveStmts recs choices tb with
        | .error err => .error err
        | .ok tb' =>
          match resolveStmts recs choices eb with
          | .error err => .error err
          | .ok eb' => .ok (.sIf c' tb' eb')
    | .sWhile c body =>
      match resolveExpr recs choices c with
      | .error err => .error err
      | .ok c' =>
        match resolveStmts recs choices body with
        | .error err => .error err
        | .ok body' => .ok (.sWhile c' body')
    | .sCheck scrut arms =>
      match resolveExpr recs choices scrut with
      | .error err => .error err
      | .ok scrut' =>
        match resolveCheckArms recs choices arms with
        | .error err => .error err
        | .ok arms' => .ok (.sCheck scrut' arms')

  def resolveStmts (recs : List RecordDef) (choices : List ChoiceDef) :
      List Stmt → Except String (List Stmt)
    | [] => .ok []
    | s :: rest =>
      match resolveStmt recs choices s with
      | .error err => .error err
      | .ok s' =>
        match resolveStmts recs choices rest with
        | .error err => .error err
        | .ok rest' => .ok (s' :: rest')

  def resolveCheckArms (recs : List RecordDef) (choices : List ChoiceDef) :
      List (String × List String × List Stmt) → Except String (List (String × List String × List Stmt))
    | [] => .ok []
    | (vname, bs, body) :: rest =>
      match resolveStmts recs choices body with
      | .error err => .error err
      | .ok body' =>
        match resolveCheckArms recs choices rest with
        | .error err => .error err
        | .ok rest' => .ok ((vname, bs, body') :: rest')
end

def resolveFnDef (recs : List RecordDef) (choices : List ChoiceDef) (f : FnDef) :
    Except String FnDef :=
  match checkUniqueNames "parameter" (f.params.map Prod.fst) [] with
  | .error e => .error e
  | .ok () =>
    match resolveTypedPairs recs choices f.params with
    | .error e => .error e
    | .ok ps' =>
      match resolveType recs choices f.retType with
      | .error e => .error e
      | .ok rt' =>
        match resolveStmts recs choices f.body with
        | .error e => .error e
        | .ok body' => .ok ⟨f.name, ps', rt', body'⟩

def resolveFnDefs (recs : List RecordDef) (choices : List ChoiceDef) :
    List FnDef → Except String (List FnDef)
  | [] => .ok []
  | f :: fs =>
    match resolveFnDef recs choices f with
    | .error e => .error e
    | .ok f' =>
      match resolveFnDefs recs choices fs with
      | .error e => .error e
      | .ok fs' => .ok (f' :: fs')

def normalizeProgram (p : Program) : Except String Program :=
  let rNames := p.records.map RecordDef.name
  let cNames := p.choices.map ChoiceDef.name
  let fNames := p.functions.map FnDef.name
  match checkUniqueNames "record" rNames [] with
  | .error e => .error e
  | .ok () =>
    match checkUniqueNames "choice" cNames [] with
    | .error e => .error e
    | .ok () =>
      match checkDisjointNames rNames cNames with
      | .error e => .error e
      | .ok () =>
        match checkUniqueNames "function" fNames [] with
        | .error e => .error e
        | .ok () =>
          match resolveRecordDefs p.records p.choices p.records with
          | .error e => .error e
          | .ok recs' =>
            match resolveChoiceDefs recs' p.choices p.choices with
            | .error e => .error e
            | .ok choices' =>
              match resolveFnDefs recs' choices' p.functions with
              | .error e => .error e
              | .ok fns' => .ok ⟨recs', choices', fns'⟩

/-! ### 3. Unary & Binary Operation Type Rules -/

def expectTy (ctx : String) (expected actual : FType) : Except String Unit :=
  if ftypeBeq expected actual then .ok ()
  else .error (strApp ctx (strApp ": expected " (strApp (ftypeToProse expected)
    (strApp ", got " (ftypeToProse actual)))))

def checkUnOp (op : UnOp) (argTy : FType) : Except String FType :=
  match op with
  | .uNot =>
    match expectTy "not" .tBool argTy with
    | .error e => .error e
    | .ok () => .ok .tBool
  | .uFold =>
    match expectTy "fold" .tPart argTy with
    | .error e => .error e
    | .ok () => .ok .tPart
  | .uLowerPreimage =>
    match expectTy "lower_preimage" .tPart argTy with
    | .error e => .error e
    | .ok () => .ok .tPart
  | .uUpperPreimage =>
    match expectTy "upper_preimage" .tPart argTy with
    | .error e => .error e
    | .ok () => .ok .tPart
  | .uMirror =>
    match expectTy "mirror" .tPart argTy with
    | .error e => .error e
    | .ok () => .ok .tPart
  | .uIsProper =>
    match expectTy "is_proper" .tPart argTy with
    | .error e => .error e
    | .ok () => .ok .tBool
  | .uPartNum =>
    match expectTy "part_num" .tPart argTy with
    | .error e => .error e
    | .ok () => .ok .tCount
  | .uPartDen =>
    match expectTy "part_den" .tPart argTy with
    | .error e => .error e
    | .ok () => .ok .tCount
  | .uPartToRatio =>
    match expectTy "part_to_ratio" .tPart argTy with
    | .error e => .error e
    | .ok () => .ok .tRatio
  | .uRatioNum =>
    match expectTy "ratio_num" .tRatio argTy with
    | .error e => .error e
    | .ok () => .ok .tCount
  | .uRatioDen =>
    match expectTy "ratio_den" .tRatio argTy with
    | .error e => .error e
    | .ok () => .ok .tCount
  | .uReciprocal =>
    match expectTy "reciprocal" .tRatio argTy with
    | .error e => .error e
    | .ok () => .ok .tRatio
  | .uForward =>
    match expectTy "forward" .tRatio argTy with
    | .error e => .error e
    | .ok () => .ok .tScalar
  | .uCounter =>
    match expectTy "counter" .tRatio argTy with
    | .error e => .error e
    | .ok () => .ok .tScalar
  | .uNegate =>
    match expectTy "negate" .tScalar argTy with
    | .error e => .error e
    | .ok () => .ok .tScalar
  | .uIsEmptyOne =>
    match expectTy "is_empty_one" .tScalar argTy with
    | .error e => .error e
    | .ok () => .ok .tBool
  | .uShow => .ok .tText
  | .uTextEmpty =>
    match expectTy "text_empty" .tText argTy with
    | .error e => .error e
    | .ok () => .ok .tBool
  | .uListEmpty =>
    match argTy with
    | .tList _ => .ok .tBool
    | .tCount => .error "list_empty requires a List"
    | .tPart => .error "list_empty requires a List"
    | .tRatio => .error "list_empty requires a List"
    | .tScalar => .error "list_empty requires a List"
    | .tBool => .error "list_empty requires a List"
    | .tText => .error "list_empty requires a List"
    | .tRecord _ => .error "list_empty requires a List"
    | .tChoice _ => .error "list_empty requires a List"
  | .uCharFromCode =>
    match expectTy "char_from_code" .tCount argTy with
    | .error e => .error e
    | .ok () => .ok .tText
  | .uListHead =>
    match argTy with
    | .tList inner => .ok inner
    | .tCount => .error "list_head requires a List"
    | .tPart => .error "list_head requires a List"
    | .tRatio => .error "list_head requires a List"
    | .tScalar => .error "list_head requires a List"
    | .tBool => .error "list_head requires a List"
    | .tText => .error "list_head requires a List"
    | .tRecord _ => .error "list_head requires a List"
    | .tChoice _ => .error "list_head requires a List"
  | .uListTail =>
    match argTy with
    | .tList inner => .ok (.tList inner)
    | .tCount => .error "list_tail requires a List"
    | .tPart => .error "list_tail requires a List"
    | .tRatio => .error "list_tail requires a List"
    | .tScalar => .error "list_tail requires a List"
    | .tBool => .error "list_tail requires a List"
    | .tText => .error "list_tail requires a List"
    | .tRecord _ => .error "list_tail requires a List"
    | .tChoice _ => .error "list_tail requires a List"
  | .uListReverse =>
    match argTy with
    | .tList inner => .ok (.tList inner)
    | .tCount => .error "list_reverse requires a List"
    | .tPart => .error "list_reverse requires a List"
    | .tRatio => .error "list_reverse requires a List"
    | .tScalar => .error "list_reverse requires a List"
    | .tBool => .error "list_reverse requires a List"
    | .tText => .error "list_reverse requires a List"
    | .tRecord _ => .error "list_reverse requires a List"
    | .tChoice _ => .error "list_reverse requires a List"
  | .uTextJoin =>
    match expectTy "text_join" (.tList .tText) argTy with
    | .error e => .error e
    | .ok () => .ok .tText

def checkOrderCmp (ctx : String) (lt rt : FType) : Except String FType :=
  match lt with
  | .tCount =>
    match expectTy ctx .tCount rt with
    | .error e => .error e
    | .ok () => .ok .tBool
  | .tPart =>
    match expectTy ctx .tPart rt with
    | .error e => .error e
    | .ok () => .ok .tBool
  | .tRatio =>
    match expectTy ctx .tRatio rt with
    | .error e => .error e
    | .ok () => .ok .tBool
  | .tScalar => .error (strApp ctx " requires Count, Part, or Ratio")
  | .tBool => .error (strApp ctx " requires Count, Part, or Ratio")
  | .tText => .error (strApp ctx " requires Count, Part, or Ratio")
  | .tList _ => .error (strApp ctx " requires Count, Part, or Ratio")
  | .tRecord _ => .error (strApp ctx " requires Count, Part, or Ratio")
  | .tChoice _ => .error (strApp ctx " requires Count, Part, or Ratio")

def checkBinOp (op : BinOp) (lt rt : FType) : Except String FType :=
  match op with
  | .bAdd =>
    match lt with
    | .tCount =>
      match expectTy "plus" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tCount
    | .tRatio =>
      match expectTy "plus" .tRatio rt with
      | .error e => .error e
      | .ok () => .ok .tRatio
    | .tScalar =>
      match expectTy "plus" .tScalar rt with
      | .error e => .error e
      | .ok () => .ok .tScalar
    | .tPart => .error "plus requires Count, Ratio, or Scalar"
    | .tBool => .error "plus requires Count, Ratio, or Scalar"
    | .tText => .error "plus requires Count, Ratio, or Scalar"
    | .tList _ => .error "plus requires Count, Ratio, or Scalar"
    | .tRecord _ => .error "plus requires Count, Ratio, or Scalar"
    | .tChoice _ => .error "plus requires Count, Ratio, or Scalar"
  | .bSub =>
    match lt with
    | .tCount =>
      match expectTy "minus" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tCount
    | .tScalar =>
      match expectTy "minus" .tScalar rt with
      | .error e => .error e
      | .ok () => .ok .tScalar
    | .tPart => .error "minus requires Count or Scalar (use take for Parts)"
    | .tRatio => .error "minus requires Count or Scalar"
    | .tBool => .error "minus requires Count or Scalar"
    | .tText => .error "minus requires Count or Scalar"
    | .tList _ => .error "minus requires Count or Scalar"
    | .tRecord _ => .error "minus requires Count or Scalar"
    | .tChoice _ => .error "minus requires Count or Scalar"
  | .bMul =>
    match lt with
    | .tCount =>
      match expectTy "times" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tCount
    | .tRatio =>
      match expectTy "times" .tRatio rt with
      | .error e => .error e
      | .ok () => .ok .tRatio
    | .tPart => .error "times requires Count or Ratio"
    | .tScalar => .error "times requires Count or Ratio"
    | .tBool => .error "times requires Count or Ratio"
    | .tText => .error "times requires Count or Ratio"
    | .tList _ => .error "times requires Count or Ratio"
    | .tRecord _ => .error "times requires Count or Ratio"
    | .tChoice _ => .error "times requires Count or Ratio"
  | .bDiv =>
    match expectTy "divided_by" .tRatio lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "divided_by" .tRatio rt with
      | .error e => .error e
      | .ok () => .ok .tRatio
  | .bQuo =>
    match expectTy "quotient_by" .tCount lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "quotient_by" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tCount
  | .bHeldRem =>
    match expectTy "held_remainder_by" .tCount lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "held_remainder_by" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tCount
  | .bIsMultiple =>
    match expectTy "is_multiple_of" .tCount lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "is_multiple_of" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tBool
  | .bTake =>
    match expectTy "take" .tPart lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "take" .tPart rt with
      | .error e => .error e
      | .ok () => .ok .tPart
  | .bMakePart =>
    match expectTy "make_part" .tCount lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "make_part" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tPart
  | .bMakeRatio =>
    match expectTy "make_ratio" .tCount lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "make_ratio" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tRatio
  | .bEq =>
    match expectTy "equals" lt rt with
    | .error e => .error e
    | .ok () => .ok .tBool
  | .bNeq =>
    match expectTy "differs_from" lt rt with
    | .error e => .error e
    | .ok () => .ok .tBool
  | .bLt => checkOrderCmp "is_below" lt rt
  | .bGt => checkOrderCmp "is_above" lt rt
  | .bLe => checkOrderCmp "is_at_most" lt rt
  | .bGe => checkOrderCmp "is_at_least" lt rt
  | .bAnd =>
    match expectTy "and_also" .tBool lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "and_also" .tBool rt with
      | .error e => .error e
      | .ok () => .ok .tBool
  | .bOr =>
    match expectTy "or_else" .tBool lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "or_else" .tBool rt with
      | .error e => .error e
      | .ok () => .ok .tBool
  | .bJoin =>
    match expectTy "joined_with" .tText lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "joined_with" .tText rt with
      | .error e => .error e
      | .ok () => .ok .tText
  | .bTextHas =>
    match expectTy "text_has" .tText lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "text_has" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tBool
  | .bCharCode =>
    match expectTy "char_code" .tText lt with
    | .error e => .error e
    | .ok () =>
      match expectTy "char_code" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tCount
  | .bListHas =>
    match lt with
    | .tList _ =>
      match expectTy "list_has" .tCount rt with
      | .error e => .error e
      | .ok () => .ok .tBool
    | .tCount => .error "list_has requires a List"
    | .tPart => .error "list_has requires a List"
    | .tRatio => .error "list_has requires a List"
    | .tScalar => .error "list_has requires a List"
    | .tBool => .error "list_has requires a List"
    | .tText => .error "list_has requires a List"
    | .tRecord _ => .error "list_has requires a List"
    | .tChoice _ => .error "list_has requires a List"
  | .bListGet =>
    match lt with
    | .tList inner =>
      match expectTy "item" .tCount rt with
      | .error e => .error e
      | .ok () => .ok inner
    | .tCount => .error "item requires a List"
    | .tPart => .error "item requires a List"
    | .tRatio => .error "item requires a List"
    | .tScalar => .error "item requires a List"
    | .tBool => .error "item requires a List"
    | .tText => .error "item requires a List"
    | .tRecord _ => .error "item requires a List"
    | .tChoice _ => .error "item requires a List"
  | .bListPush =>
    match lt with
    | .tList inner =>
      match expectTy "list_push" inner rt with
      | .error e => .error e
      | .ok () => .ok (.tList inner)
    | .tCount => .error "list_push requires a List"
    | .tPart => .error "list_push requires a List"
    | .tRatio => .error "list_push requires a List"
    | .tScalar => .error "list_push requires a List"
    | .tBool => .error "list_push requires a List"
    | .tText => .error "list_push requires a List"
    | .tRecord _ => .error "list_push requires a List"
    | .tChoice _ => .error "list_push requires a List"
  | .bListPrepend =>
    match lt with
    | .tList inner =>
      match expectTy "list_prepend" inner rt with
      | .error e => .error e
      | .ok () => .ok (.tList inner)
    | .tCount => .error "list_prepend requires a List"
    | .tPart => .error "list_prepend requires a List"
    | .tRatio => .error "list_prepend requires a List"
    | .tScalar => .error "list_prepend requires a List"
    | .tBool => .error "list_prepend requires a List"
    | .tText => .error "list_prepend requires a List"
    | .tRecord _ => .error "list_prepend requires a List"
    | .tChoice _ => .error "list_prepend requires a List"

/-! ### 4. Expression & Statement Type Checking -/

set_option genInjectivity false in
structure CheckCtx where
  records : List RecordDef
  choices : List ChoiceDef
  fnSigs : List FnSig
  retType : FType

mutual
  def checkExpr (ctx : CheckCtx) (env : List (String × FType)) : Expr → Except String FType
    | .eCount _ => .ok .tCount
    | .ePart _ => .ok .tPart
    | .eRatio _ => .ok .tRatio
    | .eEmptyOne => .ok .tScalar
    | .eBool _ => .ok .tBool
    | .eText _ => .ok .tText
    | .eEmptyList ty => .ok (.tList ty)
    | .eVar name =>
      match lookupVarType env name with
      | some ty => .ok ty
      | none => .error (strApp "undeclared variable: " name)
    | .eUn op arg =>
      match checkExpr ctx env arg with
      | .error e => .error e
      | .ok ty => checkUnOp op ty
    | .eBin op l r =>
      match checkExpr ctx env l with
      | .error e => .error e
      | .ok lt =>
        match checkExpr ctx env r with
        | .error e => .error e
        | .ok rt => checkBinOp op lt rt
    | .eListSet xs pos v =>
      match checkExpr ctx env xs with
      | .error e => .error e
      | .ok xsty =>
        match xsty with
        | .tList inner =>
          match checkExpr ctx env pos with
          | .error e => .error e
          | .ok pty =>
            match expectTy "list_set index" .tCount pty with
            | .error e => .error e
            | .ok () =>
              match checkExpr ctx env v with
              | .error e => .error e
              | .ok vty =>
                match expectTy "list_set value" inner vty with
                | .error e => .error e
                | .ok () => .ok (.tList inner)
        | .tCount => .error "list_set requires a List"
        | .tPart => .error "list_set requires a List"
        | .tRatio => .error "list_set requires a List"
        | .tScalar => .error "list_set requires a List"
        | .tBool => .error "list_set requires a List"
        | .tText => .error "list_set requires a List"
        | .tRecord _ => .error "list_set requires a List"
        | .tChoice _ => .error "list_set requires a List"
    | .eTextSlice txt start len =>
      match checkExpr ctx env txt with
      | .error e => .error e
      | .ok tty =>
        match expectTy "text_slice" .tText tty with
        | .error e => .error e
        | .ok () =>
          match checkExpr ctx env start with
          | .error e => .error e
          | .ok sty =>
            match expectTy "text_slice start" .tCount sty with
            | .error e => .error e
            | .ok () =>
              match checkExpr ctx env len with
              | .error e => .error e
              | .ok lty =>
                match expectTy "text_slice length" .tCount lty with
                | .error e => .error e
                | .ok () => .ok .tText
    | .eRecord rname fargs =>
      match lookupRecord ctx.records rname with
      | none => .error (strApp "unknown record type: " rname)
      | some rdef =>
        match checkRecordFieldArgs ctx env rname rdef.fields fargs with
        | .error e => .error e
        | .ok () => .ok (.tRecord rname)
    | .eField target fname =>
      match checkExpr ctx env target with
      | .error e => .error e
      | .ok tty =>
        match tty with
        | .tRecord rname =>
          match lookupRecord ctx.records rname with
          | none => .error (strApp "unknown record type: " rname)
          | some rdef =>
            match lookupFieldType rdef.fields fname with
            | some fty => .ok fty
            | none => .error (strApp "record " (strApp rname (strApp " has no field " fname)))
        | .tCount => .error "field access requires a Record"
        | .tPart => .error "field access requires a Record"
        | .tRatio => .error "field access requires a Record"
        | .tScalar => .error "field access requires a Record"
        | .tBool => .error "field access requires a Record"
        | .tText => .error "field access requires a Record"
        | .tList _ => .error "field access requires a Record"
        | .tChoice _ => .error "field access requires a Record"
    | .eChoice cname vname args =>
      match lookupChoice ctx.choices cname with
      | none => .error (strApp "unknown choice type: " cname)
      | some cdef =>
        match lookupVariant cdef.variants vname with
        | none => .error (strApp "choice " (strApp cname (strApp " has no variant " vname)))
        | some vdef =>
          match checkArgTypes ctx env (strApp cname (strApp "." vname)) vdef.payload args with
          | .error e => .error e
          | .ok () => .ok (.tChoice cname)
    | .eCall fname args =>
      match lookupFnSig ctx.fnSigs fname with
      | none => .error (strApp "unknown function: " fname)
      | some sig =>
        match checkArgTypes ctx env fname sig.params args with
        | .error e => .error e
        | .ok () => .ok sig.retType
    | .eReadLine => .ok .tText
    | .eReadSource => .ok .tText

  def checkRecordFieldArgs (ctx : CheckCtx) (env : List (String × FType)) (rname : String) :
      List (String × FType) → List (String × Expr) → Except String Unit
    | [], [] => .ok ()
    | [], _ :: _ => .error (strApp "too many fields for record " rname)
    | _ :: _, [] => .error (strApp "missing fields for record " rname)
    | (fn1, ft1) :: rrest, (fn2, fe2) :: arest =>
      if strEq fn1 fn2 then
        match checkExpr ctx env fe2 with
        | .error e => .error e
        | .ok aty =>
          match expectTy (strApp rname (strApp "." fn1)) ft1 aty with
          | .error e => .error e
          | .ok () => checkRecordFieldArgs ctx env rname rrest arest
      else
        .error (strApp "record " (strApp rname (strApp " expected field " (strApp fn1 (strApp ", got " fn2)))))

  def checkArgTypes (ctx : CheckCtx) (env : List (String × FType)) (label : String) :
      List (String × FType) → List Expr → Except String Unit
    | [], [] => .ok ()
    | [], _ :: _ => .error (strApp "too many arguments to " label)
    | _ :: _, [] => .error (strApp "too few arguments to " label)
    | (pn, pt) :: prest, e :: erest =>
      match checkExpr ctx env e with
      | .error err => .error err
      | .ok aty =>
        match expectTy (strApp label (strApp " arg " pn)) pt aty with
        | .error err => .error err
        | .ok () => checkArgTypes ctx env label prest erest
end

def bindVariantPayload (env : List (String × FType)) :
    List String → List (String × FType) → Except String (List (String × FType))
  | [], [] => .ok env
  | [], _ :: _ => .error "too few binders in When arm"
  | _ :: _, [] => .error "too many binders in When arm"
  | b :: bs, (_, ty) :: ps =>
    match lookupVarType env b with
    | some _ => .error (strApp "binder shadows existing variable: " b)
    | none => bindVariantPayload ((b, ty) :: env) bs ps

def checkAllVariantsCovered (cname : String) (armNames : List String) :
    List VariantDef → Except String Unit
  | [] => .ok ()
  | v :: vs =>
    if listContainsStr v.name armNames then
      checkAllVariantsCovered cname armNames vs
    else
      .error (strApp "non-exhaustive Check on " (strApp cname (strApp ": missing variant " v.name)))

mutual
  def checkStmt (ctx : CheckCtx) (env : List (String × FType)) :
      Stmt → Except String (List (String × FType) × Bool)
    | .sLet v e =>
      match lookupVarType env v with
      | some _ => .error (strApp "variable already declared in scope: " v)
      | none =>
        match checkExpr ctx env e with
        | .error err => .error err
        | .ok ty => .ok ((v, ty) :: env, false)
    | .sSet v e =>
      match lookupVarType env v with
      | none => .error (strApp "cannot Set undeclared variable: " v)
      | some expected =>
        match checkExpr ctx env e with
        | .error err => .error err
        | .ok actual =>
          match expectTy (strApp "Set " v) expected actual with
          | .error err => .error err
          | .ok () => .ok (env, false)
    | .sSay e =>
      match checkExpr ctx env e with
      | .error err => .error err
      | .ok _ => .ok (env, false)
    | .sReturn e =>
      match checkExpr ctx env e with
      | .error err => .error err
      | .ok actual =>
        match expectTy "Give back" ctx.retType actual with
        | .error err => .error err
        | .ok () => .ok (env, true)
    | .sIf cond tb eb =>
      match checkExpr ctx env cond with
      | .error err => .error err
      | .ok cty =>
        match expectTy "If condition" .tBool cty with
        | .error err => .error err
        | .ok () =>
          match checkStmts ctx env tb with
          | .error err => .error err
          | .ok (_, rThen) =>
            match checkStmts ctx env eb with
            | .error err => .error err
            | .ok (_, rElse) => .ok (env, rThen && rElse)
    | .sWhile cond body =>
      match checkExpr ctx env cond with
      | .error err => .error err
      | .ok cty =>
        match expectTy "While condition" .tBool cty with
        | .error err => .error err
        | .ok () =>
          match checkStmts ctx env body with
          | .error err => .error err
          | .ok _ => .ok (env, false)
    | .sCheck scrut arms =>
      match checkExpr ctx env scrut with
      | .error err => .error err
      | .ok sty =>
        match sty with
        | .tChoice cname =>
          match lookupChoice ctx.choices cname with
          | none => .error (strApp "unknown choice type in Check: " cname)
          | some cdef =>
            let armNames := arms.map Prod.fst
            match checkUniqueNames "When arm" armNames [] with
            | .error err => .error err
            | .ok () =>
              match checkAllVariantsCovered cname armNames cdef.variants with
              | .error err => .error err
              | .ok () =>
                match checkCheckArms ctx env cdef arms with
                | .error err => .error err
                | .ok allRet => .ok (env, allRet)
        | .tCount => .error "Check requires a Choice value"
        | .tPart => .error "Check requires a Choice value"
        | .tRatio => .error "Check requires a Choice value"
        | .tScalar => .error "Check requires a Choice value"
        | .tBool => .error "Check requires a Choice value"
        | .tText => .error "Check requires a Choice value"
        | .tList _ => .error "Check requires a Choice value"
        | .tRecord _ => .error "Check requires a Choice value"

  def checkStmts (ctx : CheckCtx) (env : List (String × FType)) :
      List Stmt → Except String (List (String × FType) × Bool)
    | [] => .ok (env, false)
    | s :: rest =>
      match checkStmt ctx env s with
      | .error err => .error err
      | .ok (env', r1) =>
        match checkStmts ctx env' rest with
        | .error err => .error err
        | .ok (env'', r2) => .ok (env'', r1 || r2)

  def checkCheckArms (ctx : CheckCtx) (env : List (String × FType)) (cdef : ChoiceDef) :
      List (String × List String × List Stmt) → Except String Bool
    | [] => .ok true
    | (vname, binders, body) :: rest =>
      match lookupVariant cdef.variants vname with
      | none => .error (strApp "unknown variant in Check: " vname)
      | some vdef =>
        match checkUniqueNames "When binder" binders [] with
        | .error err => .error err
        | .ok () =>
          match bindVariantPayload env binders vdef.payload with
          | .error err => .error err
          | .ok env' =>
            match checkStmts ctx env' body with
            | .error err => .error err
            | .ok (_, r1) =>
              match checkCheckArms ctx env cdef rest with
              | .error err => .error err
              | .ok r2 => .ok (r1 && r2)
end

def checkFnDef (recs : List RecordDef) (choices : List ChoiceDef) (sigs : List FnSig) (f : FnDef) :
    Except String Unit :=
  let ctx : CheckCtx := ⟨recs, choices, sigs, f.retType⟩
  match checkStmts ctx f.params f.body with
  | .error e => .error (strApp "in function " (strApp f.name (strApp ": " e)))
  | .ok (_, didReturn) =>
    if didReturn then .ok ()
    else .error (strApp "function " (strApp f.name " does not guarantee a Give back on all paths"))

def checkFnDefs (recs : List RecordDef) (choices : List ChoiceDef) (sigs : List FnSig) :
    List FnDef → Except String Unit
  | [] => .ok ()
  | f :: fs =>
    match checkFnDef recs choices sigs f with
    | .error e => .error e
    | .ok () => checkFnDefs recs choices sigs fs

def checkProgram (p : Program) : Except String Program :=
  match normalizeProgram p with
  | .error e => .error e
  | .ok p' =>
    let sigs := programFnSigs p'
    match lookupFnSig sigs "main" with
    | none => .error "program must define a 'main' function"
    | some mainSig =>
      match mainSig.params with
      | _ :: _ => .error "'main' function must take no parameters"
      | [] =>
        match checkFnDefs p'.records p'.choices sigs p'.functions with
        | .error e => .error e
        | .ok () => .ok p'

/-! ### 5. Zero-Axiom Positive & Negative Control Theorems -/

def isOkProg : Except String Program → Bool
  | .ok _ => true
  | .error _ => false

theorem helloProgramChecks :
    isOkProg (checkProgram SFT.Applications.FoldProse.EmitProse.sampleHelloAst) = true := rfl

def illTypedProgram : Program :=
  ⟨[], [], [⟨"main", [], .tCount, [
    .sReturn (.eText "not a count")
  ]⟩]⟩

theorem illTypedProgramRejected :
    isOkProg (checkProgram illTypedProgram) = false := rfl

def nonExhaustiveProgram : Program :=
  ⟨[],
   [⟨"Dir", [⟨"Left", []⟩, ⟨"Right", []⟩]⟩],
   [⟨"main", [], .tCount, [
     .sLet "d" (.eChoice "Dir" "Left" []),
     .sCheck (.eVar "d") [
       ("Left", [], [.sReturn (.eCount countOne)])
     ]
   ]⟩]⟩

theorem nonExhaustiveCheckRejected :
    isOkProg (checkProgram nonExhaustiveProgram) = false := rfl

def missingReturnProgram : Program :=
  ⟨[], [], [⟨"main", [], .tCount, [
    .sSay (.eText "no return")
  ]⟩]⟩

theorem missingReturnRejected :
    isOkProg (checkProgram missingReturnProgram) = false := rfl

end SFT.Applications.FoldProse.Checker
